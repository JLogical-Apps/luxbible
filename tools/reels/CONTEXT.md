# Reels Context

Read this before changing the reels tool. [`README.md`](README.md) covers how to use it. This file covers the rules
behind the design, what was tried and dropped, and platform quirks. Reasons tied to one line are comments in the code.

## Why it exists

Jake records one long take with many attempts at each line, then cuts a short-form reel from the keepers. The previous
workflow was Remotion plus AI, where every small edit meant asking an agent to rewrite React components. The videos are
highly templated, so most of that work should be code, not conversation.

## Design rules

- **Rendering is pure Dart.** `package:reels/reels.dart` must never pull Flutter into its import graph. The UI reaches the
  same `render()` the CLI does, through a conditional export (`src/launch/launch.dart`).
- **Video files import only `package:reels/reels.dart`**, with no Flutter types in the DSL.
- **The builder is a top-level function.** `main()` doesn't re-run on hot reload, so `runVideo` takes a `VideoBuilder`. A
  `Video` passed by value freezes, and so does an inline closure, since the VM keeps running a closure's old body.
- **Derived media is disposable.** Everything in `.cache/` can be rebuilt while the source exists. Existence is the only
  freshness check, so every cache write goes through `cached()` (`src/paths.dart`).
- **The last take is the keeper.** Nothing selects another take, by design.
- **The tool owns the JSON, and Jake owns the Dart.** The UI writes `clips.json` and `media.json`, and never touches code.
  Every recorded frame number lives in the JSON, so there is one timing mechanism. Don't add trim offsets to `Clip`.
- **Modifiers time themselves with `ClipTime`,** relative to their clip. Prefer `.word`, which follows the speech when the
  clip is retrimmed, where a frame offset drifts.
- **Mistakes are loud.** An unknown clip, tag, or phrase throws and lists what exists, rather than showing wrong footage.
- **Preview and render share one renderer and one ffmpeg command,** or they drift apart. The preview key hashes the whole
  command. A hand-picked key once missed `ZoomOut.from` and kept serving an old preview.
- **Inputs need content-keyed names** for that key to work. Images and audio files aren't, so editing one in place without
  renaming it keeps the old preview.

Not built yet: grouping repeated attempts into takes of one clip.

## How it fits together

- **Ingest** joins every source into one normalized master, so everything after it sees a single recording. It also makes
  a 960px proxy, one processed voice track, clips from silence detection, and a transcript per take.
- **The stitch** trims each clip from the master or proxy, speeds it up, crops it, and concatenates. Media, then scattered
  images, are overlaid on the concat, and libass draws captions and titles last. Music and sound effects mix into the
  voice.
- **Everything after the clip is on the output timeline.** `ResolvedClip.frameCount` is the sped-up length and
  `take.frameCount` the recorded one. `getTranscripts` rescales the captions, so titles, media, and zooms follow a clip's
  speed without knowing about it. A clip at speed 1 gets no extra filters, so its preview key doesn't change.
- **Resolution is pure.** `getMediaSegments`, `getScatterCenters`, and `getMusicCue` turn modifiers into plain lists on the
  output timeline, which the stitch only draws. Keep new modifiers in that shape, so `dart run <video> media` and the
  preview key can see what they resolved to.
- **A renamed clip changes its look.** Its random zoom is seeded by its name, as a scattered image's spot and turn are by
  its filename. That keeps them stable across runs and reordering, and makes renaming the way to reroll them.
- **Regenerating `clips.json` can renumber auto-generated names** that a video file still uses. It fails loudly, and stops
  being possible once clips have real names.

## The constraint on what comes next

More complex animation, such as moving titles, is where ffmpeg filters get awkward. The alternative is compositing frames
in Flutter: decode with ffmpeg into `ui.Image`, composite offscreen, read back with `toImage()`, and pipe raw frames to an
encoder. That readback is unproven on Impeller/macOS, and it would take rendering out of `dart run`. **Spike it before
designing an API around it:** measure ms per frame at 1080×1920 over about 100 frames, and confirm colors survive.

## Transcription and captions

- Takes are transcribed one at a time. Over the whole recording, whisper smeared timings across silences and reported a
  single word lasting 2.6 s.
