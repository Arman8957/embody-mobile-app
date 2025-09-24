// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/screens/profile_overview.dart';
import 'package:michaelcurranmc/features/profile/UserProfile/controllers/profile_controller.dart';

class Subscription extends StatefulWidget {
  const Subscription({super.key});

  @override
  _SubscriptionState createState() => _SubscriptionState();
}

class _SubscriptionState extends State<Subscription> {
  int selectedPlan = 0; // 0 for yearly, 1 for monthly

  @override
  Widget build(BuildContext context) {
    // Initialize ProfileController with Get.put to register it
    final ProfileController controller = Get.put(ProfileController());
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Embody Premium',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blackColor,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.close,
                      color: AppColors.textSecondary,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Description
                    const Text(
                      'Streak, Workout Suggestions, Health Summary, Mirror Tracking, Add Workout with RPE, Statuses, Overview Charts, Sneak-Peek, Insights, Profile Customization.',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                        height: 1.4,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Yearly Plan (Selected)
                    _buildPlanTile(
                      title: 'Yearly',
                      description: 'Includes all premium features',
                      price: '\$24.99/year',
                      originalPrice: '\$49.99/year',
                      selected: selectedPlan == 0,
                      onTap: () => setState(() => selectedPlan = 0),
                    ),

                    const SizedBox(height: 12),

                    // Monthly Plan
                    _buildPlanTile(
                      title: 'Monthly',
                      description: 'Includes all premium features',
                      price: '\$7.99/month',
                      selected: selectedPlan == 1,
                      onTap: () => setState(() => selectedPlan = 1),
                    ),

                    const SizedBox(height: 24),

                    // Discount Banner
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Row(
                            children: [
                              Text(
                                '\$49.99 ',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: AppColors.textSecondary,
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                              Text(
                                '\$24.99/year (50% OFF)',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.blackColor,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Continue Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () async {
                          await controller.updatePremiumStatus(true);
                          Get.to(() => const ProfileOverview());
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.greenbutton,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'Continue',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primaryBackground,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Cancel Anytime
                    Center(
                      child: Text(
                        'Cancel Anytime',
                        style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                      ),
                    ),

                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlanTile({
    required String title,
    required String description,
    required String price,
    String? originalPrice,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected ? AppColors.cardColor : Colors.grey[50],
          border: Border.all(
            color: selected ? AppColors.greenbutton : Colors.grey[300]!,
            width: selected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: selected ? AppColors.greenbutton : Colors.transparent,
                border: Border.all(
                  color: selected ? AppColors.greenbutton : Colors.grey[400]!,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(3),
              ),
              child: selected
                  ? Icon(
                      Icons.check,
                      color: AppColors.primaryBackground,
                      size: 14,
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.blackColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackColor,
                  ),
                ),
                if (originalPrice != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    originalPrice,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[500],
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
