import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_core/forge_core.dart';
import 'package:forge_support/forge_support.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/design.dart';
import '../../../core/widgets/widgets.dart';

/// Settings › Help and feedback (GoodNight Studio › Help and feedback), over
/// forge_support's [FeedbackCubit]: a message, an email for the reply (the
/// account's to start) and Send. Sent, it closes and Settings thanks the
/// user. [source] says where it was opened.
class HelpFeedbackPage extends StatelessWidget {
  const HelpFeedbackPage({super.key, required this.source});

  final String source;

  static const strings = FeedbackStrings(title: 'Help and feedback');

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<FeedbackCubit>(param1: source),
    child: const _HelpFeedbackView(),
  );
}

class _HelpFeedbackView extends StatefulWidget {
  const _HelpFeedbackView();

  @override
  State<_HelpFeedbackView> createState() => _HelpFeedbackViewState();
}

class _HelpFeedbackViewState extends State<_HelpFeedbackView> {
  late final FeedbackCubit _cubit = context.read<FeedbackCubit>();
  late final _message = TextEditingController(text: _cubit.state.draft.message);
  late final _email = TextEditingController(text: _cubit.state.draft.email);

  static const _s = HelpFeedbackPage.strings;

  @override
  void dispose() {
    _message.dispose();
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    return BlocConsumer<FeedbackCubit, FeedbackState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        switch (state.status) {
          case FeedbackFormStatus.sent:
            showGnSnackbar(context, _s.sent);
            context.pop();
          case FeedbackFormStatus.failed:
            showGnSnackbar(
              context,
              state.failure is NetworkFailure ? _s.offline : _s.failed,
              error: true,
            );
          case FeedbackFormStatus.editing || FeedbackFormStatus.sending:
        }
      },
      builder: (context, state) {
        final sending = state.status == FeedbackFormStatus.sending;
        final problems = state.problems;
        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                GnTopBar(title: _s.title, onLeading: context.pop),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(
                      GnSpace.gutter,
                      GnSpace.md,
                      GnSpace.gutter,
                      GnSpace.lg,
                    ),
                    children: [
                      GnTextField(
                        label: _s.message,
                        hint: _s.messageHint,
                        controller: _message,
                        lines: 7,
                        autofocus: true,
                        enabled: !sending,
                        keyboardType: TextInputType.multiline,
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(
                            FeedbackLimits.message,
                          ),
                        ],
                        errorText:
                            problems.contains(FeedbackProblem.emptyMessage)
                            ? _s.emptyMessage
                            : null,
                        onChanged: _cubit.setMessage,
                      ),
                      const SizedBox(height: GnSpace.md),
                      GnTextField(
                        label: _s.email,
                        hint: 'you@example.com',
                        controller: _email,
                        enabled: !sending,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.done,
                        autofillHints: const [AutofillHints.email],
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(
                            FeedbackLimits.email,
                          ),
                        ],
                        errorText: problems.contains(FeedbackProblem.badEmail)
                            ? _s.badEmail
                            : null,
                        onChanged: _cubit.setEmail,
                      ),
                      const SizedBox(height: GnSpace.md),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Text(
                          _s.note,
                          style: GnType.bodySm.copyWith(color: gn.inkMuted),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    GnSpace.gutter,
                    0,
                    GnSpace.gutter,
                    GnSpace.md,
                  ),
                  child: GnButton(
                    label: _s.send,
                    fullWidth: true,
                    busy: sending,
                    onPressed: sending ? null : _cubit.send,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
