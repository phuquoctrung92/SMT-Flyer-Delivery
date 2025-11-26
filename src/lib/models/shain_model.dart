// ignore_for_file: non_constant_identifier_names

class ShainModel{
  String cd;
  String name;
  String shiten_cd;

  ShainModel({
    required this.cd,
    required this.name,
    required this.shiten_cd,
  });

  factory ShainModel.from(dynamic data){
    return ShainModel(cd: data['cd'].toString(), name: data['name'].toString(), shiten_cd: data['shiten_cd'].toString());
  }
}