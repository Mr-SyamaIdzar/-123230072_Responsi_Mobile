import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_html/flutter_html.dart';
import '../../controllers/detail_controller.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late DetailController _controller;

  @override
  void initState() {
    super.initState();
    _controller = Get.put(DetailController(), tag: 'detail');
    final int showId = Get.arguments as int;
    _controller.loadShow(showId);
  }

  @override
  void dispose() {
    Get.delete<DetailController>(tag: 'detail');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: Obx(() {
        if (_controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFFE50914)),
          );
        }

        if (_controller.errorMessage.value.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  color: Color(0xFF666666),
                  size: 60,
                ),
                const SizedBox(height: 16),
                Text(
                  _controller.errorMessage.value,
                  style: const TextStyle(color: Color(0xFFAAAAAA)),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: Get.back,
                  child: const Text('Kembali'),
                ),
              ],
            ),
          );
        }

        final show = _controller.show.value;
        if (show == null) return const SizedBox.shrink();

        return CustomScrollView(
          slivers: [
            // AppBar dengan gambar
            SliverAppBar(
              expandedHeight: 320,
              pinned: true,
              backgroundColor: const Color(0xFF121212),
              leading: IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                onPressed: Get.back,
              ),
              title: const Text(
                'Detail',
                style: TextStyle(color: Colors.white),
              ),
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    show.image != null
                        ? CachedNetworkImage(
                            imageUrl: show.image ?? '',
                            fit: BoxFit.cover,
                            placeholder: (context, url) =>
                                Container(color: const Color(0xFF1E1E1E)),
                            errorWidget: (context, url, err) => Container(
                              color: const Color(0xFF1E1E1E),
                              child: const Icon(
                                Icons.image_not_supported,
                                color: Color(0xFF666666),
                                size: 60,
                              ),
                            ),
                          )
                        : Container(color: const Color(0xFF1E1E1E)),

                    // Gradient overlay
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.transparent,
                            Color(0xFF121212),
                          ],
                          stops: [0.0, 0.5, 1.0],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Konten detail
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Judul
                    Text(
                      show.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),

                    Row(
                      children: [
                        const Icon(
                          Icons.attach_money_outlined,
                          color: Colors.white,
                          size: 26,
                          fontWeight: FontWeight.bold,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          show.price != null
                              ? show.price!.toStringAsFixed(1)
                              : 'N/A',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    // Rating & status
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          color: Color(0xFFFFD700),
                          size: 18,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          show.rating != null
                              ? show.rating!.toStringAsFixed(1)
                              : 'N/A',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          show.count!.toStringAsFixed(1),
                          style: TextStyle(
                            color: const Color(0xFFAAAAAA),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Overview / description
                    if (show.description != null) ...[
                      const Text(
                        'Deskripsi Produk',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Html(
                        data: show.description!,
                        style: {
                          'body': Style(
                            color: const Color(0xFFAAAAAA),
                            fontSize: FontSize(14),
                            margin: Margins.zero,
                            padding: HtmlPaddings.zero,
                          ),
                          'p': Style(color: const Color(0xFFAAAAAA)),
                        },
                      ),
                    ],
                    const SizedBox(height: 20),

                    // Tombol aksi
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {},
                            icon: const Icon(
                              Icons.arrow_right_alt_rounded,
                              size: 22,
                            ),
                            label: const Text('Tambahkan'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Obx(
                          () => Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: const Color(0xFF1E1E1E),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: _controller.isFavorite.value
                                    ? const Color(0xFFE50914)
                                    : const Color(0xFF2C2C2C),
                              ),
                            ),
                            child: IconButton(
                              onPressed: _controller.toggleFavorite,
                              icon: Icon(
                                _controller.isFavorite.value
                                    ? Icons.shopping_cart_outlined
                                    : Icons.shopping_cart_rounded,
                                color: _controller.isFavorite.value
                                    ? const Color(0xFFE50914)
                                    : const Color(0xFF666666),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: const TextStyle(color: Color(0xFF666666), fontSize: 13),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: Color(0xFFAAAAAA), fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}
