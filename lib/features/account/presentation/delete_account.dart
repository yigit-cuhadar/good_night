import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_account/forge_account.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/widgets/widgets.dart';

/// The delete-account page's text: the package's defaults, with what this
/// app's server deletes and that the store keeps billing (SPEC › Feature
/// notes › Paywall).
const deleteAccountStrings = DeleteAccountStrings(
  removes: _removes,
  notes: [
    "Your subscription isn't cancelled by this: billing continues through "
        'your app store until you cancel it there.',
  ],
);

List<String> _removes(String? email) => [
  'Your data in the app',
  if (email != null) 'Your sign-in ($email)',
];

/// The settings row opening the delete-account page, worded for a guest
/// ("Delete my data") or an account. Needs `AuthCubit` above it.
class DeleteAccountRow extends StatelessWidget {
  const DeleteAccountRow({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final guest = context.select(
      (AuthCubit auth) => auth.user?.isAnonymous ?? false,
    );
    return GnListRow(
      icon: GnIcons.trash,
      title: guest
          ? deleteAccountStrings.guestTitle
          : deleteAccountStrings.title,
      destructive: true,
      onTap: onTap,
    );
  }
}
