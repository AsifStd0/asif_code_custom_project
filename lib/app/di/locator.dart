import 'package:asif_codes_custom/app/config/app_config.dart';
import 'package:asif_codes_custom/data/datasources/local/storage/unified_local_storage_service_impl.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GetIt locator = GetIt.instance;

Future<void> setupLocator() async {
  if (locator.isRegistered<Dio>()) {
    return;
  }

  final prefs = await SharedPreferences.getInstance();
  if (!locator.isRegistered<SharedPreferences>()) {
    locator.registerSingleton<SharedPreferences>(prefs);
  }

  if (!locator.isRegistered<UnifiedLocalStorageServiceImpl>()) {
    final storageService = UnifiedLocalStorageServiceImpl();
    await storageService.initialize();
    locator.registerSingleton<UnifiedLocalStorageServiceImpl>(storageService);
  }

  if (!locator.isRegistered<Dio>()) {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.apiBaseUrl,
        connectTimeout: AppConfig.connectTimeout,
        receiveTimeout: AppConfig.receiveTimeout,
        headers: AppConfig.defaultHeaders,
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          try {
            final storage = locator<UnifiedLocalStorageServiceImpl>();
            final token = storage.getToken();
            if (token != null && token.isNotEmpty) {
              options.headers['Authorization'] = 'Bearer $token';
            }
          } catch (_) {}
          return handler.next(options);
        },
        onError: (error, handler) async {
          if (error.response?.statusCode == 401) {
            final storage = locator<UnifiedLocalStorageServiceImpl>();
            await storage.logout();
          }
          return handler.next(error);
        },
      ),
    );

    locator.registerSingleton<Dio>(dio);
  }
}
