$(document).ready(function(){
    $("#btn_clear").click(function(){
        if(!$("#chkUnRegistered").prop('checked')){
            $("#chkUnRegistered").prop('checked', true);
        }
        if(!$("#chkRegistered").prop('checked')){
            $("#chkRegistered").prop('checked', true);
        }
        $("#serial_search_from").val("");
        $("#serial_search_to").val("");
        $("#name_search").val("");
        $("#company_search").val("");
    });

    $("#btn_search").click(function(){
        var url = getBaseUrl("serial_list") + "/1";
        url += getSearchParams();
        window.location.href = url;
    });

    $("#btn_search").click(function(){
        var url = getBaseUrl("serial_list") + "/1";
        url += getSearchParams();
        window.location.href = url;
    });
});

function page_directional(page = 0){
    var subUrl = getSubUrl("serial_list");
    if(subUrl == ""){
        window.location.href = getBaseUrl("serial_list")  + "/" + page;
    }
    else{
        var temp = subUrl.split("/");
        temp[1] = page;
        window.location.href = getBaseUrl("serial_list") + temp.join("/");
    }
}

function getBaseUrl(path = "") {
    var pathArray = window.location.pathname.split(path);
    var url = "";
    if(pathArray.length > 1){
        url = pathArray[0] + path;
    }
    return url;
}

function getSubUrl(path = "") {
    var pathArray = window.location.pathname.split(path);
    var url = "";
    if(pathArray.length > 1){
        url = pathArray[1];
    }
    return url;
}

function getSearchParams(){
    var param = "/" + $("#haifu_select").val();
        param += "/" + $("#shiten_select").val();
        if($("#chkUnRegistered").prop('checked')){
            param += "/1";
        }else{
            param += "/0";
        }
        if($("#chkRegistered").prop('checked')){
            param += "/1";
        }else{
            param += "/0";
        }
        var data = $("#serial_from").val().trim();
        if(data == "" || data < 0){
            data = " ";
        }
        param += "/" + data;

        data = $("#serial_to").val().trim();
        if(data == "" || data < 0){
            data = " ";
        }
        param += "/" + data;

        data = $("#name_search").val().trim();
        if(data == ""){
            data = " ";
        }
        param += "/" + data;

        data = $("#company_search").val().trim();
        if(data == ""){
            data = " ";
        }
        param += "/" + data;
        return param;
}