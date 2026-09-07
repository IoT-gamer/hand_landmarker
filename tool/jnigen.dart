import 'dart:io';
import 'package:jnigen/jnigen.dart';

Future<void> main(List<String> args) async {
  final packageRoot = Platform.script.resolve('../');

  final generator = JniGenerator(
    input: Input(
      // The specific class you want to generate bindings for
      classes: ['io.github.iot_gamer.hand_landmarker.MyHandLandmarker'],
      // Directory containing the Kotlin source files
      sourcePath: [packageRoot.resolve('android/src/main/kotlin')],
      // Configuration to search for Android SDK libraries.
      androidSdk: AndroidSdk(
        addGradleDeps: true,
        androidExample: Uri.file(r'example/', windows: false),
      ),
    ),
    output: Output(
      dart: DartOutput(
        // Output path for generated bindings
        path: packageRoot.resolve('lib/hand_landmarker_bindings.dart'),
        // Write bindings into a single file (instead of one file per class).
        structure: OutputStructure.singleFile,
      ),
    ),
  );
  await generator.generate();
}
