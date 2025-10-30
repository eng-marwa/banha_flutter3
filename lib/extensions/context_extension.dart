import 'package:banha_flutter3/extensions/snack_bar_type_extension.dart';
import 'package:banha_flutter3/utils/snack_bar_type.dart';
import 'package:flutter/material.dart';

extension ContextExtension on BuildContext {
  void showSnackBar(
    String message, {
    SnackBarType type = SnackBarType.info,
    String? actionLabel,
    VoidCallback? onActionPressed,
  }) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message, style: TextStyle(color: type.textColor())),
        backgroundColor: type.backgroundColor(),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
        margin: EdgeInsets.only(bottom: 20, left: 20, right: 20),
        behavior: SnackBarBehavior.floating,
        action: SnackBarAction(
          label: actionLabel ?? '',
          onPressed: onActionPressed??() {},
          textColor: type.textColor(),
        ),
      ),
    );
  }
}
