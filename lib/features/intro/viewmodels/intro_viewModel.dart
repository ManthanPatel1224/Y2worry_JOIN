import 'package:flutter/material.dart';

import '../../../../routes/app_route.dart';
import '../../../core/services/local_storage_service.dart';
import '../data/models/intro_model.dart';
import '../services/intro_service.dart';

class IntroViewModel extends ChangeNotifier {
  final IntroService _service;
  final LocalStorageService _localStorage;

  IntroViewModel(this._service, this._localStorage);

  final PageController pageController = PageController();

  List<IntroModel> get pages => _service.getPages();

  int _currentPage = 0;

  int get currentPage => _currentPage;

  bool get isLastPage => _currentPage == pages.length - 1;

  void onPageChanged(int index) {
    _currentPage = index;
    notifyListeners();
  }

  Future<void> next(BuildContext context) async {
    if (!isLastPage) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOut,
      );
      return;
    }

    await finishIntro(context);
  }

  Future<void> skip(BuildContext context) async {
    await finishIntro(context);
  }

  Future<void> finishIntro(BuildContext context) async {
    await _localStorage.setFirstLaunch(false);

    if (!context.mounted) return;

    Navigator.pushReplacementNamed(context, AppRoutes.login);
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
