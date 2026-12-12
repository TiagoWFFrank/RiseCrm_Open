<?php

namespace Green_meta_leads\Libraries;

class Meta_graph_api_exception extends \RuntimeException
{
    private $http_status;
    private $graph_error_code;

    public function __construct(?int $http_status = null, $graph_error_code = null)
    {
        $this->http_status = $http_status;
        $this->graph_error_code = is_numeric($graph_error_code) ? (int) $graph_error_code : null;
        parent::__construct("Meta Graph API request failed.");
    }

    public function getHttpStatus(): ?int
    {
        return $this->http_status;
    }

    public function getGraphErrorCode(): ?int
    {
        return $this->graph_error_code;
    }
}
