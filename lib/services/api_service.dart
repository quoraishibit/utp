import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "https://utpapi.ibitltd.com/api";
  static const String apiKey = "345dfg3456dsfgvsdf";

  static Future<Map<String, dynamic>> fetchContent(String phone) async {
    final res = await http.post(
      Uri.parse("$baseUrl/content/get"),
      headers: {
        "Content-Type": "application/json",
        "utpapikey": apiKey
      },
      body: jsonEncode({"primary_phone": phone, "language": "bn"}),
    );

    return jsonDecode(res.body);
  }

  static Future<void> submitSurvey(int userId, int contentId, bool correct) async {
    await http.post(
      Uri.parse("$baseUrl/submit-survey"),
      headers: {
        "Content-Type": "application/json",
        "utpapikey": apiKey
      },
      body: jsonEncode({
        "user_id": userId,
        "user_type_id": 3,
        "customer_id": 1,
        "content_id": contentId,
        "result": correct ? "1" : "0"
      }),
    );
  }
}
