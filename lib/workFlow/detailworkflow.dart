import 'dart:async';
import 'dart:convert';
import 'package:digicode/models/detailsalestrackermodel.dart';
import '../services/EndPoints.dart';
import '../services/httphelper.dart';

class Detailworkflow {
  /// Fetches lead data by passing a dynamic leadId directly (no SharedPreferences).
  Future<List<Lead>> getLeadById(String leadId) async {
    try {
      // Step 1: Validate leadId
      if (leadId.isEmpty) {
        print("❌ Provided leadId is empty. Returning empty list.");
        return [];
      }

      // Step 2: Build the URL
      String url = "${EndPoints.BASEURL}/api/SaleLead/GetByLeadID/$leadId";
      print("📡 Calling API: $url");

      // Step 3: Make the GET request
      var response = await HttpHelpers.getRequestWithUserId(url, leadId).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          print("⏰ Request timed out");
          throw TimeoutException("Request timed out");
        },
      );

      // Step 4: Handle null response
      if (response == null) {
        print("⚠️ Response is null");
        return [];
      }

      // Step 5: Handle successful response
      if (response.statusCode == 200) {
        final decoded = safeJsonDecode(response.body);
        if (decoded == null || decoded is! List) {
          print("⚠️ Expected a JSON list but got: $decoded");
          return [];
        }
          final leads = decoded.map<Lead>((json) => Lead.fromJson(json)).toList();
            for (var lead in leads) {
    print("📋 Remark for ${lead.organizationName}: ${lead.description}");
  }

  
        return decoded.map<Lead>((json) => Lead.fromJson(json)).toList();
      } else {
        print("❌ API Error: ${response.statusCode} - ${response.reasonPhrase}");
        print("Raw Body: ${response.body}");
        return [];
      }
    } on TimeoutException {
      print("⏱ Timeout occurred while fetching lead");
      return [];
    } catch (e) {
      print("❌ Exception in getLeadById: $e");
      return [];
    }
  }

  /// Safely decode JSON with error handling
  dynamic safeJsonDecode(String responseBody) {
    try {
      return jsonDecode(responseBody);
    } catch (e) {
      print("⚠️ JSON Decode Error: $e");
      print("Raw Response Body: $responseBody");
      return null;
    }
  }
}
