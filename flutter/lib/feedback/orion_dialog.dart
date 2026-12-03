import 'package:flutter/material.dart';

import '../theme/orion_theme.dart';

/// Reusable titled dialog container for application-specific dialog content.
class OrionDialog extends StatelessWidget {
  const OrionDialog({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
    this.onClose,
    this.maxWidth = 820,
    this.maxHeight = 760,
    this.backgroundColor,
    this.borderColor,
  });

  final String title;
  final String? subtitle;
  final Widget child;
  final VoidCallback? onClose;
  final double maxWidth;
  final double maxHeight;
  final Color? backgroundColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final availableHeight = MediaQuery.sizeOf(context).height * 0.9;
    final dialogHeight =
        maxHeight < availableHeight ? maxHeight : availableHeight;

    return Dialog(
      backgroundColor: backgroundColor ?? scheme.surface,
      elevation: 10,
      shape: RoundedRectangleBorder(
        borderRadius: OrionRadius.lg,
        side:
            BorderSide(color: borderColor ?? scheme.outlineVariant, width: 1.5),
      ),
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: SizedBox(
        width: maxWidth,
        height: dialogHeight,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            color: scheme.onSurface,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (subtitle != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            subtitle!,
                            style: TextStyle(
                              color: scheme.onSurfaceVariant,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip:
                        MaterialLocalizations.of(context).closeButtonTooltip,
                    onPressed:
                        onClose ?? () => Navigator.of(context).maybePop(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(child: child),
            ],
          ),
        ),
      ),
    );
  }
}
