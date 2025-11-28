import 'package:flutter/material.dart';
import 'package:mobx/mobx.dart';

part 'mobx_theme_store.g.dart';

class ThemeStore = ThemeStoreBase with _$ThemeStore;

abstract class ThemeStoreBase with Store {
  ThemeStoreBase();

  @observable
  ThemeMode themeMode = ThemeMode.light;

  @computed
  bool get isDarkMode => themeMode == ThemeMode.dark;

  @action
  void toggleTheme() {
    themeMode = isDarkMode ? ThemeMode.light : ThemeMode.dark;
  }

  @action
  void setThemeMode(ThemeMode mode) {
    themeMode = mode;
  }
}
