import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg1_04/controllers/store_controller.dart';
import 'package:pas_mobile_11pplg1_04/pages/detail_page.dart';

class StorePage extends StatelessWidget {
  final StoreController controller = Get.find<StoreController>();
  StorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Store",
          style: TextStyle(fontWeight: FontWeight.w600), 
        ),
        centerTitle: true,
      ),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator()); 
        }

        if (controller.stores.isEmpty) {
          return const Center(
            child: Text(
              "There are no items yet.",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () => controller.fetchStore(),
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16, 
              mainAxisSpacing: 16, 
              childAspectRatio: 0.70, 
            ),
            itemCount: controller.stores.length,
            itemBuilder: (context, index) {
              final store = controller.stores[index];

              return Card(
                color: Colors.blueGrey[50],
                elevation: 0, 
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16), 
                ),
                clipBehavior: Clip.antiAlias, 
                child: InkWell( 
                  onTap: () {
                      Get.to(() => StoreDetailPage(store: store));

                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          Container(
                            height: 160, 
                            width: double.infinity,
                            color: Colors.grey.shade500, 
                            child: Image.network(
                              store.image,
                              fit: BoxFit.cover,
                              loadingBuilder: (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return Center(
                                  child: CircularProgressIndicator(
                                    value: loadingProgress.expectedTotalBytes != null
                                        ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                                        : null,
                                    color: Color.fromRGBO(68, 94, 145, 1),
                                    strokeWidth: 4,
                                  ),
                                );
                              },
                              errorBuilder: (context, error, stackTrace) {
                                return const Center(child: Icon(Icons.broken_image, color: Colors.grey, size: 40));
                              },
                            ),
                          ),

                          Positioned(
                            right: 8,
                            top: 8,
                            child: Obx(() {
                              final isFav = controller.stores[index].isBookmarked;
                              return GestureDetector(
                                onTap: () => controller.toggleBookmark(index),
                                child: Container(
                                  padding: const EdgeInsets.all(4), 
                                  decoration: BoxDecoration(
                                    color: Colors.black.withAlpha(4), 
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    isFav
                                        ? Icons.bookmark_rounded 
                                        : Icons.bookmark_border_rounded, 
                                    color: isFav
                                        ? Colors.blueAccent
                                        : Colors.white,
                                    size: 20, 
                                  ),
                                ),
                              );
                            }),
                          ),
                        ],
                      ),

                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 10, 10, 6), 
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              store.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 15, 
                                fontWeight: FontWeight.w700, 
                                color: Colors.black87,
                              ),
                            ),

                            const SizedBox(height: 8), 

                            Text(
                              "\$${store.price}",
                              style: const TextStyle(
                                fontSize: 16, 
                                fontWeight: FontWeight.w800, 
                                color: Color.fromRGBO(68, 94, 145, 1),
                              ),
                            ),

                            const SizedBox(height: 6), 

                            Row(
                              children: [
                                const Icon(
                                  Icons.star_rounded, 
                                  size: 18, 
                                  color: Colors.amber,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  store.rating.rate.toString(),
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black54,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '(${store.rating.count})', 
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}