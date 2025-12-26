import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:my_flutter_app/domain/models/post_model.dart';

class EmailService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  
  // EmailJS Configuration
  // Remplacez ces valeurs par vos propres credentials EmailJS
  // Obtenez-les sur https://www.emailjs.com/
  static const String emailjsServiceId = 'service_x8kwsr2'; // À remplacer
  static const String emailjsTemplateId = 'template_le29v8p'; // À remplacer
  static const String emailjsPublicKey = 'QbSvwvz78noo-js42'; // À remplacer
  static const String emailjsApiUrl = 'https://api.emailjs.com/api/v1.0/email/send';

  /// Schedule an email notification for a post
  /// Sends email immediately when a post is created/updated
  /// Note: With EmailJS free tier, emails are sent immediately
  Future<void> scheduleEmailNotification({
    required PostModel post,
    required String userEmail,
    String? userDisplayName,
  }) async {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        debugPrint('❌ Cannot schedule email: user not authenticated');
        return;
      }

      debugPrint('📧 Sending email notification for post: ${post.name}');
      debugPrint('   User email: $userEmail');
      debugPrint('   Post ID: ${post.id}');
      debugPrint('   When Pay: ${post.whenPay}');
      debugPrint('   When Notify: ${post.whenNotify}');

      // Always send email immediately when post is created/updated
      // This serves as a confirmation email
      await sendImmediateEmail(
        post: post,
        userEmail: userEmail,
        userDisplayName: userDisplayName,
      );
    } catch (e) {
      debugPrint('❌ Error scheduling email notification: $e');
      // Don't throw - email scheduling failure shouldn't block the app
    }
  }

  /// Cancel a scheduled email notification
  /// Note: Avec EmailJS gratuit, on ne peut pas vraiment annuler
  /// car il n'y a pas de système de programmation
  Future<void> cancelEmailNotification({
    required String postId,
  }) async {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        debugPrint('Cannot cancel email: user not authenticated');
        return;
      }

      // Avec EmailJS gratuit, on ne peut pas vraiment annuler
      // car les emails sont envoyés immédiatement
      debugPrint('Email notification cancelled for post: $postId');
      debugPrint(
        'Note: EmailJS gratuit envoie immédiatement, '
        'pas de système de programmation',
      );
    } catch (e) {
      debugPrint('Error cancelling email notification: $e');
      // Don't throw - email cancellation failure shouldn't block the app
    }
  }

  /// Send an immediate email notification using EmailJS
  Future<void> sendImmediateEmail({
    required PostModel post,
    required String userEmail,
    String? userDisplayName,
  }) async {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        debugPrint('Cannot send email: user not authenticated');
        return;
      }

      // Vérifier que les credentials EmailJS sont configurés
      // On vérifie si les valeurs sont encore les valeurs par défaut
      if (emailjsServiceId == 'YOUR_SERVICE_ID' ||
          emailjsTemplateId == 'YOUR_TEMPLATE_ID' ||
          emailjsPublicKey == 'YOUR_PUBLIC_KEY') {
        debugPrint(
          '❌ EmailJS not configured. Please set up EmailJS credentials. '
          'See EMAILJS_SETUP.md for instructions.',
        );
        debugPrint('   Current Service ID: $emailjsServiceId');
        debugPrint('   Current Template ID: $emailjsTemplateId');
        debugPrint('   Current Public Key: ${emailjsPublicKey.length > 5 ? "${emailjsPublicKey.substring(0, 5)}..." : emailjsPublicKey}');
        return;
      }

      // Formater les dates
      final dateFormat = DateFormat('dd MMMM yyyy', 'fr_FR');
      final whenPayStr = dateFormat.format(post.whenPay);
      final whenNotifyStr = dateFormat.format(post.whenNotify);

      // Préparer les données pour EmailJS
      // Format de l'API EmailJS v3
      final emailData = {
        'service_id': emailjsServiceId,
        'template_id': emailjsTemplateId,
        'user_id': emailjsPublicKey,
        'template_params': {
          'to_email': userEmail,
          'to_name': userDisplayName ?? userEmail,
          'from_name': 'My Flutter App',
          'post_name': post.name,
          'when_pay': whenPayStr,
          'when_notify': whenNotifyStr,
          'notes': post.notes ?? '',
        },
      };

      debugPrint('📤 Sending email via EmailJS API...');
      debugPrint('   Service ID: $emailjsServiceId');
      debugPrint('   Template ID: $emailjsTemplateId');
      debugPrint('   API URL: $emailjsApiUrl');
      debugPrint('   📧 TO EMAIL: $userEmail (should receive the email)');
      debugPrint('   📧 TO NAME: ${userDisplayName ?? userEmail}');
      
      // Envoyer l'email via EmailJS API
      // Note: EmailJS nécessite d'activer "Allow EmailJS API for non-browser applications"
      // dans les paramètres de sécurité du compte EmailJS
      final response = await http.post(
        Uri.parse(emailjsApiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: json.encode(emailData),
      ).timeout(const Duration(seconds: 15));

      debugPrint('📬 EmailJS Response Status: ${response.statusCode}');
      debugPrint('   Response Body: ${response.body}');

      if (response.statusCode == 200) {
        debugPrint('✅ Email sent successfully to: $userEmail');
      } else if (response.statusCode == 400) {
        debugPrint('❌ Bad Request - Check your EmailJS template parameters');
        debugPrint('   Error details: ${response.body}');
      } else if (response.statusCode == 401) {
        debugPrint('❌ Unauthorized - Check your EmailJS Public Key');
        debugPrint('   Make sure "Allow EmailJS API for non-browser applications" is enabled');
      } else if (response.statusCode == 403) {
        debugPrint('❌ Forbidden - Enable "Allow EmailJS API for non-browser applications"');
        debugPrint('   Go to EmailJS Dashboard > Account > Security');
        debugPrint('   Enable: "Allow EmailJS API for non-browser applications"');
      } else {
        debugPrint(
          '❌ Failed to send email. Status: ${response.statusCode}',
        );
        debugPrint('   Response body: ${response.body}');
      }
    } catch (e) {
      debugPrint('Error sending email: $e');
      // Ne pas throw pour ne pas bloquer l'application
    }
  }
}
