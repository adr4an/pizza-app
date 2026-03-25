// core/utils/price_calculator.dart

class PriceCalculator {
  PriceCalculator._();

  // Get discounted price
  static double discountedPrice(int price, int discount) {
    return price * (1 - discount / 100);
  }

  // Get formatted discounted price
  static String formattedDiscountedPrice(int price, int discount) {
    return '\$${discountedPrice(price, discount).toStringAsFixed(2)}';
  }

  // Get formatted original price
  static String formattedOriginalPrice(int price) {
    return '\$$price.00';
  }

  // Check if has discount
  static bool hasDiscount(int discount) => discount > 0;

  // Get discount label
  static String discountLabel(int discount) => '$discount% OFF';
}
