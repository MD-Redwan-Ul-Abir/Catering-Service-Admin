import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/counter_controller.dart';
import '../widgets/base_widget.dart';

class DetailPage extends GetView<CounterController> {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseWidget(
      title: 'Detail Page',
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'This is the Detail Page',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            Obx(() => Text(
                  'Current Count: ${controller.count}',
                  style: Theme.of(context).textTheme.headlineMedium,
                )),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Get.back(),
              child: const Text('Go Back to Home'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Get.offAllNamed('/'),
              child: const Text('Go to Home (Clear Stack)'),
            ),
          ],
        ),
      ),
    );
  }
}