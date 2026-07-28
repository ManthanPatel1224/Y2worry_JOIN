import 'package:flutter/material.dart';

import '../../../../core/theme/theme_extensions.dart';
import '../../../../core/utils/app_size.dart';
import '../../data/models/intro_model.dart';

class IntroPage extends StatelessWidget {
  final IntroModel intro;

  const IntroPage({
    super.key,
    required this.intro,
  });

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSize.w(24),
      ),
      child: Column(
        children: [

          const Spacer(),

          /// IMAGE

          Hero(
            tag: intro.image,
            child: Image.asset(
              intro.image,
              height: AppSize.h(300),
              fit: BoxFit.contain,
            ),
          ),

          SizedBox(
            height: AppSize.h(45),
          ),

          /// TITLE

          Text(
            intro.title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: AppSize.sp(28),
              fontWeight: FontWeight.bold,
              color: context.primaryText,
              height: 1.2,
            ),
          ),

          SizedBox(
            height: AppSize.h(18),
          ),

          /// DESCRIPTION

          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSize.w(12),
            ),
            child: Text(
              intro.description,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: AppSize.sp(15),
                color: context.secondaryText,
                height: 1.7,
              ),
            ),
          ),

          const Spacer(),
        ],
      ),
    );
  }
}