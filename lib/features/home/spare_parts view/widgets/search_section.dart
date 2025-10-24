// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../core/theme/app_theme.dart';
//
// import '../controllers/home_controllers.dart';
//
// class SearchSection extends StatelessWidget {
//   final HomeController controller = Get.find();
//
//   SearchSection({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.green,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             'Find Car Services Near You',
//             style: AppTheme.headline2.copyWith(color: AppTheme.primaryColor),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             'Emergency repairs, maintenance & more',
//             style: AppTheme.bodyText2,
//           ),
//           const SizedBox(height: 16),
//           Container(
//             decoration: BoxDecoration(
//               color: Colors.grey.shade50,
//               borderRadius: BorderRadius.circular(12),
//               border: Border.all(color: Colors.grey.shade200),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey.withOpacity(0.1),
//                   blurRadius: 8,
//                   offset: const Offset(0, 2),
//                 ),
//               ],
//             ),
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               children: [
//                 // Model Selection
//                 Row(
//                   children: [
//                     // Model Selection - Expanded ব্যবহার করে equal width দিবে
//                     Expanded(
//                       child: Container(
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(8),
//                           border: Border.all(color: Colors.grey.shade300),
//                         ),
//                         child: TextField(
//                           decoration: InputDecoration(
//                             hintText: 'Select model',
//                             border: InputBorder.none,
//                             contentPadding: const EdgeInsets.symmetric(horizontal: 16),
//                             suffixIcon: Icon(Icons.arrow_drop_down, color: Colors.grey.shade600),
//                           ),
//                         ),
//                       ),
//                     ),
//
//                     const SizedBox(width: 12), // মধ্যেকার gap
//
//                     // Category Search - Expanded ব্যবহার করে equal width দিবে
//                     Expanded(
//                       child: Container(
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(8),
//                           border: Border.all(color: Colors.grey.shade300),
//                         ),
//                         child: TextField(
//                           decoration: InputDecoration(
//                             hintText: 'Category...',
//                             border: InputBorder.none,
//                             contentPadding: const EdgeInsets.symmetric(horizontal: 16),
//                             suffixIcon: Icon(Icons.arrow_drop_down, color: Colors.grey.shade600),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 16),
//
//                 // Search Button
//                 SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     onPressed: () {},
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: AppTheme.primaryColor,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                       elevation: 2,
//                     ),
//                     child: Text('Search parts', style: AppTheme.buttonText),
//                   ),
//                 ),
//               ],
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }