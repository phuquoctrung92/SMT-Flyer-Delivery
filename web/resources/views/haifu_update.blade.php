@extends('adminlte::page')
@section('css')
<link rel="shortcut icon" href="{{ asset('favicon.png') }}">
@stop
@section('js')
<script type="text/javascript" src="{{asset('js/main.js')}}"></script>
@stop
@section('title', 'チラシデリバー管理画面')

@section('content_header')
    <h1>配布物　更新</h1>
@stop

@section('content')
@if(session('error'))
<div class="alert alert-danger" role="alert">
    {{session('error')}}
</div>
@endif
<form action="{{ isset($haifu[0]->deleted_at) ? route('haifu_restore') : route('haifu_update') }}" method="post">
    <input name="haifu_id" value="{{$haifu[0]->id}}" hidden />
    @csrf
    <div class="card col-md-8 container">
        <div class="card-body">
            <div class="form-group row">
                <label class="col-3 col-form-label">ID</label>
                <div class="col-9 col-form-label">
                    <label>{{$haifu[0]->id}}</label>
                </div>
            </div>

            <div class="form-group row">
                <label class="col-3 col-form-label">配布物名</label>
                <div class="col-9 col-form-label">
                    @if($haifu[0]->deleted_at)
                        <label>{{$haifu[0]->name}}</label>
                    @elseif(old('name'))
                        <input class="form-control" type="text" name="name" maxlength="191" value="{{old('name')}}">
                    @else
                        <input class="form-control" type="text" name="name" maxlength="191" value="{{$haifu[0]->name}}">
                    @endif
                    @error('name')
                    <span class="text-danger" role="alert">
                        <strong>配布物名を入力してください</strong>
                    </span>
                    @enderror
                    @if(session('name'))
                    <span class="text-danger" role="alert">
                        <strong>{{session('name')}}</strong>
                    </span>
                    @endif
                </div>
            </div>

            <div class="form-group row">
                <label class="col-3 col-form-label">区分</label>
                <div class="col-9 col-form-label">
                    @if($haifu[0]->deleted_at)
                        <label>{{$haifu[0]->pattern}}</label>
                    @else
                        <select class="form-control" name="kubun">
                            @if($haifu[0]->pattern == '1')
                                <option value="1" selected>1</option>
                            @else
                                <option value="1">1</option>
                            @endif
                            @if($haifu[0]->pattern == '2')
                                <option value="2" selected>2</option>
                            @else
                                <option value="2">2</option>
                            @endif
                        </select>
                    @endif
                    @error('kubun')
                    <span class="text-danger" role="alert">
                        <strong>区分を選択してください</strong>
                    </span>
                    @enderror
                    @if(session('kubun'))
                    <span class="text-danger" role="alert">
                        <strong>{{session('kubun')}}</strong>
                    </span>
                    @endif
                </div>
            </div>

            <div class="form-group row">
                <label class="col-3 col-form-label">登録日</label>
                <div class="col-9 col-form-label">
                    <label>{{$haifu[0]->created_at}}</label>
                </div>
            </div>

            <div class="form-group row">
                <label class="col-3 col-form-label">更新日</label>
                <div class="col-9 col-form-label">
                    <label>{{$haifu[0]->updated_at}}</label>
                </div>
            </div>

            @if($haifu[0]->deleted_at)
            <div class="form-group row">
                <label class="col-3 col-form-label">削除日</label>
                <div class="col-9 col-form-label">
                    <label>{{$haifu[0]->deleted_at}}</label>
                </div>
            </div>
            @endif
        </div>
        <div class="text-center mb-4">
            @if($haifu[0]->deleted_at)
                <button type="submit" class="btn btn-success restore mr-5" style="width: 120px">復旧</button>
            @else
                <button type="submit" class="btn btn-primary mr-5 update" style="width: 120px">更新</button>
            @endif
            
            <a href="../../haifu_list" class="btn btn-secondary back" style="width: 120px">戻る</a>
        </div>
    </div>
</form>
@stop