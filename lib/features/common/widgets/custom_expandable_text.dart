import 'package:flutter/material.dart';
import 'dart:ui' as ui;
import 'package:to_do_app/assets/app_colors.dart';

class CustomExpandableText extends StatefulWidget {
  final String text;

  const CustomExpandableText({
    super.key,
    required this.text,
  });

  @override
  State<CustomExpandableText> createState() => _CustomExpandableTextState();
}

class _CustomExpandableTextState extends State<CustomExpandableText> {
  bool _isExpanded = false;
  bool _isOverflowing = false;
  final int _maxLines = 6;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _checkOverflow();
  }

  void _checkOverflow() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final constraints = context.findRenderObject() as RenderBox?;
      if (constraints != null) {
        final textSpan = TextSpan(
          text: widget.text,
          style: Theme.of(context).textTheme.headlineSmall!.copyWith(
            color: AppColors.grayText,
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
        );
        final tp = TextPainter(
          text: textSpan,
          maxLines: _maxLines,
          textDirection: ui.TextDirection.ltr,
        )..layout(maxWidth: constraints.size.width);

        if (mounted && tp.didExceedMaxLines != _isOverflowing) {
          setState(() {
            _isOverflowing = tp.didExceedMaxLines;
          });
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.text,
          maxLines: _isExpanded ? null : _maxLines,
          overflow: _isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.headlineSmall!.copyWith(
            color: AppColors.grayText,
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
        ),
        if (_isOverflowing && !_isExpanded)
          InkWell(
            onTap: () => setState(() => _isExpanded = true),
            child: Text(
              "Yana...",
              style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                color: AppColors.primary,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          )
      ],
    );
  }
}

