import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../viewmodels/mcq_viewmodel.dart';
import 'content_flow_page.dart';

class McqScreen extends StatelessWidget {
  final McqViewModel controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Obx(() {
          if (controller.mcqFinished.value) {
            Future.microtask(() => Get.offAll(() => ContentFlowPage()));
          }

          if (controller.mcqList.isEmpty) {
            return const Center(child: CircularProgressIndicator(color: Colors.white));
          }

          final mcq = controller.mcqList[controller.currentQuestionIndex.value];

          return Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                color: Colors.blue.shade900,
                child: Text(mcq.question,
                    style: const TextStyle(fontSize: 26, color: Colors.white),
                    textAlign: TextAlign.center),
              ),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(20),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 20,
                    childAspectRatio: 2.5,
                  ),
                  itemCount: mcq.options.length,
                  itemBuilder: (context, index) {
                    final isSelected = controller.selectedIndex.value == index;
                    final isCorrect = mcq.correctAnswerIndex == index;
                    final showAnswer = controller.isAnswerLocked.value;

                    Color bgColor = Colors.white;
                    Color textColor = Colors.black; // default

                    if (showAnswer) {
                      if (isCorrect) textColor = Colors.white;
                      if (isSelected && !isCorrect) textColor = Colors.white;
                    } else if (isSelected) {
                      textColor = Colors.white;
                    }


                    return GestureDetector(
                      onTap: () {
                        if (controller.isAnswerLocked.value) return;
                        controller.selectOption(index);
                        controller.isAnswerLocked.value = true;
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          color: bgColor,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.cyanAccent, width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: bgColor.withOpacity(0.6),
                              blurRadius: 6,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            // Right-border container matching AnimatedContainer height
                            Container(
                              decoration: BoxDecoration(
                                border: Border(
                                  right: BorderSide(
                                    color: Colors.white, // right side border color
                                    width: 3, // border width
                                  ),
                                ),
                              ),
                              child: SizedBox(
                                height: double.infinity, // stretch vertically
                                child: Container(
                                  width: 24,
                                  height: 24,
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.cyanAccent, width: 2),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: controller.selectedIndex.value == index
                                      ? Center(
                                    child: Container(
                                      width: 12,
                                      height: 12,
                                      decoration: BoxDecoration(
                                        color: Colors.cyanAccent,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  )
                                      : null,
                                ),
                              ),
                            ),

                            const SizedBox(width: 12),
                            // Option text
                            Expanded(
                              child: Text(
                                mcq.options[index],
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: textColor,
                                ),
                                textAlign: TextAlign.left,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );

                  },
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
