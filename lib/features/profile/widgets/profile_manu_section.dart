import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:y_to_worry_join/features/profile/widgets/profile_logout_dailog.dart';

import '../../../core/theme/theme_extensions.dart';
import '../../../core/utils/app_size.dart';
import '../../../routes/app_route.dart';
import '../../auth/presentation/controller/auth_controller.dart';
import 'profile_menu_tile.dart';

class ProfileMenuSection extends StatelessWidget {
  const ProfileMenuSection({super.key});

  Future<void> _logout(BuildContext context) async {
    final provider = context.read<AuthController>();

    await provider.logout();

    if (!context.mounted) return;

    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.login,
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Text(
          "Account",
          style: TextStyle(
            fontSize: AppSize.sp(18),
            fontWeight: FontWeight.bold,
            color: context.primaryText,
          ),
        ),

        SizedBox(height: AppSize.h(18)),

        ProfileMenuTile(
          icon: Icons.edit_outlined,
          title: "Edit Profile",
          subtitle: "Update your information",
          onTap: () {},
        ),

        ProfileMenuTile(
          icon: Icons.calendar_month_rounded,
          title: "Appointment Slots",
          subtitle: "Manage available slots",
          onTap: () {},
        ),

        ProfileMenuTile(
          icon: Icons.account_balance_wallet_outlined,
          title: "Bank Details",
          subtitle: "Manage payout account",
          onTap: () {},
        ),

        ProfileMenuTile(
          icon: Icons.description_outlined,
          title: "Documents",
          subtitle: "Certificates & licenses",
          onTap: () {},
        ),

        ProfileMenuTile(
          icon: Icons.notifications_none_rounded,
          title: "Notifications",
          subtitle: "Notification settings",
          onTap: () {},
        ),

        ProfileMenuTile(
          icon: Icons.language_rounded,
          title: "Language",
          subtitle: "English",
          onTap: () {},
        ),

        ProfileMenuTile(
          icon: Icons.help_outline_rounded,
          title: "Help & Support",
          subtitle: "FAQs & Contact",
          onTap: () {},
        ),

        ProfileMenuTile(
          icon: Icons.logout_rounded,
          title: "Logout",
          subtitle: "Sign out from your account",
          isLogout: true,
          onTap: () {
            showLogoutBottomSheet(
              context,
              onLogout: () {
                /// TODO:
                /// context.read<ProfileProvider>().logout();
                _logout(context);
              },
            );
          },
        ),
      ],
    );
  }
}