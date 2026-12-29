import 'package:flutter/material.dart';

import 'app.dart';
import 'core/utils/cache_helper.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.init();
  runApp(const NewsApp());
}

