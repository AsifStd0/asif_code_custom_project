import 'package:asif_codes_custom/features/home/domain/usecases/get_home_message_usecase.dart';
import 'package:flutter/foundation.dart';

class HomeViewModel extends ChangeNotifier {
  HomeViewModel(this._getHomeMessageUseCase);

  final GetHomeMessageUseCase _getHomeMessageUseCase;

  String message = '';
  bool isLoading = false;

  Future<void> load() async {
    isLoading = true;
    notifyListeners();

    message = await _getHomeMessageUseCase.call();

    isLoading = false;
    notifyListeners();
  }
}
