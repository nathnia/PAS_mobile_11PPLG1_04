import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pas_mobile_11pplg1_04/helper/db_helper.dart';
import 'package:pas_mobile_11pplg1_04/models/store_model.dart';

class StoreController extends GetxController {
  var isLoading = false.obs;
  var stores = <StoreModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchStore().then((_) {
      loadBookmarks();
    });
  }

  Future<void> fetchStore() async {
    const url = "https://fakestoreapi.com/products";
    try {
      isLoading.value = true;
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List standingData = data;
        stores.assignAll(
          standingData.map((e) => StoreModel.fromJson(e)).toList(),
        );
      } else {
        Get.snackbar("failed", "failed loading data");
      }
    } catch (e) {
      Get.snackbar("error", e.toString());
    }
    isLoading.value = false;
  }

  void toggleBookmark(int index) async {
    final store = stores[index];
    store.isBookmarked = !store.isBookmarked;

    if (store.isBookmarked) {
      await BookmarkDb.instance.addBookmark({
        'title': store.title,
      });
    } else {
      await BookmarkDb.instance.removeBookmark(store.title);
    }

    stores.refresh();
  }

  Future<void> loadBookmarks() async {
    final data = await BookmarkDb.instance.getBookmarks();
    for (var fav in data) {
      final idx = stores.indexWhere((b) => b.title == fav['title']);
      if (idx != -1) {
        stores[idx].isBookmarked = true;
      }
    }
    stores.refresh();
  }
}
