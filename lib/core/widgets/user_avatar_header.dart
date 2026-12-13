import 'package:material_ui/material_ui.dart';

/// Reusable user avatar + name + optional subtitle + optional trailing widget.
class UserAvatarHeader extends StatelessWidget {
  final String name;
  final String? subtitle;
  final double radius;
  final Widget? trailing;
  final VoidCallback? onTap;

  const UserAvatarHeader({
    super.key,
    required this.name,
    this.subtitle,
    this.radius = 22,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final textTheme = theme.textTheme;
    final initial = name.trim().isNotEmpty ? name.trim()[0].toUpperCase() : '?';

    final content = Row(
      children: [
        CircleAvatar(
          radius: radius,
          backgroundColor: colors.primaryContainer,
          child: Text(
            initial,
            style: textTheme.titleMedium?.copyWith(
              color: colors.onPrimaryContainer,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colors.onSurface,
                ),
              ),
              if (subtitle != null && subtitle!.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(
                  subtitle!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
        ),
        if (trailing != null) ...[const SizedBox(width: 8), trailing!],
      ],
    );

    if (onTap == null) return content;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: content,
    );
  }
}
