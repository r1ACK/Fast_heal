import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../services/call_service.dart';
import '../theme/app_colors.dart';

/// ปุ่ม SOS วงกลมใหญ่ มีคลื่นแดงแผ่ออกเป็นจังหวะ กดแล้วย่อตัวและสั่น
class SosButton extends StatefulWidget {
  const SosButton({super.key, this.size = 180});
  final double size;

  @override
  State<SosButton> createState() => _SosButtonState();
}

class _SosButtonState extends State<SosButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  )..repeat();

  bool _pressed = false;

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  void _setPressed(bool v) => setState(() => _pressed = v);

  @override
  Widget build(BuildContext context) {
    final s = widget.size;
    final box = s + 90; // พื้นที่ให้คลื่นแผ่ออก

    return Semantics(
      button: true,
      label: 'ปุ่ม SOS โทรสายด่วนฉุกเฉิน 1669',
      child: SizedBox(
        width: box,
        height: box,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // คลื่น 3 วง เหลื่อมเฟสกัน
            RepaintBoundary(
              child: AnimatedBuilder(
                animation: _pulse,
                builder: (_, __) => Stack(
                  alignment: Alignment.center,
                  children: [
                    for (var i = 0; i < 3; i++)
                      _ring((_pulse.value + i / 3) % 1, s, box),
                  ],
                ),
              ),
            ),
            GestureDetector(
              onTapDown: (_) => _setPressed(true),
              onTapCancel: () => _setPressed(false),
              onTapUp: (_) => _setPressed(false),
              onTap: () {
                HapticFeedback.heavyImpact();
                CallService.call(context);
              },
              child: AnimatedScale(
                scale: _pressed ? 0.94 : 1,
                duration: const Duration(milliseconds: 120),
                child: _core(s),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _ring(double t, double s, double box) {
    final d = s + (box - s) * t;
    final fade = 1 - t;
    return Container(
      width: d,
      height: d,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.red.withValues(alpha: 0.10 * fade),
        border: Border.all(
          color: AppColors.red.withValues(alpha: 0.45 * fade),
          width: 2,
        ),
      ),
    );
  }

  Widget _core(double s) {
    return Container(
      width: s,
      height: s,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          center: Alignment(-0.3, -0.5),
          radius: 1.0,
          colors: [Color(0xFFFF4D5E), AppColors.red, AppColors.redDeep],
          stops: [0.0, 0.55, 1.0],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.red.withValues(alpha: 0.55),
            blurRadius: 36,
            spreadRadius: 2,
            offset: const Offset(0, 10),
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
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'SOS',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: s * 0.30,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 3,
                  height: 1.0,
                  shadows: [
                    Shadow(
                      color: Colors.black.withValues(alpha: 0.25),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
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
    );
  }
}
