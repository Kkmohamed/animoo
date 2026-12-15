import 'package:animoo/core/database/api/api_constants.dart';
import 'package:animoo/core/database/api/api_consumer.dart';
import 'package:animoo/core/error/server_exception.dart';
import 'package:animoo/core/resources/consts_values.dart';
import 'package:dio/dio.dart';

class ApiService extends ApiConsumer {
  Dio dio;
  ApiService(this.dio) {
    dio.options.baseUrl = ApiConstants.baseUrl;
  }
  @override
  Future<dynamic> delete({
    required String path,
    Map<String, dynamic>? queryParameters,
  }) {
    // TODO: implement delete
    throw UnimplementedError();
  }

  @override
  Future<dynamic> get({
    required String path,
    Map<String, dynamic>? queryParameters,
  }) {
    // TODO: implement get
    throw UnimplementedError();
  }

  @override
  Future<dynamic> post({
    required String path,
    Map<String, dynamic>? queryParameters,
    required Map<String, dynamic> body,
  }) async {
    try {
      Response response = await dio.post(
        path,
        data: body,
        queryParameters: queryParameters,
      );
      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        return response.data;
      } else {
        throw ServerException(
          message:
              response.statusMessage ?? ConstsValuesManager.someThingWentWrong,
          data: response.data as Map<String, dynamic>,
          statusCode: response.statusCode!,
        );
      }
    } catch (e) {
      await handleDioException(e);
    }
  }

  Future<void> handleDioException(Object e) async {
    if (e is DioException) {
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
          throw ServerException(
            message: ConstsValuesManager.connectionTimeout,
            data: e.response?.data,
            statusCode: e.response!.statusCode ?? 408,
          );

        case DioExceptionType.sendTimeout:
          throw ServerException(
            message: ConstsValuesManager.sendTimeout,
            data: e.response?.data,
            statusCode: e.response!.statusCode ?? 408,
          );
        case DioExceptionType.receiveTimeout:
          throw ServerException(
            message: ConstsValuesManager.receiveTimeout,
            data: e.response?.data,
            statusCode: e.response!.statusCode ?? 408,
          );
        case DioExceptionType.badCertificate:
          throw ServerException(
            message: ConstsValuesManager.badCertificate,
            data: e.response?.data,
            statusCode: e.response!.statusCode ?? 408,
          );
        case DioExceptionType.badResponse:
          throw ServerException(
            message: ConstsValuesManager.badResponse,
            data: e.response?.data,
            statusCode: e.response!.statusCode ?? 408,
          );
        case DioExceptionType.cancel:
          throw ServerException(
            message: ConstsValuesManager.cancel,
            data: e.response?.data,
            statusCode: e.response!.statusCode ?? 408,
          );
        case DioExceptionType.connectionError:
          throw ServerException(
            message: ConstsValuesManager.connectionError,
            data: e.response?.data,
            statusCode: e.response!.statusCode ?? 408,
          );
        case DioExceptionType.unknown:
          throw ServerException(
            message: ConstsValuesManager.unknown,
            data: e.response?.data,
            statusCode: e.response!.statusCode ?? 408,
          );
        case DioExceptionType.transformTimeout:
          throw ServerException(
            message: ConstsValuesManager.transformTimeout,
            data: e.response?.data,
            statusCode: e.response!.statusCode ?? 408,
          );
      }
    }
  }

  @override
  Future<dynamic> put({
    required String path,
    Map<String, dynamic>? queryParameters,
    required Map<String, dynamic> body,
  }) {
    // TODO: implement put
    throw UnimplementedError();
  }
}
