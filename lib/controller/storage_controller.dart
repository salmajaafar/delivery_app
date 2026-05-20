import 'package:delivero_app/core/services/storage_services.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class StorageController extends GetxController {
  var username = ''.obs;

  void saveUsername(String name) {
    username.value = name;
    StorageService.saveData('username', name);
  }

  void loadUsername() {
    username.value = StorageService.getData('username') ?? '';
  }

  void clearUsername() {
    username.value = '';
    StorageService.removeData('username');
  }
}