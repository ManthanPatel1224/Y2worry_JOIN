import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:y_to_worry_join/widgets/custom_text_field.dart';

import '../../../../widgets/buildUploadFields.dart';

class Step4Bank extends StatelessWidget {
  const Step4Bank({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 15,vertical: 20),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  offset: Offset(0, 1),
                  blurStyle: BlurStyle.normal,
                  blurRadius: 6,
                  color: Colors.grey.withOpacity(0.6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 15,),
                Text(
                    "Bank Details (For Payouts)",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Colors.black.withOpacity(0.6),
                    ),
                ),
                const SizedBox(height: 5,),
                CustomTextField(
                  // width: 340,
                  hintText: "Ex. XyZ Patel",
                  labelText: "Account Holder Name",
                  prefixIcon: Icons.account_circle_rounded,
                ),
                CustomTextField(
                  // width: 340,
                  hintText: "Ex. 123456789",
                  labelText: "Account Number",
                  prefixIcon: Icons.account_balance_wallet_rounded,
                ),

                const SizedBox(height: 5,),
                CustomTextField(
                  // width: 340,
                  hintText: "Ex. SBIN0001234",
                  labelText: "IFSC Code",
                  prefixIcon: Icons.account_balance_rounded,
                ),
                const SizedBox(height: 20),
              ],
            )
          ),
          const SizedBox(height: 20),
          Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    offset: Offset(0, 1),
                    blurStyle: BlurStyle.normal,
                    blurRadius: 6,
                    color: Colors.grey.withOpacity(0.6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 15,),
                  Text(
                    "Documents Uploads",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Colors.black.withOpacity(0.6),
                    ),
                  ),
                  const SizedBox(height: 5,),

                  Builduploadfields(text: "Selfie Verification", isCamera: true),
                  Builduploadfields(text: "Government Id (Aadhar / PAN)"),
                  Builduploadfields(text: "Professional Licence / Registration Certify"),
                  Builduploadfields(text: "Degree Certificates"),
                  Builduploadfields(text: "NOC (If Applicable)"),

                  const SizedBox(height: 20),
                ],
              )
          ),
        ],
      ),
    );
  }
}
