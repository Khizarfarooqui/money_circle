import 'dart:io';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import '../models/response/contactUsResponse/contact_us_response.dart';
import '../network/base_repository.dart';
import '../network/endpoints.dart';
import '../utils/enum/api_method.dart';

class ContactUsRepository extends BaseRepository {
  Future<ContactUsResponse> contactUsApi({
    required String issue,
    required File imageFile,
  }) async {
    final formData = FormData();

    final mimeType = lookupMimeType(imageFile.path) ?? 'image/jpeg'; 

    formData.fields.add(MapEntry("issue", issue));
    formData.files.add(
      MapEntry(
        "images",
        await MultipartFile.fromFile(
          imageFile.path,
          contentType: MediaType.parse(mimeType),
        ),
      ),
    );

    final json = await dioClient.safeFormDataRequest(
      method: ApiMethod.post,
      endpoint: Endpoints.contactUs,
      body: formData,
      decoder: ContactUsResponse.fromJson,
      mockData: ContactUsResponse.mock(),
    );

    return json;
  }
}
