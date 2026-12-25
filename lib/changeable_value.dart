import 'package:flutter/widgets.dart';

/// A class that monitors a value of any type for a change and reports
/// the old and new values via an optional callback when a change
/// occurs.
///
/// The constructor also takes a String key that can be used to identify
/// the value that has changed (in the callback).
///
/// You can use this class to build a dynamic database if you use code
/// similar to the following:
///
///     class Database
///     {
///       Map<String, ChangeableValue<dynamic>> database = {};
///       String key;
///
///       Database() {
///         database[key = 'ABC'] = ChangeableValue<bool>(key, false, callback);
///         database[key = 'XYZ'] = ChangeableValue<bool>(key, 10.2,  callback);
///       }
///
///       void callback(String key,
///                     dynamic oldValue,
///                     dynamic newValue) {
///         print('called back for $key: old is: $oldValue, new is: $newValue');
///       }
///     }
class ChangeableValue<T> extends ValueNotifier<T>
{
  void Function (String key,
                 dynamic oldValue,
                 dynamic newValue)? valueChanged;
  dynamic oldValue;
  String  key;

  ChangeableValue(
      this.key,

      super.value,

      [this.valueChanged])
  {
    if (valueChanged != null) {
      addListener(() {
        valueChanged!(key, oldValue, value);

        oldValue = value;
      });
      oldValue = value;
    }
  }
}

