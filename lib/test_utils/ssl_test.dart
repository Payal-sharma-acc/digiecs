import 'dart:io';
import 'dart:convert';

void testConnection() async {
  try {
    final client = HttpClient();

    // TEMPORARILY accept any certificate (for debugging only!)
    client.badCertificateCallback = (cert, host, port) => true;

    final request = await client.postUrl(
      Uri.parse("https://digiinternal.digicodesoftware.com/api/Login/login"),
    );

    request.headers.contentType = ContentType.json;
    request.write(jsonEncode({
      "email": "test@gmail.com",
      "password": "Test@123",
      "FcmToken": "demo-token"
    }));

    final response = await request.close();
    final responseBody = await response.transform(utf8.decoder).join();
    print("✅ Response: $responseBody");
  } catch (e, stack) {
    print("❌ Error: $e\n$stack");
  }
}
