import 'package:flutter/material.dart';

import '../../../core/theme/theme_extensions.dart';
import '../../../core/utils/app_size.dart';

class ProfileInfoCard extends StatelessWidget {
  const ProfileInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSize.w(18)),
      decoration: BoxDecoration(
        color: context.cardBg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: context.borderColor,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.04),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// TITLE

          Text(
            "Professional Information",
            style: TextStyle(
              fontSize: AppSize.sp(17),
              fontWeight: FontWeight.bold,
              color: context.primaryText,
            ),
          ),

          SizedBox(height: AppSize.h(18)),

          _infoTile(
            context,
            icon: Icons.person_outline_rounded,
            title: "Full Name",
            value: "Dr. Priya Sharma",
          ),

          _divider(context),

          _infoTile(
            context,
            icon: Icons.email_outlined,
            title: "Email",
            value: "doctor@gmail.com",
          ),

          _divider(context),

          _infoTile(
            context,
            icon: Icons.phone_outlined,
            title: "Phone",
            value: "+91 9876543210",
          ),

          _divider(context),

          _infoTile(
            context,
            icon: Icons.medical_services_outlined,
            title: "Specialization",
            value: "Cardiologist",
          ),

          _divider(context),

          _infoTile(
            context,
            icon: Icons.workspace_premium_outlined,
            title: "Experience",
            value: "8 Years",
          ),

          _divider(context),

          _infoTile(
            context,
            icon: Icons.location_on_outlined,
            title: "City",
            value: "Ahmedabad",
          ),
        ],
      ),
    );
  }

  Widget _divider(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: AppSize.h(14),
      ),
      child: Divider(
        color: context.borderColor,
        height: 1,
      ),
    );
  }

  Widget _infoTile(
      BuildContext context, {
        required IconData icon,
        required String title,
        required String value,
      }) {
    return Row(
      children: [

        Container(
          height: AppSize.w(46),
          width: AppSize.w(46),
          decoration: BoxDecoration(
            color: const Color(0xff2572BC).withOpacity(.10),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(
            icon,
            size: 22,
            color: const Color(0xff2572BC),
          ),
        ),

        SizedBox(width: AppSize.w(14)),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                title,
                style: TextStyle(
                  fontSize: AppSize.sp(12),
                  color: context.secondaryText,
                ),
              ),

              SizedBox(height: AppSize.h(3)),

              Text(
                value,
                style: TextStyle(
                  fontSize: AppSize.sp(15),
                  fontWeight: FontWeight.w600,
                  color: context.primaryText,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}