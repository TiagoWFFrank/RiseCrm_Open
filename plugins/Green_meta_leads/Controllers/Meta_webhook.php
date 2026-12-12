<?php

namespace Green_meta_leads\Controllers;

use CodeIgniter\Controller;
use CodeIgniter\HTTP\ResponseInterface;

/**
 * Public Meta callback. It validates requests and durably queues lead IDs;
 * it never fetches or stores lead form answers in the request process.
 */
class Meta_webhook extends Controller
{
    const MAX_BODY_BYTES = 2097152;

    public function index(): ResponseInterface
    {
        $method = strtolower((string) $this->request->getMethod());

        if ($method === "get") {
            return $this->verify_subscription();
        }
        if ($method === "post") {
            return $this->receive_event();
        }

        return $this->plain_response(405, "Method Not Allowed");
    }

    private function verify_subscription(): ResponseInterface
    {
        $verify_token = $this->environment_value("META_WEBHOOK_VERIFY_TOKEN");
        if ($verify_token === "") {
            return $this->plain_response(503, "Webhook is not configured");
        }

        // PHP normalizes dots in query-string keys to underscores.
        $query = $this->request->getGet() ?: [];
        $mode = $query["hub.mode"] ?? $query["hub_mode"] ?? "";
        $provided_token = $query["hub.verify_token"] ?? $query["hub_verify_token"] ?? "";
        $challenge = $query["hub.challenge"] ?? $query["hub_challenge"] ?? "";

        if (!is_string($mode) || $mode !== "subscribe"
            || !is_string($provided_token) || !hash_equals($verify_token, $provided_token)
            || !is_string($challenge) || $challenge === "") {
            return $this->plain_response(403, "Webhook verification failed");
        }

        return $this->plain_response(200, $challenge);
    }

    private function receive_event(): ResponseInterface
    {
        $app_secret = $this->environment_value("META_APP_SECRET");
        if ($app_secret === "") {
            return $this->plain_response(503, "Webhook is not configured");
        }

        $body = (string) $this->request->getBody();
        if (strlen($body) > self::MAX_BODY_BYTES) {
            return $this->plain_response(413, "Payload too large");
        }

        $signature_header = trim($this->request->getHeaderLine("X-Hub-Signature-256"));
        if (!preg_match('/^sha256=([a-f0-9]{64})$/iD', $signature_header, $matches)) {
            return $this->plain_response(403, "Invalid signature");
        }
        $expected = hash_hmac("sha256", $body, $app_secret);
        if (!hash_equals($expected, strtolower($matches[1]))) {
            return $this->plain_response(403, "Invalid signature");
        }

        $payload = json_decode($body, true);
        if (!is_array($payload) || ($payload["object"] ?? null) !== "page" || !is_array($payload["entry"] ?? null)) {
            return $this->plain_response(400, "Invalid webhook payload");
        }

        $expected_page_id = $this->environment_value("META_PAGE_ID");
        if ($expected_page_id === "") {
            return $this->plain_response(503, "Webhook is not configured");
        }

        $events = [];
        foreach ($payload["entry"] as $entry) {
            if (!is_array($entry)) {
                continue;
            }
            $entry_page_id = (string) ($entry["id"] ?? "");
            foreach (($entry["changes"] ?? []) as $change) {
                if (!is_array($change) || ($change["field"] ?? "") !== "leadgen") {
                    continue;
                }

                $value = $change["value"] ?? [];
                if (!is_array($value)) {
                    continue;
                }

                $leadgen_id = (string) ($value["leadgen_id"] ?? "");
                $page_id = (string) ($value["page_id"] ?? $entry_page_id);
                if (!preg_match('/^[0-9]{1,80}$/D', $leadgen_id) || $page_id !== $expected_page_id) {
                    continue;
                }

                $created_time = null;
                if (isset($value["created_time"]) && is_numeric($value["created_time"])) {
                    $timestamp = (int) $value["created_time"];
                    if ($timestamp > 0 && $timestamp < 32503680000) {
                        $created_time = gmdate("Y-m-d H:i:s", $timestamp);
                    }
                }

                $events[] = [
                    "leadgen_id" => $leadgen_id,
                    "page_id" => $page_id,
                    "form_id" => $this->safe_id($value["form_id"] ?? null),
                    "ad_id" => $this->safe_id($value["ad_id"] ?? null),
                    "created_time" => $created_time
                ];
            }
        }

        if (!$events) {
            return $this->plain_response(200, "EVENT_RECEIVED");
        }

        try {
            (new \Green_meta_leads\Libraries\Meta_lead_webhook_queue_service())->enqueue($events);
        } catch (\Throwable $e) {
            // Return a failure so Meta retries; never include request contents or exception details.
            return $this->plain_response(500, "Temporary webhook storage failure");
        }

        return $this->plain_response(200, "EVENT_RECEIVED");
    }

    private function safe_id($value): ?string
    {
        if (!is_scalar($value)) {
            return null;
        }

        $value = (string) $value;
        return preg_match('/^[0-9]{1,80}$/D', $value) ? $value : null;
    }

    private function environment_value(string $name): string
    {
        $value = getenv($name);
        if ($value === false || $value === "") {
            $value = $_ENV[$name] ?? $_SERVER[$name] ?? "";
        }

        return trim((string) $value);
    }

    private function plain_response(int $status, string $body): ResponseInterface
    {
        return $this->response
            ->setStatusCode($status)
            ->setContentType("text/plain", "UTF-8")
            ->setBody($body);
    }
}
