import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'variables.dart';

final ValueNotifier<int> languageRevision = ValueNotifier(0);

Future<void> changeLanguage(String? language) async {
  String? uiStringsPath;
  switch (language) {
    case "English":
      uiStringsPath = 'assets/ui-english.json';
      language = 'en';
      break;
    case "Español":
      uiStringsPath = 'assets/ui-spanish.json';
      language = 'es';
      break;
  }

  if (uiStringsPath == null) {
    return;
  }

  final String uiStringsStr = await rootBundle.loadString(uiStringsPath);
  uiStrings = jsonDecode(uiStringsStr);
  languageRevision.value++;
}
