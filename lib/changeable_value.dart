import 'package:flutter/widgets.dart';

/// A class that monitors a value of any type for a change and reports
/// the old and new values via an optional callback when a change
/// occurs.
///
/// The constructor also takes an int key that can be used to identify
/// the value that has changed (in the callback).
///
/// You can use this class to build a dynamic database if you use code
/// similar to the following:
///
///     class Database
///     {
///       List<ChangeableValue<dynamic>> database = [];
///
///       Database() {
///         database.add(ChangeableValue<bool>  (1, false, callback));
///         database.add(ChangeableValue<double>(2, 10.2,  callback));
///       }
///
///       void callback(dynamic key,
///                     dynamic oldValue,
///                     dynamic newValue) {
///         print('called back for $key: old is: $oldValue, new is: $newValue');
///       }
///     }
///
/// Or, for a database that uses a string as a lookup into a Map, use something
/// like the following:
///
///     class Database
///     {
///       Map<String, ChangeableValue<dynamic>> database = {};
///       String key;
///
///       Database() {
///         database[key = 'ABC'] = ChangeableValue<bool>  (key, false, callback);
///         database[key = 'XYZ'] = ChangeableValue<double>(key, 10.2,  callback);
///       }
///
///       void callback(dynamic key,
///                     dynamic oldValue,
///                     dynamic newValue) {
///         print('called back for $key: old is: $oldValue, new is: $newValue');
///       }
///     }
class ChangeableValue<T> extends ValueNotifier<T>
{
  void Function (dynamic key,
                 dynamic oldValue,
                 dynamic newValue)? valueChanged;
  dynamic oldValue;
  dynamic key;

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

