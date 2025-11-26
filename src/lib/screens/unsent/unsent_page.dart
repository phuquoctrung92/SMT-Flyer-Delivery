import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:src/screens/unsent/unsent_controller.dart';
import 'package:src/widgets/bottom_navbar.dart';
import 'package:intl/intl.dart';

class UnSentPage extends GetView<UnSentController> {
  const UnSentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: () async {
          return true;
        },
        child: Scaffold(
          appBar: AppBar(title: const Text("未送信データ")),
          body: SafeArea(
            child: Obx(() => ListView.separated(
                  padding: const EdgeInsets.only(bottom: 30, top: 10),
                  separatorBuilder: (context, index) => const Divider(),
                  itemCount: controller.lstHaifu.value.length,
                  itemBuilder: (BuildContext context, int index) {
                    return ListTile(
                      title: Text(
                        controller.lstHaifu.value[index].data.company_name!,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 24),
                      ),
                      subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${controller.lstHaifu.value[index].data.haifubutsu_name!} - ${controller.lstHaifu.value[index].data.serial}",
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 12),
                            ),
                            Text(
                              DateFormat('yyyy/MM/dd HH:mm:ss').format(
                                  controller
                                      .lstHaifu.value[index].data.haihu_at!),
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 12),
                            )
                          ]),
                      trailing: SizedBox(
                          width: 123,
                          child: controller.lstHaifu.value[index].isDone
                              ? const Center(
                                  child: Icon(
                                    Icons.check,
                                    size: 50,
                                    color: Colors.green,
                                  ),
                                )
                              : controller.lstHaifu.value[index].isLoading
                                  ? const Center(
                                      child: SizedBox(
                                        width: 35,
                                        child: CircularProgressIndicator(
                                            color: Colors.blue),
                                      ),
                                    )
                                  : Row(
                                      children: [
                                        Container(
                                          margin:
                                              const EdgeInsets.only(right: 5),
                                          child: ElevatedButton(
                                            style: ButtonStyle(
                                                backgroundColor:
                                                    MaterialStateProperty.all<
                                                        Color>(Colors.blue),
                                                shape: MaterialStateProperty.all<
                                                        RoundedRectangleBorder>(
                                                    RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(
                                                                    30)))),
                                            child: const Text(
                                              "再送信",
                                            ),
                                            onPressed: () =>
                                                controller.onReSend(index),
                                          ),
                                        ),
                                        ElevatedButton(
                                          style: ButtonStyle(
                                              backgroundColor:
                                                  MaterialStateProperty.all<
                                                      Color>(Colors.red),
                                              shape: MaterialStateProperty.all<
                                                      CircleBorder>(
                                                  const CircleBorder())),
                                          child: const Icon(
                                            Icons.delete_forever,
                                            color: Colors.white,
                                          ),
                                          onPressed: () =>
                                              controller.delRow(index),
                                        ),
                                      ],
                                    )),
                    );
                  },
                )),
          ),
          bottomNavigationBar: Obx(() => BottomNavBarWidget(
                currentPage: 0,
                miSoShin:
                    controller.lstHaifu.value.where((x) => !x.isDone).length,
              )),
        ));
  }
}
