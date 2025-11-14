import 'package:get/get.dart';
import '../controllers/book_controller.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(BookController());
  }
}