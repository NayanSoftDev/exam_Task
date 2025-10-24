import 'package:get/get.dart';
import '../../features/home/acView/views/ac_repair_view.dart';
import '../../features/home/customerSupportView/view/help_support_view.dart';
import '../../features/home/services views/views/service_view_screen.dart';
import '../../features/home/spare_parts view/views/spare_parts_view.dart';
import '../../features/home/views/home_screen/home_view.dart';

class AppRoutes {
  static const String home = '/';
  static const String service = '/service';
  static const String spareParts = '/spare-parts';
  static const String support = '/support';
  static const String profile = '/profile';
  static const String acRepair = '/ac-repair';
  static const String serviceBooking = '/service-booking';

  static final routes = [
    GetPage(name: home, page: () => HomeView()),
    GetPage(name: service, page: () => ServiceBookingView()),
    GetPage(name: spareParts, page: () => SparePartsView()),
    GetPage(name: support, page: () => HelpSupportView()),
    GetPage(name: acRepair, page: () => ACRepairView()),
    GetPage(name: serviceBooking, page: () => ServiceBookingView()),
  ];
}