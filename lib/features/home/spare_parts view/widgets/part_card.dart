// import 'package:flutter/material.dart';
//
// import '../../../core/models/part_model.dart';
// import '../../../core/theme/app_theme.dart';
// class PartCard extends StatelessWidget {
//   final PartModel part;
//
//   const PartCard({super.key, required this.part});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 140, // Reduced from 160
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
//             height: 100, // Reduced from 120
//             decoration: BoxDecoration(
//               color: AppTheme.backgroundColor,
//               borderRadius: const BorderRadius.only(
//                 topLeft: Radius.circular(12),
//                 topRight: Radius.circular(12),
//               ),
//             ),
//             child: Center(
//               child: Text(
//                 '🛠️',
//                 style: TextStyle(fontSize: 32), // Reduced from 40
//               ),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8), // Reduced from 12
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   part.name,
//                   style: AppTheme.bodyText1.copyWith(
//                     fontWeight: FontWeight.w600,
//                     fontSize: 14, // Reduced
//                   ),
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 const SizedBox(height: 2), // Reduced from 4
//                 Text(
//                   part.description,
//                   style: AppTheme.bodyText2.copyWith(fontSize: 12), // Reduced
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 const SizedBox(height: 6), // Reduced from 8
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       '\$${part.price}',
//                       style: AppTheme.headline2.copyWith(
//                         color: AppTheme.primaryColor,
//                         fontSize: 16, // Reduced
//                       ),
//                     ),
//                     Row(
//                       children: [
//                         Icon(Icons.star, color: AppTheme.ratingColor, size: 14), // Reduced
//                         const SizedBox(width: 2), // Reduced from 4
//                         Text(
//                           part.rating.toString(),
//                           style: AppTheme.bodyText2.copyWith(fontSize: 12), // Reduced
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
// }



import 'package:flutter/material.dart';
import '../controllers/spare_parts_controller.dart';

class PartsCardWidget extends StatelessWidget {
  final SparePart part;

  const PartsCardWidget({Key? key, required this.part}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      margin: EdgeInsets.only(right: 12),
      padding: EdgeInsets.all(12),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image Placeholder
          Container(
            height: 80,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.inventory_2, color: Colors.grey.shade400, size: 40),
          ),

          SizedBox(height: 8),

          // Product Name
          Text(
            part.name,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),

          // Product Description
          Text(
            part.description,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),

          SizedBox(height: 4),

          // Price and Rating
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '\$${part.price.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.shade700,
                ),
              ),
              Row(
                children: [
                  Icon(Icons.star, color: Colors.amber, size: 14),
                  SizedBox(width: 2),
                  Text(
                    part.rating.toString(),
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

