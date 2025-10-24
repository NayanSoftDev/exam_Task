import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../garageController/garage_controller.dart';
import '../garage_widgets/garage_card_widget.dart';


class GarageListView extends StatelessWidget {
  final GarageController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('All Garages'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() => ListView.builder(
        padding: EdgeInsets.symmetric(vertical: 16),
        itemCount: controller.garages.length,
        itemBuilder: (context, index) {
          final garage = controller.garages[index];
          return GarageCardWidget(garage: garage);
        },
      )),
    );
  }
}