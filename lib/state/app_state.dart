import 'package:flutter/foundation.dart';

class AppState extends ChangeNotifier {
final Map<String, dynamic> _cache = {};

T? getFromCache<T>(String key) {
if (_cache.containsKey(key)) return _cache[key] as T;
return null;
}

void saveToCache(String key, dynamic value) {
_cache[key] = value;
}

void clearCache() {
_cache.clear();
notifyListeners();
}
}