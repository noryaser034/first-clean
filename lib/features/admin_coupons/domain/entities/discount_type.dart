enum DiscountType {
  percentage('Percentage'),
  fixed('Fixed');

  const DiscountType(this.apiName);

  final String apiName;
}
