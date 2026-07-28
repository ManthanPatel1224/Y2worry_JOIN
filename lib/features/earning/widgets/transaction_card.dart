import 'package:flutter/material.dart';

import '../../../core/theme/theme_extensions.dart';
import '../../../core/utils/app_size.dart';

class TransactionCard extends StatelessWidget {
  final String patientName;
  final String service;
  final String amount;
  final String date;
  final String paymentMethod;
  final String status;
  final bool isCredit;

  const TransactionCard({
    super.key,
    required this.patientName,
    required this.service,
    required this.amount,
    required this.date,
    required this.paymentMethod,
    required this.status,
    this.isCredit = true,
  });

  Color get statusColor {
    switch (status.toLowerCase()) {
      case "completed":
        return Colors.green;

      case "pending":
        return Colors.orange;

      case "failed":
        return Colors.red;

      default:
        return Colors.blue;
    }
  }

  IconData get paymentIcon {
    switch (paymentMethod.toLowerCase()) {
      case "upi":
        return Icons.qr_code_scanner;

      case "card":
        return Icons.credit_card;

      case "cash":
        return Icons.payments;

      default:
        return Icons.account_balance_wallet;
    }
  }

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    return Container(
      margin: EdgeInsets.only(
        bottom: AppSize.h(14),
      ),

      padding: EdgeInsets.all(
        AppSize.w(16),
      ),

      decoration: BoxDecoration(
        color: context.cardBg,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: context.borderColor,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.03),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),

      child: Column(
        children: [

          Row(
            children: [

              Container(
                height: 52,
                width: 52,

                decoration: BoxDecoration(
                  color: statusColor.withOpacity(.12),
                  shape: BoxShape.circle,
                ),

                child: Icon(
                  paymentIcon,
                  color: statusColor,
                ),
              ),

              SizedBox(
                width: AppSize.w(14),
              ),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    Text(
                      patientName,
                      style: TextStyle(
                        fontSize: AppSize.sp(15),
                        fontWeight: FontWeight.bold,
                        color: context.primaryText,
                      ),
                    ),

                    SizedBox(
                      height: AppSize.h(3),
                    ),

                    Text(
                      service,
                      style: TextStyle(
                        fontSize: AppSize.sp(12),
                        color: context.secondaryText,
                      ),
                    ),
                  ],
                ),
              ),

              Column(
                crossAxisAlignment:
                CrossAxisAlignment.end,

                children: [

                  Text(
                    isCredit
                        ? "+$amount"
                        : "-$amount",
                    style: TextStyle(
                      fontSize: AppSize.sp(16),
                      fontWeight: FontWeight.bold,
                      color: isCredit
                          ? Colors.green
                          : Colors.red,
                    ),
                  ),

                  SizedBox(
                    height: AppSize.h(5),
                  ),

                  Container(
                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color:
                      statusColor.withOpacity(.10),
                      borderRadius:
                      BorderRadius.circular(30),
                    ),

                    child: Text(
                      status,
                      style: TextStyle(
                        color: statusColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(
            height: AppSize.h(14),
          ),

          Divider(
            color: context.borderColor,
          ),

          SizedBox(
            height: AppSize.h(10),
          ),

          Row(
            children: [

              Icon(
                Icons.schedule,
                size: 16,
                color: context.secondaryText,
              ),

              SizedBox(
                width: AppSize.w(6),
              ),

              Text(
                date,
                style: TextStyle(
                  color: context.secondaryText,
                  fontSize: 12,
                ),
              ),

              const Spacer(),

              Container(
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),

                decoration: BoxDecoration(
                  color: const Color(
                    0xff2572BC,
                  ).withOpacity(.08),
                  borderRadius:
                  BorderRadius.circular(30),
                ),

                child: Row(
                  children: [

                    Icon(
                      paymentIcon,
                      color: const Color(
                        0xff2572BC,
                      ),
                      size: 15,
                    ),

                    const SizedBox(width: 5),

                    Text(
                      paymentMethod,
                      style: const TextStyle(
                        color: Color(0xff2572BC),
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}