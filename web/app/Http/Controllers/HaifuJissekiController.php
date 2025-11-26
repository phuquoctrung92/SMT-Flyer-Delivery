<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class HaifuJissekiController extends Controller
{
    private $repo;

    public function __construct(\App\Contracts\HaifuJissekiContract $repo)
    {
        $this->repo = $repo;
    }

    public function index()
    {
        return $this->repo->index();
    }
    public function getBySerial(\App\Models\HaifuJisseki $haifuJisseki)
    {
        return $this->repo->getBySerial();
    }
    public function getByUserCd(\App\Models\HaifuJisseki $haifuJisseki)
    {
        return $this->repo->getByUserCd();
    }
    public function scanData(Request $request)
    {
        return $this->repo->scanData($request);
    }
    public function updateScanData(Request $request)
    {
        return $this->repo->updateScanData($request);
    }

    public function index2(int $page = 1, int $haifu_id = 0, int $shiten_id = 0, int $unRegistered = 1, int $Registered = 1, string $serial_from = "", string $serial_to = "", string $name_search = "", string $company_search = "")
    {
        $max_page = 0;
        $max_row = 20;
        $serial_from = trim($serial_from);
        $serial_to = trim($serial_to);
        $name_search = trim($name_search);
        $company_search = trim($company_search);
        $parameter = array('page' => $page, 'haifu_id' => $haifu_id, 'shiten_id' => $shiten_id, 'unRegistered' => $unRegistered, 'Registered' => $Registered, 'serial_from' => $serial_from, 'serial_to' => $serial_to, 'name_search' => $name_search, 'company_search' => $company_search);
        try {
            if (!auth()->check()) {
                return redirect()->route('login');
            }

            $lstHaifu = DB::table('mst_haifubutsu')->where('deleted_at', null)->get();
            $lstShiten = DB::table('mst_shiten')->where('deleted_at', null)->get();

            $sql = "
                SELECT haifubutsu_id, serial, mst_shiten.name AS shiten_name, shain_cd, mst_shain.name AS shain_name, company_name, haihu_at,
                    haihu_num, gps_bf, gps_af, dat_haihu_jisseki.created_at, dat_haihu_jisseki.updated_at, dat_haihu_jisseki.deleted_at 
                FROM dat_haihu_jisseki
                INNER JOIN mst_haifubutsu
                    ON dat_haihu_jisseki.haifubutsu_id = mst_haifubutsu.id
                INNER JOIN mst_shiten
                    ON dat_haihu_jisseki.shiten_cd = mst_shiten.cd
                LEFT JOIN mst_shain
                    ON dat_haihu_jisseki.shain_cd = mst_shain.cd
                WHERE 1 = 1    
            ";

            if ($haifu_id > 0) {
                $sql .= "
                    AND haifubutsu_id = " . $haifu_id . "
                ";
            }

            if ($unRegistered != 1 || $Registered != 1) {
                if ($unRegistered == 1) {
                    $sql .= "
                    AND COALESCE(shain_cd, '') = ''
                ";
                }
                if ($Registered == 1) {
                    $sql .= "
                    AND COALESCE(shain_cd, '') != ''
                ";
                }
            }

            if ($serial_from <> "") {
                $sql .= "
                    AND serial >= " . $serial_from . "
                ";
            }

            if ($serial_to <> "") {
                $sql .= "
                    AND serial <= " . $serial_to . "
                ";
            }

            if ($name_search <> "") {
                $sql .= "
                    AND mst_shain.name LIKE '%" . $name_search . "%'
                ";
            }

            if ($company_search <> "") {
                $sql .= "
                    AND company_name LIKE '%" . $company_search . "%'
                ";
            }

            $result = DB::select(DB::raw($sql));

            $rowCnt = count($result);
            if ($rowCnt > 0) {
                if ($rowCnt / $max_row < 1) {
                    $max_page = 1;
                } else {
                    $max_page = (int) ($rowCnt / $max_row);
                    if (fmod($rowCnt, $max_row) > 0)
                        $max_page++;
                }
            }

            if($page < 1){
                $page = 1;
            }
            if($page > $max_page){
                $page = $max_page;
            }
            $serials = array_slice($result, ($page-1)* $max_row, $max_row);
            $data = array('lstHaifu' => $lstHaifu, 'lstShiten' => $lstShiten, 'serials' => $serials);
            return view('serial_list', $data)->with($parameter)->with(['max_page'=>$max_page]);
        } catch (\Exception $ex) {
            return redirect()->back()->with('error', $ex->getFile() . ":" . $ex->getLine() . " " . $ex->getMessage())->withInput($parameter);
        }
    }
}