import 'package:flutter/material.dart';
import 'package:pas_mobile_11pplg1_04/models/store_model.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_04/controllers/store_controller.dart';

class StoreDetailPage extends StatelessWidget {
  final StoreModel store;
  final controller = Get.find<StoreController>();

  StoreDetailPage({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Product Detail",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: false,
        actions: [
          Obx(() {
            final index = controller.stores.indexWhere((s) => s.id == store.id);

            if (index == -1) {
              return const SizedBox.shrink();
            }

            final isFav = controller.stores[index].isBookmarked;

            return IconButton(
              icon: Icon(
                isFav ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                color: isFav ? Colors.blueAccent : Colors.grey.shade400,
                size: 26,
              ),
              onPressed: () => controller.toggleBookmark(index),
            );
          }),
          const SizedBox(width: 8),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                height: 300,
                width: MediaQuery.of(context).size.width * 0.9,
                margin: const EdgeInsets.only(top: 10, bottom: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.blueGrey[100],
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(1),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Image.network(store.image, fit: BoxFit.contain),
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    store.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 20),

                  Text(
                    "\$${store.price}",
                    style: const TextStyle(
                      fontSize: 28,
                      color: Color.fromRGBO(68, 94, 145, 1),
                      fontWeight: FontWeight.w900,
                    ),
                  ),

                  const SizedBox(height: 18),

                  Row(
                    children: [
                      Chip(
                        backgroundColor: const Color.fromRGBO(
                          68,
                          94,
                          145,
                          1,
                        ).withAlpha(1),
                        label: Text(
                          (categoryValues.reverse[store.category] ??
                                  "Unknown category")
                              .capitalizeFirst!,
                          style: const TextStyle(
                            color: Color.fromRGBO(68, 94, 145, 1),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),

                      Chip(
                        backgroundColor: Colors.amber.withAlpha(15),
                        label: Row(
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              color: Colors.amber,
                              size: 18,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              "${store.rating.rate} (${store.rating.count})",
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  Text(
                    store.description,
                    textAlign: TextAlign.justify,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
