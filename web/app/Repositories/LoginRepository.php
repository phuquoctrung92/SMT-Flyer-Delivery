<?php

namespace App\Repositories;

use App\Contracts\LoginContract;
use App\Traits\ResponseAPI;

class LoginRepository implements LoginContract
{
    use ResponseAPI;

    public function index()
    {
        return $this->error('社員コードを入力していません。', []);
    }

    public function getByShainCD($shaincd)
    {
        try {
            $shaincd = request('shaincd');
            if($shaincd)
            {
                $shainInfo = \App\Models\Login::getByShainCD($shaincd);
                if (isset($shainInfo) && count($shainInfo) > 0)
                {
                    return $this->success('success', $shainInfo);
                }
                else
                {
                    return $this->error('社員コードが存在していません。', []);
                }
            }
            else
            {
                return $this->error('社員コードを入力していません。', []);
            }
        } catch (\Exception $err) {
            throw $err;
        }
    }
}
