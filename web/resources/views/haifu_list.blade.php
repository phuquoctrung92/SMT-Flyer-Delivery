@extends('adminlte::page')
@section('css')
<link rel="shortcut icon" href="{{ asset('favicon.png') }}">
@stop
@section('js')
<script type="text/javascript" src="{{asset('js/main.js')}}"></script>
<script type="text/javascript" src="{{asset('js/haifu_list.js')}}"></script>
@stop
@section('title', 'チラシデリバー管理画面')

@section('content_header')
    <h1>配布物一覧</h1>
@stop

@section('content')
    @if(session('success'))
    <div class="alert alert-success" role="alert">
        {{session('success')}}
    </div>
    @endif
    @if(session('error'))
    <div class="alert alert-danger" role="alert">
        {{session('error')}}
    </div>
    @endif
    <a href="haifu_list/add" class="btn btn-primary registration">登録</a>
   
    <div class="mt-4">
        <table class="table table-striped table-hover">
            <thead>
                <tr>
                    <th scope="col">ID</th>
                    <th scope="col">配布物名</th>
                    <th scope="col">区分</th>
                    <th scope="col">登録日時</th>
                    <th scope="col">更新日時</th>
                    <th scope="col"></th>
                </tr>
            </thead>
            <tbody>
                @foreach($lstHaifu as $haifu)
                    <tr>
                        <th class="id" scope="row">{{$haifu->id}}</th>
                        <td class="name">{{$haifu->name}}</td>
                        <td>{{$haifu->pattern}}</td>
                        <td>{{$haifu->created_at}}</td>
                        <td>{{$haifu->updated_at}}</td>
                        <td style="width:180px">
                            <a href="haifu_list/update/{{$haifu->id}}" role="button" class="btn btn-primary update">編集</a>
                            @if(!$haifu->deleted_at)
                            <button type="button" class="btn btn-danger delete ml-4" data-toggle="modal" data-target="#delConfirmModal">削除</button>
                            @endif
                        </td>
                    </tr>
                @endforeach
            </tbody>
        </table>
    </div>

    <!-- The Modal -->
    <div class="modal fade" id="delConfirmModal">
        <form action="{{ route('haifu_delete') }}" method="post">
            @csrf
            <input id="del_haifu_id" name="haifu_id" hidden value="" />
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header bg-danger">
                        <h5 class="modal-title" id="ModalCenterTitle">削除</h5>
                    </div>
                    <div class="modal-body">
                        <p><label id="del_haifu_name"></label>を削除します。</p>
                        <p>よろしいですか？</p>
                    </div>
                    <div class="modal-footer">
                        <button type="submit" class="btn btn-danger mr-auto" style="width: 100px">削除</button>
                        <button type="button" class="btn btn-secondary" style="width: 100px" data-dismiss="modal">閉じる</button>
                    </div>
                </div>
            </div>
        </form>
    </div>
@stop