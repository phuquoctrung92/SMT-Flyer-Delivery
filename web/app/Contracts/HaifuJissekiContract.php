<?php

namespace App\Contracts;

interface HaifuJissekiContract
{
    public function index();
    public function getBySerial();
    public function getByUserCd();
    public function scanData($request);
    public function updateScanData($request);
}
