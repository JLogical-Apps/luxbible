import 'dart:convert';
import 'dart:math';

import 'package:lux_carousel/slide.dart';
import 'package:path/path.dart' as p;

class SlideHtml {
  final String toolPath;
  final String screensPath;
  final List<String> backgroundColors;

  SlideHtml({required this.toolPath, required this.screensPath, required this.backgroundColors});

  String get repoPath => p.dirname(p.dirname(toolPath));
  String get shaderPath => p.join(toolPath, 'node_modules/@paper-design/shaders/dist/index.js');
  String getScreenPath(String screen) => p.join(screensPath, '$screen.png');

  String buildSlide(Slide slide) => buildPage(
    backgroundFrame: slide.backgroundFrame,
    body: [
      '<h1>${escape(slide.title)}<br><b>${escape(slide.highlight)}</b></h1>',
      ...slide.phones.map(buildPhone),
      ...slide.callouts.map(buildCallout),
      '<svg class="arrows" viewBox="0 0 1080 1350">',
      ...slide.callouts.map((callout) => callout.arrow).nonNulls.map(buildArrow),
      '</svg>',
    ].join('\n'),
  );

  String buildClosing({required String version, required int backgroundFrame}) => buildPage(
    backgroundFrame: backgroundFrame,
    body:
        '''
<img class="logo" src="${getUrl(p.join(repoPath, 'websites/bible/public/media/lux-logo.svg'))}">
<div class="line" style="top:595px;font-weight:800;font-size:128px;line-height:150px">Lux ${escape(version)}</div>
<div class="line" style="top:732px;font-size:78px;line-height:94px">Update or download<br><b>Lux Bible</b> today.</div>
<div class="line" style="top:988px;font-size:59px;line-height:74px"><b>No account. No ads. Free forever.</b></div>
<img class="brush" src="${getUrl(p.join(toolPath, 'assets/brush.png'))}">
<div class="line" style="top:1164px;font-size:58px;line-height:72px">Get Lux on <b>iOS</b> and <b>Android</b><br><b>Link in bio</b> · @luxbible.app</div>''',
  );

  String buildPhone(Phone phone) =>
      '<img class="phone" src="${getUrl(getScreenPath(phone.screen))}" '
      'style="left:${phone.x}px;top:${phone.y}px;width:${phone.width}px;transform:rotate(${phone.angle}deg)">';

  String buildCallout(Callout callout) =>
      '<div class="callout" style="left:${callout.x}px;top:${callout.y}px;transform:rotate(${callout.angle}deg)">'
      '${escape(callout.text).replaceAll('\n', '<br>')}</div>';

  String buildArrow(Arrow arrow) {
    final tip = arrow.end + Point(cos(arrow.headAngle), sin(arrow.headAngle)) * 4.0;
    final curve = [arrow.startControl, arrow.endControl, arrow.end].map((point) => '${point.x} ${point.y}').join(' ');
    return '<path d="M${arrow.start.x} ${arrow.start.y}C$curve"/>'
        '<path d="M-24 -17L0 0L-24 17" '
        'transform="translate(${tip.x} ${tip.y}) rotate(${arrow.headAngle * 180 / pi})"/>';
  }

  String getUrl(String path) => Uri.file(path).toString();
  String escape(String text) => const HtmlEscape(.element).convert(text);

  String buildPage({required int backgroundFrame, required String body}) =>
      '''
<!doctype html>
<meta charset="utf-8">
<style>
@font-face { font-family: Bitter; src: url("${getUrl(p.join(repoPath, 'apps/bible/fonts/Bitter-VariableFont_wght.ttf'))}"); font-weight: 100 900 }
* { box-sizing: border-box }
body { margin: 0; width: 1080px; height: 1350px; position: relative; overflow: hidden; background: ${backgroundColors.first}; color: #fff; font-family: Bitter; font-weight: 580; -webkit-font-smoothing: antialiased }
b { color: #FACC14; font-weight: inherit }
h1 { position: absolute; top: 84px; width: 1080px; margin: 0; text-align: center; font-weight: inherit; font-size: 84px; line-height: 95px; letter-spacing: -.5px }
#background, .arrows { position: absolute; inset: 0 }
.arrows { fill: none; stroke: #FACC14; stroke-width: 11; stroke-linecap: round; stroke-linejoin: round }
.phone { position: absolute; filter: drop-shadow(0 24px 40px #0009) }
.callout { position: absolute; padding: 15px 30px; border-radius: 60px; background: #FACC14; box-shadow: 0 8px 24px #0006; color: #111; text-align: center; white-space: nowrap; font-weight: 700; font-size: 32px; line-height: 37px }
.line { position: absolute; width: 1080px; text-align: center }
.logo { position: absolute; left: 260px; top: 29px; width: 561px; height: 561px }
.brush { position: absolute; left: 640px; top: 1052px }
</style>
<body>
<div id="background"></div>
$body
<script type="module">
import { ShaderMount, ShaderFitOptions, WarpPatterns, getShaderColorFromString, getShaderNoiseTexture, warpFragmentShader } from "${getUrl(shaderPath)}";

const colors = ${jsonEncode(backgroundColors)};
const noise = getShaderNoiseTexture();
await noise.decode();
new ShaderMount(document.getElementById("background"), warpFragmentShader, {
  u_colors: colors.map(getShaderColorFromString),
  u_colorsCount: colors.length,
  u_proportion: .45,
  u_softness: 1,
  u_distortion: .25,
  u_swirl: .8,
  u_swirlIterations: 10,
  u_shapeScale: .1,
  u_shape: WarpPatterns.checks,
  u_noiseTexture: noise,
  u_scale: 2.2,
  u_rotation: 0,
  u_fit: ShaderFitOptions.none,
  u_offsetX: 0,
  u_offsetY: 0,
  u_originX: .5,
  u_originY: .5,
  u_worldWidth: 0,
  u_worldHeight: 0,
}, { preserveDrawingBuffer: true }, 0, $backgroundFrame, 2);
</script>
''';
}
