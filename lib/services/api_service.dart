import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hello_word/models/model_photos.dart';
import '../models/model_berita.dart';

class ApiService {
  static const String urlPhotos = "https://jsonplaceholder.typicode.com/photos";


  static const String urlGetBerita =
      "http://192.168.100.69:3000/getBerita.php";

  static const String urlGambarBerita =
      "http://192.168.100.69:3000/gambar/";

  static const String urlRegister ="http://192.168.100.69:3000/register.php";
  static const String urlLogin ="http://192.168.100.69:3000/login.php";

  static Future<List<ModelPhotos>> fetchDataPhotos() async {
    final response = await http.get(Uri.parse(urlPhotos));



    if(response.statusCode == 200) {
      List jsonData = json.decode(response.body);
      return jsonData.take(50)
          .map((e) => ModelPhotos.fromJson(e))
          .toList();
    } else {
      throw Exception("Gagal mengambil data");
    }
  }

  static Future<List<Datum>> getDataBerita() async {
    final response = await http.get(Uri.parse(urlGetBerita));

    if (response.statusCode == 200) {
      final model = modelBeritaFromJson(response.body);
      return model.data;
    } else {
      throw Exception("Gagal mengambil data");
    }
  }
}