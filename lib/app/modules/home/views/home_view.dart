import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:quiz_app/app/modules/quiz/views/quiz_view.dart';
import 'package:quiz_app/app/routes/app_pages.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    HomeController controller = HomeController();
    return Scaffold(
      appBar: AppBar(title: const Text('Welcome To Quizz'), centerTitle: true),
      bottomNavigationBar: BottomAppBar(
        child: ElevatedButton(
          onPressed: () {
            if (controller.userName.text.isNotEmpty) {
              // Get.toNamed(Routes.QUIZ);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => QuizView()),
              );
            }else{

            }
          },
          child: Text("Next"),
        ),
      ),
      body: Center(
        child: Column(
          children: [
            const Text(
              'Please Enter Your name',
              style: TextStyle(fontSize: 20),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: TextField(controller: controller.userName),
            ),
          ],
        ),
      ),
    );
  }
}
