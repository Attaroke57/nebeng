import 'package:get/get.dart';
import 'package:nebeng/Page/Login/Controller.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(() => LoginController());
  }
}