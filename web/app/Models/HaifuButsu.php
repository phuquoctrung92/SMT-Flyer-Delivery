<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;
use Illuminate\Support\Facades\DB;

class HaifuButsu extends Model
{
    //
    use SoftDeletes;
    protected $table = 'mst_haifubutsu';
    protected $hidden = ['deleted_at', 'deleted_user', 'created_at',  'created_user', 'updated_at', 'updated_user'];
    protected $guarded = ['deleted_at'];

    protected $fillable = [
    ];
    public static function getById($id){
        return self::where('id', $id)->where('deleted_at', null)->get();
    }
}
