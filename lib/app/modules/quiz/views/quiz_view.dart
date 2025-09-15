import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/quiz_controller.dart';

class QuizView extends GetView<QuizController> {
  const QuizView({super.key});

  @override
  Widget build(BuildContext context) {
    QuizController controller = QuizController();
    // late var question ;
    return Scaffold(
      appBar: AppBar(title: const Text('QuizView'), centerTitle: true),
      body: Obx(() {
        return Center(
          child:
              controller.result.isEmpty
                  ? ElevatedButton(
                    onPressed: () {
                      controller.apiCall();
                    },
                    child: Text("Start"),
                  )
                  : Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(15),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              (controller.currentQuestionIndex.value + 1)
                                  .toString(),
                            ),
                            Text(
                              controller.result[controller
                                  .currentQuestionIndex
                                  .value]['question'],
                            ),
                            SizedBox(height: 20),

                            ...[
                              controller.result[controller
                                  .currentQuestionIndex
                                  .value]['correct_answer'],
                              ...controller.result[controller
                                  .currentQuestionIndex
                                  .value]['incorrect_answers'],
                            ].map((answer) {
                              return RadioListTile(
                                value: answer,
                                title: Text(answer),
                                groupValue:
                                    controller.result[controller
                                        .currentQuestionIndex
                                        .value]['selected_answer'],
                                onChanged: (value) {
                                  controller.result[controller
                                          .currentQuestionIndex
                                          .value]['selected_answer'] =
                                      value;
                                  controller.selected.value = value;
                                  controller.result.refresh();
                                },
                              );
                            }),
                          ],
                        ),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ElevatedButton(
                            onPressed: () {
                              if (controller.currentQuestionIndex.value > 0) {
                                controller.currentQuestionIndex - 1;
                              }
                            },
                            child: Text("Back"),
                          ),

                          ElevatedButton(
                            onPressed: () {
                              if (controller.currentQuestionIndex.value < 9) {
                                controller.currentQuestionIndex + 1;
                              }
                            },
                            child: Text("Next"),
                          ),
                        ],
                      ),
                    ],
                  ),
        );
      }),
    );
  }
}
