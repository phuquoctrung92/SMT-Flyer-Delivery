$(document).ready(function(){
    $(".delete").click(function(){
        $("#del_haifu_id").val($(this).parent().parent().find(".id").html());
        $("#del_haifu_name").html($(this).parent().parent().find(".name").html());
    });
  });