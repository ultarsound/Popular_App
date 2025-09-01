import 'dart:convert';
import 'package:flutter_application_1/app/constant/app_consts.dart';
import 'package:http/http.dart' as http;

class TmdbRepository {
  Future<List<dynamic>> fetchPopularPeople() async {
    final response = await http.get(Uri.parse(AppConsts.popularPeopleAPI));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['results']; // بيرجع قائمة المشاهير
    } else {
      throw Exception("Failed to load popular people");
    }
  }
}
