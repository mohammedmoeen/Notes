import 'package:flutter/material.dart';

import 'package:untitledtest/core/constants/app_colors.dart';
import 'package:untitledtest/core/constants/app_sizes.dart';
import 'package:untitledtest/core/constants/app_strings.dart';

class DefultPage extends StatelessWidget {
  const DefultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.assignment_outlined,
            size: AppSizes.iconExtraLarge,
            color: AppColors.grey,
          ),

          SizedBox(height: AppSizes.spacingL),

          Text(
            AppStrings.noTasks,
            style: TextStyle(
              fontSize: AppSizes.fontHeading,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: AppSizes.spacingS),

          Text(
            AppStrings.emptyDescription,
            style: TextStyle(
              fontSize: AppSizes.fontSmall,
              color: AppColors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
