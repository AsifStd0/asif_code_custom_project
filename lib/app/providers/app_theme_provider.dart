import 'package:asif_codes_custom/core/constants/app_constant.dart';
import 'package:asif_codes_custom/data/datasources/local/storage/unified_local_storage_service_impl.dart';
import 'package:flutter/foundation.dart';

class AppThemeProvider extends ChangeNotifier {
  AppThemeProvider(this._storage) {
    _loadDarkMode();
  }

  final UnifiedLocalStorageServiceImpl _storage;
  bool _buyerDarkMode = false;
  bool _sellerDarkMode = false;
  String? _currentRole;

  bool get isBuyerDarkMode => _buyerDarkMode;
  bool get isSellerDarkMode => _sellerDarkMode;

  bool get isDarkMode {
    if (_currentRole == 'seller') return _sellerDarkMode;
    return _buyerDarkMode;
  }

  void setCurrentRole(String? role) {
    if (_currentRole == role) return;
    _currentRole = role;
    notifyListeners();
  }

  Future<void> _loadDarkMode() async {
    try {
      final buyer = await _storage.getBool(AppConstants.darkModeKey);
      final seller = await _storage.getBool(AppConstants.sellerDarkModeKey);
      _buyerDarkMode = buyer ?? false;
      _sellerDarkMode = seller ?? false;
      notifyListeners();
    } catch (_) {}
  }

  Future<void> setDarkModeForBuyer(bool enabled) async {
    if (_buyerDarkMode == enabled) return;
    _buyerDarkMode = enabled;
    await _storage.saveBool(AppConstants.darkModeKey, enabled);
    notifyListeners();
  }

  Future<void> setDarkModeForSeller(bool enabled) async {
    if (_sellerDarkMode == enabled) return;
    _sellerDarkMode = enabled;
    await _storage.saveBool(AppConstants.sellerDarkModeKey, enabled);
    notifyListeners();
  }

  Future<void> setDarkMode(bool enabled) async {
    if (_currentRole == 'seller') {
      await setDarkModeForSeller(enabled);
    } else {
      await setDarkModeForBuyer(enabled);
    }
  }
}
