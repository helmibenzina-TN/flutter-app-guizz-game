import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:quiz_app/models/category_model.dart';

class CategoryController extends GetxController {
  var isLoading = false.obs;
  var categories = <TriviaCategory>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  Future<void> fetchCategories() async {
    try {
      isLoading(true);
      final response =
          await http.get(Uri.parse("https://opentdb.com/api_category.php"));

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        categories.value = Category.fromJson(jsonData).triviaCategories;
      } else {
        Get.snackbar("Error", "Failed to load categories");
      }
    } catch (e) {
      Get.snackbar("Error", "Something went wrong: $e");
    } finally {
      isLoading(false);
    }
  }
}
