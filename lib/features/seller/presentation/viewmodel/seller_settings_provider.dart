import 'dart:io';

import 'package:flutter/material.dart';

class ShopProfileUser {
  const ShopProfileUser({
    this.shopName,
    this.businessName,
    this.email,
    this.isVerified,
  });

  final String? shopName;
  final String? businessName;
  final String? email;
  final bool? isVerified;
}

class SellerSettingsProvider extends ChangeNotifier {
  SellerSettingsProvider() : ibanController = TextEditingController();

  ShopProfileUser? currentUser;
  File? shopLogo;
  File? shopBanner;
  String? shopLogoUrl;
  String? shopBannerUrl;
  bool isEditing = false;
  bool isLoading = false;
  String? errorMessage;

  final TextEditingController ibanController;

  Future<bool> saveChanges() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    await Future<void>.delayed(const Duration(milliseconds: 150));
    isLoading = false;
    notifyListeners();
    return true;
  }

  void pickShopLogo() {}

  void pickShopBanner() {}

  @override
  void dispose() {
    ibanController.dispose();
    super.dispose();
  }
}
