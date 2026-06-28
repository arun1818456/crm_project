import '../../../exports.dart';

class InitialBinding implements Bindings {
  @override
  void dependencies() {
    // RepositoryBindings().dependencies();
    LocalSourceBindings().dependencies();
    // SplashBinding().dependencies();
  }
}
