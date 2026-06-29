import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:dwior/config.dart';

class BaseProvider extends GetConnect {
  @override
  void onInit() {
    var env = ConfigEnvironments.getEnvironments();
    baseUrl = env['url'];

    httpClient.addRequestModifier<dynamic>((request) {
      // Add standard headers here (auth token, etc)
      request.headers['Accept'] = 'application/json';
      return request;
    });

    httpClient.addResponseModifier((request, response) {
      // Global error handling or logging
      if (response.hasError) {
        debugPrint(
          "BaseProvider Error: [${response.statusCode}] ${response.statusText}",
        );
      }
      return response;
    });

    super.onInit();
  }
}
