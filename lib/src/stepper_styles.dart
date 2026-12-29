import 'package:material_ui/material_ui.dart';

/// Title style for steps without their own, readable on the theme's surface.
TextStyle defaultTitleStyle(BuildContext context) => TextStyle(
  fontSize: 14,
  color: Theme.of(context).colorScheme.onSurface,
  fontWeight: FontWeight.w600,
);

/// Subtitle style for steps without their own.
TextStyle defaultSubtitleStyle(BuildContext context) => TextStyle(
  fontSize: 12,
  color: Theme.of(context).colorScheme.onSurfaceVariant,
  fontWeight: FontWeight.w500,
);
