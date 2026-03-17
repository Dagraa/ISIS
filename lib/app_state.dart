import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _items = prefs
              .getStringList('ff_items')
              ?.map((x) {
                try {
                  return ItemStruct.fromSerializableMap(jsonDecode(x));
                } catch (e) {
                  print("Can't decode persisted data type. Error: $e.");
                  return null;
                }
              })
              .withoutNulls
              .toList() ??
          _items;
    });
    _safeInit(() {
      if (prefs.containsKey('ff_userData')) {
        try {
          _userData = jsonDecode(prefs.getString('ff_userData') ?? '');
        } catch (e) {
          print("Can't decode persisted json. Error: $e.");
        }
      }
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  List<ItemStruct> _items = [];
  List<ItemStruct> get items => _items;
  set items(List<ItemStruct> value) {
    _items = value;
    prefs.setStringList('ff_items', value.map((x) => x.serialize()).toList());
  }

  void addToItems(ItemStruct value) {
    items.add(value);
    prefs.setStringList('ff_items', _items.map((x) => x.serialize()).toList());
  }

  void removeFromItems(ItemStruct value) {
    items.remove(value);
    prefs.setStringList('ff_items', _items.map((x) => x.serialize()).toList());
  }

  void removeAtIndexFromItems(int index) {
    items.removeAt(index);
    prefs.setStringList('ff_items', _items.map((x) => x.serialize()).toList());
  }

  void updateItemsAtIndex(
    int index,
    ItemStruct Function(ItemStruct) updateFn,
  ) {
    items[index] = updateFn(_items[index]);
    prefs.setStringList('ff_items', _items.map((x) => x.serialize()).toList());
  }

  void insertAtIndexInItems(int index, ItemStruct value) {
    items.insert(index, value);
    prefs.setStringList('ff_items', _items.map((x) => x.serialize()).toList());
  }

  dynamic _userData;
  dynamic get userData => _userData;
  set userData(dynamic value) {
    _userData = value;
    prefs.setString('ff_userData', jsonEncode(value));
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
