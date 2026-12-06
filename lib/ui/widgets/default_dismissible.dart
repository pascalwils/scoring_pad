import 'package:material_ui/material_ui.dart';
import 'package:watch_it/watch_it.dart';

import '../app_color_schemes.dart';
import '../graphic_tools.dart';

class DefaultDismissible extends WatchingWidget {
  final IconData icon;
  final Function() onDismissed;
  final ConfirmDismissCallback? confirmDismiss;
  final Widget child;

  const DefaultDismissible({
    required super.key,
    required this.icon,
    required this.onDismissed,
    this.confirmDismiss,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    // Whether the swipe went far enough to dismiss. Kept (and disposed) with the element, not with this widget,
    // which is recreated each time the list is rebuilt.
    final statusHolder = createOnce(() => ValueNotifier(false), dispose: (notifier) => notifier.dispose());
    final enabled = watch(statusHolder).value;
    final scheme = Theme.of(context).colorScheme.dismissibleScheme;
    final background = enabled ? scheme.enabledBackground : scheme.disabledBackground;
    final iconColor = computeColorForText(background);

    return Dismissible(
      key: key!,
      background: Container(
        alignment: AlignmentDirectional.centerEnd,
        color: background,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Icon(icon, color: iconColor),
        ),
      ),
      direction: DismissDirection.endToStart,
      onUpdate: (details) {
        if (details.reached && !details.previousReached) {
          statusHolder.value = true;
        } else if (!details.reached && details.previousReached) {
          statusHolder.value = false;
        }
      },
      onDismissed: (direction) {
        onDismissed();
      },
      confirmDismiss: confirmDismiss,
      child: child,
    );
  }
}
