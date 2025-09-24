import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../viewmodels/mcq_viewmodel.dart';
import 'content_flow_page.dart';

class McqScreen extends StatelessWidget {
  final McqViewModel controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255,60,90,189),
      body: SafeArea(
        child: Obx(() {
          if (controller.mcqFinished.value) {
            Future.microtask(() => Get.offAll(() => ContentFlowPage()));
          }

          if (controller.mcqList.isEmpty) {
            return const Center(child: CircularProgressIndicator(color: Colors.white));
          }

          final mcq = controller.mcqList[controller.currentQuestionIndex.value];

          return Container(
              margin: const EdgeInsets.all(16),

            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(
                color: Colors.white, // border color
                width: 2, // 2px border
              ),
              borderRadius: BorderRadius.circular(14), // 10px radius
            ),

              child:Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Container(


                child: Text(mcq.question,
                    style: const TextStyle(fontSize: 26, color: Colors.black),
                    textAlign: TextAlign.center),
              ),
              Expanded(
                child: GridView.builder(
                  key: ValueKey(controller.currentQuestionIndex.value),
                  padding: const EdgeInsets.all(20),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 20,
                    childAspectRatio: 4, // adjust height (try 2.5 → 3.0 → 3.5 to see)
                  ),
                  itemCount: mcq.options.length,
                  itemBuilder: (context, index) {
                    return Obx(() {
                      final isSelected = controller.selectedIndex.value == index;
                      final isCorrect = mcq.correctAnswerIndex == index;
                      final showAnswer = controller.isAnswerLocked.value;

                      Color bgColor = Colors.white;
                      Color textColor = Colors.black;

                      if (showAnswer) {
                        if (isCorrect) {
                          bgColor = Colors.green;
                          textColor = Colors.white;
                        } else if (isSelected && !isCorrect) {
                          bgColor = Colors.red;
                          textColor = Colors.white;
                        }
                      } else if (isSelected) {
                        bgColor = Colors.cyanAccent;
                        textColor = Colors.white;
                      }

                      return GestureDetector(
                        onTap: () {
                          controller.selectOption(index);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          constraints: const BoxConstraints(
                            minHeight: 30, // 🔥 force each option to have at least 60px height
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
                              Container(
                                width: 30,
                                height: 30,
                                decoration: const BoxDecoration(
                                  border: Border(
                                    right: BorderSide(
                                      color: Colors.white,
                                      width: 3,
                                    ),
                                  ),
                                ),
                                child: SizedBox(
                                  height: double.infinity,
                                  child: Container(
                                    width: 10,
                                    height: 10,
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.cyanAccent, width: 2),
                                      borderRadius: BorderRadius.circular(0),
                                    ),
                                    child: isSelected
                                        ? Center(
                                      child: Container(
                                        width: 10,
                                        height: 10,
                                        decoration: const BoxDecoration(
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
                    });
                  },
                ),
              ),

            ],
              ),
          );
        }),
      ),
    );
  }
}
