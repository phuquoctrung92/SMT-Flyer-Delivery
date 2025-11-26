<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;
use Illuminate\Support\Facades\DB;

class HaifuJisseki extends Model
{
    //
    use SoftDeletes;
    protected $table = 'dat_haihu_jisseki';
    protected $primaryKey = 'haifubutsu_id';
    protected $hidden = ['deleted_at', 'deleted_user', 'created_at',  'created_user', 'updated_at', 'updated_user'];
    protected $guarded = ['deleted_at'];

    protected $fillable = [
    ];

    public static function getBySerial(){

    }
    public static function getByUserCd(){
        
    }
    public static function scanData(){

    }
    public static function updateScanData(){
        
    }
}
