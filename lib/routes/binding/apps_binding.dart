import 'package:get/get.dart';
import '../../features/home/acView/acRepairController/ac_repair_controller.dart';
import '../../features/home/callConfireVIew/controller/call_confirm_controller.dart';
import '../../features/home/spare_parts view/controllers/spare_parts_controller.dart';
import '../../features/home/views/garageController/garage_controller.dart';
import '../../features/home/views/home_screen/home controller/home_controllers.dart';
import '../../features/home/customerSupportView/controllers/help_support_controller.dart';
import '../../features/home/services views/services_controller/service_booking_controller.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => GarageController());
    Get.lazyPut(() => ServiceBookingController());
    Get.lazyPut(() => ACRepairController());
    Get.lazyPut(() => CallConfirmController());
    Get.lazyPut(() => HelpSupportController());
    Get.lazyPut(() => SparePartsController());
  }
}