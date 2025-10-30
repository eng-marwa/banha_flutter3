import 'package:banha_flutter3/utils/snack_bar_type.dart';
import 'package:flutter/material.dart';

extension SnackBarTypeExtension on SnackBarType{
  Color backgroundColor(){
    switch(this){
      case SnackBarType.info:
        return Colors.blue[300]!;
      case SnackBarType.success:
        return Colors.green[300]!;
      case SnackBarType.warning:
        return Colors.orange[300]!;
      case SnackBarType.error:
        return Colors.red[300]!;
    }
  }

  Color textColor(){
    switch(this){
      case SnackBarType.info:
      case SnackBarType.success:
      case SnackBarType.error:
        return Colors.white;
      case SnackBarType.warning:
        return Colors.black;
    }
  }
}