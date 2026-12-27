import 'package:lux_content_tools/repository_paths.dart';

// The included plans with a page on the website, by their ID in the app.
final planIds = ['five_day_bible_reading'];

void main() => planIds.forEach(
  (planId) => (websiteFile('data/plans/$planId.json')..createSync(recursive: true)).writeAsStringSync(
    appAssetFile('bible_plans/$planId.json', app: .bible).readAsStringSync(),
  ),
);
