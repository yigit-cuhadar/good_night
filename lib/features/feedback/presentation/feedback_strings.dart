import 'package:forge_support/forge_support.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';

/// forge_support's feedback form text from the app's strings.
FeedbackStrings localizedFeedbackStrings(AppLocalizations l10n) =>
    FeedbackStrings(
      title: l10n.feedbackTitle,
      message: l10n.feedbackMessage,
      messageHint: l10n.feedbackMessageHint,
      email: l10n.feedbackEmail,
      note: l10n.feedbackNote,
      send: l10n.feedbackSend,
      sent: l10n.feedbackSent,
      failed: l10n.feedbackFailed,
      offline: l10n.feedbackOffline,
      emptyMessage: l10n.feedbackEmptyMessage,
      badEmail: l10n.feedbackBadEmail,
    );

extension FeedbackStringsContext on BuildContext {
  /// The feedback form's text in the app's language.
  FeedbackStrings get feedbackStrings => localizedFeedbackStrings(l10n);
}
