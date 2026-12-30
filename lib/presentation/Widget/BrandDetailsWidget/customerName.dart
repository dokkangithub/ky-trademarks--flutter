import 'package:flutter/material.dart';

import '../../../resources/StringManager.dart';
import '../../Controllar/GetBrandDetailsProvider.dart';
import 'package:easy_localization/easy_localization.dart';

class CustomerName extends StatelessWidget {
  const CustomerName({ required this.context,
    required this.model,});
  
final BuildContext context;
  final GetBrandDetailsProvider model;
  @override
  Widget build(BuildContext context) {
    return model.brandDetails!.brand.customerName==''? SizedBox():
    Row(
          children: [
            Text(
              'applicant_name_2'.tr(),
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontSize: 14,
                  fontFamily:StringConstant.fontName
              ),
            ),
            Text(
              model.brandDetails!.brand.applicant??'',

              style:
              Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 14,
                  fontFamily:StringConstant.fontName),
            ),
          ],
        )
      ;
  }
}