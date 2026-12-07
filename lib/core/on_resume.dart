import 'package:flutter/widgets.dart';

/// Calls [onResume] each time the app comes back to the foreground, as
/// after the user changed a permission in the system settings.
class OnResume extends StatefulWidget {
  const OnResume({super.key, required this.onResume, required this.child});

  final VoidCallback onResume;
  final Widget child;

  @override
  State<OnResume> createState() => _OnResumeState();
}

class _OnResumeState extends State<OnResume> {
  late final AppLifecycleListener _listener;

  @override
  void initState() {
    super.initState();
    _listener = AppLifecycleListener(onResume: () => widget.onResume());
  }

  @override
  void dispose() {
    _listener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
