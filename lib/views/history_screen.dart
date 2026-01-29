import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import '../controllers/history_controller.dart';
import '../controllers/theme_controller.dart';
import 'widgets/custom_app_bar.dart';

class HistoryScreen extends StatelessWidget {
  HistoryScreen({super.key});
  final HistoryController _controller = Get.find();
  final ThemeController _themeController = Get.find();

  Future<void> _shareFile(String filePath) async {
    try {
      final file = File(filePath);
      if (!file.existsSync()) {
        Get.snackbar("Not found", "Image file not found on disk.");
        return;
      }
      await Share.shareXFiles([XFile(filePath)]);
    } catch (e) {
      Get.snackbar("Share failed", e.toString());
    }
  }

  Future<void> _confirmDelete(BuildContext context, String id) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Delete"),
        content: const Text("Are you sure you want to delete this item?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text("Delete"),
          ),
        ],
      ),
    );

    if (confirm == true) {
      _controller.deleteFromHistory(id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: "History",
        showThemeToggle: true,
        showBackButton: true,
      ),
      body: Obx(() {
        if (_controller.history.isEmpty) {
          return RefreshIndicator(
            onRefresh: () async => _controller.loadHistory(),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: const [
                SizedBox(height: 200),
                Center(child: Text("No history yet.")),
              ],
            ),
          );
        }
        return RefreshIndicator(
          onRefresh: () async => _controller.loadHistory(),
          child: ListView.builder(
            itemCount: _controller.history.length,
            itemBuilder: (context, index) {
              final item = _controller.history[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.file(
                      File(item.filePath),
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                      errorBuilder: (c, o, s) => const Icon(Icons.error),
                    ),
                  ),
                  title: Text(
                    item.prompt,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(item.date.toString().substring(0, 16)),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.share, color: Colors.blue),
                        onPressed: () => _shareFile(item.filePath),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _confirmDelete(context, item.id),
                      ),
                    ],
                  ),
                  onTap: () {
                    Get.to(
                      () => Scaffold(
                        backgroundColor: Colors.black,
                        appBar: AppBar(title: Text(item.prompt)),
                        body: Center(child: Image.file(File(item.filePath))),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
