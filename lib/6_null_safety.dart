class UserBio {
  late String description;

  void setupBio(String text) {
    description = text;
  }
}

String? getNullableToken() {
  return 'secret_token_12345';
}

class NullSafetyModule {
  static void run() {
    print('6. Null Safety Basics');

    int totalCount = 42;
    int? optionalCount;
    print('Non-nullable count: $totalCount');
    print('Nullable count (initial): $optionalCount');

    int countValue = optionalCount ?? 0;
    print('Using ?? fallback: $countValue');

    optionalCount ??= 100;
    print('After ??= assignment: $optionalCount');

    String? nullName;
    print('Safe access on null String: ${nullName?.length}');
    String? fetchedToken = getNullableToken();
    print('Length via force unwrap (!): ${fetchedToken!.length}');

    Object unknownValue = 'Dart 3 Null Safety';
    if (unknownValue is String) {
      print('Promoted string to uppercase: ${unknownValue.toUpperCase()}');
    }
    var userBio = UserBio();
    userBio.setupBio('Mobile App Developer working with Flutter');
    print('Late initialized bio: ${userBio.description}');
  }
}