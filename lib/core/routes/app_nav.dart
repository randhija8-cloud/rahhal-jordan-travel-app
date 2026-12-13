import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/nav_controller.dart';
import 'package:rahhal/core/routes/app_routes.dart';

/// Small helpers for moving between the main tabs from anywhere in the app.
class AppNav {
  AppNav._();

  /// Closes every page above the main shell and shows the given tab.
  static void openTab(BuildContext context, int tab) {
    context.read<NavController>().setIndex(tab);
    Get.until((route) => route.settings.name == AppRoutes.main);
  }
}
