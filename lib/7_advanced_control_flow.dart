sealed class GeometricShape {}

class Square extends GeometricShape {
  final double sideLength;
  Square(this.sideLength);
}

class Circle extends GeometricShape {
  final double radius;
  Circle(this.radius);
}

class Rectangle extends GeometricShape {
  final double width;
  final double height;
  Rectangle(this.width, this.height);
}

class AdvancedControlFlowModule {
  static void run() {
    print('7. Advanced Control Flow');

    Object serverResponse = (statusCode: 200, payload: {'user': 'Karan'});
    String responseMessage = switch (serverResponse) {
      (statusCode: 200, payload: Map data) when data.containsKey('user') =>
        'User logged in: ${data['user']}',
      (statusCode: 404, payload: _) => 'Resource not found',
      (statusCode: int code, payload: _) when code >= 500 => 'Server Error ($code)',
      _ => 'Unhandled Response Status',
    };
    print('Switch expression output: $responseMessage');

    GeometricShape shape = Circle(4.0);
    double area = switch (shape) {
      Square(:final sideLength) => sideLength * sideLength,
      Circle(:final radius) => 3.14159 * radius * radius,
      Rectangle(:final width, :final height) => width * height,
    };
    print('Calculated circle area: ${area.toStringAsFixed(2)}');

    var userEntries = [
      (id: 101, details: ['Admin', 'Active']),
      (id: 102, details: ['Guest', 'Pending']),
    ];

    print('Loop destructuring results:');
    for (var (id: userId, details: [userRole, ...]) in userEntries) {
      print('  User ID: $userId -> Role: $userRole');
    }

    print('Nested loop with label:');
    matrixLoop:
    for (int row = 1; row <= 3; row++) {
      for (int col = 1; col <= 3; col++) {
        if (row == 2 && col == 2) {
          print('  Found target (row 2, col 2)! Breaking out of matrixLoop.');
          break matrixLoop;
        }
        print('  Checking cell ($row, $col)...');
      }
    }

    int userAge = 21;
    assert(userAge >= 18, 'User must be at least 18 years old');
    print('User age ($userAge) meets threshold restriction.');
  }
}