import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/shared_pref_utils.dart';

class MostRecentleyProvider extends ChangeNotifier {
  List<int> mostRenctelyIndices = [];

  /// قراءة الداتا
  Future<void> refreshMostRecentList() async {
    final prefs = await SharedPreferences.getInstance();
    final storedList = prefs.getStringList(PrefKey.mostRecntlyKey) ?? [];
    mostRenctelyIndices = storedList.map(int.parse).toList();
    notifyListeners();
  }

  /// تحديث الداتا
  Future<void> updateMostRecentIndcisList(int newSuraIndex) async {
    final prefs = await SharedPreferences.getInstance();
    var cachedList = prefs.getStringList(PrefKey.mostRecntlyKey) ?? [];

    final newIndexStr = newSuraIndex.toString();

    if (cachedList.contains(newIndexStr)) {
      cachedList.remove(newIndexStr);
    }
    cachedList.insert(0, newIndexStr);

    if (cachedList.length > 5) {
      cachedList = cachedList.take(5).toList();
    }

    await prefs.setStringList(PrefKey.mostRecntlyKey, cachedList);
  }
}

