import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:jni/jni.dart';
import 'package:test_jni/android_utils.g.dart' as jb;

void main() {
  print('Dart: main()');

  {
    final activity = Jni.androidActivity(
      PlatformDispatcher.instance.engineId!,
    )!.as(jb.MainActivity.type);

    try {
      final intent = activity.getIntent();
      try {
        print('MainActivity.intent: $intent');
      } finally {
        intent?.release();
      }

      print('Dart: MainActivity.setAndroidIntentListener(…);');
      activity.setAndroidIntentListener(
        jb.AndroidIntentListener.implement(
          jb.$AndroidIntentListener(
            onIntent: (intent, buffered) {
              try {
                print('buffered: $buffered, intent: $intent');
                return false;
              } finally {
                intent.release();
              }
            },
          ),
        ),
      );
      print('Dart: MainActivity.setAndroidIntentListener(…); done');
    } finally {
      activity.release();
    }
  }

  print('Dart: runApp(const MyApp());');
  runApp(const MyApp());
  print('Dart: runApp(const MyApp()); done');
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('Hello world!')));
  }
}
