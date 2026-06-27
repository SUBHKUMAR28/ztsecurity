import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';


import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactSupportController extends GetxController {
  final supportEmail = "Ceo@lockontechventure.com";
  final supportPhone = "+918810422690";
  final supportPhone2 = "+918810422689";

  final List<String> supportPhones = [
    "+918810422646",
  
  ].toSet().toList(); // ✅ removes duplicates automatically

  /// ---------------- EMAIL ----------------
  void openEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: supportEmail,
      query: Uri.encodeFull(
        'subject=Support Request&body=Hello Team,',
      ),
    );

    try {
      if (await canLaunchUrl(emailUri)) {
        await launchUrl(
          emailUri,
          mode: LaunchMode.externalApplication,
        );
      } else {
        // 👉 Gmail Web fallback
        final Uri gmailWeb = Uri.parse(
          "https://mail.google.com/mail/?view=cm&to=$supportEmail&su=Support%20Request&body=Hello%20Team",
        );

        await launchUrl(
          gmailWeb,
          mode: LaunchMode.externalApplication,
        );
      }
    } catch (e) {
      Get.snackbar("Error", "Unable to open email");
    }
  }

    void openPhone(String phoneNumber) async {
    String formattedNumber = phoneNumber.startsWith("+91")
        ? phoneNumber
        : "+91$phoneNumber";

    final Uri phoneUri = Uri.parse("tel:$formattedNumber");

    try {
      await launchUrl(
        phoneUri,
        mode: LaunchMode.externalApplication,
      );
    } catch (e) {
      Get.snackbar("Error", "Could not start call");
    }
  }
  void openWhatsApp(String phoneNumber) async {
    String phone = phoneNumber.replaceAll("+", "");

    String message = "Hello Support Team,\nI need help regarding my account.";

    final Uri whatsappUri = Uri.parse(
      "https://wa.me/$phone?text=${Uri.encodeComponent(message)}",
    );

    try {
      await launchUrl(
        whatsappUri,
        mode: LaunchMode.externalApplication,
      );
    } catch (e) {
      Clipboard.setData(ClipboardData(text: phoneNumber));
      Get.snackbar(
        "WhatsApp not available",
        "Number copied: $phoneNumber",
      );
    }
  }
  
}