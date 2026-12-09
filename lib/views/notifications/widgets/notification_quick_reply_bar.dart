import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_spacing.dart';
import '../../../constants/app_text_styles.dart';

/// Quick reply input dock at the bottom of Notification Details.
class NotificationQuickReplyBar extends StatefulWidget {
  final String recipientFirstName;
  final ValueChanged<String> onSend;

  const NotificationQuickReplyBar({
    super.key,
    required this.recipientFirstName,
    required this.onSend,
  });

  @override
  State<NotificationQuickReplyBar> createState() =>
      _NotificationQuickReplyBarState();
}

class _NotificationQuickReplyBarState extends State<NotificationQuickReplyBar> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Type a quick reply first.')),
      );
      return;
    }
    widget.onSend(text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: AppColors.secondaryContainer,
              shape: BoxShape.circle,
            ),
            child: Text(
              'AC',
              style: AppTextStyles.labelSm(
                color: AppColors.onSecondaryContainer,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: TextField(
              controller: _controller,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => _submit(),
              style: AppTextStyles.bodySm(color: AppColors.onSurface),
              decoration: InputDecoration(
                hintText: 'Quick reply to ${widget.recipientFirstName}...',
                hintStyle: AppTextStyles.bodySm(color: AppColors.outline),
                filled: true,
                fillColor: AppColors.surfaceContainerLowest,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: 10,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Material(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            child: InkWell(
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              onTap: _submit,
              child: const SizedBox(
                width: 40,
                height: 40,
                child: Icon(
                  Icons.send,
                  size: 18,
                  color: AppColors.onPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
