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
        'android.app.Activity',
        'android.widget.Toast',
        'java.lang.Runnable',
        // 'androidx.emoji2.text.EmojiCompat', // From gradle's compile classpath
        // 'androidx.emoji2.text.DefaultEmojiCompatConfig', // From gradle's compile classpath
        // 'android.os.Build', // from gradle's compile classpath
        // 'java.util.HashMap', // from gradle's compile classpath
      ],
    ),
  );
}
