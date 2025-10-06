class SubscriptionPlan {
  const SubscriptionPlan({
    required this.id,
    required this.title,
    required this.description,
    required this.priceLabel,
    this.originalPriceLabel,
    required this.amountCents,
    required this.currency,
  });

  final String id;
  final String title;
  final String description;
  final String priceLabel;
  final String? originalPriceLabel;
  final int amountCents;
  final String currency;

  Map<String, String> metadata() => {
        'plan_id': id,
        'plan_title': title,
        'plan_price_label': priceLabel,
        'plan_amount_cents': amountCents.toString(),
        'plan_currency': currency,
      };
}