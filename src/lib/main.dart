import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:src/screens/company_input/company_input_controller.dart';
import 'package:src/screens/company_input/company_input_page.dart';
import 'package:src/screens/history/history_controller.dart';
import 'package:src/screens/history/history_page.dart';
import 'package:src/screens/login/login_controller.dart';
import 'package:src/screens/login/login_page.dart';
import 'package:src/screens/main/main_page.dart';
import 'package:src/screens/qrScanner/qr_scanner_controller.dart';
import 'package:src/screens/qrScanner/qr_scanner_page.dart';
import 'package:src/screens/unsent/unsent_controller.dart';
import 'package:src/screens/unsent/unsent_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp])
      .then((_) {
    runApp(
      GetMaterialApp(
        debugShowCheckedModeBanner: true,
        theme: ThemeData.light(),
        // theme: ThemeData(
        //   primaryColor: Color(0xff3D62AD),
        // ),
        getPages: [
          GetPage(
            name: '/',
            page: () => const LoginPage(),
            binding: BindingsBuilder(
                () => Get.lazyPut(() => LoginController(), fenix: true)),
          ),
          GetPage(
              name: '/$MainPage',
              page: () => MainPage(),
              transitionDuration: const Duration(milliseconds: 200),
              transition: Transition.rightToLeft),
          GetPage(
              name: '/$UnSentPage',
              page: () => const UnSentPage(),
              binding: BindingsBuilder(
                  () => Get.lazyPut(() => UnSentController(), fenix: true)),
              transitionDuration: const Duration(
                  milliseconds: 200), //duration of transitions, default 1 sec
              transition: Transition.leftToRight),
          GetPage(
              name: '/$HistoryPage',
              page: () => const HistoryPage(),
              binding: BindingsBuilder(
                  () => Get.lazyPut(() => HistoryController(), fenix: true)),
              transitionDuration: const Duration(
                  milliseconds: 200), //duration of transitions, default 1 sec
              transition: Transition.rightToLeft),
          GetPage(
              name: '/$QRScannerPage',
              page: () => const QRScannerPage(),
              binding: BindingsBuilder(
                  () => Get.lazyPut(() => QRScannerController(), fenix: true)),
              transitionDuration: const Duration(
                  milliseconds: 200), //duration of transitions, default 1 sec
              transition: Transition.downToUp),
          GetPage(
              name: '/$CompanyInputPage',
              page: () => const CompanyInputPage(),
              binding: BindingsBuilder(
                  () => Get.lazyPut(() => CompanyInputController(), fenix: true)),
              transition: Transition.noTransition),
        ],
      ),
    );
  });
}
