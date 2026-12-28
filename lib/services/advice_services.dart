import 'dart:convert';
import 'package:http/http.dart' as http;

class AdviceServices {
  static const String _url = 'https://api.adviceslip.com/advice';

  Future<String> fetchAdvice() async {
    final response = await http.get(Uri.parse(_url));
    if (response.statusCode != 200) {
      throw Exception('Failed to load advice');
    }
    final Map<String, dynamic> data = jsonDecode(response.body);
    final Map<String, dynamic> slip = data['slip'];
    return slip['advice'] as String;
  }
}
