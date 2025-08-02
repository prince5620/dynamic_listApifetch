import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_application_1/list_data/model.dart';
import 'package:get/get.dart';

class ListController extends GetxController {
  var post = <ListsModel>[].obs;
  var loading = true.obs;
  var error = "".obs;
  @override
  void onInit() {
    datafetch();
    super.onInit();
  }

  void datafetch() async {
    try {
      loading(true);
      error('');

      final response = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/posts'),
      );

      if (response.statusCode == 200) {
        final List jsondata = json.decode(response.body);
        post.value = jsondata.map((e) => ListsModel.fromJson(e)).toList();
      } else {
        error("Failed to load data:${response.statusCode}");
      }
    } catch (e) {
      error("Error occurred:$e");
    } finally {
      loading(false);
    }
  }

  //moveto top
  void movetotop(int index) {
    final item = post.removeAt(index);
    post.insert(0, item);
  }
}
