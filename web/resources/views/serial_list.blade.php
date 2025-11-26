@extends('adminlte::page')
@section('css')
<link rel="shortcut icon" href="{{ asset('favicon.png') }}">
@stop
@section('js')
<script type="text/javascript" src="{{asset('js/main.js')}}"></script>
<script type="text/javascript" src="{{asset('js/serial_list.js')}}"></script>
@stop
@section('title', 'チラシデリバー管理画面')

@section('content_header')
<h1>シリアル一覧</h1>
@stop

@section('content')
@if(session('success'))
<div class="alert alert-success" role="alert"> {{session('success')}} </div> @endif @if(session('error')) <div
    class="alert alert-danger" role="alert"> {{session('error')}} </div> @endif

<div class="col mb-3 d-flex">
    <!-- 配布物 -->
    <div class="col-4 d-flex">
        <label>配布物</label>
        <select id="haifu_select" name="haifu_id" class="form-select ml-3" style="max-width: 75%; min-width: 200px; height: 40px; font-size:14pt">
            <option value="0">すべて</option>
            @foreach($lstHaifu as $haifu)
                @if(isset($haifu_id) && $haifu_id == $haifu->id)
                <option value="{{$haifu->id}}" selected>{{$haifu->name}}</option>
                @else
                <option value="{{$haifu->id}}">{{$haifu->name}}</option>
                @endif
            @endforeach
        </select>
    </div>

    <div class="col-8">
        <!-- ステータス -->
        <label class="ml-3">ステータス</label>
        <input type="checkbox" id="chkUnRegistered" name="chkUnRegistered" class="ml-3" @if(!isset($unRegistered) || $unRegistered) checked @endif />
        <label for="chkUnRegistered">未</label>

        <input type="checkbox" id="chkRegistered" name="chkRegistered" class="ml-3" @if(!isset($Registered) || $Registered) checked @endif />
        <label for="chkRegistered">済</label>
    </div>
</div>

<div class="col mb-3 d-flex">
    <!-- 支店 -->
    <div class="col-4 d-flex">
        <label>　支店</label>
        <select id="shiten_select" name="shiten_id" class="form-select ml-3" style="max-width: 75%; min-width: 200px; height: 40px; font-size:14pt">
        <option value="0">すべて</option>
            @foreach($lstShiten as $shiten)
                @if(isset($shiten_id) && $shiten_id == $shiten->cd)
                <option value="{{$shiten->cd}}" selected>{{$shiten->name}}</option>
                @else
                <option value="{{$shiten->cd}}">{{$shiten->name}}</option>
                @endif
            @endforeach
        </select>
    </div>

    <div class="col-8">
        <!-- シリアル -->
        <label class="ml-3">　シリアル</label>
        <input type="number" class="ml-4" id="serial_from" min=0 value="{{$serial_from}}" />
        <label class="ml-1">～</label>
        <input type="number" class="ml-1" id="serial_to" min=0 value="{{$serial_to}}" />
    </div>
</div>

<div class="col mb-3 d-flex">
    <!-- 氏名 -->
    <div class="col-4 d-flex">
        <label>　氏名</label>
        <input type="text" class="ml-3" id="name_search" value="{{$name_search}}" />
    </div>

    <div class="col-8">
        <!-- 企業名 -->
        <label class="ml-3">　　企業名</label>
        <input type="text" class="ml-4" id="company_search" value="{{$company_search}}" />
        <a id="btn_search" class="btn btn-primary ml-4">検索</a>
        <a id="btn_clear" class="btn btn-danger ml-4">クリア</a>
    </div>
</div>

