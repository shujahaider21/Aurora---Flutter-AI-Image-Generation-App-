import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../controllers/theme_controller.dart';
import '../controllers/history_controller.dart';
import 'widgets/neon_card.dart';
import 'home_screen.dart';
import 'history_screen.dart';
import 'widgets/custom_app_bar.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();

    Get.put(HistoryController());

    return Scaffold(
      appBar: const CustomAppBar(title: "Dashboard", showThemeToggle: true),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              "Welcome to Aurora",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text("What would you like to create today?"),
            const SizedBox(height: 40),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                children: [
                  NeonCard(
                    title: "Generate",
                    icon: Iconsax.magicpen,
                    color: Theme.of(context).primaryColor,
                    onTap: () => Get.to(() => HomeScreen()),
                  ),
                  NeonCard(
                    title: "History",
                    icon: Iconsax.clock,
                    color: Theme.of(context).colorScheme.secondary,
                    onTap: () => Get.to(() => HistoryScreen()),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  side: BorderSide(color: Colors.red.withOpacity(0.5)),
                ),
                onPressed: () => SystemNavigator.pop(),
                icon: const Icon(Icons.exit_to_app, color: Colors.red),
                label: const Text(
                  "Exit Aurora",
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
