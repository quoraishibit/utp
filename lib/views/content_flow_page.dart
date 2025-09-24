import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../viewmodels/mcq_viewmodel.dart';
import 'video_player_screen.dart';
import 'mcq_screen.dart';
import 'video_player_screen.dart' as video;
import 'mcq_screen.dart' as mcq;


class ContentFlowPage extends StatelessWidget {
  final McqViewModel controller = Get.find();

  @override
  Widget build(BuildContext context) {
    controller.fetchContent();

    return Scaffold(
      backgroundColor: Colors.black,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator(color: Colors.white));
        }

        if (controller.videoUrl.isEmpty) {
          return const Center(child: Text("🎉 কোনো ভিডিও নেই", style: TextStyle(color: Colors.white)));
        }

        return video.VideoPlayerScreen(
          videoUrl: controller.videoUrl,
          onVideoEnd: () => Get.off(() => mcq.McqScreen()),
        );

      }),
    );
  }
}
