import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

class LoggingInterceptor extends Interceptor {
  final Logger _logger;

  LoggingInterceptor(this._logger);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    _logger.i('╔═══════════════════════════════════════════════════════════════');
    _logger.i('║ REQUEST');
    _logger.i('╠═══════════════════════════════════════════════════════════════');
    _logger.i('║ ${options.method.toUpperCase()} ${options.uri}');
    _logger.i('╠═══════════════════════════════════════════════════════════════');
    _logger.i('║ Headers:');
    options.headers.forEach((key, value) {
      _logger.i('║ $key: $value');
    });
    
    if (options.data != null) {
      _logger.i('╠═══════════════════════════════════════════════════════════════');
      _logger.i('║ Body:');
      _logger.i('║ ${options.data}');
    }
    
    if (options.queryParameters.isNotEmpty) {
      _logger.i('╠═══════════════════════════════════════════════════════════════');
      _logger.i('║ Query Parameters:');
      options.queryParameters.forEach((key, value) {
        _logger.i('║ $key: $value');
      });
    }
    
    _logger.i('╚═══════════════════════════════════════════════════════════════');
    
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    _logger.i('╔═══════════════════════════════════════════════════════════════');
    _logger.i('║ RESPONSE [${response.statusCode}]');
    _logger.i('╠═══════════════════════════════════════════════════════════════');
    _logger.i('║ ${response.requestOptions.method.toUpperCase()} ${response.requestOptions.uri}');
    _logger.i('╠═══════════════════════════════════════════════════════════════');
    _logger.i('║ Headers:');
    response.headers.forEach((key, value) {
      _logger.i('║ $key: $value');
    });
    _logger.i('╠═══════════════════════════════════════════════════════════════');
    _logger.i('║ Body:');
    _logger.i('║ ${response.data}');
    _logger.i('╚═══════════════════════════════════════════════════════════════');
    
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _logger.e('╔═══════════════════════════════════════════════════════════════');
    _logger.e('║ ERROR [${err.response?.statusCode}]');
    _logger.e('╠═══════════════════════════════════════════════════════════════');
    _logger.e('║ ${err.requestOptions.method.toUpperCase()} ${err.requestOptions.uri}');
    _logger.e('╠═══════════════════════════════════════════════════════════════');
    _logger.e('║ Error Type: ${err.type}');
    _logger.e('║ Error Message: ${err.message}');
    
    if (err.response != null) {
      _logger.e('╠═══════════════════════════════════════════════════════════════');
      _logger.e('║ Response Data:');
      _logger.e('║ ${err.response?.data}');
    }
    
    _logger.e('╚═══════════════════════════════════════════════════════════════');
    
    handler.next(err);
  }
}
