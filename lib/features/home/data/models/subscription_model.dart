class SubscriptionModel {
  const SubscriptionModel({
    required this.id,
    required this.planCode,
    required this.planName,
    required this.planType,
    required this.billingCycle,
    required this.durationMonths,
    required this.monthlyPrice,
    required this.amountPaid,
    required this.currency,
    required this.symbol,
    required this.startDate,
    required this.renewalDate,
    required this.status,
    required this.autoRenews,
    required this.invoiceDescription,
    required this.paymentId,
  });

  final int id;
  final String planCode;
  final String planName;
  final String planType;
  final String billingCycle;
  final int durationMonths;
  final double monthlyPrice;
  final double amountPaid;
  final String currency;
  final String symbol;
  final DateTime? startDate;
  final DateTime? renewalDate;
  final String status;
  final bool autoRenews;
  final String invoiceDescription;
  final String paymentId;

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) {
    return SubscriptionModel(
      id: json['id'] ?? 0,
      planCode: json['plan_code'] ?? '',
      planName: json['plan_name'] ?? '',
      planType: json['plan_type'] ?? '',
      billingCycle: json['billing_cycle'] ?? '',
      durationMonths: json['duration_months'] ?? 0,
      monthlyPrice: (json['monthly_price'] ?? 0).toDouble(),
      amountPaid: (json['amount_paid'] ?? 0).toDouble(),
      currency: json['currency'] ?? '',
      symbol: json['symbol'] ?? '',
      startDate: json['start_date'] != null
          ? DateTime.tryParse(json['start_date'])
          : null,
      renewalDate: json['renewal_date'] != null
          ? DateTime.tryParse(json['renewal_date'])
          : null,
      status: json['status'] ?? '',
      autoRenews: json['auto_renews'] ?? false,
      invoiceDescription: json['invoice_description'] ?? '',
      paymentId: json['payment_id'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'plan_code': planCode,
      'plan_name': planName,
      'plan_type': planType,
      'billing_cycle': billingCycle,
      'duration_months': durationMonths,
      'monthly_price': monthlyPrice,
      'amount_paid': amountPaid,
      'currency': currency,
      'symbol': symbol,
      'start_date': startDate?.toIso8601String(),
      'renewal_date': renewalDate?.toIso8601String(),
      'status': status,
      'auto_renews': autoRenews,
      'invoice_description': invoiceDescription,
      'payment_id': paymentId,
    };
  }

  bool get isActive => status.toLowerCase() == 'active';

  bool get isExpired => status.toLowerCase() == 'expired';

  String get displayPlan => "$symbol $planName";
}
