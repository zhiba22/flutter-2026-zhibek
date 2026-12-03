import 'package:flutter/material.dart';

import '../../../core/api/api_exception.dart';
import 'access_error.dart';
import 'generic_error.dart';
import 'offline_view.dart';
import 'server_error.dart';

class UsersErrorView extends StatelessWidget {
  const UsersErrorView({
    super.key,
    required this.error,
    required this.onRetry,
  });

  final ApiException error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return switch (error) {
      NoConnectionException() => OfflineView(onRetry: onRetry),
      NotFoundException() || UnauthorizedException() => const AccessError(),
      ServerException(:final status) => ServerError(status, onRetry: onRetry),
      BadResponseException() => const GenericError(),
    };
  }
}