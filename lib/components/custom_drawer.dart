import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quiz_app/pages/about_us_page.dart';
import 'package:quiz_app/pages/start_quiz_page.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
            ),
            child: Center(
              child: Text(
                "Quiz App",
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.play_arrow),
            title: const Text("Start the Quiz"),
            onTap: () {
              Get.to(() => StartQuizPage());
            },
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text("About the App"),
            onTap: () {
              Get.to(() => AboutUsPage());
            },
          ),
        ],
      ),
    );
  }
}
