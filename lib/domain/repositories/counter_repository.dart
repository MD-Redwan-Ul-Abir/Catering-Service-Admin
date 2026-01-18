import '../entities/counter_entity.dart';

abstract class CounterRepository {
  CounterEntity getCounter();
  void incrementCounter();
  void resetCounter();
}