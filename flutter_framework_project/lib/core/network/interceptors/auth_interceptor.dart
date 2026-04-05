import 'package:dio/dio.dart';

import '../../constants/app_constants.dart';
import '../../utils/storage_helper.dart';

class AuthInterceptor extends Interceptor {
  final Dio _dio;

  AuthInterceptor(this._dio);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    // Add auth token to request if available
    final token = await StorageHelper.getString(AppConstants.tokenKey);
    
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // Handle token refresh on 401
    if (err.response?.statusCode == 401) {
      final refreshToken = await StorageHelper.getString(AppConstants.refreshTokenKey);
      
      if (refreshToken != null && refreshToken.isNotEmpty) {
        try {
          // Attempt to refresh token
          final response = await _dio.post(
            '/auth/refresh',
            data: {'refresh_token': refreshToken},
          );
          
          if (response.statusCode == 200) {
            final newToken = response.data['token'];
            final newRefreshToken = response.data['refresh_token'];
            
            // Save new tokens
            await StorageHelper.setString(AppConstants.tokenKey, newToken);
            await StorageHelper.setString(AppConstants.refreshTokenKey, newRefreshToken);
            
            // Retry original request with new token
            final opts = err.requestOptions;
            opts.headers['Authorization'] = 'Bearer $newToken';
            
            final retryResponse = await _dio.fetch(opts);
            handler.resolve(retryResponse);
            return;
          }
        } catch (e) {
          // Token refresh failed, clear tokens and let error propagate
          await StorageHelper.remove(AppConstants.tokenKey);
          await StorageHelper.remove(AppConstants.refreshTokenKey);
        }
      }
    }
    
    handler.next(err);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // Handle successful responses
    handler.next(response);
  }
}
