<?php

namespace App\Contracts;

interface HaifuButsuContract
{
    public function index();
    public function getById($id);
}
