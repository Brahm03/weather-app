import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiService {
  static final String weatherAPIurl =
      "https://open-weather13.p.rapidapi.com/fivedaysforcast?";
  static final String rapiApiKey =
      "a2587d8efemsh0c140e5ed306e5dp115dcdjsn28eb48fb3134";
  static Future<Map> getWeather({required double latitude, required double longtitude}) async {
    try {
      final response = await http.get(
          Uri.parse("${weatherAPIurl}latitude=$latitude&longitude=$longtitude&lang=EN"),
          headers: {"x-rapidapi-key": rapiApiKey});

      if (response.statusCode >= 200 && response.statusCode < 300) {
        // * success
        return json.decode(response.body);
      } else {
        throw HttpException(response.body);
      }
    } on SocketException catch (_) {
      // * no internet
      throw SocketException('No internet please check your connection !');
    } on TimeoutException catch (_) {
      throw TimeoutException('please try again !');
    } on FormatException catch (_) {
      throw FormatException('Something went wrong ! try again');
    } catch (error) {
      throw Exception(error);
    }
  }
}
