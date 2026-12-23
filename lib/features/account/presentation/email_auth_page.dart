import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forge_auth/forge_auth.dart';
import 'package:forge_core/forge_core.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/design/design.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/legal_page.dart';
import '../../../core/mascot/puff.dart';
import '../../../core/widgets/widgets.dart';
import 'auth_strings.dart';
import 'keep_your_nights_sheet.dart';

/// Creating an account with email, or signing in to an existing one with
/// Apple, Google or email (GoodNight Studio › Account · email), over
/// forge_auth's [AuthFormCubit]: creating one links the guest in place;
/// signing in to an existing account asks first ([confirmReplaceGuest]). An
/// address not verified yet shows Check your email until it is.
/// [onSignedIn] runs once a verified account is signed in while the page is
/// open; from then until the page closes it shows as busy.
class EmailAuthPage extends StatefulWidget {
  const EmailAuthPage({super.key, required this.signUp, this.onSignedIn});

  /// Opens on creating an account; else on signing in.
  final bool signUp;

  /// Null where what opened the page closes it (onboarding).
  final VoidCallback? onSignedIn;

  /// Whether a verified account has just taken the place of a guest or of
  /// an unverified one.
  static bool arrived(AuthState previous, AuthState current) =>
      current is Authenticated &&
      !current.user.isAnonymous &&
      !current.user.needsEmailVerification &&
      (previous is! Authenticated ||
          previous.user.isAnonymous ||
          previous.user.needsEmailVerification ||
          previous.user.id != current.user.id);

  @override
  State<EmailAuthPage> createState() => _EmailAuthPageState();
}

/// Whether the user is signed in to a verified account: the page is about
/// to close.
bool _signedIn(BuildContext context) => context.select(
  (AuthCubit auth) =>
      auth.user != null &&
      !auth.user!.isAnonymous &&
      !auth.user!.needsEmailVerification,
);

class _EmailAuthPageState extends State<EmailAuthPage> {
  /// Check your email stays once verified, until the page closes: the form
  /// would come back empty.
  var _verifying = false;

  @override
  Widget build(BuildContext context) {
    final needsVerification = context.select(
      (AuthCubit auth) => auth.user?.needsEmailVerification ?? false,
    );
    _verifying = needsVerification || _verifying && _signedIn(context);
    return BlocListener<AuthCubit, AuthState>(
      listenWhen: EmailAuthPage.arrived,
      listener: (_, _) => widget.onSignedIn?.call(),
      child: _verifying
          ? const _CheckYourEmail()
          : BlocProvider(
              create: (_) => sl<AuthFormCubit>(),
              child: _EmailForm(signUp: widget.signUp),
            ),
    );
  }
}

/// Roughly an email address, as forge_auth checks it before Firebase.
final _emailShape = RegExp(r'^\S+@\S+\.\S+$');

class _EmailForm extends StatefulWidget {
  const _EmailForm({required this.signUp});

  final bool signUp;

  @override
  State<_EmailForm> createState() => _EmailFormState();
}

class _EmailFormState extends State<_EmailForm> {
  late bool _signUp = widget.signUp;
  final _email = TextEditingController();
  final _password = TextEditingController();
  String? _emailError;
  String? _passwordError;

  /// The provider of the sign-in under way; null for email.
  SocialProvider? _provider;

  AuthStrings get _s => context.authStrings;

  AuthFormCubit get _cubit => context.read<AuthFormCubit>();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  String? _checkEmail(String email) =>
      _emailShape.hasMatch(email) ? null : _s.invalidEmail;

  void _submit() {
    final email = _email.text.trim();
    final password = _password.text;
    setState(() {
      _emailError = _checkEmail(email);
      _passwordError = password.length >= 6 ? null : _s.shortPassword;
    });
    if (_emailError != null || _passwordError != null) return;
    _provider = null;
    _signUp ? _cubit.signUp(email, password) : _cubit.signIn(email, password);
  }

  void _resetPassword() {
    final email = _email.text.trim();
    setState(() {
      _emailError = _checkEmail(email);
      _passwordError = null;
    });
    if (_emailError == null) _cubit.resetPassword(email);
  }

