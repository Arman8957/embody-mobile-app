// ignore_for_file: use_build_context_synchronously

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:http/http.dart' as http;

class PaymentService {
  Future<bool> payWithPaymentSheet({
    required BuildContext context,
    required int amountCents, // amount in the smallest unit
    required String currency, // e.g. "usd"
    String merchantDisplayName = 'Embody',
    String? description,
    Map<String, String>? metadata,
  }) async {
    try {
      // Access publishable key to verify initialisation; throws when missing.
      Stripe.publishableKey;
    } on StripeConfigException catch (e) {
      debugPrint('Stripe SDK not initialised: $e');
      _showSnack(context, 'Payment not configured yet');
      return false;
    }

    try {
      // 1) Create PaymentIntent (TEST ONLY: uses secret in app)
      final secretKey = dotenv.env['STRIPE_SECRET_KEY'];
      if (secretKey == null || secretKey.isEmpty) {
        debugPrint('Stripe secret key missing. Check .env configuration.');
        _showSnack(context, 'Payment not configured yet');
        return false;
      }

      final body = <String, String>{
        'amount': amountCents.toString(),
        'currency': currency,
        'payment_method_types[]': 'card',
      };
      if (description != null && description.isNotEmpty) {
        body['description'] = description;
      }
      metadata?.forEach((key, value) {
        if (key.isNotEmpty && value.isNotEmpty) {
          body['metadata[$key]'] = value;
        }
      });

      final resp = await http.post(
        Uri.parse('https://api.stripe.com/v1/payment_intents'),
        headers: {
          'Authorization': 'Bearer $secretKey',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: body,
      );
      if (resp.statusCode >= 400) {
        debugPrint('Stripe PaymentIntent error: ${resp.body}');
        _showSnack(context, 'Failed to start payment');
        return false;
      }

      final data = jsonDecode(resp.body) as Map<String, dynamic>;
      final clientSecret = data['client_secret'];
      if (clientSecret == null) {
        _showSnack(context, 'Failed to create PaymentIntent');
        return false;
      }

      final envScheme = dotenv.env['STRIPE_RETURN_URL_SCHEME']?.trim();
      final redirectScheme =
          (envScheme == null || envScheme.isEmpty) ? 'flutterstripe' : envScheme;

      // 2) Init PaymentSheet
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: merchantDisplayName,
          // must match the Android intent-filter and iOS URL scheme configuration.
          returnURL: '$redirectScheme://redirect',
        ),
      );

      // 3) Present PaymentSheet
      await Stripe.instance.presentPaymentSheet();

      _showSnack(context, 'Payment successful ✅');
      return true;
    } on StripeException catch (e) {
      debugPrint('Stripe error: $e');
      _showSnack(context, 'Payment cancelled');
      return false;
    } catch (e) {
      debugPrint('Error: $e');
      _showSnack(context, 'Payment failed');
      return false;
    }
  }

  void _showSnack(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
}