<div class="d-flex flex-row-reverse mt-4 mb-4">
    <nav>
        <ul class="pagination">
        @if($max_page > 0)
            @if($page > 1)
                <li class="page-item"><button class="page-link" onclick="page_directional({{$page-1}})"><</button></li>
            @endif
            
            @if($max_page <= 15)
                @for($i = 1; $i<=$max_page; $i++)
                <li class="page-item"><button class="page-link {{$i == $page ? 'bg-primary' : ''}}" onclick="page_directional({{$i}})">{{$i}}</button></li>
                @endfor
            @else
                @if($page < 9)
                    @for($i = 1; $i<=10; $i++)
                        <li class="page-item"><button class="page-link {{$i == $page ? 'bg-primary' : ''}}" onclick="page_directional({{$i}})">{{$i}}</button></li>
                    @endfor
                @else
                    @for($i = 1; $i<=3; $i++)
                        <li class="page-item"><button class="page-link {{$i == $page ? 'bg-primary' : ''}}" onclick="page_directional({{$i}})">{{$i}}</button></li>
                    @endfor
                    <li class="page-item"><button class="page-link">...</button></li>
                @endif

                @if($page < $max_page - 5)
                    @if($page >= 9)
                        @for($i = $page - 2; $i<=$page + 2; $i++)
                            <li class="page-item"><button class="page-link {{$i == $page ? 'bg-primary' : ''}}" onclick="page_directional({{$i}})">{{$i}}</button></li>
                        @endfor
                    @endif
                    <li class="page-item"><button class="page-link">...</button></li>
                    @for($i = $max_page - 2; $i<=$max_page; $i++)
                        <li class="page-item"><button class="page-link {{$i == $page ? 'bg-primary' : ''}}" onclick="page_directional({{$i}})">{{$i}}</button></li>
                    @endfor
                @else
                    @for($i = $max_page - 10; $i<=$max_page; $i++)
                        <li class="page-item"><button class="page-link {{$i == $page ? 'bg-primary' : ''}}" onclick="page_directional({{$i}})">{{$i}}</button></li>
                    @endfor
                @endif
            @endif
            
            @if($page < $max_page)
                <li class="page-item"><button class="page-link" onclick="page_directional({{$page+1}})">></button></li>
            @endif
        @endif
        </ul>
    </nav>
</div>

<table class="table table-striped table-hover">
    <thead>
        <tr>
            <th scope="col" hidden>ID</th>
            <th scope="col">シリアル</th>
            <th scope="col">支店</th>
            <th scope="col">社員コード</th>
            <th scope="col">氏名</th>
            <th scope="col">企業名</th>
            <th scope="col">配布日時</th>
            <th scope="col">配布件数</th>
            <th scope="col">GPS情報</th>
            <th scope="col">登録日時</th>
            <th scope="col">更新日時</th>
            <!-- <th scope="col"></th> -->
        </tr>
    </thead>
    <tbody>
        @foreach($serials as $serial)
        <tr>
            <th hidden scope="row">{{$serial->haifubutsu_id}}</th>
            <td class="serial">{{$serial->serial}}</td>
            <td>{{$serial->shiten_name}}</td>
            <td>{{$serial->shain_cd}}</td>
            <td>{{$serial->shain_name}}</td>
            <td>{{$serial->company_name}}</td>
            <td>{{$serial->haihu_at}}</td>
            <td class="text-center">{{$serial->haihu_num}}</td>
            @if($serial->gps_af)
            <td class="text-center"><a target="_blank" href="https://google.com/maps/place/{{$serial->gps_af}}"
                    class="fas fa-map-marker-alt fa-2x"></a></td>
            @elseif($serial->gps_bf)
            <td class="text-center"><a target="_blank" href="https://google.com/maps/place/{{$serial->gps_bf}}"
                    class="fas fa-map-marker-alt fa-2x"></a></td>
            @else
            <td></td>
            @endif
            <td>{{$serial->created_at}}</td>
            <td>{{$serial->updated_at}}</td>
            <!-- <td style="width:180px">
                <a href="serial_list/update/{{$serial->haifubutsu_id}}/{{$serial->serial}}" role="button"
                    class="btn btn-primary update">編集</a>
                @if(!$serial->deleted_at)
                <button type="button" class="btn btn-danger delete ml-4" data-toggle="modal"
                    data-target="#delConfirmModal">削除</button>
                @endif
            </td> -->
        </tr>
        @endforeach
    </tbody>
</table>

<!-- The Modal -->
<div class="modal fade" id="delConfirmModal">
    <form action="{{ route('serial_delete') }}" method="post">
        @csrf
        <input id="del_serial_id" name="serial_id" hidden value="" />
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header bg-danger">
                    <h5 class="modal-title" id="ModalCenterTitle">削除</h5>
                </div>
                <div class="modal-body">
                    <p><label id="del_serial_name"></label>を削除します。</p>
                    <p>よろしいですか？</p>
                </div>
                <div class="modal-footer">
                    <button type="submit" class="btn btn-danger mr-auto" style="width: 100px">削除</button>
                    <button type="button" class="btn btn-secondary" style="width: 100px"
                        data-dismiss="modal">閉じる</button>
                </div>
            </div>
        </div>
    </form>
</div>
@stop