import 'package:flutter/material.dart';

import '../../core/utils/app_size.dart';
import '../../widgets/primary_button.dart';

class NoInternetState extends StatelessWidget {
  final VoidCallback? onRetry;

  const NoInternetState({
    super.key,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSize.w(24)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.wifi_off_rounded,
                size: 54,
                color: Colors.orange,
              ),
            ),

            SizedBox(height: AppSize.h(24)),

            Text(
              "No Internet Connection",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: AppSize.sp(22),
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: AppSize.h(12)),

            Text(
              "Please check your internet connection and try again.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: AppSize.sp(14),
                color: Colors.grey,
                height: 1.6,
              ),
            ),

            SizedBox(height: AppSize.h(30)),

            SizedBox(
              width: AppSize.w(180),
              child: PrimaryButton(
                text: "Retry",
                onTap: onRetry,
              ),
            ),
          ],
        ),
      ),
    );
  }
}