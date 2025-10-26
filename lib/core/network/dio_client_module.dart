import 'dart:io';

import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:flutter/foundation.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http_cache_hive_store/http_cache_hive_store.dart';
import 'package:injectable/injectable.dart';
import 'package:medi_note/core/constants/api_endpoints.dart';
import 'package:medi_note/core/constants/preference_keys.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:medi_note/core/error/errors.dart' show NetworkErrorHandler;

@module
abstract class DioClientModule {
  @lazySingleton
  Future<Dio> dio() async {
    final box = GetStorage();

    // Base configuration
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        sendTimeout: const Duration(seconds: 10),
        headers: {
          HttpHeaders.contentTypeHeader: 'application/json',
          HttpHeaders.acceptHeader: 'application/json',
        },
        validateStatus: (status) =>
            status != null &&
            ((status >= 200 && status < 300) || status == 304),
      ),
    );

    // Local directories for cookie + cache
    final dir = await getApplicationDocumentsDirectory();
    final cookieJar = PersistCookieJar(
      storage: FileStorage('${dir.path}/.cookies/'),
    );
    final cacheStore = HiveCacheStore('${dir.path}/.cache/');

    // Cache options
    final cacheOptions = CacheOptions(
      store: cacheStore,
      policy: CachePolicy.request,
      hitCacheOnErrorCodes: [401, 403],
      priority: CachePriority.high,
      maxStale: const Duration(days: 3),
      keyBuilder: CacheOptions.defaultCacheKeyBuilder,
      allowPostMethod: false,
    );

    // Add interceptors
    dio.interceptors.addAll([
      DioCacheInterceptor(options: cacheOptions),
      CookieManager(cookieJar),
      NetworkErrorHandler(),
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final lang = box.read(PreferenceKeys.languageCode) ?? 'vi';
          options.headers['languageCode'] = lang;
          handler.next(options);
        },
        onResponse: (response, handler) {
          final extra = response.extra;
          final fromNetwork = extra['@fromNetwork@'];
          final cacheKey = extra['@cache_key@'];

          debugPrint(
            '[DIO CACHE] fromNetwork: $fromNetwork, cacheKey: $cacheKey',
          );
          handler.next(response);
        },
      ),
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseHeader: false,
        responseBody: true,
        error: true,
        compact: true,
      ),
    ]);

    return dio;
  }
}
