import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  // Propiedades/Parámetros del componente
  final IconData icon;
  final VoidCallback? onPress;
  final Color? backgroundColor;
  final Color? iconColor;
  final double? size;
  final String? tooltip;

  // Constructor con parámetros requeridos y opcionales
  const MyButton({
    super.key,
    required this.icon,
    required this.onPress,
    this.backgroundColor,
    this.iconColor,
    this.size = 56.0,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      shape: const StadiumBorder(),
      onPressed: onPress,
      backgroundColor: backgroundColor ?? Theme.of(context).primaryColor,
      tooltip: tooltip,
      child: Icon(
        icon,
        color: iconColor ?? Colors.white,
        size: size != null ? size! * 0.5 : 28.0,
      ),
    ); // FloatingActionButton
  }
}