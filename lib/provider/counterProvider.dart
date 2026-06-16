import 'package:flutter_riverpod/flutter_riverpod.dart';

class Counterprovider extends Notifier<int> {
  @override
  int build() {
    return 0;
  }

  void increament()
  {
     state++;
  }

  void decrement()
  {
    state--;
  }

  void reset()
  {
    state=0;
  }
}

