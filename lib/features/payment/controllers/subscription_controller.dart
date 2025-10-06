import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/features/payment/model/subscription_model.dart';
import 'package:michaelcurranmc/features/payment/services/payment_services.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/controllers/profile_controller.dart';

class SubscriptionController extends GetxController {
  SubscriptionController({PaymentService? paymentService})
      : _paymentService = paymentService ?? PaymentService();

  final PaymentService _paymentService;

  final RxList<SubscriptionPlan> plans = <SubscriptionPlan>[
    const SubscriptionPlan(
      id: 'embody_premium_yearly',
      title: 'Yearly',
      description: 'Includes all premium features',
      priceLabel: '\$24.99/year',
      originalPriceLabel: '\$49.99/year',
      amountCents: 2499,
      currency: 'usd',
    ),
    const SubscriptionPlan(
      id: 'embody_premium_monthly',
      title: 'Monthly',
      description: 'Includes all premium features',
      priceLabel: '\$7.99/month',
      amountCents: 799,
      currency: 'usd',
    ),
  ].obs;

  final RxInt selectedIndex = 0.obs;
  final RxBool isProcessing = false.obs;

  SubscriptionPlan get selectedPlan => plans[selectedIndex.value];

  void selectPlan(int index) {
    selectedIndex.value = index;
  }

  Future<void> continueWithSelectedPlan(BuildContext context) async {
    if (isProcessing.value) return;
    isProcessing.value = true;
    try {
      final paid = await _paymentService.payWithPaymentSheet(
        context: context,
        amountCents: selectedPlan.amountCents,
        currency: selectedPlan.currency,
        merchantDisplayName: 'Embody Premium',
        description: '${selectedPlan.title} subscription',
        metadata: selectedPlan.metadata(),
      );

      if (!context.mounted) return;

      if (paid) {
        await Get.find<ProfileController>().updatePremiumStatus(true);
        Get.back();
        Get.showSnackbar(
          const GetSnackBar(
            message: 'Payment success',
            duration: Duration(seconds: 2),
          ),
        );
      }
    } finally {
      isProcessing.value = false;
    }
  }
}
