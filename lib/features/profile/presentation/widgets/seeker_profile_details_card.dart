import 'package:material_ui/material_ui.dart';
import 'package:workbridge/features/auth/domain/entities/seeker_profile_entity.dart';
import 'package:workbridge/features/profile/presentation/widgets/edit_bio_bottom_sheet.dart';
import 'package:workbridge/generated/l10n.dart';

class SeekerProfileDetailsCard extends StatelessWidget {
  final SeekerProfileEntity? seeker;

  const SeekerProfileDetailsCard({super.key, required this.seeker});

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final textTheme = theme.textTheme;
    final hasBio = seeker?.bio != null && seeker!.bio!.isNotEmpty;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant.withAlpha(100)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.bio,
                style: textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton.icon(
                onPressed: () =>
                    EditBioBottomSheet.show(context, seeker?.bio ?? ''),
                icon: const Icon(Icons.edit_rounded, size: 16),
                label: Text(l10n.editBio),
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            hasBio ? seeker!.bio! : l10n.noBioAddedYet,
            style: textTheme.bodyMedium?.copyWith(
              color: hasBio ? colors.onSurface : colors.outline,
              fontStyle: hasBio ? FontStyle.normal : FontStyle.italic,
            ),
          ),
          const Divider(height: 24),
          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 18,
                color: colors.primary,
              ),
              const SizedBox(width: 8),
              Text(
                seeker?.location ?? l10n.selectYourLocation,
                style: textTheme.bodyMedium,
              ),
            ],
          ),
          if (seeker?.jobPreferences != null &&
              seeker!.jobPreferences.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              l10n.jobPreferencesSkills,
              style: textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: seeker!.jobPreferences
                  .map(
                    (pref) => Chip(
                      label: Text(pref.name.replaceAll('_', ' ')),
                      backgroundColor: colors.surfaceContainerHighest,
                    ),
                  )
                  .toList(),
            ),
          ],
          if (seeker?.skills != null && seeker!.skills.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              l10n.requiredSkillsSection,
              style: textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: seeker!.skills
                  .map(
                    (skill) => Chip(
                      label: Text(skill.name),
                      backgroundColor: colors.primaryContainer.withAlpha(150),
                      labelStyle: TextStyle(color: colors.onPrimaryContainer),
                    ),
                  )
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}
