<?php

namespace App\Contracts;

interface LoginContract
{
    public function index();
    public function getByShainCD($shaincd);
}
