class VariablesModule {
  static void run() {
    print('1. Variables & Data Types');

    var cityName = 'Mumbai';
    print('City: $cityName (Type: ${cityName.runtimeType})');

    Object itemCode = 101;
    dynamic flexibleVal = 'Initial string value';
    print('Object value: $itemCode, Dynamic string: $flexibleVal');
    flexibleVal = 99.9;
    print('Dynamic updated to double: $flexibleVal');

    final DateTime currentTimestamp = DateTime.now();
    const double maxDiscount = 0.25;
    print('Timestamp: $currentTimestamp, Max discount: ${maxDiscount * 100}%');

    int totalItems = 12;
    double itemPrice = 49.99;
    double totalPrice = totalItems * itemPrice;
    print('Total bill: \$$totalPrice');

    String firstName = 'Rahul';
    String lastName = 'Sharma';
    String fullName = '$firstName $lastName';
    print('Student Name: $fullName (Length: ${fullName.length} chars)');

    bool isSubscribed = false;
    isSubscribed = !isSubscribed;
    print('Subscription status: $isSubscribed');

    String starEmoji = '⭐';
    print('Emoji: $starEmoji');
    print('Code units: ${starEmoji.codeUnits}');
    print('Runes: ${starEmoji.runes}');
  }
}