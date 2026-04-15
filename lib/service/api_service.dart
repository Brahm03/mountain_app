import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:test_api_cubit/models/mountain_model.dart';
import 'package:http/http.dart' as http; // ! -> api ishlatish uchun
// *

class ApiService {
  static final String mountainURL =
      "https://mountain-api1.p.rapidapi.com/api/mountains/";
  static final String rapiApiKey =
      "a03e02baf1msh84599e871cd4e43p167b3cjsn3341ef4dac04"; // * dostup

  static Future<List<MountainModel>> getMountains() async {
    print('zapros ketdi');
    try {
      final response = await http
          .get(Uri.parse(mountainURL), headers: {"x-rapidapi-key": rapiApiKey});

      if (response.statusCode >= 200 && response.statusCode < 300) {
        print('Malumot keldi ${response.statusCode}');
        final List<dynamic> data = json.decode(response.body);
        return data.map((element) => MountainModel.fromJson(element)).toList();
      } else {
        print('Xato keldi api dan ${response.body}');
        throw HttpException(response.body);
      }
    } on HttpException catch (_) {
      throw HttpException("Try again !");
    } on SocketException catch (_) {
      throw SocketException("Check your internet connection !");
    } on TimeoutException catch (_) {
      throw TimeoutException('Try again !');
    } catch (error) {
      throw Exception('Something went wron !');
    }
  }
}
