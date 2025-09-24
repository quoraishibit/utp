import 'package:get/get.dart';
import '../models/mcq.dart';
import '../services/api_service.dart';

class McqViewModel extends GetxController {
  var mcqList = <Mcq>[].obs;
  var currentQuestionIndex = 0.obs;
  var selectedIndex = (-1).obs;
  var isAnswerLocked = false.obs;
  var mcqFinished = false.obs;
  var isLoading = true.obs;

  String contentTitle = '';
  String videoUrl = '';
  int contentId = 0;
  int userId = 0;
  var primaryPhone = "".obs;

  Future<void> fetchContent() async {
    try {
      isLoading.value = true;
      final data = await ApiService.fetchContent(primaryPhone.value);

      if (data['status'] == "success") {
        contentTitle = data['data']['content']['title'] ?? '';
        videoUrl = data['data']['content']['video_url'] ?? '';
        contentId = int.tryParse(data['data']['content']['content_id']?.toString() ?? '0') ?? 0;

        mcqList.value = (data['data']['questions'] as List? ?? []).map((q) {
          final answers = q['answers'] as List? ?? [];
          final correctIndex = answers.indexWhere((a) => a['correct'] == "1");
          return Mcq(
            question: q['question_title'] ?? '',
            options: answers.map((a) => a['answer']?.toString() ?? '').toList(),
            correctAnswerIndex: correctIndex,
          );
        }).toList();
      } else {
        mcqList.value = [];
      }
    } catch (e) {
      mcqList.value = [];
    } finally {
      isLoading.value = false;
      currentQuestionIndex.value = 0;
      selectedIndex.value = -1;
      isAnswerLocked.value = false;
      mcqFinished.value = false;
    }
  }

  void selectOption(int index) {
    if (isAnswerLocked.value) return;
    selectedIndex.value = index;
    isAnswerLocked.value = true;

    final isCorrect = index == mcqList[currentQuestionIndex.value].correctAnswerIndex;
    ApiService.submitSurvey(userId, contentId, isCorrect);

    Future.delayed(const Duration(seconds: 5), nextQuestion);
  }

  void nextQuestion() {
    if (currentQuestionIndex.value < mcqList.length - 1) {
      currentQuestionIndex.value++;
      selectedIndex.value = -1;
      isAnswerLocked.value = false;
    } else {
      mcqFinished.value = true;
    }
  }
}
