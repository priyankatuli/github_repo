import 'package:get/get.dart';
import 'package:github_repo/features/home/controller/repo_controller.dart';

class HomeBinding extends Bindings{
  @override
  void dependencies() {
     Get.put<RepoController>(RepoController());
  }

}