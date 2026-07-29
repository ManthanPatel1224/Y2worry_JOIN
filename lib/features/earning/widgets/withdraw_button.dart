import 'package:flutter/material.dart';

import '../../../core/utils/app_size.dart';
import '../../../widgets/primary_button.dart';

void showWithdrawBottomSheet(BuildContext context) {

  showModalBottomSheet(

    context: context,

    isScrollControlled: true,

    backgroundColor: Colors.transparent,

    builder: (_) {

      return Container(

        padding: EdgeInsets.all(AppSize.w(20)),

        decoration: const BoxDecoration(

          color: Colors.white,

          borderRadius: BorderRadius.vertical(
            top: Radius.circular(30),
          ),
        ),

        child: SafeArea(

          child: Column(

            mainAxisSize: MainAxisSize.min,

            children: [

              Container(
                width: 60,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius:
                  BorderRadius.circular(30),
                ),
              ),

              SizedBox(height: AppSize.h(25)),

              const Icon(
                Icons.account_balance_wallet,
                size: 60,
                color: Color(0xff2572BC),
              ),

              SizedBox(height: AppSize.h(15)),

              const Text(
                "Withdraw Earnings",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),

              SizedBox(height: AppSize.h(8)),

              const Text(
                "Available Balance",
              ),

              SizedBox(height: AppSize.h(8)),

              const Text(
                "₹81,400",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: AppSize.h(25)),

              TextField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: "Enter Amount",
                  border: OutlineInputBorder(
                    borderRadius:
                    BorderRadius.circular(16),
                  ),
                ),
              ),

              SizedBox(height: AppSize.h(25)),

              PrimaryButton(
                text: "Withdraw Now",
                onPressed: () {},
              ),

              SizedBox(height: AppSize.h(10)),
            ],
          ),
        ),
      );
    },
  );
}