$(document).ready(function(){
    var isSubmit = false;
    $("form").submit(function(){
        if(!isSubmit)
            isSubmit = true;
        else
            return false;
    });
    $(".update, .registration, .restore, .back, .import, .export").click(function(){
        $(this).addClass("disabled");
        setInterval(() => {
            $(this).removeClass("disabled");
        }, 2000);
    });
  });