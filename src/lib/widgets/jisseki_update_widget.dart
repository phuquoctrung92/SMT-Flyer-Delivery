import 'package:flutter/material.dart';
import 'package:flutter_osm_plugin/flutter_osm_plugin.dart';
import 'package:get/get.dart';
import 'package:src/smtLib/dialog.dart';
import 'package:src/smtLib/utils.dart';

class JissekiUpdate {
  DialogResult dlgResult;
  String compName;
  String gps;

  JissekiUpdate(
      {required this.dlgResult, required this.compName, required this.gps});

  static Future<JissekiUpdate> show(
      BuildContext context, String name, String gps) async {
    var result =
        JissekiUpdate(dlgResult: DialogResult.CANCEL, compName: name, gps: gps);
    await Get.dialog(AlertDialog(
      title: Container(
        height: 42,
        color: Colors.grey.shade300,
        padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 24),
        child: const Text(
          "編集",
          style: TextStyle(fontSize: 24),
        ),
      ),
      titlePadding: const EdgeInsets.all(0),
      content: SizedBox(
        height: 150,
        child: Column(children: [
          TextField(
            decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "企業名",
                errorText: null),
            maxLines: 2,
            maxLength: 100,
            controller: TextEditingController(text: result.compName),
            onChanged: (compName) => result.compName = compName,
          ),
          const Divider(
            color: Colors.white,
            height: 30,
          ),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.only(right: 10),
                child: const Text("GPS"),
              ),
              GestureDetector(
                onTap: () async {
                  var p = await showSimplePickerLocation(
                    context: context,
                    isDismissible: true,
                    title: "場所を選択してください。",
                    textConfirmPicker: "選択",
                    textCancelPicker: "閉じる",
                    zoomOption: const ZoomOption(initZoom: 17, minZoomLevel: 3, maxZoomLevel: 19, stepZoom: 1),
                    initPosition: Utils.stringToGeoPoint(result.gps),
                    radius: 8.0,
                  );
                  if (p != null) {
                    result.gps = Utils.geoPointToString(p);
                  }
                },
                child: const Icon(
                  Icons.pin_drop_sharp,
                  size: 40,
                  color: Colors.red,
                ),
              ),
            ],
          )
        ]),
      ),
      actions: [
        TextButton(
            onPressed: () {
              result.dlgResult = DialogResult.OK;
              navigator!.pop();
            },
            child: const Text("はい")),
        TextButton(
            onPressed: () {
              navigator!.pop();
            },
            child: const Text("キャンセル")),
      ],
    ));
    return result;
  }
}
