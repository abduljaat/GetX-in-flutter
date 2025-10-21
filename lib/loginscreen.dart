import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_practice/counterController.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  final CounterController controller = Get.find<CounterController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Obx(() => Text("${controller.count}", style: TextStyle(fontSize: 32)),),
          Center(
            child: ElevatedButton(
              onPressed: () {
                Get.back();
                Get.snackbar(
                  "Hello",
                  "Logout successful",
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.green,
                  colorText: Colors.white,
                  duration: Duration(seconds: 3),
                );
              },

              child: Text("Back"),
            ),
          ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {
              controller.increment();
              Get.snackbar(
                "Hello",
                "Number is increasing ",
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.amber,
                colorText: Colors.black,
                duration: Duration(seconds: 1),
              );
            },

            child: Icon(Icons.add),
          ),
          SizedBox(height: 15),
          FloatingActionButton(
            onPressed: () {
              controller.decrement();
              Get.snackbar(
                "Hello",
                "Number is decreasing ",
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.amber,
                colorText: Colors.black,
                duration: Duration(seconds: 1),
              );
            },

            child: Icon(Icons.remove),
            backgroundColor: Colors.pink,
          ),
        ],
      ),
    );
  }
}