  VoidCallback? _signInWith(SocialProvider provider, bool busy) => busy
      ? null
      : () {
          setState(() => _provider = provider);
          _cubit.signInWith(provider);
        };

  void _switch() => setState(() {
    _signUp = !_signUp;
    _emailError = null;
    _passwordError = null;
  });

  /// Under its field when it belongs to one, else a snackbar with Retry.
  void _failed(Failure failure) {
    final message = _s.errorFor(failure);
    switch (failure) {
      case AuthFailure(code: 'email-already-in-use' || 'invalid-email'):
        setState(() {
          _emailError = message;
          _passwordError = null;
        });
      case AuthFailure(
        code: 'invalid-credential' ||
            'wrong-password' ||
            'user-not-found' ||
            'weak-password',
      ):
        setState(() {
          _emailError = null;
          _passwordError = message;
        });
      default:
        showGnSnackbar(
          context,
          _s.signInFailed,
          actionLabel: _s.retry,
          onAction: _cubit.retry,
          kind: GnSnackbarKind.error,
        );
    }
  }

  Future<void> _confirm() async {
    final cubit = _cubit;
    await confirmReplaceGuest(context)
        ? await cubit.confirmReplaceGuest()
        : cubit.cancelReplaceGuest();
  }

  @override
  Widget build(BuildContext context) {
    final s = _s;
    final signedIn = _signedIn(context);
    return BlocConsumer<AuthFormCubit, AuthFormState>(
      listener: (context, state) => switch (state.status) {
        AuthFormStatus.failure => _failed(state.failure!),
        AuthFormStatus.confirmReplaceGuest => _confirm(),
        AuthFormStatus.resetSent => showGnSnackbar(
          context,
          s.resetSent,
          kind: GnSnackbarKind.success,
        ),
        _ => null,
      },
      builder: (context, state) {
        final busy = state.isLoading || signedIn;
        final emailBusy = busy && _provider == null;
        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                GnTopBar(
                  title: _signUp ? s.signUp : s.signIn,
                  onLeading: context.pop,
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(
                      GnSpace.gutter,
                      GnSpace.md,
                      GnSpace.gutter,
                      GnSpace.lg,
                    ),
                    children: [
                      if (!_signUp) ...[
                        if (socialProviders.contains(SocialProvider.apple)) ...[
                          GnButton(
                            label: context.l10n.authSignInWithApple,
                            kind: GnButtonKind.ink,
                            icon: GnIcons.apple,
                            fullWidth: true,
                            busy: busy && _provider == SocialProvider.apple,
                            onPressed: _signInWith(SocialProvider.apple, busy),
                          ),
                          const SizedBox(height: GnSpace.sm),
                        ],
                        GnButton(
                          label: s.continueWithGoogle,
                          kind: GnButtonKind.secondary,
                          icon: GnIcons.google,
                          fullWidth: true,
                          busy: busy && _provider == SocialProvider.google,
                          onPressed: _signInWith(SocialProvider.google, busy),
                        ),
                        const SizedBox(height: GnSpace.md),
                        const _OrWithEmail(),
                        const SizedBox(height: GnSpace.md),
                      ],
                      GnTextField(
                        label: s.email,
                        hint: context.l10n.authEmailHint,
                        controller: _email,
                        enabled: !busy,
                        errorText: _emailError,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.email],
                      ),
                      const SizedBox(height: GnSpace.md),
                      GnTextField(
                        label: s.password,
                        hint: _signUp ? context.l10n.authPasswordHint : null,
                        controller: _password,
                        enabled: !busy,
                        obscureText: true,
                        errorText: _passwordError,
                        textInputAction: TextInputAction.done,
                        autofillHints: [
                          _signUp
                              ? AutofillHints.newPassword
                              : AutofillHints.password,
                        ],
                        onSubmitted: (_) => _submit(),
                      ),
                      if (!_signUp)
                        Align(
                          alignment: Alignment.centerRight,
                          child: GnButton(
                            label: s.forgotPassword,
                            kind: GnButtonKind.text,
                            small: true,
                            onPressed: busy ? null : _resetPassword,
                          ),
                        ),
                      const SizedBox(height: GnSpace.md),
                      GnButton(
                        label: emailBusy
                            ? s.signingIn
                            : (_signUp ? s.signUp : s.signIn),
                        fullWidth: true,
                        busy: emailBusy,
                        onPressed: busy ? null : _submit,
                      ),
                      Center(
                        child: GnButton(
                          label: _signUp ? s.switchToSignIn : s.switchToSignUp,
                          kind: GnButtonKind.text,
                          onPressed: busy ? null : _switch,
                        ),
                      ),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.fromLTRB(
                    GnSpace.gutter,
                    0,
                    GnSpace.gutter,
                    GnSpace.md,
                  ),
                  child: GnBottomControls(child: _TermsLine()),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// The terms sentence, its Terms and Privacy Policy opening the pages.
class _TermsLine extends StatelessWidget {
  const _TermsLine();

  static final _slot = RegExp(r'\{terms\}|\{privacy\}');

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final l10n = context.l10n;
    final style = GnType.bodySm.copyWith(color: gn.inkMuted);
    InlineSpan link(String label, LegalPage page) => WidgetSpan(
      alignment: PlaceholderAlignment.baseline,
      baseline: TextBaseline.alphabetic,
      child: Semantics(
        link: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: page.open,
          child: Text(
            label,
            style: style.copyWith(color: gn.ink, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );

    final text = l10n.authTerms('{terms}', '{privacy}');
    final spans = <InlineSpan>[];
    var at = 0;
    for (final slot in _slot.allMatches(text)) {
      spans
        ..add(TextSpan(text: text.substring(at, slot.start)))
        ..add(
          slot[0] == '{terms}'
              ? link(l10n.authTermsLink, LegalPage.terms)
              : link(l10n.authPrivacyLink, LegalPage.privacy),
        );
      at = slot.end;
    }
    spans.add(TextSpan(text: text.substring(at)));
    return Text.rich(
      TextSpan(children: spans),
      textAlign: TextAlign.center,
      style: style,
    );
  }
}

/// The line between the providers and the email form.
class _OrWithEmail extends StatelessWidget {
  const _OrWithEmail();

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final line = Expanded(child: Divider(height: 1, color: gn.line));
    return Row(
      spacing: GnSpace.sm,
      children: [
        line,
        Text(
          context.l10n.authOrWithEmail,
          style: GnType.bodySm.copyWith(color: gn.inkMuted),
        ),
        line,
      ],
    );
  }
}

/// Check your email: forge_auth's [EmailVerificationCubit] reloads the user
/// while the page shows; the verified account arrives through `AuthCubit`.
class _CheckYourEmail extends StatelessWidget {
  const _CheckYourEmail();

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<EmailVerificationCubit>()..watch(),
    child: const _CheckYourEmailView(),
  );
}

class _CheckYourEmailView extends StatefulWidget {
  const _CheckYourEmailView();

  @override
  State<_CheckYourEmailView> createState() => _CheckYourEmailViewState();
}

class _CheckYourEmailViewState extends State<_CheckYourEmailView> {
  late final AppLifecycleListener _lifecycle;

  AuthStrings get _s => context.authStrings;

  @override
  void initState() {
    super.initState();
    final cubit = context.read<EmailVerificationCubit>();
    _lifecycle = AppLifecycleListener(
      onShow: cubit.watch,
      onHide: cubit.stopWatching,
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  void _changeEmail() {
    final cubit = context.read<EmailVerificationCubit>();
    if (cubit.state.isBusy) return;
    presentGnSheet<void>(
      context,
      builder: (_) =>
          BlocProvider.value(value: cubit, child: const _ChangeEmailSheet()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final s = _s;
    final cubit = context.read<EmailVerificationCubit>();
    final signedIn = _signedIn(context);
    final accountEmail = context.select(
      (AuthCubit auth) => auth.user?.email ?? '',
    );
    return BlocConsumer<EmailVerificationCubit, EmailVerificationState>(
      listenWhen: (previous, state) => previous.status != state.status,
      listener: (context, state) => switch (state.status) {
        EmailVerificationStatus.sent ||
        EmailVerificationStatus.emailChangeSent => showGnSnackbar(
          context,
          s.emailSent,
          kind: GnSnackbarKind.success,
        ),
        EmailVerificationStatus.failure => showGnSnackbar(
          context,
          EmailVerificationCubit.isThrottled(state.failure)
              ? s.tooManyEmails
              : s.verificationFailed,
          kind: GnSnackbarKind.error,
        ),
        _ => null,
      },
      builder: (context, state) => Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              GnTopBar(title: s.verifyEmailTitle, onLeading: context.pop),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(
                    GnSpace.gutter,
                    GnSpace.md,
                    GnSpace.gutter,
                    GnSpace.lg,
                  ),
                  children: [
                    GnStatusView.empty(
                      art: const Puff(state: PuffState.idle, size: 120),
                      title: s.verifyEmailTitle,
                      message: s.verifyEmailBody,
                    ),
                    const SizedBox(height: GnSpace.md),
                    GnListCard(
                      children: [
                        GnListRow(
                          icon: GnIcons.mail,
                          title: state.pendingEmail ?? accountEmail,
                          subtitle: s.sentTo,
                        ),
                      ],
                    ),
                    const SizedBox(height: GnSpace.md),
                    Text(
                      s.waitingForVerification,
                      textAlign: TextAlign.center,
                      style: GnType.bodySm.copyWith(color: gn.inkMuted),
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
                child: GnBottomControls(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      GnButton(
                        label: state.resendIn > 0
                            ? context.l10n.authResendIn('${state.resendIn}')
                            : s.resendEmail,
                        kind: GnButtonKind.secondary,
                        fullWidth: true,
                        busy: state.status == EmailVerificationStatus.sending,
                        onPressed:
                            state.resendIn == 0 && !state.isBusy && !signedIn
                            ? cubit.resend
                            : null,
                      ),
                      GnButton(
                        label: s.useAnotherAccount,
                        kind: GnButtonKind.text,
                        onPressed: state.isBusy || signedIn
                            ? null
                            : _changeEmail,
                      ),
                      GnButton(
                        label: s.signOutInstead,
                        kind: GnButtonKind.text,
                        busy:
                            state.status == EmailVerificationStatus.signingOut,
                        onPressed: state.isBusy || signedIn
                            ? null
                            : cubit.signOut,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A new address for the link; the account keeps its data.
class _ChangeEmailSheet extends StatefulWidget {
  const _ChangeEmailSheet();

  @override
  State<_ChangeEmailSheet> createState() => _ChangeEmailSheetState();
}

class _ChangeEmailSheetState extends State<_ChangeEmailSheet> {
  final _email = TextEditingController();
  String? _error;

  AuthStrings get _s => context.authStrings;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  void _send() {
    final email = _email.text.trim();
    if (!_emailShape.hasMatch(email)) {
      return setState(() => _error = _s.invalidEmail);
    }
    setState(() => _error = null);
    context.read<EmailVerificationCubit>().changeEmail(email);
  }

  @override
  Widget build(BuildContext context) =>
      BlocConsumer<EmailVerificationCubit, EmailVerificationState>(
        listenWhen: (previous, state) => previous.status != state.status,
        listener: (context, state) => switch (state.status) {
          EmailVerificationStatus.emailChangeSent => closeGnSheet(context),
          EmailVerificationStatus.emailChangeFailed => setState(
            () => _error = _s.errorFor(state.failure!),
          ),
          _ => null,
        },
        builder: (context, state) => GnBottomSheet(
          title: _s.changeEmailTitle,
          message: _s.changeEmailBody,
          onClose: () => Navigator.pop(context),
          actionLabel: _s.sendLink,
          onAction: state.status == EmailVerificationStatus.changingEmail
              ? null
              : _send,
          child: GnTextField(
            label: _s.newEmail,
            controller: _email,
            errorText: _error,
            autofocus: true,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.send,
            autofillHints: const [AutofillHints.email],
            onSubmitted: (_) => _send(),
          ),
        ),
      );
}
