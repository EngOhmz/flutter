import 'package:flutter/material.dart';

class DefaultAvatar extends StatelessWidget {
  final double size;
  final String? name;
  final Color? backgroundColor;
  final Color? textColor;

  const DefaultAvatar({
    super.key,
    this.size = 120,
    this.name,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final initials = _getInitials(name);
    
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor ?? colorScheme.primary.withOpacity(0.2),
        shape: BoxShape.circle,
        border: Border.all(
          color: colorScheme.primary,
          width: 2,
        ),
      ),
      child: Center(
        child: Text(
          initials,
          style: TextStyle(
            color: textColor ?? colorScheme.primary,
            fontSize: size * 0.4,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  String _getInitials(String? name) {
    if (name == null || name.isEmpty) return '?';
    
    final parts = name.split(' ');
    if (parts.length == 1) return parts[0][0].toUpperCase();
    
    return '${parts[0][0]}${parts.last[0]}'.toUpperCase();
  }
}
