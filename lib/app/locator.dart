// app/locator.dart
import 'package:asif_codes_custom/app/config/app_config.dart';
import 'package:asif_codes_custom/core/Storage/unified_local_storage_service_impl.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GetIt locator = GetIt.instance;

Future<void> setupLocator() async {
  // Check if already initialized
  if (locator.isRegistered<Dio>()) {
    print('✅ Locator already initialized, skipping...');
    return;
  }

  // ========== STEP 1: Initialize SharedPreferences ==========
  final prefs = await SharedPreferences.getInstance();

  if (!locator.isRegistered<SharedPreferences>()) {
    locator.registerSingleton<SharedPreferences>(prefs);
  }

  // ========== STEP 2: Register & Initialize Storage FIRST ==========
  if (!locator.isRegistered<UnifiedLocalStorageServiceImpl>()) {
    // Create instance
    final storageService = UnifiedLocalStorageServiceImpl();

    // Initialize it (sets up SharedPreferences internally)
    await storageService.initialize();

    // Register the initialized instance
    locator.registerSingleton<UnifiedLocalStorageServiceImpl>(storageService);
  }

  // ========== STEP 3: Register Dio (with initialized storage) ==========
  if (!locator.isRegistered<Dio>()) {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.apiBaseUrl,
        connectTimeout: AppConfig.connectTimeout,
        receiveTimeout: AppConfig.receiveTimeout,
        headers: AppConfig.defaultHeaders,
      ),
    );

    // // Add interceptors for logging (optional)
    // if (Config.isDevelopment) {
    //   dio.interceptors.add(
    //     LogInterceptor(
    //       request: true,
    //       requestHeader: true,
    //       requestBody: true,
    //       responseHeader: true,
    //       responseBody: true,
    //       error: true,
    //     ),
    //   );
    // }

    // Add auth interceptor - NOW storage is ready!
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          try {
            // Get storage from locator
            final storage = locator<UnifiedLocalStorageServiceImpl>();
            final token = storage.getToken();

            if (token != null && token.isNotEmpty) {
              options.headers['Authorization'] = 'Bearer $token';
              // when dio call it auto get this id
              print('🔑 Token added to request');
            }
          } catch (e) {
            print('❌ Error getting token in interceptor: $e');
          }
          return handler.next(options);
        },
        onError: (error, handler) async {
          // Handle 401 Unauthorized errors
          if (error.response?.statusCode == 401) {
            print('🔐 Token expired, logging out...');
            final storage = locator<UnifiedLocalStorageServiceImpl>();
            await storage.logout();
            // Navigation logic here
          }
          return handler.next(error);
        },
      ),
    );

    locator.registerSingleton<Dio>(dio);
  }

  // // ========== STEP 4: Register Other Services ==========
  // if (!locator.isRegistered<AuthService>()) {
  //   locator.registerSingleton<AuthService>(AuthService(locator<Dio>()));
  // }

  print('✅ Locator setup completed successfully!');
}
