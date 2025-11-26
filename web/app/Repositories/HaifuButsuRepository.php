<?php

namespace App\Repositories;

use App\Contracts\HaifuButsuContract;
use App\Traits\ResponseAPI;
use Illuminate\Support\Facades\DB;

class HaifuButsuRepository implements HaifuButsuContract
{
    use ResponseAPI;

    public function index()
    {
        $lstHaifuButsu = DB::table("mst_haifubutsu")->where(['deleted_at'=> null])->get();
        return $this->success('success', $lstHaifuButsu);
    }

    public function getById($id)
    {
        try {
            
        } catch (\Exception $err) {
            throw $err;
        }
    }
}
