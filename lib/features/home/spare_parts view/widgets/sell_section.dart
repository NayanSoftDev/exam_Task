// import 'package:flutter/material.dart';
//
// import '../../../core/theme/app_theme.dart';
//
// class SellSection extends StatelessWidget {
//   const SellSection({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: AppTheme.primaryColor.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: AppTheme.primaryColor.withOpacity(0.3)),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             'Have Spare Parts to Sell?',
//             style: AppTheme.headline2.copyWith(color: AppTheme.primaryColor),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             'List your car parts in just a few steps and connect with customers directly from the app.',
//             style: AppTheme.bodyText2,
//           ),
//           const SizedBox(height: 16),
//           SizedBox(
//             width: double.infinity,
//             child: ElevatedButton(
//               onPressed: () {},
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: AppTheme.primaryColor,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 padding: const EdgeInsets.symmetric(vertical: 12),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text('Sell Now', style: AppTheme.buttonText),
//                   const SizedBox(width: 8),
//                   const Icon(Icons.arrow_forward, color: Colors.white, size: 16),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }