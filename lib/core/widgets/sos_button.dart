import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../services/call_service.dart';
import '../theme/app_colors.dart';

/// ปุ่ม SOS วงกลมแดง นิ่ง ไม่มีอนิเมชัน แตะเพื่อโทร 1669
class SosButton extends StatelessWidget {
  const SosButton({super.key, this.size = 190});
  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'ปุ่ม SOS โทรสายด่วนฉุกเฉิน 1669',
      child: GestureDetector(
        onTap: () {
          HapticFeedback.heavyImpact();
          CallService.call(context);
        },
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.red, AppColors.redDeep],
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.red.withValues(alpha: 0.35),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.35),
                  width: 2,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'SOS',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: size * 0.30,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 3,
                      height: 1.0,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.22),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.call, color: Colors.white, size: 14),
                        SizedBox(width: 5),
                        Text('1669',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
