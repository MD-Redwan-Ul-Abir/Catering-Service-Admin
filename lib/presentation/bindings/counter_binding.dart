import 'package:get/get.dart';
import '../../data/datasources/counter_local_datasource.dart';
import '../../data/repositories/counter_repository_impl.dart';
import '../../domain/repositories/counter_repository.dart';
import '../../domain/usecases/counter_usecases.dart';
import '../controllers/counter_controller.dart';

class CounterBinding extends Bindings {
  @override
  void dependencies() {
    // Data source
    Get.lazyPut<CounterLocalDataSource>(() => CounterLocalDataSourceImpl());

    // Repository
    Get.lazyPut<CounterRepository>(() => CounterRepositoryImpl(
          Get.find<CounterLocalDataSource>(),
        ));

    // Use cases
    Get.lazyPut(() => GetCounterUseCase(Get.find()));
    Get.lazyPut(() => IncrementCounterUseCase(Get.find()));
    Get.lazyPut(() => ResetCounterUseCase(Get.find()));

    // Controller
    Get.lazyPut(() => CounterController(
          getCounterUseCase: Get.find(),
          incrementCounterUseCase: Get.find(),
          resetCounterUseCase: Get.find(),
        ));
  }
}