import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';

import '../utils/Utils.dart';

class HttpHelpers {
  static postRequest(String url, var data) async {
    print("request = ${json.encode(data)}  && url = $url");
    http.Response? response;
    try {
      var urlUri = Uri.parse(url);
      response = await http.post(urlUri, body: json.encode(data));
      print("response = ${response.body}  && url = $url");
    } catch (ex) {}

    return response;
  }

  static Future<http.Response?> postRequestNew(String url, var data) async {
    print("Request: ${json.encode(data)} \nURL: $url");

    try {
      var urlUri = Uri.parse(url);

      HttpClient httpClient = HttpClient();
      httpClient.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      String? accessToken = await Utils.getToken();
      IOClient ioClient = IOClient(httpClient);

      http.Response response = await ioClient.post(
        urlUri,
        body: json.encode(data),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $accessToken",
        },
      );

      print("Response: ${response.body}");
      return response;
    } catch (ex) {
      print("Exception occurred: $ex");
      return null;
    }
  }

  static Future<http.Response?> putRequestNew(String url, var data) async {
    print("PUT Request: ${json.encode(data)} \nURL: $url");

    try {
      var urlUri = Uri.parse(url);

      HttpClient httpClient = HttpClient();
      httpClient.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;

      String? accessToken = await Utils.getToken();
      IOClient ioClient = IOClient(httpClient);

      http.Response response = await ioClient.put(
        urlUri,
        body: json.encode(data),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $accessToken",
        },
      );

      print("Response: ${response.body}");
      return response;
    } catch (ex) {
      print("Exception occurred: $ex");
      return null;
    }
  }

  static Future<http.Response?> getRequest(String url, String data) async {
    print("Fetching data from URL: $url with raw body: $data");
    http.Response? response;
    try {
      String? accessToken = await Utils.getToken();
      var request = http.Request('GET', Uri.parse(url));
      request.body = data;
      request.headers['Content-Type'] = 'application/x-www-form-urlencoded';
      request.headers['Authorization'] = "Bearer $accessToken";

      var streamedResponse = await request.send();
      response = await http.Response.fromStream(streamedResponse);
    } catch (ex) {
      print("Exception occurred: $ex");
    }
    print("Response = ${response?.body} && URL = $url");
    return response;
  }

  static Future<http.Response?> getRequestWithUserId(
      String url, String userId) async {
    print("Fetching data from URL: $url with userID: $userId");

    http.Response? response;
    try {
      Uri uri = Uri.parse(url);
      final newUri = uri.replace(queryParameters: {
        ...uri.queryParameters,
        'userID': userId,
      });

      print("Full URL with userID: $newUri");

      HttpClient client = HttpClient();
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;

      IOClient ioClient = IOClient(client);

      String? accessToken = await Utils.getToken();

      if (accessToken == null || accessToken.isEmpty) {
        print("Access token is null or empty! Cannot proceed with request.");
        return null;
      }

      print("Using access token: $accessToken");

      response = await ioClient.get(
        newUri,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $accessToken",
        },
      );

      print("Response status: ${response.statusCode}");
      print("Response body: ${response.body}");

      if (response.statusCode == 401) {
        print("Unauthorized: Token may be expired or invalid.");
      }
    } catch (ex) {
      print("Exception occurred in getRequestWithUserId: $ex");
    }

    return response;
  }

  static Future<http.Response?> getRequest2(String url) async {
    print("Fetching data from URL: $url");
    http.Response? response;
    try {
      var urlUri = Uri.parse(url);
      HttpClient client = HttpClient();
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;

      IOClient ioClient = IOClient(client);
      String? accessToken = await Utils.getToken();

      response = await ioClient.get(
        urlUri,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $accessToken",
        },
      );
    } catch (ex) {
      print("Exception occurred: $ex");
    }
    print("Response = ${response?.body} && URL = $url");
    return response;
  }

  static Future<http.Response?> getRequest3(
      String url, String phoneNumber) async {
    print("Fetching data from URL: $url with phone number: $phoneNumber");

    try {
      final fullUrl = Uri.parse('$url/$phoneNumber');
      print("Full URL: $fullUrl");
      String? accessToken = await Utils.getToken();

      HttpClient client = HttpClient();
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;

      IOClient ioClient = IOClient(client);

      http.Response response = await ioClient.get(
        fullUrl,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $accessToken",
        },
      );

      print("Response Status: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        return response;
      } else {
        print("Failed to fetch data, status code: ${response.statusCode}");
        return null;
      }
    } catch (ex) {
      print("Exception occurred: $ex");
      return null;
    }
  }

  static Future<http.Response?> getRequest4(String url, int number) async {
    print("Fetching data from URL: $url and number: $number");

    http.Response? response;
    try {
      final fullUrl = Uri.parse('$url/$number');
      String? accessToken = await Utils.getToken();
      Map<String, String> headers = {
        "Authorization": "Bearer $accessToken",
        "Content-Type": "application/json",
      };
      print("Full URL: $fullUrl");

      response = await http.get(fullUrl, headers: headers);
    } catch (ex) {
      print("Exception occurred: $ex");
    }

    print("Response = ${response?.body}");
    return response;
  }

  static Future<http.Response?> getRequest5(
      String url, int number1, int number2) async {
    print("Fetching data from URL: $url and numbers: $number1, $number2");

    http.Response? response;
    try {
      final fullUrl =
          Uri.parse('$url/$number1/$number2'); // Add two numbers to URL
      String? accessToken = await Utils.getToken();
      Map<String, String> headers = {
        "Authorization": "Bearer $accessToken",
        "Content-Type": "application/json",
      };
      print("Full URL: $fullUrl");

      response = await http.get(fullUrl, headers: headers);
    } catch (ex) {
      print("Exception occurred: $ex");
    }

    print("Response = ${response?.body}");
    return response;
  }

  static Future<http.Response?> postRequest2(
      String url, Map<String, dynamic> body) async {
    print("Sending data to URL: $url and body: ${json.encode(body)}");
    http.Response? response;
    try {
      var urlUri = Uri.parse(url); // Parse the URL
      String? accessToken = await Utils.getToken();
      Map<String, String> headers = {
        "Authorization": "Bearer $accessToken",
        "Content-Type": "application/json",
      };
      response = await http.post(
        urlUri,
        headers: headers,
        body: jsonEncode(body),
      );
    } catch (ex) {
      print("Exception occurred: $ex");
    }
    print("Response = ${response?.body} && URL = $url");
    return response;
  }

  static Future<http.Response?> postRequest4(
      String url, String phoneNumber, String otp) async {
    print(
        "Fetching data from URL: $url with phone number: $phoneNumber and OTP: $otp");
    http.Response? response;
    try {
      final fullUrl = Uri.parse('$url/$phoneNumber');
      String? accessToken = await Utils.getToken();

      print("Full URL: $fullUrl");

      var request = http.Request('POST', fullUrl);

      request.headers['Content-Type'] = 'application/json';
      request.headers['Authorization'] = 'Bearer $accessToken';

      request.body = otp;

      var streamedResponse = await request.send();
      response = await http.Response.fromStream(streamedResponse);
    } catch (ex) {
      print("Exception occurred: $ex");
    }
    print("Response = ${response?.body}");
    return response;
  }

  static Future<http.Response?> postRequest5(
      String url, Map<String, dynamic> body) async {
    print("Sending data to URL: $url with body: $body");
    try {
      String? accessToken = await Utils.getToken();

      final response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          "Authorization": "Bearer ${accessToken!}" ?? '',
        },
        body: jsonEncode(body), 
      );

      print("Response = ${response.body} && URL = $url");
      return response;
    } catch (ex) {
      print("Exception occurred: $ex");
      return null;
    }
  }

  static Future<http.Response?> postRequestWithQuery(String url) async {
    try {
      print("Sending data to URL: $url");
      String? accessToken = await Utils.getToken();
      var response = await http.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          "Authorization": "Bearer ${accessToken!}" ?? '',
        },
      );

      print("Response = ${response.body}");
      return response;
    } catch (ex) {
      print("Exception occurred: $ex");
      return null;
    }
  }

  static Future<http.Response?> postRequestWithFormData(
      String url, Map<String, dynamic> data) async {
    try {
      print("Sending data to URL: $url with body: $data");

      String? accessToken = await Utils.getToken();

      var uri = Uri.parse(url);
      var request = http.MultipartRequest('POST', uri);

      data.forEach((key, value) {
        request.fields[key] = value.toString();
      });

      request.headers.addAll({
        "Authorization": "Bearer ${accessToken ?? ''}",
      });

      var response = await request.send();

      var responseBody = await response.stream.bytesToString();
      print("Response: $responseBody");

      return http.Response(responseBody, response.statusCode);
    } catch (ex) {
      print("Exception occurred: $ex");
      return null;
    }
  }

  static Future<http.Response?> patchRequestNoBody(String url) async {
    print("Sending PATCH request to: $url");

    try {
      var urlUri = Uri.parse(url);
      HttpClient httpClient = HttpClient();
      httpClient.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;

      String? accessToken = await Utils.getToken();
      IOClient ioClient = IOClient(httpClient);

      http.Response response = await ioClient.patch(
        urlUri,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $accessToken",
        },
      );

      print("Status Code: ${response.statusCode}");
      return response;
    } catch (ex) {
      print("Exception occurred: $ex");
      return null;
    }
  }

  static Future<http.Response?> deleteTask(int taskId) async {
    final String url =
        "https://marigold.digicodesoftware.com/api/AdminTodo/$taskId";
    //  final String url = "https://digiecs.digicodesoftware.com/api/AdminTodo/$taskId";
    // final String url = "https://jswirelinks.digicodesoftware.com/api/AdminTodo/$taskId";

    try {
      final accessToken = await Utils.getToken();
      final uri = Uri.parse(url);

      HttpClient httpClient = HttpClient();
      httpClient.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      IOClient ioClient = IOClient(httpClient);

      final response = await ioClient.delete(
        uri,
        headers: {
          "Authorization": "Bearer $accessToken",
          "Accept": "application/json",
        },
      );

      return response;
    } catch (ex) {
      print("Exception occurred: $ex");
      return null;
    }
  }
}
