// ignore_for_file: non_constant_identifier_names
class HaifuJissekiModel {
  int haifubutsu_id;
  String serial;
  String? shiten_cd;
  String? shain_cd;
  String? company_name;
  DateTime? haihu_at;
  int? haihu_num;
  String? gps_bf;
  String? gps_af;
  String? haifubutsu_name;
  int? haifubutsu_pattern;

  HaifuJissekiModel({
    required this.haifubutsu_id,
    required this.serial,
    this.shiten_cd,
    this.shain_cd,
    this.company_name,
    this.haihu_at,
    this.haihu_num,
    this.gps_bf,
    this.gps_af,
    this.haifubutsu_name,
    this.haifubutsu_pattern,
  });

  factory HaifuJissekiModel.from(dynamic data) {
    return HaifuJissekiModel(
        haifubutsu_id: int.parse(data['haifubutsu_id'].toString()),
        serial: data['serial'],
        shiten_cd: data['shiten_cd'],
        shain_cd: data['shain_cd'],
        company_name: data['company_name'],
        haihu_at: data['haihu_at'] != null
            ? DateTime.tryParse(data['haihu_at'])
            : data['haihu_at'],
        haihu_num: data['haihu_num'],
        gps_bf: data['gps_bf'],
        gps_af: data['gps_af'],
        haifubutsu_name: data['haifubutsu_name'],
        haifubutsu_pattern: data['haifubutsu_pattern']);
  }

  factory HaifuJissekiModel.clone(HaifuJissekiModel data) {
    return HaifuJissekiModel(
        haifubutsu_id: data.haifubutsu_id,
        serial: data.serial,
        shiten_cd: data.shiten_cd,
        shain_cd: data.shain_cd,
        company_name: data.company_name,
        haihu_at: data.haihu_at,
        haihu_num: data.haihu_num,
        gps_bf: data.gps_bf,
        gps_af: data.gps_af,
        haifubutsu_name: data.haifubutsu_name,
        haifubutsu_pattern: data.haifubutsu_pattern);
  }

  static List<HaifuJissekiModel> jsonToList(List<dynamic>? lstData) {
    List<HaifuJissekiModel> result = [];
    for (var element in lstData!) {
      result.add(HaifuJissekiModel.from(element));
    }
    return result;
  }

  Map<String, dynamic> toJson() => {
        'haifubutsu_id': haifubutsu_id,
        'serial': serial,
        'shain_cd': shain_cd,
        'shiten_cd': shiten_cd,
        'company_name': company_name,
        'haihu_at': haihu_at.toString(),
        'haihu_num': haihu_num,
        'gps_bf': gps_bf,
        'gps_af': gps_af,
        'haifubutsu_name': haifubutsu_name,
        'haifubutsu_pattern': haifubutsu_pattern,
      };
}
