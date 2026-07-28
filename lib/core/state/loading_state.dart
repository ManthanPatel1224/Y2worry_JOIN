import 'package:flutter/material.dart';

import '../../core/utils/app_size.dart';

class LoadingState extends StatelessWidget {
  final String? message;

  const LoadingState({
    super.key,
    this.message,
  });

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          const SizedBox(
            height: 38,
            width: 38,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              color: Color(0xff2572BC),
            ),
          ),

          SizedBox(height: AppSize.h(18)),

          Text(
            message ?? "Loading...",
            style: TextStyle(
              fontSize: AppSize.sp(14),
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}