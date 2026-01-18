import '../models/counter_data_model.dart';

abstract class CounterLocalDataSource {
  CounterDataModel getCounter();
  void saveCounter(CounterDataModel counter);
  void resetCounter();
}

// Simple in-memory implementation for demo purposes
class CounterLocalDataSourceImpl implements CounterLocalDataSource {
  CounterDataModel _counter = CounterDataModel(count: 0);

  @override
  CounterDataModel getCounter() {
    return _counter;
  }

  @override
  void saveCounter(CounterDataModel counter) {
    _counter = counter;
  }

  @override
  void resetCounter() {
    _counter = CounterDataModel(count: 0);
  }
}