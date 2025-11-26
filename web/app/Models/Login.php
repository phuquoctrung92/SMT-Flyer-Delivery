<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

class Login extends Model
{
    //
    use SoftDeletes;
    
    protected $table = 'mst_shain';

    protected $hidden = ['deleted_at', 'deleted_user', 'created_at',  'created_user', 'updated_at', 'updated_user'];
    protected $guarded = ['deleted_at'];

    protected $fillable = [
    ];

    public static function getByShainCD($shaincd)
    {
        return self::where('cd', $shaincd)->where('deleted_at', null)->get();
    }
}
