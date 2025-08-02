import 'package:flutter/material.dart';
import 'package:flutter_application_1/list_data/list_controller.dart';
import 'package:get/get.dart';

class MyWidget extends StatelessWidget {
  MyWidget({super.key});
  final ListController controller = Get.put(ListController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("List ")),
      body: Obx(() {
        if (controller.loading.value) {
          return Center(child: CircularProgressIndicator.adaptive());
        }
        if (controller.error.isNotEmpty) {
          return Center(child: Text(controller.error.value));
        }
        return ListView.builder(
          itemCount: controller.post.length,

          itemBuilder: (context, index) {
            final data = controller.post[index];
            return ListTile(
              splashColor: Colors.amber,
              shape: Border.all(color: Colors.black.withValues(alpha: 0.1)),
              title: Text(data.title),
              subtitle: Text(data.body),
              onTap: () => controller.movetotop(index),
            );
          },
        );
      }),
    );
  }
}
