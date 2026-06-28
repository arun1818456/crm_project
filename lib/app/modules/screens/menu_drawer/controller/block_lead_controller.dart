import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../common/model/calling_model.dart';

class BlockLeadController extends GetxController {
  var blockLeads = <LeadsDetailsModel>[].obs; // Observable list for blocked leads
  var isLoading = true.obs; // Observable loading state

  @override
  void onInit() {
    fetchBlockedLeads(); // Fetch blocked leads when controller is initialized
    super.onInit();
  }

  Future<void> fetchBlockedLeads() async {
    try {
      isLoading(true); // Set loading state
      final QuerySnapshot snapshot = await FirebaseFirestore.instance.collection('block_leads').get();

      // Map Firestore documents to LeadsDetailsModel instances
      blockLeads.value = snapshot.docs.map((doc) {
        return LeadsDetailsModel.fromJson(doc.data() as Map<String, dynamic>);
      }).toList();
    } catch (e) {
      print("Error fetching blocked leads: $e");
      // Handle the error accordingly
    } finally {
      isLoading(false); // Set loading state to false
    }
  }

}
