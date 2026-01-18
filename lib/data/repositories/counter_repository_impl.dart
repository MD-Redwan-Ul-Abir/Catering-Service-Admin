import '../../domain/entities/counter_entity.dart';
import '../../domain/repositories/counter_repository.dart';
import '../datasources/counter_local_datasource.dart';
import '../models/counter_data_model.dart';

class CounterRepositoryImpl implements CounterRepository {
  final CounterLocalDataSource dataSource;

  CounterRepositoryImpl(this.dataSource);

  @override
  CounterEntity getCounter() {
    final counterDataModel = dataSource.getCounter();
    return CounterEntity(counterDataModel.count);
  }

  @override
  void incrementCounter() {
    final currentCounter = dataSource.getCounter();
    final newCounter = CounterDataModel(count: currentCounter.count + 1);
    dataSource.saveCounter(newCounter);
  }

  @override
  void resetCounter() {
    dataSource.resetCounter();
  }
}