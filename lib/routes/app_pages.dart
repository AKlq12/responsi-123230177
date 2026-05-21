import 'package:get/get.dart';
import '../../screens/login/login_binding.dart';
import '../../screens/login/login_view.dart';
import '../../screens/home/home_binding.dart';
import '../../screens/home/home_view.dart';
import '../../screens/favorites/favorites_binding.dart';
import '../../screens/favorites/favorites_view.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: Routes.LOGIN,
      page: () => LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(name: Routes.HOME, page: () => HomeView(), binding: HomeBinding()),
    GetPage(
      name: Routes.FAVORITES,
      page: () => FavoritesView(),
      binding: FavoritesBinding(),
    ),
  ];
}
