// import 'package:stacked/stacked_annotations.dart';
// import 'package:real_estate_app/ui/screens/login/login_view.dart';
// import 'package:real_estate_app/ui/screens/home/home_view.dart';
// import 'package:real_estate_app/ui/screens/detail/detail_view.dart';
// import 'package:real_estate_app/ui/screens/wishlist/wishlist_view.dart';

// @StackedApp(
//   routes: [
//     MaterialRoute(page: LoginView, initial: true),
//     MaterialRoute(page: HomeView),
//     MaterialRoute(page: DetailView),
//     MaterialRoute(page: WishlistView),
//   ],
//   dependencies: [],
// )
// class App {}
import 'package:stacked/stacked_annotations.dart';
import 'package:real_estate_app/ui/screens/login/login_view.dart';
import 'package:real_estate_app/ui/screens/home/home_view.dart';
import 'package:real_estate_app/ui/screens/detail/detail_view.dart';
import 'package:real_estate_app/ui/screens/wishlist/wishlist_view.dart';
import 'package:stacked_services/stacked_services.dart';

@StackedApp(
  routes: [
    MaterialRoute(page: LoginView, initial: true),
    MaterialRoute(page: HomeView),
    MaterialRoute(page: DetailView),
    MaterialRoute(page: WishlistView),
  ],
  dependencies: [LazySingleton(classType: NavigationService)],
)
class App {}
