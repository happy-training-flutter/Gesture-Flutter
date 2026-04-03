import 'dart:io';

import 'package:gesturerecognition/my_camera_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var isPermissionGranted = Platform.isAndroid ? false : true;
  static const cameraPermission = MethodChannel('camera_permission');

  @override
  void initState() {
    super.initState();
    if (Platform.isAndroid) {
      _getCameraPermission();
    }
  }

  Future<void> _getCameraPermission() async {
    try {
      final bool result = await cameraPermission.invokeMethod(
        'getCameraPermission',
      );
      if (result) {
        setState(() {
          isPermissionGranted = true;
        });
      } else {
        debugPrint("camera permission denied");
      }
    } on PlatformException catch (e) {
      debugPrint("Failed to get biometric: ${e.message}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isPermissionGranted 
        ? SafeArea(child: const MyCameraView())
        : const Center(child: Text('Permission Denied')),
    );
  }
}
