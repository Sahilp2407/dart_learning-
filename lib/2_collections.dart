class CollectionsModule {
  static void run() {
    print('2. Collections & Conversions');
  
    List<int> testScores = [75, 88, 92];
    testScores.add(98);
    testScores.removeAt(0); 
    print('Updated test scores: $testScores');
    print('Highest score recorded so far: ${testScores.last}');

    Set<String> categories = {'Mobile', 'Web', 'Cloud', 'Mobile'};
    categories.add('AI/ML');
    print('Unique product categories: $categories');
    print('Contains Web? ${categories.contains("Web")}');

    Map<String, dynamic> studentProfile = {
      'name': 'Aarav Mehta',
      'rollNo': 1042,
      'gpa': 3.85,
    };
    studentProfile['branch'] = 'Computer Science';
    print('Student details: $studentProfile');
    print('Student Name: ${studentProfile['name']}');

    String rawInput = '250';
    int parsedQuantity = int.parse(rawInput);
    print('Parsed quantity: $parsedQuantity (as int + 50 = ${parsedQuantity + 50})');

    double averageScore = 87.4567;
    String formattedAvg = averageScore.toStringAsFixed(2);
    print('Formatted average score: $formattedAvg');
  }
}