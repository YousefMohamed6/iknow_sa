import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iknow/features/parent/presentation/manager/settings/setting_bloc.dart';
import 'package:iknow/features/student_data/presentation/manager/student_data_cubit.dart';
import 'package:table_calendar/table_calendar.dart';

class CalenderWidget extends StatefulWidget {
  const CalenderWidget({super.key});

  @override
  State<CalenderWidget> createState() => _CalenderWidgetState();
}

class _CalenderWidgetState extends State<CalenderWidget> {
  DateTime? _selectedDay;
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<StudentDataCubit>();
    return Card(
      child: TableCalendar(
        locale: context.read<SettingsBloc>().local,
        firstDay: DateTime.utc(2025, 1, 1),
        lastDay: DateTime.utc(2050, 12, 31),
        focusedDay: cubit.scheduledeExamStudent?.examDate ?? DateTime.now(),
        selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
        onDaySelected: (selectedDay, focusedDay) {
          setState(() {
            cubit.scheduledeExamStudent?.examDate = selectedDay;
            _selectedDay = selectedDay;
          });
        },
        calendarStyle: CalendarStyle(
          todayDecoration: BoxDecoration(
            color: Theme.of(context).colorScheme.onSecondary,
            shape: BoxShape.circle,
          ),
          selectedDecoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            shape: BoxShape.circle,
          ),
          defaultTextStyle: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
          ),
          todayTextStyle: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          selectedTextStyle: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onPrimary,
          ),
        ),
        headerStyle: HeaderStyle(
          formatButtonVisible: false,
          titleCentered: true,
          leftChevronVisible: true,
          rightChevronVisible: true,
          titleTextStyle: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
          ),
          leftChevronIcon: Icon(
            Icons.chevron_left,
            color: Theme.of(context).colorScheme.onSecondary,
            size: 24.w,
          ),
          rightChevronIcon: Icon(
            Icons.chevron_right,
            color: Theme.of(context).colorScheme.onSecondary,
            size: 24.w,
          ),
        ),
        daysOfWeekStyle: DaysOfWeekStyle(
          weekdayStyle: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.w600),
          weekendStyle: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.w600),
        ),
        calendarBuilders: CalendarBuilders(
          defaultBuilder: (context, day, focusedDay) {
            final today = DateTime.now();
            final currentDay = DateTime(day.year, day.month, day.day);
            final start = focusedDay.isBefore(today) ? focusedDay : today;
            final end = focusedDay.isAfter(today) ? focusedDay : today;
            if (!currentDay.isBefore(start) &&
                !currentDay.isAfter(end) &&
                focusedDay.isAfter(today)) {
              return Container(
                decoration: BoxDecoration(
                  color: Theme.of(
                    context,
                  ).colorScheme.primary.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(8),
                ),
                alignment: Alignment.center,
                child: Text(
                  '${day.day}',
                  style: TextStyle(color: Colors.black),
                ),
              );
            }
            return null;
          },
        ),
      ),
    );
  }
}
