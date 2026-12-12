<?php

namespace Green_meta_leads\Libraries;

/**
 * Database-backed, deduplicated queue for Meta leadgen notifications.
 * The queue stores identifiers and retry state only, never lead answers.
 */
class Meta_lead_webhook_queue_service
{
    const MAX_ATTEMPTS = 8;
    const STALE_LOCK_MINUTES = 10;

    private $db;
    private $table;

    public function __construct()
    {
        $this->db = db_connect();
        $this->table = $this->db->prefixTable("green_meta_webhook_events");
    }

    public function enqueue(array $events): int
    {
        $inserted = 0;
        foreach ($events as $event) {
            $leadgen_id = (string) ($event["leadgen_id"] ?? "");
            $page_id = (string) ($event["page_id"] ?? "");
            if (!preg_match('/^[0-9]{1,80}$/D', $leadgen_id)
                || !preg_match('/^[0-9]{1,80}$/D', $page_id)) {
                continue;
            }

            $this->db->query(
                "INSERT IGNORE INTO " . $this->table . "
                    (leadgen_id, page_id, form_id, ad_id, created_time, status, attempts, available_at)
                 VALUES (?, ?, ?, ?, ?, 'pending', 0, UTC_TIMESTAMP())",
                [
                    $leadgen_id,
                    $page_id,
                    $event["form_id"] ?? null,
                    $event["ad_id"] ?? null,
                    $event["created_time"] ?? null
                ]
            );
            $inserted += (int) $this->db->affectedRows();
        }

        return $inserted;
    }

    public function process_batch(int $limit = 10): int
    {
        if ($this->environment_value("META_PAGE_ACCESS_TOKEN") === ""
            || $this->environment_value("META_PAGE_ID") === "") {
            return 0;
        }

        $this->release_stale_locks();
        $processed = 0;
        $limit = max(1, min(50, $limit));

        for ($i = 0; $i < $limit; $i++) {
            $event = $this->claim_next();
            if (!$event) {
                break;
            }

            try {
                $sync = new Meta_lead_sync_service(0);
                $sync->ingest_webhook_lead(
                    (string) $event["leadgen_id"],
                    (string) $event["page_id"],
                    $event["form_id"] ?? null,
                    $event["ad_id"] ?? null,
                    $event["created_time"] ?? null
                );
                $this->mark_complete((int) $event["id"]);
                $processed++;
            } catch (\Throwable $e) {
                $this->mark_failed((int) $event["id"], (int) $event["attempts"], $e);
            }
        }

        return $processed;
    }

    private function claim_next(): ?array
    {
        $this->db->transBegin();
        try {
            $event = $this->db->query(
                "SELECT * FROM " . $this->table . "
                 WHERE status='pending' AND available_at<=UTC_TIMESTAMP()
                 ORDER BY id ASC LIMIT 1 FOR UPDATE"
            )->getRowArray();

            if (!$event) {
                $this->db->transCommit();
                return null;
            }

            $this->db->query(
                "UPDATE " . $this->table . "
                 SET status='processing', attempts=attempts+1, locked_at=UTC_TIMESTAMP()
                 WHERE id=? AND status='pending'",
                [(int) $event["id"]]
            );
            if ($this->db->transStatus() === false) {
                throw new \RuntimeException("queue_claim_failed");
            }
            $this->db->transCommit();

            $event["attempts"] = (int) $event["attempts"] + 1;
            return $event;
        } catch (\Throwable $e) {
            $this->db->transRollback();
            throw $e;
        }
    }

    private function release_stale_locks(): void
    {
        $this->db->query(
            "UPDATE " . $this->table . "
             SET status='pending', locked_at=NULL, available_at=UTC_TIMESTAMP()
             WHERE status='processing'
               AND locked_at < DATE_SUB(UTC_TIMESTAMP(), INTERVAL " . self::STALE_LOCK_MINUTES . " MINUTE)"
        );
    }

    private function mark_complete(int $id): void
    {
        $this->db->query(
            "UPDATE " . $this->table . "
             SET status='completed', processed_at=UTC_TIMESTAMP(), locked_at=NULL,
                 last_http_status=NULL, last_error_code=NULL
             WHERE id=?",
            [$id]
        );
    }

    private function mark_failed(int $id, int $attempts, \Throwable $exception): void
    {
        $http_status = null;
        $error_code = "processing_error";
        if ($exception instanceof Meta_graph_api_exception) {
            $http_status = $exception->getHttpStatus();
            $graph_code = $exception->getGraphErrorCode();
            $error_code = $graph_code === null ? "graph_api_error" : "graph_api_code_" . $graph_code;
        }

        $error_code = substr(preg_replace('/[^a-zA-Z0-9_.-]/', '', $error_code), 0, 80);
        $status = $attempts >= self::MAX_ATTEMPTS ? "failed" : "pending";
        $delays = [60, 300, 900, 3600, 10800, 21600, 43200];
        $delay = $delays[min(max($attempts - 1, 0), count($delays) - 1)];

        $this->db->query(
            "UPDATE " . $this->table . "
             SET status=?, locked_at=NULL,
                 available_at=DATE_ADD(UTC_TIMESTAMP(), INTERVAL " . (int) $delay . " SECOND),
                 last_http_status=?, last_error_code=?
             WHERE id=?",
            [$status, $http_status, $error_code, $id]
        );
    }

    private function environment_value(string $name): string
    {
        $value = getenv($name);
        if ($value === false || $value === "") {
            $value = $_ENV[$name] ?? $_SERVER[$name] ?? "";
        }

        return trim((string) $value);
    }
}
