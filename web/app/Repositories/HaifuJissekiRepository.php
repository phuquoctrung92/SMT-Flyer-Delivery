<?php

namespace App\Repositories;

use App\Contracts\HaifuJissekiContract;
use App\Traits\ResponseAPI;
use Illuminate\Support\Facades\DB;

class HaifuJissekiRepository implements HaifuJissekiContract
{
    use ResponseAPI;

    public function index()
    {
        $query = "
            SELECT dat_haihu_jisseki.*, mst_haifubutsu.name AS haifubutsu_name, mst_haifubutsu.pattern AS haifubutsu_pattern
            FROM dat_haihu_jisseki
            INNER JOIN mst_haifubutsu
                ON dat_haihu_jisseki.haifubutsu_id = mst_haifubutsu.id
            WHERE dat_haihu_jisseki.deleted_at is NULL
                AND mst_haifubutsu.deleted_at is NULL
        ";
        $result = DB::select(DB::raw($query));
        return $this->success('success', $result);
    }

    public function getBySerial()
    {
        try {
            $haifubutsu_id = request('haifubutsu_id');
            $serial = request('serial');
            if (!$haifubutsu_id) {
                return $this->error('配布物コードを入力していません。', []);
            } else if (!$serial) {
                return $this->error('シリアルを入力していません。', []);
            } else {
                $haifuInfo = \App\Models\HaifuButsu::getById($haifubutsu_id);
                if (isset($haifuInfo) && count($haifuInfo) > 0) {
                    $jissekiInfo = DB::table('dat_haihu_jisseki')->where(['haifubutsu_id' => $haifubutsu_id, 'serial' => $serial, 'deleted_at' => null])->get();
                    if (isset($jissekiInfo) && count($jissekiInfo) > 0) {
                        foreach ($jissekiInfo as $jisseki) {
                            $jisseki->haifubutsu_name = $haifuInfo[0]->name;
                            $jisseki->haifubutsu_pattern = $haifuInfo[0]->pattern;
                        }
                        return $this->success('success', $jissekiInfo);
                    } else {
                        if ($haifuInfo[0]->pattern == 2) {
                            $jissekiInfo = array(
                                [
                                    'haifubutsu_id' => $haifubutsu_id,
                                    'serial' => $serial,
                                    'haifubutsu_name' => $haifuInfo[0]->name,
                                    'haifubutsu_pattern' => $haifuInfo[0]->pattern,
                                ]
                            );
                            return $this->success('success', $jissekiInfo);
                        } else {
                            return $this->error('チラシが存在していません。', []);
                        }
                    }
                } else {
                    return $this->error('チラシのQRコードを確認してください。', []);
                }
            }
        } catch (\Exception $err) {
            throw $err;
        }
    }

    public function getByUserCd()
    {
        try {
            $shain_cd = request('shain_cd');
            if (!$shain_cd) {
                return $this->error('社員コードを入力していません。', []);
            } else {
                $jissekiInfo = DB::table('dat_haihu_jisseki')->where(['shain_cd' => $shain_cd, 'deleted_at' => null])->get();
                if (isset($jissekiInfo) && count($jissekiInfo) > 0) {
                    foreach ($jissekiInfo as $jisseki) {
                        $haifuInfo = \App\Models\HaifuButsu::getById($jisseki->haifubutsu_id);
                        if (isset($haifuInfo) && count($haifuInfo) > 0) {
                            $jisseki->haifubutsu_name = $haifuInfo[0]->name;
                            $jisseki->haifubutsu_pattern = $haifuInfo[0]->pattern;
                        }
                    }
                    return $this->success('success', $jissekiInfo);
                } else {
                    return $this->success('success', []);
                }
            }
        } catch (\Exception $err) {
            throw $err;
        }
    }

    public function scanData($request)
    {
        try {
            $isErrorMsg = "";
            DB::beginTransaction();
            foreach ($request->list as $haifu) {
                $haifubutsu_id = $haifu['haifubutsu_id'];
                $serial = $haifu['serial'];
                $shain_cd = $haifu['shain_cd'];
                $shiten_cd = $haifu['shiten_cd'];
                $company_name = $haifu['company_name'];
                $haihu_at = $haifu['haihu_at'];
                $haihu_num = $haifu['haihu_num'];
                $gps = $haifu['gps_bf'];
                $haifubutsu_pattern = $haifu['haifubutsu_pattern'];

                if (!$haifubutsu_id) {
                    $isErrorMsg = "配布物コードを入力していません。";
                }
                if (!$serial) {
                    $isErrorMsg = "シリアルを入力していません。";
                } elseif (!$shiten_cd) {
                    $isErrorMsg = "支店コードを入力していません。";
                } elseif (!$shain_cd) {
                    $isErrorMsg = "社員コードを入力していません。";
                } elseif (!$company_name) {
                    $isErrorMsg = "企業名を入力していません。";
                } elseif (!$haihu_at) {
                    $isErrorMsg = "スキャン日時を入力していません。";
                } elseif (!$haihu_num) {
                    $isErrorMsg = "件数を入力していません。";
                } elseif (!$gps) {
                    $isErrorMsg = "GPSを入力していません。";
                }

                if ($isErrorMsg) {
                    DB::rollBack();
                    return $this->error($isErrorMsg, []);
                } else {
                    if ($haifubutsu_pattern == 1) {
                        DB::table("dat_haihu_jisseki")->where(['haifubutsu_id' => $haifubutsu_id, 'serial' => $serial])->update(['shain_cd' => $shain_cd, 'company_name' => $company_name, 'haihu_at' => $haihu_at, 'haihu_num' => $haihu_num, 'gps_bf' => $gps, 'updated_at' => now(), 'updated_user' => $shain_cd]);
                    } else {
                        DB::table("dat_haihu_jisseki")->insert(['haifubutsu_id' => $haifubutsu_id, 'serial' => $serial, 'shiten_cd' => $shiten_cd, 'shain_cd' => $shain_cd, 'company_name' => $company_name, 'haihu_at' => $haihu_at, 'haihu_num' => $haihu_num, 'gps_bf' => $gps, 'created_at' => now(), 'created_user' => $shain_cd, 'updated_at' => now(), 'updated_user' => $shain_cd]);
                    }
                }
            }
            DB::commit();
            return $this->success("登録が完了しました。", []);
        } catch (\Exception $ex) {
            DB::rollBack();
            return $this->error($ex->getMessage(), []);
        }
    }

    public function updateScanData($request)
    {
        try {
            $isErrorMsg = "";
            if (!$request->haifubutsu_id) {
                $isErrorMsg = "配布物コードを入力していません。";
            }elseif(!$request->serial){
                $isErrorMsg = "シリアルを入力していません。";
            }elseif(!$request->shain_cd){
                $isErrorMsg = "社員コードを入力していません。";
            }elseif(!$request->company_name){
                $isErrorMsg = "企業名を入力していません。";
            }

            if ($isErrorMsg) {
                return $this->error($isErrorMsg, []);
            }
            DB::table('dat_haihu_jisseki')->where(['haifubutsu_id' => $request->haifubutsu_id, 'serial' => $request->serial])->update(['company_name' => $request->company_name, 'updated_at' => now(), 'updated_user' => $request->shain_cd]);
            if($request->gps_af){
                DB::table('dat_haihu_jisseki')->where(['haifubutsu_id' => $request->haifubutsu_id, 'serial' => $request->serial])->update(['gps_af' => $request->gps_af]);
            }
            return $this->success("更新しました。", []);
        } catch (\Exception $ex) {
            return $this->error($ex->getMessage(), []);
        }
    }
}