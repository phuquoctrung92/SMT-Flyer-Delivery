import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:src/class/staticVariables.dart';
import 'package:src/screens/company_input/company_input_controller.dart';
import 'package:intl/intl.dart';

class CompanyInputPage extends GetView<CompanyInputController> {
  const CompanyInputPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0.0,
        toolbarHeight: 0,
      ),
      body: SafeArea(
          child: Column(
        children: [
          Expanded(
              child: Column(
            children: [
              Container(
                margin: const EdgeInsets.all(20),
                child: TextField(
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "企業名",
                  ),
                  maxLines: 2,
                  maxLength: 100,
                  controller: TextEditingController(
                      text:
                          Variables.lstHaifuJisseki.firstOrNull!.company_name),
                  onChanged: (value) {
                    controller.companyName.value = value;
                  },
                ),
              ),
              Expanded(
                child: Obx(() {
                  return ListView.builder(
                      itemCount: controller.lstHaifu.value.length,
                      itemBuilder: (BuildContext context, int index) {
                        return Column(
                          children: [
                            ListTile(
                              title: Text(
                                controller.lstHaifu.value[index].serial,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 24),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    controller
                                        .lstHaifu.value[index].haifubutsu_name!,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontSize: 20),
                                  ),
                                  Text(
                                    DateFormat('yyyy/MM/dd HH:mm:ss').format(
                                        controller
                                            .lstHaifu.value[index].haihu_at!),
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                              trailing: SizedBox(
                                  width: 160,
                                  child: Row(
                                    children: [
                                      Row(
                                          children: controller.checkHaifu(
                                              controller
                                                  .lstHaifu.value[index])),
                                      ElevatedButton(
                                        style: ButtonStyle(
                                            backgroundColor:
                                                MaterialStateProperty.all<
                                                    Color>(Colors.red),
                                            shape: MaterialStateProperty.all<
                                                    CircleBorder>(
                                                const CircleBorder())),
                                        onPressed: () =>
                                            controller.delRow(index),
                                        child: const Icon(
                                          Icons.delete_forever,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  )),
                            ),
                            const Divider(),
                          ],
                        );
                      });
                }),
              )
            ],
          )),
          SizedBox(
            height: 60,
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    margin: const EdgeInsets.only(left: 20),
                    child: ElevatedButton(
                      onPressed: () {
                        for (var element in Variables.lstHaifuJisseki) {
                          element.company_name = controller.companyName.value;
                        }
                        Get.back(result: false);
                      },
                      style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all<Color>(
                              Colors.yellow.shade700),
                          shape:
                              MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(30)))),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.arrow_back_ios,
                            color: Colors.white,
                          ),
                          Text(
                            "スキャン続く",
                            style: TextStyle(color: Colors.white, fontSize: 18),
                          )
                        ],
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(right: 20),
                    child: ElevatedButton(
                      onPressed: () {
                        controller.postScanData();
                      },
                      style: ButtonStyle(
                          backgroundColor:
                              MaterialStateProperty.all<Color>(Colors.green),
                          shape:
                              MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(30)))),
                      child: const Row(
                        children: [
                          Text(
                            "完了",
                            style: TextStyle(color: Colors.white, fontSize: 18),
                          ),
                          Icon(
                            Icons.done,
                            color: Colors.white,
                          )
                        ],
                      ),
                    ),
                  )
                ]),
          )
        ],
      )),
    );
  }
}
