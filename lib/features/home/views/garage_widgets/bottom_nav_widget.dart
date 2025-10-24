import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CarvedBottomNavWidget extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CarvedBottomNavWidget({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 85,
      child: Stack(
        children: [
          // Curved Background
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: CustomPaint(
              size: Size(MediaQuery.of(context).size.width, 70),
              painter: CarvedNavigationPainter(),
            ),
          ),

          // Navigation Items
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem('Service', Icons.build_outlined, 0),
                _buildNavItem('Spare Parts', Icons.inventory_2_outlined, 1),
                _buildNavItem('Home', Icons.home, 2),
                _buildNavItem('Support', Icons.support_agent_outlined, 3),
                _buildNavItem('Profile', Icons.person_outline, 4),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(String title, IconData icon, int index) {
    final isSelected = currentIndex == index;
    return GestureDetector(
      onTap: () => onTap(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: Duration(milliseconds: 300),
            width: isSelected ? 50 : 40,
            height: isSelected ? 50 : 40,
            decoration: BoxDecoration(
              color: isSelected ? Color(0xFF2563EB) : Colors.transparent,
              shape: BoxShape.circle,
              border: isSelected ? null : Border.all(
                color: Colors.grey.shade300,
                width: 1.5,
              ),
              boxShadow: isSelected ? [
                BoxShadow(
                  color: Color(0xFF2563EB).withOpacity(0.3),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ] : null,
            ),
            child: Icon(
              icon,
              color: isSelected ? Colors.white : Colors.grey.shade600,
              size: isSelected ? 24 : 20,
            ),
          ),
          SizedBox(height: 6),
          Text(
            title,
            style: TextStyle(
              fontSize: 10,
              color: isSelected ? Color(0xFF2563EB) : Colors.grey.shade600,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class CarvedNavigationPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, 8);

    final path = Path()
      ..moveTo(0, size.height)
      ..lineTo(0, 25)
      ..quadraticBezierTo(size.width * 0.1, 0, size.width * 0.2, 0)
      ..lineTo(size.width * 0.8, 0)
      ..quadraticBezierTo(size.width * 0.9, 0, size.width, 25)
      ..lineTo(size.width, size.height)
      ..close();

    canvas.drawPath(path, paint);

    // Top border for better definition
    final borderPaint = Paint()
      ..color = Colors.grey.shade200
      ..style = PaintingStyle.stroke
      ..strokeWidth= 0.5;

    canvas.drawPath(path, borderPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}