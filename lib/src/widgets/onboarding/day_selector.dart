import 'package:bounce/bounce.dart';
import 'package:dew_mobile/src/models/day_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DaySelector extends StatefulWidget {
  const DaySelector({super.key, this.onChanged});

  final ValueChanged<List<String>>? onChanged;

  @override
  State<DaySelector> createState() => _DaySelectorState();
}

class _DaySelectorState extends State<DaySelector> {
  final List<DayModel> days = [
    DayModel(label: "SU"),
    DayModel(label: "M"),
    DayModel(label: "T"),
    DayModel(label: "W"),
    DayModel(label: "TH"),
    DayModel(label: "F"),
    DayModel(label: "S"),
  ];

  void _toggleDay(int index) {
    setState(() {
      days[index].isSelected = !days[index].isSelected;
    });

    widget.onChanged?.call(
      days.where((day) => day.isSelected).map((day) => day.label).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: days.length,
        separatorBuilder: (_, __) => SizedBox(width: 12.w),
        itemBuilder: (context, index) {
          final day = days[index];

          return Bounce(
            duration: const Duration(milliseconds: 120),
            onTap: () => _toggleDay(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 42.w,
              height: 42.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: day.isSelected
                    ? const Color(0xFF3F4254)
                    : Colors.transparent,
                border: Border.all(
                  color: day.isSelected
                      ? const Color(0xFF3F4254)
                      : const Color(0xFFD9D9D9),
                ),
              ),
              child: Center(
                child: Text(
                  day.label,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    color: day.isSelected
                        ? Colors.white
                        : const Color(0xFF8A8A8A),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
