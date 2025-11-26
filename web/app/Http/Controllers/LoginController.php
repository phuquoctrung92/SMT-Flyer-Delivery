<?php

namespace App\Http\Controllers;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Validator;

class LoginController extends Controller
{
    private $repo;

    public function __construct(\App\Contracts\LoginContract $repo)
    {
        $this->repo = $repo;
    }
    
    public function index()
    {
        return $this->repo->index();
    }
    public function getByShainCD(\App\Models\Login $shain)
    {
        return $this->repo->getByShainCD($shain);
    }
}