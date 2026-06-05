import 'package:flutter/material.dart';
import 'package:movil_transaccional/shared/util.dart';

class AuthActionLink extends StatelessWidget {
  final String questionText;
  final String actionText;
  final VoidCallback onPressed;

  const AuthActionLink({
    super.key,
    required this.questionText,
    required this.actionText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final textStyle = Theme.of(context).textTheme.bodyMedium?.copyWith(
      color: Colores.onSurfaceVariant(context),
      fontSize: textTheme.small,
    );

    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(questionText, style: textStyle),
        TextButton(onPressed: onPressed, child: Text(actionText)),
      ],
    );
  }
}
