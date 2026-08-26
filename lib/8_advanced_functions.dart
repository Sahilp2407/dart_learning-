class NetworkConfig {
  final String hostUrl;
  final int requestTimeout;
  final bool isDebugLogging;

  NetworkConfig({
    required this.hostUrl,
    this.requestTimeout = 30,
    this.isDebugLogging = false,
  });

  void printConfig() {
    print('Host: $hostUrl | Timeout: ${requestTimeout}s | Logging: $isDebugLogging');
  }
}

void dispatchAlert(
  String recipient, {
  required String title,
  String body = 'Standard alert message',
  bool isPriority = false,
}) {
  print('Alert sent to $recipient -> [$title]: $body (Priority: $isPriority)');
}

List<R> applyTransform<T, R>(List<T> items, R Function(T) transformer) {
  List<R> output = [];
  for (var item in items) {
    output.add(transformer(item));
  }
  return output;
}

int Function() makeCounter({int startFrom = 0}) {
  int count = startFrom;
  return () {
    count++;
    return count;
  };
}

class AdvancedFunctionsModule {
  static void run() {
    print('8. Advanced Functions');

    var config = NetworkConfig(
      hostUrl: 'https://api.myapp.com/v1',
      isDebugLogging: true,
    );
    config.printConfig();

    dispatchAlert(
      'admin@company.com',
      title: 'Database Backup',
      body: 'Nightly backup completed successfully.',
      isPriority: true,
    );

    List<int> rawValues = [2, 4, 6, 8];
    List<int> squaredValues = applyTransform(rawValues, (n) => n * n);
    print('Original list: $rawValues');
    print('Transformed (squared): $squaredValues');

    var counterA = makeCounter(startFrom: 10);
    var counterB = makeCounter(startFrom: 50);

    print('Counter A step 1: ${counterA()}');
    print('Counter A step 2: ${counterA()}'); 
    print('Counter B step 1: ${counterB()}');
  }
}