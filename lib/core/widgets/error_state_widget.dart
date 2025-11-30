import 'package:flutter/material.dart';
import 'package:q_hub_mobile/core/constants/app_strings.dart';

class ErrorStateWidget extends StatelessWidget {
  final String? message;
  final VoidCallback? onRetry;

  const ErrorStateWidget({
    super.key,
    this.message,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message ?? TextConstants.somethingWentWrong),
          const SizedBox(height: 8),
          if (onRetry != null)
            ElevatedButton(
              onPressed: onRetry,
              child: const Text(TextConstants.retry),
            ),
        ],
      ),
    );
  }
}
