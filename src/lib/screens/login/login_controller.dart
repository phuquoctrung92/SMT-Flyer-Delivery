import 'package:get/get.dart';
import 'package:src/class/responseBody.dart';
import 'package:src/class/staticVariables.dart';
import 'package:src/models/shain_model.dart';
import 'package:src/screens/main/main_page.dart';
import 'package:src/services/login_service.dart';
import 'package:src/smtLib/dialog.dart';

class LoginController extends GetxController {
  final Rx<String> txtUserName = Rx("");
  final Rx<String> errUserName = Rx("");
  final RxBool isLoading = RxBool(true);

  @override
  void onReady() {
    super.onReady();
    isLoading.value = false;
  }

  void onLogin() async {
    if (!isLoading.value) {
      try {
        isLoading.value = true;
        if (txtUserName.value.isEmpty) {
          errUserName.value = "社員コードを入力してください。";
        } else {
          errUserName.value = "";
          var result = await LoginService.login(txtUserName.value.trim());
          if (result.status == StatusCode.success && result.data!.isNotEmpty) {
            Variables.shainInfo = ShainModel.from(result.data!.first);
            Variables.getOfflineData();
            Variables.getUnsendData();
            Get.offAndToNamed('/$MainPage', arguments: "0");
          } else if (result.status == StatusCode.connection) {
            await SmtDialog.show("エラー", result.message, DialogType.ERROR);
          } else {
            errUserName.value = result.message;
          }
        }
      } on Exception catch (ex) {
        await SmtDialog.show("例外", ex.toString(), DialogType.ERROR);
      } finally {
        isLoading.value = false;
      }
    }
  }
}
