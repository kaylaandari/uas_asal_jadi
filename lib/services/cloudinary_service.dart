import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class CloudinaryService {
  static const cloudName = "dnmk0gnoz";
  static const uploadPreset = "recipe_upload";

  static Future<String?> uploadImage(File imageFile) async {
    final url = Uri.parse(
      "https://api.cloudinary.com/v1_1/$cloudName/image/upload",
    );

    final request = http.MultipartRequest("POST", url);

    request.fields["upload_preset"] = uploadPreset;

    request.files.add(
      await http.MultipartFile.fromPath("file", imageFile.path),
    );

    final response = await request.send();

    final body = await response.stream.bytesToString();

    if (response.statusCode == 200) {
      final responseData = jsonDecode(body);

      return responseData["secure_url"];
    }

    return null;
  }
}
