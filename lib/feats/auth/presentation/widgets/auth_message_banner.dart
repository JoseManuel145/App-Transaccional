import 'package:flutter/material.dart';
import 'package:movil_transaccional/shared/util.dart';

class AuthMessageBanner extends StatelessWidget {
  final String message;

  const AuthMessageBanner({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colores.errorContainer(context),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.error_outline_rounded,
              color: Colores.onErrorContainer(context),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: TextStyle(
                  color: Colores.onErrorContainer(context),
                  fontSize: textTheme.small,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
