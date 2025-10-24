import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/call_confirm_controller.dart';

class ConfirmCallDialog extends StatelessWidget {
  final String garageName;
  final String garagePhone;

  const ConfirmCallDialog({
    Key? key,
    required this.garageName,
    required this.garagePhone,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final CallConfirmController controller = Get.put(CallConfirmController());

    // Set garage info when dialog opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.setGarageInfo(garageName, garagePhone);
    });

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: _buildDialogContent(controller),
    );
  }

  Widget _buildDialogContent(CallConfirmController controller) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Title
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.phone, color: Colors.black87, size: 30), // উপরের আইকন
              SizedBox(height: 8), // আইকন ও টেক্সটের মধ্যে ফাঁকা
              Text(
                'Confirm Call?',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),

          SizedBox(height: 16),

          // Description
          Obx(() => Text(
            "You're about to call ${controller.selectedGarageName.value}",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade700,
              height: 1.4,
            ),
          )),


          SizedBox(height: 32),

          // Buttons Row
          Row(
            children: [
              // Cancel Button
              Expanded(
                child: Container(
                  height: 48,
                  child: OutlinedButton(
                    onPressed: controller.cancelCall,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.grey.shade700,
                      side: BorderSide(color: Colors.red.shade400),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Cancel',
                      style: TextStyle(color: Colors.red,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(width: 16),

              // Call Now Button
              Expanded(
                child: Container(
                  height: 48,
                  child: ElevatedButton(
                    onPressed: controller.makeCall,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade600,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 2,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.phone, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'Call Now',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}