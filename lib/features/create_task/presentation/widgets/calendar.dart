import 'dart:async';

import 'package:flutter/material.dart';
import 'package:to_do_app/assets/app_colors.dart';
import 'package:to_do_app/core/extension/date_extension.dart';
import 'package:to_do_app/core/extension/size_extension.dart';

class Calendar extends StatefulWidget {
  const Calendar({super.key});

  @override
  State<Calendar> createState() => _CalendarState();
}

class _CalendarState extends State<Calendar> {
  late final ValueNotifier<DateTime> _timeNotifier;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timeNotifier = ValueNotifier(DateTime.now());

    _timer = Timer.periodic(const Duration(minutes: 1), (_) {
      _timeNotifier.value = DateTime.now();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _timeNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 12.w,
          vertical: 8.h
        ),
        child: ValueListenableBuilder<DateTime>(
            valueListenable: _timeNotifier,
            builder: (context, dateTime, _) {
            return Text(
              dateTime.toString().formattedDateTime,
              style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                color: AppColors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            );
          }
        ),
      ),
    );
  }
}