- The sentence in `clips.json` is the caption and is edited by hand. Ingest never overwrites a take that has text.
- Spans that transcribe to nothing are dropped and the rest renumbered, only on first detection. Whisper sometimes
  hallucinates on noise instead ("Okay. Okay. Thank you."), so drop those by hand.
- Token offsets were off by up to 180 ms, and `base.en`'s DTW runs 50 to 300 ms late and unevenly, so a fixed lead can't fix
  it. Onsets snap to the waveform instead. A 200 ms search window missed a word that started 270 ms early, so it's 300 ms.
- There is deliberately no caption customization. The look copies the Remotion facecam captions.
- `fonts/Bitter-Black.ttf` is a static weight-900 instance (fonttools `varLib.instancer`), since libass can't pick a
  weight from the variable font.
- The canvas is assumed to be 1080×1920.
- ASS sizes text by the font's Windows ascent plus descent, 1.631 em for Bitter, so the Remotion 72 px is 117 here. Convert
  the same way when copying any other size from CSS.
- Captions stay inside their clip. Before that, every cut showed the old caption over the new shot for a frame, which read
  as the cut itself being a frame off.
- Captions drop from 75% to 82% of the height on `.media` framing, where they would otherwise cover the chin.

## Titles

- Titles cut in and out with no animation, so the same title on consecutive clips reads as one card held across the cut.
- Titles sharing an `x` and `y` share one card, laid out as if all of them were showing. The card grows as titles appear,
  without any text moving, and a label's width counts every row for the same reason. Since the card is shared, `opacity`
  fades only its title's text.
- Dart wraps the text, not libass, because the card's size has to agree with where the lines break. `FontMetrics` reads
  the font's advances and ignores kerning, which only errs towards wrapping early.
- Nothing stops labels from overlapping, so space them by eye.
- The editor's copied clip list has only names and explicit framing, so pasting it drops modifiers.

## Media and effects

- Tags are frame numbers in the normalized file, and only the JSON holds them. The Dart file names a tag and times its
  `Play`, so re-tagging never touches code and retrimming a clip keeps a `Play` on its word.
- The recording sets the pace. A `Play` runs at 1x and holds if it fits, or speeds up to fit, so a step is always shown in
  full. Below 1x, frames repeat rather than blend.
- Normalized files are keyed by size and modification date, but tags are keyed by filename. Re-recording a file rebuilds
  it and keeps its tags, which may then need nudging. Frame counts are cached because probing 13 files took a second.
- ffmpeg 7 drops the alpha layer of RocketSim's HEVC, which is why ingest goes through AVFoundation's `avconvert`. The
  ProRes intermediate is about 170 MB per 5 s and is deleted straight away.
- The bundled libmpv can't decode ProRes and spins forever on it, so the Media tab plays an H.264 copy with the same frames.
- `overlay` drops a stream's last frame at its end, and concat's microsecond timestamps can land just before a segment
  starts. Either one blanks the media for a frame, so re-check segment boundaries after changing that graph.
- An exit slide lengthens the showing past its `end`, so it overlaps whatever comes in at that moment. A slide or effect can
  outlast its first segment, which is why every segment carries its whole `MediaShowing`.
- Images are holds on frame 0 and go through the same path as video segments, so stills get frame-exact timing too. They
  skip ingest and tagging. A `Bevel` is drawn before the hold, so an image is masked once instead of every frame.
- An averaged mosaic for `Pixelate`, scaling down per frame with `eval=frame`, was dropped: ffmpeg 7 kept 6 of 53 frames
  once the size changed every frame. The `geq` that replaced it costs about 12 s of CPU per 50 preview frames.
- `Scatter` placement is greedy because independent random spots left whole rows empty. On one hook it raised coverage
  from 61% to 76%. Trying 24 spots per image instead of 64 matched that total but left a corner at 1%.
- Scattered images shrink to 65% of the width. At 90% the wide ones filled the frame and stacked in the middle.
- Scatters sharing a `pile` are placed as one group, so later images fill around earlier ones across cuts, and all of them
  hold until the last `end`.
