import 'package:flutter/material.dart';
import 'package:ofoq/core/errors/error_type_checker.dart';
import 'package:ofoq/core/widgets/jobs_error_view.dart';
import 'package:ofoq/core/widgets/network_error_view.dart';

class AppErrorView extends StatelessWidget {
  final Object error;
  final VoidCallback onRetry;

  const AppErrorView({super.key, required this.error, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    if (ErrorTypeChecker.isNetworkError(error)) {
      return NetworkErrorView(onRetry: onRetry);
    }

    return JobsErrorView(onRetry: onRetry);
  }
}
