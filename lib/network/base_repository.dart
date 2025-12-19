import 'package:get/get.dart';
import 'dio_client.dart';

abstract class BaseRepository {
  final dioClient = Get.find<DioClient>();
}
