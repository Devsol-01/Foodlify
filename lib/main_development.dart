import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:foodlify/main.dart';

import 'bootstrap.dart';

void main()  async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env.development');
  await bootstrap(
    () => DevicePreview(
      builder: (context) {
        return const MyApp();
      },
    ),
  );
}
