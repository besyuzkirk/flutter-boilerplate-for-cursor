import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class LoadingWidget extends StatelessWidget {
  final String? message;

  const LoadingWidget({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(),
          if (message != null) ...[
            const SizedBox(height: 16),
            Text(message!),
          ] else ...[
            const SizedBox(height: 16),
            Text('loading'.tr()),
          ],
        ],
      ),
    );
  }
}

