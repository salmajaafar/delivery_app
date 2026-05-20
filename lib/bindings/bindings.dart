// // ملف bindings لكل صفحة
// import 'package:delivero_app/controller/CurvedNavigation_Bar_controller.dart';
// import 'package:delivero_app/controller/auth_controller.dart';
// import 'package:delivero_app/controller/product_controller.dart';
// import 'package:get/get.dart';

// // Binding للصفحة الرئيسية
// class HomeBinding extends Bindings {
//   @override
//   void dependencies() {
//     Get.lazyPut<CurvedNavigationBarcontroller>(() => CurvedNavigationBarcontroller());
//   }
// }

// // Binding لصفحة المنتجات
// class ProductBinding extends Bindings {
//   @override
//   void dependencies() {
//     Get.lazyPut<ProductController>(() => ProductController());
//   }
// }

// // AuthController
// class AuthenticationBinding extends Bindings {
//   @override
//   void dependencies() {
//     Get.lazyPut<AuthController>(() => AuthController());
//   }
// }

// // Binding لصفحة الطلبات
// // class OrderBinding extends Bindings {
// //   @override
// //   void dependencies() {
// //     Get.lazyPut<OrderController>(() => OrderController());
// //   }
// // }

// // Binding لصفحة الإعدادات
// // class SettingsBinding extends Bindings {
// //   @override
// //   void dependencies() {
// //     Get.lazyPut<SettingsController>(() => SettingsController());
// //   }
// // }

// // ملف routes.dart لتنظيم المسارات


// class AppRoutes {
//   static const home = '/home';
//   static const products = '/products';
//   static const Authentication = '/Authentication';
//   static const orders = '/orders';
//   static const settings = '/settings';

//   static final routes = [
//     GetPage(name: home, page: () => HomeView(), binding: HomeBinding()),
//     GetPage(name: products, page: () => ProductView(), binding: ProductBinding()),
//     GetPage(name: Authentication, page: () => Authentication(), binding: AuthenticationBinding()),
//     GetPage(name: orders, page: () => OrderView(), binding: OrderBinding()),
//     GetPage(name: settings, page: () => SettingsView(), binding: SettingsBinding()),
//   ];
// }
//1.bindings
//2.middlware