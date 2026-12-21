import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/localization/locale_cubit.dart';
import 'package:workbridge/core/theme/theme_cubit.dart';
import 'package:workbridge/generated/l10n.dart';

class AppPreferencesCard extends StatelessWidget {
  const AppPreferencesCard({super.key});

  void _showThemeSelector(BuildContext context, ThemeMode currentMode) {
    final l10n = S.of(context);
    final textTheme = Theme.of(context).textTheme;

    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                l10n.theme,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            RadioGroup<ThemeMode>(
              groupValue: currentMode,
              onChanged: (mode) {
                if (mode != null) {
                  context.read<ThemeCubit>().setThemeMode(mode);
                  Navigator.pop(sheetContext);
                }
              },
              child: Column(
                children: [
                  RadioListTile<ThemeMode>(
                    title: Text(l10n.light),
                    value: ThemeMode.light,
                  ),
                  RadioListTile<ThemeMode>(
                    title: Text(l10n.dark),
                    value: ThemeMode.dark,
                  ),
                  RadioListTile<ThemeMode>(
                    title: Text(l10n.system),
                    value: ThemeMode.system,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final textTheme = theme.textTheme;

    return Material(
      color: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colors.outlineVariant.withAlpha(100)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, themeMode) {
              String modeText = l10n.system;
              if (themeMode == ThemeMode.light) modeText = l10n.light;
              if (themeMode == ThemeMode.dark) modeText = l10n.dark;

              return ListTile(
                leading: Icon(
                  themeMode == ThemeMode.dark
                      ? Icons.dark_mode_rounded
                      : themeMode == ThemeMode.light
                      ? Icons.light_mode_rounded
                      : Icons.brightness_auto_rounded,
                  color: colors.primary,
                ),
                title: Text(l10n.theme),
                subtitle: Text(modeText),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => _showThemeSelector(context, themeMode),
              );
            },
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Row(
              children: [
                Icon(Icons.language_rounded, color: colors.primary, size: 22),
                const SizedBox(width: 12),
                Text(
                  l10n.language,
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          BlocBuilder<LocaleCubit, Locale>(
            builder: (context, locale) {
              return RadioGroup<String>(
                groupValue: locale.languageCode,
                onChanged: (code) {
                  if (code != null) {
                    context.read<LocaleCubit>().changeLanguage(code);
                  }
                },
                child: Column(
                  children: [
                    RadioListTile<String>(
                      title: Text(l10n.english),
                      value: 'en',
                    ),
                    RadioListTile<String>(
                      title: Text(l10n.arabic),
                      value: 'ar',
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
