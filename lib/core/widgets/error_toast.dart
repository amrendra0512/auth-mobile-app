import 'package:flutter/material.dart';

class ErrorToast {
  static void show(
    BuildContext context, {
    required String message,
    int? code,
  }) {
    final formatted = code != null ? "$message (Code: $code)" : message;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          elevation: 6,
          margin: const EdgeInsets.all(14),
          backgroundColor: Colors.redAccent,
          content: Row(
            children: [
              const Icon(Icons.error_outline, color: Colors.white),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  formatted,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      );
  }
}
