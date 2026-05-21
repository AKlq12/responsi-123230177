import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';
import 'services/auth_service.dart';
import 'services/hive_service.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.init();
  await initServices();

  runApp(MyApp());
}

Future<void> initServices() async {
  await Get.putAsync(() => HiveService().init());
  await Get.putAsync(() => AuthService().init());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final authService = Get.find<AuthService>();
    return GetMaterialApp(
      title: 'Harry Potter Book App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[50],
      ),
      initialRoute: authService.isLoggedIn.value ? Routes.HOME : Routes.LOGIN,
      getPages: AppPages.pages,
    );
  }
}
