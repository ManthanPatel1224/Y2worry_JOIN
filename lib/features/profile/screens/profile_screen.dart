import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/utils/app_size.dart';
import '../../../routes/app_route.dart';
import '../../auth/presentation/controller/auth_controller.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_info_card.dart';
import '../widgets/profile_manu_section.dart';
import '../widgets/profile_staus_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async {
          /// TODO:
          /// context.read<ProfileProvider>().getProfile();
          await Future.delayed(
            const Duration(milliseconds: 800),
          );
        },

        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),

          child: Column(
            children: [

              /// HEADER
              const ProfileHeader(),

              Padding(
                padding: EdgeInsets.all(
                  AppSpacing.screenPadding,
                ),

                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    /// STATS
                    const ProfileStatsCard(),

                    SizedBox(
                      height: AppSize.h(24),
                    ),

                    /// PROFESSIONAL INFO
                    const ProfileInfoCard(),

                    SizedBox(
                      height: AppSize.h(24),
                    ),

                    /// ACCOUNT
                    const ProfileMenuSection(),

                    SizedBox(
                      height: AppSize.h(40),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}