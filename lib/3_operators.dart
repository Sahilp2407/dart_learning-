class UserAccount {
  String name = '';
  double balance = 0.0;
  bool isActive = false;

  void displayInfo() {
    print('Account holder: $name | Balance: \$$balance | Active: $isActive');
  }
}

class OperatorsModule {
  static void run() {
    print('3. Operators & Expressions');

    int dividend = 27;
    int divisor = 5;
    print('27 % 5 (Remainder): ${dividend % divisor}');
    print('27 ~/ 5 (Integer Division): ${dividend ~/ divisor}');
    int mark1 = 85;
    int mark2 = 85;
    print('Is mark1 >= mark2? ${mark1 >= mark2}');

    dynamic unknownInput = 'Flutter Development';
    if (unknownInput is String) {
      String text = unknownInput;
      print('String length: ${text.length}');
    }

    bool hasPaidFees = true;
    bool hasSubmittedForm = true;
    String registrationStatus = (hasPaidFees && hasSubmittedForm) ? 'Verified' : 'Pending';
    print('Registration status: $registrationStatus');
    print('Setting up account using cascade operator:');
    UserAccount()
      ..name = 'Siddharth'
      ..balance = 1500.50
      ..isActive = true
      ..displayInfo();

    UserAccount? nullableAccount;
    print('Attempting null-aware cascade on null object:');
    nullableAccount?..displayInfo();
  }
}