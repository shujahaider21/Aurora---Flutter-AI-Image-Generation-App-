import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../controllers/image_controller.dart';
import '../controllers/theme_controller.dart';
import '../widgets/custom_loader.dart';
import 'widgets/custom_app_bar.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final TextEditingController _promptController = TextEditingController();
  final ImageController _controller = Get.put(ImageController());
  final ThemeController _themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: "Generate",
        showThemeToggle: true,
        showBackButton: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _promptController,
              textInputAction: TextInputAction.search,
              onSubmitted: (value) {
                FocusScope.of(context).unfocus();
                _controller.generate(value);
              },
              decoration: InputDecoration(
                hintText: "Enter prompt (e.g., Cyberpunk City)",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Iconsax.send_1),
                  onPressed: () {
                    FocusScope.of(context).unfocus();
                    _controller.generate(_promptController.text);
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Obx(() {
                if (_controller.isLoading.value) {
                  return const Center(child: CustomLoader(size: 80));
                }
                if (_controller.generatedImageBytes.value == null) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Iconsax.image,
                          size: 80,
                          color: Colors.grey.withOpacity(0.3),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          "Your imagination awaits",
                          style: TextStyle(color: Colors.grey),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: () => _controller.regenerateLast(),
                          icon: const Icon(Iconsax.refresh),
                          label: const Text("Regenerate last"),
                        ),
                      ],
                    ),
                  );
                }
                return GestureDetector(
                  onTap: () => _showFullScreenImage(
                    context,
                    _controller.generatedImageBytes.value!,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.memory(
                      _controller.generatedImageBytes.value!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 20),
            // Action Buttons
            Obx(
              () => _controller.generatedImageBytes.value != null
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _actionButton(
                          Iconsax.document_download,
                          "Save",
                          () => _controller.saveToGallery(),
                        ),
                        _actionButton(
                          Iconsax.share,
                          "Share",
                          () => _controller.shareImage(),
                        ),
                        _actionButton(
                          Icons.fullscreen,
                          "View",
                          () => _showFullScreenImage(
                            context,
                            _controller.generatedImageBytes.value!,
                          ),
                        ),
                      ],
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionButton(IconData icon, String label, VoidCallback onTap) {
    return Column(
      children: [
        FloatingActionButton(
          heroTag: label,
          onPressed: onTap,
          child: Icon(icon),
        ),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  void _showFullScreenImage(BuildContext context, dynamic imageData) {
    Get.to(
      () => Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: Center(child: Image.memory(imageData)),
      ),
    );
  }
}
