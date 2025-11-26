<?php

namespace App\Traits;

trait ResponseAPI
{
    /**
     * Core of response
     *
     * @param   string          $message
     * @param   array|object    $data
     * @param   integer         $status_code
     * @param   boolean         $isSuccess
     */

    public function success($message, $data, $statusCode = 200)
    {
        return $this->coreResponse($message, $data, $statusCode);
    }

    public function error($message, $errors, $statusCode = 500)
    {
        return $this->coreResponse($message, $errors, $statusCode, false);
    }

    private function coreResponse($message, $data = null, $statusCode = 200, $isSuccess = true)
    {
        // Check the params
        if (!$message) return response()->json(['message' => 'Message is required'], 500);

        // Send the response
        if ($isSuccess) {
            return response()->json([
                'status_code' => $statusCode,
                'message' => $message,
                'data' => $data
            ], $statusCode);
        } else {
            return response()->json([
                'status_code' => $statusCode,
                'message' => $message,
                'errors' => $data,
            ], $statusCode);
        }
    }
}
