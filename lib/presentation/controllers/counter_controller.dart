import 'package:get/get.dart';
import '../../domain/usecases/counter_usecases.dart';

class CounterController extends GetxController {
  final GetCounterUseCase getCounterUseCase;
  final IncrementCounterUseCase incrementCounterUseCase;
  final ResetCounterUseCase resetCounterUseCase;

  CounterController({
    required this.getCounterUseCase,
    required this.incrementCounterUseCase,
    required this.resetCounterUseCase,
  });

  final _counter = 0.obs;

  int get count => _counter.value;

  @override
  void onInit() {
    super.onInit();
    _loadCounter();
  }

  void _loadCounter() {
    final counterEntity = getCounterUseCase();
    _counter.value = counterEntity.count;
  }

  void increment() {
    incrementCounterUseCase();
    _loadCounter(); // Reload to get the updated value
    update();
  }

  void reset() {
    resetCounterUseCase();
    _loadCounter(); // Reload to get the reset value
    update();
  }
}