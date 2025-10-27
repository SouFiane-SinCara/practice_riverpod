import 'package:flutter_riverpod/flutter_riverpod.dart';

final counterProvider = NotifierProvider(() => CounterNotifier());

class CounterNotifier extends Notifier<int> {
  @override
  build() {
    return 0;
  }

  void increase() {
    state++;
  }
}
