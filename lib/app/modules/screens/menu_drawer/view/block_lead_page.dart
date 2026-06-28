import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../routes/app_routes.dart';
import '../../../../widgets/list_body.dart';
import '../../common/controllers/calling_controller.dart';
import '../../common/model/calling_model.dart';
import '../controller/block_lead_controller.dart';


class BlockLeadPage extends StatelessWidget {
  const BlockLeadPage({super.key});

  @override
  Widget build(BuildContext context) {
    final BlockLeadController controller = Get.put(BlockLeadController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("Block Leads"),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.blockLeads.isEmpty) {
          return const Center(child: Text("No blocked leads found."));
        }

        return ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: controller.blockLeads.length,
          itemBuilder: (context, index) {
            var lead = controller.blockLeads[index];
            return GestureDetector(
              onTap: () {
                Get.toNamed(AppRoutes.callingScreen);
                Get.put(CallingScreenController()).leadsDetailsModel  =controller.blockLeads[index];
              },
              child: CustomListBody(
                title: lead.name!,
                date: lead.timestamp!,
              ),
            );
          },
          separatorBuilder: (context, index) {
            return const Divider(
              height: 15,
            );
          },
        );
      }),
    );
  }
}
