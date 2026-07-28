import 'package:flutter/material.dart';

import '../../../core/theme/theme_extensions.dart';
import '../../../core/utils/app_size.dart';
import '../../../widgets/primary_button.dart';

void showLogoutBottomSheet(
    BuildContext context, {
      required VoidCallback onLogout,
    }) {
  AppSize.init(context);

  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) {
      return Container(
        padding: EdgeInsets.all(AppSize.w(22)),
        decoration: BoxDecoration(
          color: context.cardBg,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(30),
          ),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// Handle
              Container(
                width: 60,
                height: 5,
                decoration: BoxDecoration(
                  color: context.borderColor,
                  borderRadius: BorderRadius.circular(100),
                ),
              ),

              SizedBox(height: AppSize.h(26)),

              /// Icon
              Container(
                height: 82,
                width: 82,
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(.10),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.logout_rounded,
                  color: Colors.red,
                  size: 42,
                ),
              ),

              SizedBox(height: AppSize.h(22)),

              Text(
                "Logout",
                style: TextStyle(
                  fontSize: AppSize.sp(24),
                  fontWeight: FontWeight.bold,
                  color: context.primaryText,
                ),
              ),

              SizedBox(height: AppSize.h(10)),

              Text(
                "Are you sure you want to logout from your account?",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: AppSize.sp(14),
                  color: context.secondaryText,
                ),
              ),

              SizedBox(height: AppSize.h(30)),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(54),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        side: BorderSide(
                          color: context.borderColor,
                        ),
                      ),
                      child: Text(
                        "Cancel",
                        style: TextStyle(
                          color: context.primaryText,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: AppSize.w(14)),

                  Expanded(
                    child: PrimaryButton(
                      text: "Logout",
                      color: Colors.red,
                      onTap: () {
                        Navigator.pop(context);
                        onLogout();
                      },
                    ),
                  ),
                ],
              ),

              SizedBox(height: AppSize.h(10)),
            ],
          ),
        ),
      );
    },
  );
}