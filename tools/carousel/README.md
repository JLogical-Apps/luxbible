# Lux release carousels

Builds the 1080 x 1350 slides for a release carousel: the Warp shader background, a title, framed app screens, callouts
with arrows, and the closing version card. What to show and how to word it is in
[Release carousels](../../context/bible/marketing.md#release-carousels).

Needs Google Chrome. Set `CHROME_PATH` if it isn't in `/Applications`.

```sh
cd tools/carousel
dart pub get
npm install
dart run lib/carousels/lux_1_13.dart               # writes to .tmp/carousel-1.13.0/
dart run lib/carousels/lux_1_13.dart /some/folder  # writes somewhere else
```

## Making one

1. Render the app screens with the [screenshot harness](../../apps/bible/tool/screenshots/README.md) and copy the PNGs to
   `.tmp/<name>/screens/`.
2. Copy the newest file in `lib/carousels/` and change its `name`, `version`, colors, and slides. The closing card is
   added automatically.
3. Run it, look at every slide, and adjust.

- `Phone.left` and `Phone.right` make a pair, `Phone.outerLeft`, `Phone.outerRight`, and `Phone.center` make a trio, and
  `Phone.single` stands alone. Any of them can be nudged, such as `.left('screen', x: 8)`.
- The default pair isn't mirrored. For one that is, use `x: 9, width: 500, angle: -3` and `x: 571, width: 500, angle: 3`
  with the same `y`. `lux_1_14.dart` has that and an overlapping trio.
- An `Arrow` is a Bézier curve: start, two control points, and end. The arrowhead follows the curve's direction.
- `backgroundColors` alternate between near-black and one tint. `backgroundFrame` picks a moment of the shader's
  animation, so a different number gives a different pattern.
- Rendering overwrites slides already in the output folder.
