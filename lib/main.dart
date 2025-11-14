import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:jni/jni.dart';
import 'package:test_jni/android_utils.g.dart' as jb;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Flutter Demo', home: const HomePage());
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _onPressed() {
    jb.Activity mainActivity() => Jni.androidActivity(
      PlatformDispatcher.instance.engineId!,
    )!.as(jb.Activity.type);

    mainActivity().runOnUiThread(
      jb.Runnable.implement(
        jb.$Runnable(
          run: () {
            jb.Toast.makeText$1(
              mainActivity(),
              "Hello from dart!".toJString(),
              0,
            )?.show();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FilledButton(onPressed: _onPressed, child: Text('Show toast')),
      ),
    );
  }
}
