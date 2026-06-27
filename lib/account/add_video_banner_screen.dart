import 'package:flutter/material.dart';
import 'package:get/get.dart';
///video
import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:video_player/video_player.dart';
import 'package:ZTSecurity/app/constants/app_colors.dart';

import 'package:url_launcher/url_launcher.dart';

class AddVideoBannerScreen extends StatelessWidget {
  const AddVideoBannerScreen({super.key});

  /// 🔗 Open YouTube Link
  Future<void> openYoutube(String url) async {
    final Uri uri = Uri.parse(url);

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      Get.snackbar("Error", "Could not open video");
    }
  }

  /// 🔥 Beautiful Card UI
  Widget buildCard({
    required String title,
    required String subtitle,
    required String url,
    required IconData icon,
    required Color color,
  }) {
    return GestureDetector(
      onTap: () => openYoutube(url),
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
            colors: [
              color.withOpacity(0.9),
              color.withOpacity(0.7),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 6),
            )
          ],
        ),
        child: Row(
          children: [
            /// Icon
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: Colors.white, size: 26),
            ),

            const SizedBox(width: 16),

            /// Text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            /// Arrow
            const Icon(Icons.arrow_forward_ios,
                color: Colors.white, size: 18),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Back
              GestureDetector(
                onTap: () => Get.back(),
                child: const Icon(Icons.arrow_back),
              ),

              const SizedBox(height: 20),

              /// Title
              const Text(
                "Video Guide",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Learn installation with step-by-step videos",
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 30),

              /// 🔥 NEW KEY VIDEO
              buildCard(
                title: "New Key Installation",
                subtitle: "Step-by-step guide for new key setup",
                url: "https://youtu.be/-0eEB3Pkcf0",
                icon: Icons.vpn_key,
                color: Colors.blue,
              ),

              /// 🔥 RUNNING KEY VIDEO
              buildCard(
                title: "Running Key Installation",
                subtitle: "Guide for already running key",
                url: "https://youtu.be/KQryAyr7rkw",
                icon: Icons.settings,
                color: Colors.deepPurple,
              ),
            ],
          ),
        ),
      ),
    );
  }
}