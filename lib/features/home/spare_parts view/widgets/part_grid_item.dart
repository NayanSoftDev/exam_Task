// import 'package:flutter/material.dart';
// import '../../../core/models/part_model.dart';
// import '../../../core/theme/app_theme.dart';
//
//
// class PartGridItem extends StatelessWidget {
//   final PartModel part;
//
//   const PartGridItem({super.key, required this.part});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.1),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             height: 120,
//             width: double.infinity,
//             decoration: BoxDecoration(
//               color: AppTheme.backgroundColor,
//               borderRadius: const BorderRadius.only(
//                 topLeft: Radius.circular(12),
//                 topRight: Radius.circular(12),
//               ),
//             ),
//             child: Center(
//               child: Text(
//                 _getCategoryIcon(part.category),
//                 style: const TextStyle(fontSize: 40),
//               ),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   part.name,
//                   style: AppTheme.bodyText1.copyWith(
//                     fontWeight: FontWeight.w600,
//                   ),
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   part.description,
//                   style: AppTheme.bodyText2,
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 const SizedBox(height: 8),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       '\$${part.price}',
//                       style: AppTheme.headline2.copyWith(
//                         color: AppTheme.primaryColor,
//                       ),
//                     ),
//                     Row(
//                       children: [
//                         Icon(Icons.star, color: AppTheme.ratingColor, size: 16),
//                         const SizedBox(width: 4),
//                         Text(
//                           part.rating.toString(),
//                           style: AppTheme.bodyText2,
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   String _getCategoryIcon(String category) {
//     switch (category.toLowerCase()) {
//       case 'engine':
//         return '🔧';
//       case 'body':
//         return '🚗';
//       case 'brakes':
//         return '🛑';
//       case 'electric':
//         return '⚡';
//       case 'fluids':
//         return '🛢️';
//       case 'tools':
//         return '🛠️';
//       case 'safety':
//         return '🛡️';
//       default:
//         return '🛠️';
//     }
//   }
// }