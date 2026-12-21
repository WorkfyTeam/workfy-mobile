import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:workbridge/core/routing/app_router.dart';
import 'package:workbridge/features/auth/domain/entities/user_entity.dart';
import 'package:workbridge/generated/l10n.dart';

class HomeownerProfileDetailsCard extends StatelessWidget {
  final UserEntity? user;
  final String fullName;
  final bool isVerified;

  const HomeownerProfileDetailsCard({
    super.key,
    required this.user,
    required this.fullName,
    required this.isVerified,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final colors = Theme.of(context).colorScheme;

    return Material(
      color: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colors.outlineVariant.withAlpha(100)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.star_rounded, color: Colors.amber.shade700),
              title: Text(l10n.myRatingsReviews),
              subtitle: Text(l10n.viewPublicHomeownerReviews),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: user != null
                  ? () => context.push(
                      AppRoutes.userReviews,
                      extra: {'userId': user!.id, 'userName': fullName},
                    )
                  : null,
            ),
            const Divider(),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                Icons.verified_user_outlined,
                color: colors.primary,
              ),
              title: Text(l10n.verificationRequiredTitle),
              subtitle: Text(
                isVerified
                    ? l10n.accountVerified
                    : l10n.uploadVerificationDocuments,
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => context.push(
                AppRoutes.completeProfileDetails,
                extra: 'homeowner',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
