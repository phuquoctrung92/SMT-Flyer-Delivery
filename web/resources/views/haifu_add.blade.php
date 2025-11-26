@extends('adminlte::page')
@section('css')
<link rel="shortcut icon" href="{{ asset('favicon.png') }}">
@stop
@section('js')
<script type="text/javascript" src="{{asset('js/main.js')}}"></script>
@stop
@section('title', 'チラシデリバー管理画面')

@section('content_header')
    <h1>配布物　登録</h1>
@stop

@section('content')
@if(session('error'))
<div class="alert alert-danger" role="alert">
    {{session('error')}}
</div>
@endif
<form action="{{ route('haifu_reg') }}" method="post">
    @csrf
    <div class="card col-md-8 container">
        <div class="card-body">
            <div class="form-group row">
                <label class="col-3 col-form-label">配布物名</label>
                <div class="col-9 col-form-label">
                    @if(old('name'))
                        <input class="form-control" type="text" name="name" maxlength="191" value="{{old('name')}}">
                    @else
                        <input class="form-control" type="text" name="name" maxlength="191" value="">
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
                        <select class="form-control" name="kubun">
                            <option value="1">1</option>
                            <option value="2">2</option>
                        </select>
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
        </div>
        <div class="text-center mb-4">
            <button type="submit" class="btn btn-primary mr-5 update" style="width: 120px">登録</button>
            <a href="../haifu_list" class="btn btn-secondary back" style="width: 120px">戻る</a>
        </div>
    </div>
</form>
@stop