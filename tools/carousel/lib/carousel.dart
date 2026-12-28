import 'dart:io';
import 'dart:isolate';

import 'package:collection/collection.dart';
import 'package:lux_carousel/slide.dart';
import 'package:lux_carousel/slide_html.dart';
import 'package:path/path.dart' as p;

final chromePath =
    Platform.environment['CHROME_PATH'] ?? '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome';

class Carousel {
  final String name;
  final String version;
  final List<String> backgroundColors;
  final List<Slide> slides;
  final int closingBackgroundFrame;

  Carousel({
    required this.name,
    required this.version,
    required this.backgroundColors,
    required this.slides,
    this.closingBackgroundFrame = 0,
  });

  Future<void> render(List<String> args) async {
    final library = await Isolate.resolvePackageUri(Uri.parse('package:lux_carousel/carousel.dart'));
    final toolPath = p.dirname(p.dirname(library!.toFilePath()));
    final carouselPath = p.join(p.dirname(p.dirname(toolPath)), '.tmp', name);
    final outputPath = p.absolute(args.firstOrNull ?? carouselPath);
    final html = SlideHtml(
      toolPath: toolPath,
      screensPath: p.join(carouselPath, 'screens'),
      backgroundColors: backgroundColors,
    );

    final missingFiles = [
      chromePath,
      html.shaderPath,
      ...slides.expand((slide) => slide.phones).map((phone) => html.getScreenPath(phone.screen)),
    ].whereNot((path) => File(path).existsSync());
    if (missingFiles.isNotEmpty) {
      stderr.writeln('Missing files:\n${missingFiles.join('\n')}');
      exitCode = 1;
      return;
    }

    await Directory(outputPath).create(recursive: true);
    final workDirectory = await Directory.systemTemp.createTemp('lux_carousel');
    try {
      final outputs = await Future.wait(
        [
          ...slides.map(html.buildSlide),
          html.buildClosing(version: version, backgroundFrame: closingBackgroundFrame),
        ].mapIndexed(
          (index, content) => screenshot(
            content,
            workPath: p.join(workDirectory.path, '$index'),
            outputPath: p.join(outputPath, '${'${index + 1}'.padLeft(2, '0')}.png'),
          ),
        ),
      );
      print(outputs.join('\n'));
    } finally {
      await workDirectory.delete(recursive: true);
    }
  }

  static Future<String> screenshot(String html, {required String workPath, required String outputPath}) async {
    final page = await File(p.join(workPath, 'slide.html')).create(recursive: true);
    await page.writeAsString(html);
    final result = await Process.run(chromePath, [
      '--headless=new',
      '--user-data-dir=${p.join(workPath, 'chrome')}',
      '--allow-file-access-from-files',
      '--use-angle=swiftshader',
      '--enable-unsafe-swiftshader',
      '--hide-scrollbars',
      '--force-device-scale-factor=1',
      '--virtual-time-budget=5000',
      '--window-size=1080,1350',
      '--screenshot=$outputPath',
      page.uri.toString(),
    ]);
    if (result.exitCode != 0) throw ProcessException(chromePath, [page.path], '${result.stderr}', result.exitCode);
    return outputPath;
  }
}