- Scattered images come slowly, speed up over the first second, then stop abruptly at the last one. `Scatter.at` skips that
  curve.

## Framing and zoom

- Each framing puts a source point at a height in the frame:

  | Framing | Used when | Base zoom | Where it lands |
  | --- | --- | --- | --- |
  | `title` | a title is shown | 1.10x | source center at the frame's center |
  | `media` | media or a scatter is shown | 1.45x or more | head at 75% of the height |
  | `none` | nothing else is shown | 1.20x | source center at the frame's center |
  | `.at(x, y)` | asked for | 1.20x | that spot at the frame's center |

- `.media` zooms in further when the head sits high in the recording, because the crop stops at the source's edge. A face
  at 0.42 of the height takes 1.79x.
- Each clip adds up to 10% random zoom. When two neighbors land within 4% of each other, the second is pushed apart, since
  near-identical zooms across a cut read as a glitch.
- Framing derives from the modifiers, with media over a title, and an explicit `framing:` always wins. It's the framing a
  clip starts in, and a later `Zoom` is compared to the next clip by where it ends.
- Crops are fractions of the source, so the proxy preview and the master frame identically. The preview is only softer.
- Only `.media` aims at the head. Aiming `.title` and `.none` at it hit the source's edge at low zooms and landed the head
  off center, which looked worse than a centered zoom. Lifting the head above center for `.none` was too tight.
- Zooms use `perspective` because `crop` and `zoompan` snap to whole source pixels, which looked like stutter. It costs
  about 24 ms a frame on the 4K master, only on zooming clips.
- Parenthesize each eased term in a zoom expression. An unparenthesized `1-pow(...)` once ran the entrance backwards.

## Audio

- The voice chain is noise reduction, an 80 Hz high-pass, 3:1 compression, de-essing, a fixed gain to −16 LUFS, and a
  limiter. Its output filename hashes the chain, so editing it rebuilds the track and every preview.
- Loudness is measured over every take, rejected ones included. The one stitched cut checked still landed at −16.1 LUFS.
- The output is mono. Don't copy the Remotion composition's √½ `narrationVolume`, which compensated for how it played mono.
- Mixing is stereo. An automatic upmix would lower the voice 3 dB, and `amix` divides every input by the input count unless
  `normalize=0`.
- Sound effects drop their leading silence, since a pop file can open on 150 ms of nothing, which lands it 4 frames late.
- `isMuted` zeroes the voice instead of dropping it, so the output always has an audio track.
- Jake picked the voice chain by ear over the Remotion one. Cutting 250 Hz and lifting 4.5 kHz thinned the iPhone's voice,
  so the chain leaves the tone alone.
- The chain runs once over the whole recording. Its filters only look about 100 ms back and the gain is constant, so
  cutting before or after processing sounds the same.
- loudnorm's linear mode can't reach −16 LUFS on raw iPhone speech without clipping, and silently falls back to riding the
  level. That's why there is a fixed gain and a limiter.
- `afftdn` and `alimiter` delay their output. The chain corrects for both, so re-check alignment with the master when
  adding a filter.
- The bundled libmpv has almost no audio filters, so the Clips view plays the processed track as an external file.
- A sped-up clip's audio must be cut to its exact frame count. Without that, the voice drifted 480 ms by the end of one
  video at 1.05x.
- `-t` on the output hung ffmpeg 7 with many inputs once it reached the limit. To test a stretch, render the whole preview.

## Source footage

iPhone recordings are 4K HEVC 10-bit, Dolby Vision 8.4 or HLG, variable frame rate, with a −90° display-matrix rotation.

- Frame numbers mean nothing until the recording is normalized to a constant frame rate.
- Naive SDR conversion shifts color noticeably, so `zscale` and `tonemap` are worth their cost.
- The decoded frame is portrait (2160×3840) even though ffprobe reports 3840×2160.
- Ingest takes about 9 minutes and 1.2 GB per 5 minutes of footage, once.
- Silence detection doesn't know where joined sources meet, so a take can span a join. Trim it in the UI.

The macOS app sandbox is off in both entitlements files because a sandboxed app can't run `ffmpeg`.
