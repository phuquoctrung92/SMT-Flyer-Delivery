import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:src/screens/history/history_controller.dart';
import 'package:src/widgets/bottom_navbar.dart';
import 'package:intl/intl.dart';
import '../main/main_page.dart';

class HistoryPage extends GetView<HistoryController> {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return true;
      },
      child: Scaffold(
        appBar: AppBar(title: const Text("履歴一覧")),
        body: SafeArea(child: Obx(() {
          return ListView.builder(
            padding: const EdgeInsets.only(bottom: 30),
            scrollDirection: Axis.vertical,
            shrinkWrap: true,
            itemCount: controller.lstHaifu.value.length,
            itemBuilder: (BuildContext context, int index) {
              return Column(
                children: [
                  ListTile(
                    title: Text(
                      controller.lstHaifu.value[index].company_name!,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 24),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${controller.lstHaifu.value[index].haifubutsu_name!} - ${controller.lstHaifu.value[index].serial}",
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 14),
                        ),
                        Text(
                          DateFormat('yyyy/MM/dd HH:mm:ss').format(
                              controller.lstHaifu.value[index].haihu_at!),
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                    trailing: SizedBox(
                        width: 90,
                        child: Row(
                          children: [
                            Container(
                              width: 35,
                              margin: const EdgeInsets.only(right: 15),
                              child: ElevatedButton(
                                style: ButtonStyle(
                                    padding:
                                        MaterialStateProperty.all<EdgeInsets>(
                                            const EdgeInsets.only(left: 5)),
                                    alignment: Alignment.center,
                                    backgroundColor:
                                        MaterialStateProperty.all<Color>(
                                            Colors.yellow.shade700),
                                    shape: MaterialStateProperty.all<
                                            RoundedRectangleBorder>(
                                        RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(10)))),
                                child: const Icon(
                                  Icons.edit_note,
                                  color: Colors.white,
                                ),
                                onPressed: () async {
                                  await controller.updateHistory(
                                      context,
                                      controller
                                          .lstHaifu.value[index].haifubutsu_id,
                                      controller.lstHaifu.value[index].serial);
                                },
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Get.toNamed("/$MainPage",
                                    arguments:
                                        "2,${controller.lstHaifu.value[index].gps_af ?? controller.lstHaifu.value[index].gps_bf}");
                              },
                              child: const Icon(
                                Icons.pin_drop_sharp,
                                size: 40,
                                color: Colors.blue,
                              ),
                            )
                          ],
                        )),
                  ),
                  const Divider()
                ],
              );
            },
          );
        })),
        bottomNavigationBar: BottomNavBarWidget(currentPage: 2),
      ),
    );
  }
}
