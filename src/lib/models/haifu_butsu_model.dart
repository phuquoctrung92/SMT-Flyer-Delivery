// ignore_for_file: non_constant_identifier_names
class HaifuButsuModel {
  int id;
  String name;
  int pattern;

  HaifuButsuModel({
    required this.id,
    this.name = "",
    this.pattern = 1,
  });

  factory HaifuButsuModel.from(dynamic data) {
    return HaifuButsuModel(
        id: int.parse(data['id'].toString()),
        name: data['name'],
        pattern: data['pattern']);
  }

  static List<HaifuButsuModel> jsonToList(List<dynamic>? lstData) {
    List<HaifuButsuModel> result = [];
    for (var element in lstData!) {
      result.add(HaifuButsuModel.from(element));
    }
    return result;
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'pattern': pattern,
      };
}
