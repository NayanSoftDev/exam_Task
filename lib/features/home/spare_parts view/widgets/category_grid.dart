// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../core/theme/app_theme.dart';
// import '../controllers/home_controllers.dart';
//
// class CategoryGrid extends StatelessWidget {
//   final HomeController controller = Get.find();
//
//   CategoryGrid({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return GridView.builder(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 4,
//         crossAxisSpacing: 8,
//         mainAxisSpacing: 8,
//         childAspectRatio: 1.0,
//       ),
//       itemCount: controller.categories.length,
//       itemBuilder: (context, index) {
//         final category = controller.categories[index];
//
//         return Obx(() {
//           final isSelected = controller.selectedCategoryIndex.value == index;
//
//           return GestureDetector(
//             onTap: () {
//               controller.updateSelectedCategory(category['name']!, index);
//             },
//             child: Container(
//               decoration: BoxDecoration(
//                 color: isSelected ? AppTheme.primaryColor : Colors.white,
//                 borderRadius: BorderRadius.circular(8),
//                 border: Border.all(
//                   color: isSelected ? AppTheme.primaryColor : Colors.grey.shade300,
//                 ),
//                 boxShadow: isSelected ? [
//                   BoxShadow(
//                     color: AppTheme.primaryColor.withOpacity(0.3),
//                     blurRadius: 8,
//                     offset: const Offset(0, 2),
//                   ),
//                 ] : null,
//               ),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     category['icon']!,
//                     style: TextStyle(
//                       fontSize: 20,
//                       color: isSelected ? Colors.white : AppTheme.textPrimary,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     category['name']!,
//                     style: AppTheme.bodyText2.copyWith(
//                       fontSize: 10,
//                       color: isSelected ? Colors.white : AppTheme.textSecondary,
//                       fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
//                     ),
//                     textAlign: TextAlign.center,
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                 ],
//               ),
//             ),
//           );
//         });
//       },
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/spare_parts_controller.dart';

class CategoryGridWidget extends StatelessWidget {
  final SparePartsController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.9,
        ),
        itemCount: controller.categories.length,
        itemBuilder: (context, index) {
          final category = controller.categories[index];
          return GestureDetector(
            onTap: () {
              controller.updateCategory(category.name);
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    category.icon,
                    style: TextStyle(fontSize: 24),
                  ),
                  SizedBox(height: 8),
                  Text(
                    category.name,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
