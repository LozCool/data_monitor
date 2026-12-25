import 'package:flutter/widgets.dart';

import 'package:flutter_hooks/flutter_hooks.dart';

/// A widget that does not have any mutable state.
///
/// It does, however, take an argument which is a list of what can be described
/// as values that, when changed, should be notified in someway. The values to
/// be notified should already have been constructed prior to calling this class.
///
/// The list of values to be notified must be of type ValueNotifier. They will
/// be subscribed to during construction and then any changes will be used by
/// a builder 'Function' that describes part of the user interface by building
/// a constellation of other widgets that describe the user interface more
/// concretely.
///
/// It can be used for tracking data changes that are very local to parts of
/// the application. To a single value extent.
class ValueListener extends HookWidget
{
  late final void Function() _onNotified;

  final List<ValueNotifier>           _values;
  final Widget Function(BuildContext) _builder;

  ValueListener(
      this._values,

      {required this._builder}) : super(key: GlobalKey())
  {
    void listener() {
      Element element = (key as GlobalKey).currentContext as Element;

      element.markNeedsBuild();
    }
    _onNotified = listener;

    for (ValueNotifier value in _values) {
      value.addListener(_onNotified);
    }
  }

  @override
  Widget build(
      BuildContext context)
  {
    useEffect(() {
      return () {
        for (ValueNotifier value in _values) {
          value.removeListener(_onNotified);
        }
      };
    }, []);

    return _builder(context);
  }
}
