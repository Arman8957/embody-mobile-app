
import 'package:flutter/material.dart';
import 'package:michaelcurranmc/core/common/styles/global_text_style.dart';
import 'package:michaelcurranmc/core/utils/constants/colors.dart';

class Dropdowncard extends StatelessWidget {
  const Dropdowncard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.more_vert, color: Colors.black54),
      onPressed: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled:
              true, // Allows the bottom sheet to take full height if needed
          backgroundColor: Colors
              .transparent, // Make background transparent to show custom shape
          builder: (BuildContext context) {
            return Container(
              decoration: const BoxDecoration(
                color: Colors
                    .white, // Background color of the bottom sheet content
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(
                    20.0,
                  ), // Rounded top-left corner
                  topRight: Radius.circular(
                    20.0,
                  ), // Rounded top-right corner
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize
                    .min, // Make the column take minimum space
                children: <Widget>[
                  // Header section with title and close button
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        const Text(
                          'Full Body Strength', // Title from the screenshot
                          style: TextStyle(
                            fontSize: 14.0,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.close,
                            color: AppColors.textPrimary,
                          ), // Close icon
                          onPressed: () => Navigator.pop(
                            context,
                          ), // Close the bottom sheet
                        ),
                      ],
                    ),
                  ),
    
                  // List of options
                  _buildOptionTile(context, 'Start Over'),
                  _buildOptionTile(context, 'Add to another plan'),
                  _buildOptionTile(context, 'Share'),
                  _buildOptionTile(
                    context,
                    'Delete plan',
                    isDestructive: true,
                  ), // Example of a destructive action
                  _buildOptionTile(context, 'Report'),
                  const SizedBox(height: 20), // Padding at the bottom
                ],
              ),
            );
          },
        );
      },
    );
  }
}

Widget _buildOptionTile(
  BuildContext context,
  String title, {
  bool isDestructive = false,
}) {
  return ListTile(
    title: Text(
      title,
      style: getTextStyle(
        fontSize: 14.0,
        fontWeight: FontWeight.w700,
        color: isDestructive
            ? Colors.red.shade700
            : Colors.black87, // Red for destructive actions
      ),
    ),
    onTap: () {
      // Handle option tap
      Navigator.pop(context); // Close the bottom sheet after selection
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('$title tapped!')));
    },
    contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
  );
}
