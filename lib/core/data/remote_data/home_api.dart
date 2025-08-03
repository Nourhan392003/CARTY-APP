import 'dart:convert';

import 'package:cartzy_app/core/model/response/category_response.dart';
import 'package:http/http.dart' as http;

abstract class HomeApi {
  // fun getCategories
  static Future<List<CategoryResponse>> getCategories() async {
    //  https:// api.escuelajs.co /api/v1/categories/
    Uri url = Uri.https('api.escuelajs.co', '/api/v1/categories/');
    var response = await http.get(url);
    var responseBody = response.body;
    // json
    var json = jsonDecode(responseBody) as List;
    return json.map((category) => CategoryResponse.fromJson(category)).toList();
  }
}
