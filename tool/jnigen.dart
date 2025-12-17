import 'dart:io';

import 'package:jnigen/jnigen.dart';

void main(List<String> args) {
  final packageRoot = Platform.script.resolve('../');
  generateJniBindings(
    Config(
      outputConfig: OutputConfig(
        dartConfig: DartCodeOutputConfig(
          path: packageRoot.resolve('lib/android_utils.g.dart'),
          structure: OutputStructure.singleFile,
        ),
      ),
      androidSdkConfig: AndroidSdkConfig(addGradleDeps: true),
      sourcePath: [packageRoot.resolve('android/app/src/main/java')],
      classes: [
        'com.example.test_jni.MainActivity',
        'com.example.test_jni.AndroidIntentListener',
        'io.flutter.embedding.android.FlutterActivity',
        'android.content.Intent',
        'android.app.Activity',
      ],
    ),
  );
}
