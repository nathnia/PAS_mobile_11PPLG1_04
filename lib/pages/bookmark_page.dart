import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_04/controllers/store_controller.dart';

class BookmarkPage extends StatelessWidget {
  final StoreController controller = Get.find<StoreController>();

  BookmarkPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Bookmarks",
          style: TextStyle(fontWeight: FontWeight.w500),
        ),
      ),

      body: Obx(() {
        final favorites = controller.stores
            .where((b) => b.isBookmarked)
            .toList();

        if (favorites.isEmpty) {
          return const Center(
            child: Text(
              "No bookmark.",
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controller.stores.length,
          itemBuilder: (context, index) {
            final store = controller.stores[index];
            final coverUrl = store.image;

            return Card(
              elevation: 0,
              margin: const EdgeInsets.symmetric(vertical: 6),
              color: const Color.fromARGB(135, 216, 226, 255),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: SizedBox(
                            width: 70,
                            height: 100,
                            child: Image.network(coverUrl, fit: BoxFit.cover),
                          ),
                        ),
                        const SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                store.title,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),

                              Padding(
                                padding: const EdgeInsets.only(top: 2),
                                child: Text(
                                  "${store.price}",
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Colors.black54,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),

                              Padding(
                                padding: const EdgeInsets.only(top: 2),
                                child: Text(
                                  "${store.rating.rate}",
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Colors.black54,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: 4,
                    right: 4,
                    child: IconButton(
                      icon: const Icon(
                        Icons.bookmark,
                        color: Colors.pinkAccent,
                      ),
                      onPressed: () {
                        controller.toggleBookmark(
                          controller.stores.indexWhere(
                            (b) => b.title == store.title,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}
