<?php

if (PHP_SAPI !== "cli") {
    http_response_code(404);
    exit;
}

define("ENVIRONMENT", "production");

try {
    require __DIR__ . "/../../app/Config/Paths.php";
    $paths = new \Config\Paths();
    require $paths->systemDirectory . "/Boot.php";
    \CodeIgniter\Boot::bootConsole($paths);

    (new \Green_meta_leads\Libraries\Meta_lead_webhook_queue_service())->process_batch(10);
} catch (\Throwable $e) {
    // Keep worker logs free of credentials, event payloads, and lead data.
    error_log("Green Meta Leads webhook worker failed (internal_error).");
    exit(1);
}
