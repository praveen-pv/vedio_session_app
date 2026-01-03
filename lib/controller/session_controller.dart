import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/session_model.dart';

class SessionController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  RxList<SessionModel> sessions = <SessionModel>[].obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchSessions();
  }

  void fetchSessions() async {
    try {
      isLoading.value = true;

      QuerySnapshot snapshot =
      await _firestore.collection('sessions').get();

      List<SessionModel> tempList = snapshot.docs.map((doc) {
        return SessionModel.fromFirestore(
          doc.id,
          doc.data() as Map<String, dynamic>,
        );
      }).toList();

      sessions.assignAll(tempList);
    } catch (e) {
      if (kDebugMode) {
        print("Error fetching sessions: $e");
      }
    } finally {
      isLoading.value = false;
    }
  }


  Future<void> joinSession(SessionModel session) async {
    await _firestore.collection('sessions').doc(session.id).update({
      'status': 'ongoing',
    });
  }


  Future<void> endSession(SessionModel session, int durationInSeconds) async {
    await _firestore.collection('sessions').doc(session.id).update({
      'status': 'completed',
      'duration': durationInSeconds,
    });

    fetchSessions(); // refresh list
  }


}
