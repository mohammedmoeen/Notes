import 'package:flutter/material.dart';

import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/helpers/date_time_helper.dart';
import '../../../../core/widgets/custom_text_field.dart';

class BodyFormDateTime extends StatelessWidget {
  const BodyFormDateTime({
    super.key,
    required this.textEditingControllerDate,
    required this.textEditingControllerTime,
  });

  final TextEditingController textEditingControllerDate;
  final TextEditingController textEditingControllerTime;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomTextField(
            textEditingController: textEditingControllerDate,
            hintText: AppStrings.selectDate,
            labelText: AppStrings.date,
            icon: Icons.calendar_month,
            onTap: () {
              DateTimeHelper.selectDate(context, textEditingControllerDate);
            },
            readOnly: true,
          ),
        ),

        const SizedBox(width: AppSizes.spacingM),

        Expanded(
          child: CustomTextField(
            textEditingController: textEditingControllerTime,
            hintText: AppStrings.selectTime,
            labelText: AppStrings.time,
            icon: Icons.access_time,
            onTap: () {
              DateTimeHelper.selectTime(context, textEditingControllerTime);
            },
            readOnly: true,
          ),
        ),
      ],
    );
  }
}
