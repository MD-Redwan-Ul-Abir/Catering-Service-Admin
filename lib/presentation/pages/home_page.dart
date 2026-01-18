import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/counter_controller.dart';
import '../widgets/base_widget.dart';

class HomePage extends GetView<CounterController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseWidget(
      title: 'Home Page',
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Welcome to the Home Page',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            Obx(() => Text(
                  'Count: ${controller.count}',
                  style: Theme.of(context).textTheme.headlineMedium,
                )),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Get.toNamed('/detail'),
              child: const Text('Go to Detail Page'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: controller.increment,
              child: const Text('Increment Count'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: controller.reset,
              child: const Text('Reset Count'),
            ),
          ],
        ),
      ),
    );
  }
}