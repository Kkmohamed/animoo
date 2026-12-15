import 'dart:io';

import 'package:animoo/core/database/api/api_constants.dart';
import 'package:animoo/core/database/api/dio_service.dart';
import 'package:animoo/core/error/server_exception.dart';
import 'package:dio/dio.dart';

class AuthApi {
  AuthApi._();
  static Future signup(File image) async {
    try {
      DioService dioService = DioService(Dio());
      var response = await dioService.post(
        path: ApiConstants.signUpEndpoint,
        body: FormData.fromMap({
          ApiConstants.firstName: 'Ahmed',
          ApiConstants.lastName: 'Ali',
          ApiConstants.email: 'Ali@example.com',
          ApiConstants.password: 'qwerty12345A@',
          ApiConstants.phone: '01102506959',
          ApiConstants.image: await MultipartFile.fromFile(
            image.path,
            filename: image.path.split("/").last,
          ),
        }),
      );
      print(response);
    } on ServerException catch (e) {
      print(e.message);
      print(e.data);
      print(e.statusCode);
    } catch (e) {
      print(e.toString());
    }
  }
}
