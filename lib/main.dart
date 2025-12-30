import 'package:english_toeic/app_router.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: true, // bật giả lập thiết bị
      builder: (context) => MyApp(), // app của bạn
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      useInheritedMediaQuery: true, // quan trọng để DevicePreview hoạt động
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      initialRoute: AppRouter.home,
      onGenerateRoute: AppRouter.onGenerateRoute,
      debugShowCheckedModeBanner: false,

      // home: Scaffold(
      //   appBar: AppBar(title: Text("Demo Device Preview")),
      //   body: Center(child: Text("Hello Flutter!")),
      // ),
    );
  }
}
