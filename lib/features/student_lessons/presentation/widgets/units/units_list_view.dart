import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/features/student_lessons/data/model/unit_model/book_model.dart';
import 'package:iknow/features/student_lessons/presentation/widgets/units/unit_item.dart';

class UnitsListView extends StatelessWidget {
  const UnitsListView({
    super.key,
    required this.units,
    required this.onTap,
  });
  final Function(Books unit) onTap;
  final List<Books> units;

  @override
  Widget build(BuildContext context) {
    units.sort((a, b) => a.unitOrder.compareTo(b.unitOrder));
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24.r),
          topRight: Radius.circular(24.r),
        ),
        border: Border.all(
          color: Colors.black12.withOpacity(0.2),
        ),
      ),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.35,
        child: ListView.separated(
          itemCount: units.length,
          separatorBuilder: (context, index) => Divider(
            color: Colors.black12,
            height: 1.h,
          ),
          itemBuilder: (context, index) {
            final unit = units[index];
            return UnitItem(
              unit: unit,
              onTap: onTap,
            );
          },
        ),
      ),
    );
  }
}
