import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../design/design.dart';

/// A label over a 54 px field, or a taller one of [lines] for a message.
/// Focused it has an amber border and caret; with an [errorText] a red
/// border and the message under it; with `enabled: false` it fades and
/// shows [message], the reason, under it.
class GnTextField extends StatefulWidget {
  const GnTextField({
    super.key,
    required this.label,
    this.controller,
    this.focusNode,
    this.hint,
    this.message,
    this.errorText,
    this.enabled = true,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.inputFormatters,
    this.onChanged,
    this.onSubmitted,
    this.lines = 1,
    this.autofocus = false,
  });

  final String label;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? hint;

  /// A neutral line under the field, such as why it is disabled.
  final String? message;

  /// Replaces [message] and turns the border red.
  final String? errorText;
  final bool enabled;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  /// More than one: the field is that many lines tall and wraps.
  final int lines;
  final bool autofocus;

  @override
  State<GnTextField> createState() => _GnTextFieldState();
}

class _GnTextFieldState extends State<GnTextField> {
  FocusNode? _own;
  FocusNode get _focus =>
      widget.focusNode ?? (_own ??= FocusNode(debugLabel: 'GnTextField'));

  @override
  void initState() {
    super.initState();
    _focus.addListener(_rebuild);
  }

  @override
  void didUpdateWidget(GnTextField old) {
    super.didUpdateWidget(old);
    if (old.focusNode != widget.focusNode) {
      (old.focusNode ?? _own)?.removeListener(_rebuild);
      _focus.addListener(_rebuild);
    }
  }

  @override
  void dispose() {
    _focus.removeListener(_rebuild);
    _own?.dispose();
    super.dispose();
  }

  void _rebuild() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final gn = context.gn;
    final error = widget.errorText;
    final focused = _focus.hasFocus && widget.enabled;
    final line = error != null ? gn.danger : (focused ? gn.accent : gn.line);
    final note = error ?? widget.message;
    final style = GnType.body.copyWith(fontSize: 16, color: gn.ink);
    final multiline = widget.lines > 1;
    return Opacity(
      opacity: widget.enabled ? 1 : .45,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 6,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4),
            child: Text(
              widget.label,
              style: GnType.bodySm.copyWith(
                fontWeight: FontWeight.w700,
                color: gn.inkMuted,
              ),
            ),
          ),
          Container(
            height: multiline ? null : 54,
            padding: EdgeInsets.symmetric(
              horizontal: 16,
              vertical: multiline ? 14 : 0,
            ),
            alignment: multiline
                ? AlignmentDirectional.topStart
                : AlignmentDirectional.centerStart,
            decoration: BoxDecoration(
              color: gn.surface,
              borderRadius: BorderRadius.circular(GnRadius.md),
              border: Border.all(
                color: line,
                width: error != null || focused ? 1.5 : 1,
              ),
            ),
            child: Semantics(
              label: widget.label,
              child: TextField(
                controller: widget.controller,
                focusNode: _focus,
                enabled: widget.enabled,
                obscureText: widget.obscureText,
                keyboardType: widget.keyboardType,
                textInputAction: widget.textInputAction,
                autofillHints: widget.autofillHints,
                inputFormatters: widget.inputFormatters,
                onChanged: widget.onChanged,
                onSubmitted: widget.onSubmitted,
                autofocus: widget.autofocus,
                minLines: widget.lines,
                maxLines: widget.lines,
                style: style,
                cursorColor: gn.accent,
                cursorHeight: 22,
                decoration: InputDecoration.collapsed(
                  hintText: widget.hint,
                  hintStyle: style.copyWith(color: gn.inkSubtle),
                ),
              ),
            ),
          ),
          if (note != null)
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 4),
              child: Text(
                note,
                style: GnType.label.copyWith(
                  fontWeight: FontWeight.w400,
                  color: error != null ? gn.danger : gn.inkMuted,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// The error line on its own, under a control that is not a field (a wheel,
/// a date row): an info icon, [message] in red and an optional text [action]
/// that resolves it.
class GnFieldError extends StatelessWidget {
  const GnFieldError(this.message, {super.key, this.action});

  final String message;

  /// A [GnButton] of [GnButtonKind.text], small.
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final danger = context.gn.danger;
    return Semantics(
      liveRegion: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: GnSpace.xs),
        child: Row(
          spacing: 6,
          children: [
            GnIcon(GnIcons.info, size: 16, color: danger),
            Expanded(
              child: Text(
                message,
                style: GnType.bodySm.copyWith(
                  fontSize: 13,
                  height: 18 / 13,
                  color: danger,
                ),
              ),
            ),
            ?action,
          ],
        ),
      ),
    );
  }
}
