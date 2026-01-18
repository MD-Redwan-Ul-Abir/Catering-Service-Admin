import '../entities/counter_entity.dart';
import '../repositories/counter_repository.dart';

class GetCounterUseCase {
  final CounterRepository repository;

  GetCounterUseCase(this.repository);

  CounterEntity call() {
    return repository.getCounter();
  }
}

class IncrementCounterUseCase {
  final CounterRepository repository;

  IncrementCounterUseCase(this.repository);

  void call() {
    repository.incrementCounter();
  }
}

class ResetCounterUseCase {
  final CounterRepository repository;

  ResetCounterUseCase(this.repository);

  void call() {
    repository.resetCounter();
  }
}