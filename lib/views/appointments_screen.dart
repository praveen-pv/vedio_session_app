import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_session_app/views/video_call_screen.dart';
import '../controller/session_controller.dart';
import '../utils/permission_helper.dart';

class AppointmentsScreen extends StatelessWidget {
  AppointmentsScreen({super.key});

  final SessionController controller = Get.put(SessionController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F7FB),
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: const Color(0xff2196F3),
        foregroundColor: Colors.white,
        title: const Text(
          'Session Connect',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 22,
          ),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(18),
          ),
        ),


        actions: [

          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: Colors.white,
              child: Icon(
                Icons.notifications_none,
                color: const Color(0xff2196F3),
              ),
            ),
          ),



        ],
      ),


      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.sessions.isEmpty) {
          return const Center(child: Text("No sessions found"));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.sessions.length,
          itemBuilder: (context, index) {
            final session = controller.sessions[index];
            final bool canJoin = session.status == "upcoming";

            return Container(
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.white,
                    Colors.blue.withOpacity(0.04),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [

                    Container(
                      width: 6,
                      decoration: BoxDecoration(
                        color: session.status == "ongoing"
                            ? Colors.orange
                            : session.status == "completed"
                            ? Colors.green
                            : Colors.blue,
                        borderRadius: const BorderRadius.horizontal(
                          left: Radius.circular(16),
                        ),
                      ),
                    ),

                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              session.title,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 10),

                            Row(
                              children: [
                                const Icon(Icons.schedule,
                                    size: 16, color: Colors.grey),
                                const SizedBox(width: 6),
                                Text("Time: ${session.time}"),
                              ],
                            ),
                            const SizedBox(height: 6),

                            Row(
                              children: [
                                const Icon(Icons.circle, size: 10),
                                const SizedBox(width: 6),
                                Text(
                                  "Status: ${session.status.capitalizeFirst}",
                                  style: TextStyle(
                                    color: session.status == "ongoing"
                                        ? Colors.orange
                                        : session.status == "completed"
                                        ? Colors.green
                                        : Colors.blue,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 14),

                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                  onPressed: canJoin
                                      ? () async {

                                    final granted =
                                    await PermissionHelper.requestCameraAndMic();

                                    if (!granted) {
                                      Get.snackbar(
                                        "Permission Required",
                                        "Camera and Microphone permission are required to join session",
                                        snackPosition: SnackPosition.BOTTOM,
                                      );
                                      return;
                                    }


                                    await controller.joinSession(session);


                                    Get.to(() => VideoCallScreen(session: session));
                                  }
                                      : null,


                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                  canJoin ? Colors.blue : Colors.grey.shade300,
                                  foregroundColor:
                                  canJoin ? Colors.white : Colors.black45,
                                  elevation: 0,
                                  padding:
                                  const EdgeInsets.symmetric(vertical: 14),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: Text(
                                  canJoin
                                      ? "Join Session"
                                      : "Session ${session.status}",
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );


          },
        );
      }),
    );
  }
}
