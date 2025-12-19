import 'package:flutter_stripe/flutter_stripe.dart';

class DeleteLinkedPaymentMethodData {
  final String id;
  final String object;
  final String allowRedisplay;
  final BillingDetails billingDetails;
  final CardDetails card;
  final int created;
  final String? customer;
  final bool livemode;
  final Map<String, dynamic> metadata;
  final String type;

  DeleteLinkedPaymentMethodData({
    required this.id,
    required this.object,
    required this.allowRedisplay,
    required this.billingDetails,
    required this.card,
    required this.created,
    required this.customer,
    required this.livemode,
    required this.metadata,
    required this.type,
  });

  factory DeleteLinkedPaymentMethodData.fromJson(Map<String, dynamic> json) {
    return DeleteLinkedPaymentMethodData(
      id: json['id'],
      object: json['object'],
      allowRedisplay: json['allow_redisplay'],
      billingDetails: BillingDetails.fromJson(json['billing_details']),
      card: CardDetails.fromJson(json['card']),
      created: json['created'],
      customer: json['customer'],
      livemode: json['livemode'],
      metadata: json['metadata'] ?? {},
      type: json['type'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'object': object,
      'allow_redisplay': allowRedisplay,
      'billing_details': billingDetails.toJson(),
      'card': card.toJson(),
      'created': created,
      'customer': customer,
      'livemode': livemode,
      'metadata': metadata,
      'type': type,
    };
  }
}
