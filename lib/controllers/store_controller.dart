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
        final List data = jsonDecode(response.body);

        stores.assignAll(
          data.map((e) => StoreModel.fromJson(e)).toList(),
        );

        await loadBookmarks();
      } else {
        Get.snackbar("Failed", "Failed loading data");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void toggleBookmark(int index) async {
    final store = stores[index];
    store.isBookmarked = !store.isBookmarked;

    if (store.isBookmarked) {
      await BookmarkDb.instance.addBookmark({'id': store.id});
    } else {
      await BookmarkDb.instance.removeBookmark(store.id);
    }

    stores.refresh();
  }

  Future<void> loadBookmarks() async {
    final data = await BookmarkDb.instance.getBookmarks();

    for (var item in stores) {
      item.isBookmarked = false;
    }

    for (var fav in data) {
      final idx = stores.indexWhere((b) => b.id == fav['id']);
      if (idx != -1) {
        stores[idx].isBookmarked = true;
      }
    }

    stores.refresh();
  }
}
