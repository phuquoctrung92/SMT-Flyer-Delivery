import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:src/screens/login/login_controller.dart';

class LoginPage extends GetView<LoginController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          elevation: 0.0,
          toolbarHeight: 0,
        ),
        body: Center(
            child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Image(
              image: AssetImage("assets/logo.png"),
              width: 300,
            ),
            Container(
              margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              padding: const EdgeInsets.all(10),
              height: 200,
              // decoration: BoxDecoration(
              //     border: Border.all(color: Colors.black),
              //     borderRadius: BorderRadius.circular(15)),
              child: Obx(
                () => Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 300,
                      margin: const EdgeInsets.only(bottom: 30),
                      child: TextField(
                        decoration: InputDecoration(
                            border: const OutlineInputBorder(),
                            labelText: "社員コード",
                            enabled: !controller.isLoading.value,
                            errorText: controller.errUserName.value != ""
                                ? controller.errUserName.value
                                : null),
                        onChanged: (username) =>
                            controller.txtUserName.value = username,
                      ),
                    ),
                    SizedBox(
                      width: 200,
                      height: 50,
                      child: ElevatedButton(
                        style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all<Color>(
                                controller.isLoading.value
                                    ? Colors.white
                                    : Colors.blue),
                            shape: MaterialStateProperty.all<
                                    RoundedRectangleBorder>(
                                RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30)))),
                        child: controller.isLoading.value
                            ? const CircularProgressIndicator()
                            : const Text(
                                "ログイン",
                                style: TextStyle(fontSize: 20),
                              ),
                        onPressed: () => controller.onLogin(),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        )),
        bottomNavigationBar: const Padding(
            padding: EdgeInsets.only(right: 20),
            child: Text("Version: 1.1.0", textAlign: TextAlign.right)),
      ),
    );
  }
}
