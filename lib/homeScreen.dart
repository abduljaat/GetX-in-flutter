import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_practice/counterController.dart';
import 'loginscreen.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CounterController controller = Get.put(CounterController());
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.amber, title: Text("GetX")),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Obx(
              () => Text("${controller.count}", style: TextStyle(fontSize: 32)),
            ),
          ),
          Center(
            child: ElevatedButton(onPressed:(){
              Get.to(Loginscreen());
              Get.snackbar(
                  "Hello",
                  "Login successful",
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.green,
                  colorText: Colors.white,
                  duration: Duration(seconds: 3),
                ); 
            },
            child: Text("login")),
          ),
        
        ],
      ),


      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
        FloatingActionButton(
        onPressed: controller.increment,
        child: Icon(Icons.add),
      ),
      SizedBox(height: 15,),
      FloatingActionButton(onPressed:(){
        controller.decrement();
      },
      child: Icon(Icons.remove),
      backgroundColor: Colors.red,
      ),

      ],
      ),
      
    
      
    );
  }
}
