<?php

namespace App\Http\Controllers;

use Illuminate\Support\Facades\Validator;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class HaifuButsuController extends Controller
{
    private $repo;

    public function __construct(\App\Contracts\HaifuButsuContract $repo)
    {
        $this->repo = $repo;
    }

    public function index()
    {
        return $this->repo->index();
    }
    public function index2()
    {
        if (!auth()->check()) {
            return redirect()->route('login');
        }
        $lstHaifu = DB::table('mst_haifubutsu')->get();
        $data = array('lstHaifu' => $lstHaifu);
        return view('haifu_list', $data);
    }

    public function haifu_add_index(){
        if (!auth()->check()) {
            return redirect()->route('login');
        }
        return view('haifu_add');
    }

    public function haifu_update_index($haifu_id){
        if(!auth()->check()){
            return redirect()->route('login');
        }
        $haifu = DB::table('mst_haifubutsu')->where('id', $haifu_id)->get();
        if(count($haifu) > 0)
        {
            return view('haifu_update')->with(["haifu"=> $haifu]);   
        }
        else{
            return redirect()->route('haifu_list')->with("error","配布物が存在していません。");
        }
    }

    public function haifu_reg(Request $request){
        if(!auth()->check()){
            return redirect()->route('login');
        }
        $validator = Validator::make($request->all(), [
            'name' => 'required',
            'kubun' => 'required'
        ]);
        if ($validator->fails()) {
            return redirect()->back()->withErrors($validator);
        }
        
        if(mb_strlen($request->name, "UTF8") > 191){
            return redirect()->back()->with("name","半角英数字の191桁まで入力してください。")->withInput(['name'=>$request->name, 'kubun' => $request->kubun]);
        }
        if($request->kubun != "1" && $request->kubun != "2"){
            return redirect()->back()->with("kubun","区分の値を確認してください。")->withInput(['name'=>$request->name, 'kubun' => $request->kubun]);
        }
        DB::table("mst_haifubutsu")->insert(['name'=> $request->name, 'pattern'=> $request->kubun, 'created_at'=> now(), 'updated_at'=> now()]);
        return redirect()->route('haifu_list')->with("success","配布物を登録しました。");
    }

    public function haifu_update(Request $request){
        if(!auth()->check()){
            return redirect()->route('login');
        }
        $validator = Validator::make($request->all(), [
            'name' => 'required',
            'kubun' => 'required'
        ]);
        if ($validator->fails()) {
            return redirect()->back()->withErrors($validator);
        }
        
        if(mb_strlen($request->name, "UTF8") > 191){
            return redirect()->back()->with("name","半角英数字の191桁まで入力してください。")->withInput(['name'=>$request->name, 'kubun' => $request->kubun]);
        }
        if($request->kubun != "1" && $request->kubun != "2"){
            return redirect()->back()->with("kubun","区分の値を確認してください。")->withInput(['name'=>$request->name, 'kubun' => $request->kubun]);
        }
        $haifu = DB::table('mst_haifubutsu')->where('id', $request->haifu_id)->get();
        if(count($haifu) > 0)
        {
            DB::table('mst_haifubutsu')->where('id', $request->haifu_id)->update(['name'=> $request->name, 'pattern'=> $request->kubun, 'updated_at'=> now()]);
            return redirect()->route('haifu_list')->with("success","配布物を更新しました。");
        }
        else{
            return redirect()->back()->with("error","配布物が存在していません。");
        }
    }

    public function haifu_restore(Request $request){
        if(!auth()->check()){
            return redirect()->route('login');
        }
        $haifu = DB::table('mst_haifubutsu')->where('id', $request->haifu_id)->get();
        if(count($haifu) > 0)
        {
            DB::table('mst_haifubutsu')->where('id', $request->haifu_id)->update(['deleted_at'=> null]);
            return redirect()->route('haifu_list')->with("success","配布物を復旧しました。");
        }
        else{
            return redirect()->back()->with("error","配布物が存在していません。");
        }
    }

    public function haifu_delete(Request $request){
        if(!auth()->check()){
            return redirect()->route('login');
        }
        $haifu = DB::table('mst_haifubutsu')->where('id', $request->haifu_id)->get();
        if(count($haifu) > 0)
        {
            DB::table('mst_haifubutsu')->where('id', $request->haifu_id)->update(['deleted_at'=> now()]);
            return redirect()->route('haifu_list')->with("success","配布物を削除しました。");
        }
        else{
            return redirect()->route('haifu_list')->with("error","配布物が存在していません。");
        }
    }

    public function getById(\App\Models\HaifuButsu $id)
    {
        return $this->repo->getById($id);
    }
}