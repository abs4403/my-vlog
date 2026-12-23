# VlogCraft - automatic vlog editor (desktop, works offline)

Drop in your clips, pick a video type, press **Render**. VlogCraft joins the clips with transitions, cuts out silences,
colour-grades, cleans the voice, adds English + Hindi subtitles, motion graphics and a YouTube thumbnail - in 16:9, 9:16, or both.
Everything runs on your own computer. Your videos are never uploaded.

## Install (once)
1. Install **Python 3.9 or newer** from python.org (Windows: tick *Add Python to PATH*).
2. Unzip this folder.
3. **Windows:** double-click `Start VlogCraft.bat`  **Mac / Linux:** run `./start.sh`

The first start downloads the needed packages (a few minutes). ffmpeg is installed automatically with the packages.
The first time you create subtitles, the speech model is downloaded once (about 0.5 GB for the default model).
After that everything works offline.

## Make a video in 3 steps
1. **Clips** (left): *Add videos...* and put them in order (drag, or Up/Down). Optional per clip: start/end, speed, mute, 9:16 focus point.
2. **Style and format**: choose the **Video type** (Vlog, Reels / Shorts, Talking head, Tutorial, Cinematic travel) - it sets everything sensibly.
   Tick **16:9**, **9:16**, or both.
3. **Render video**. Finished files appear in the output folder: `name_16x9.mp4`, `name_9x16.mp4`, thumbnails (`.jpg`), and subtitle files (`.srt`).

## What each tab does
| Tab | Features |
|---|---|
| Style and format | Workflows, 16:9 / 9:16, 720p-4K, fps, smart face-following crop or blurred background, silence removal (light/normal/aggressive), punch-in zooms, 19 transitions (auto picks a tasteful mix), fades, intro/outro title cards, vignette, film grain, cinematic bars |
| Colour and LUTs | 9 quick looks, 12 built-in LUT looks, **your own .cube/.3dl LUTs** with a strength slider, sliders for exposure / contrast / saturation / vibrance / temperature / tint / highlights / shadows / fade / sharpness / denoise, **auto-correct**, live preview |
| Subtitles | English, Hindi, or both (two lines). Detects the language you speak; translates automatically. 7 styles incl. word-by-word highlight (Reels pop, Bold yellow, Karaoke), any installed font + add your own, separate Hindi font, size, position, colours. **Edit the transcript** in the table before rendering; import/export SRT |
| Motion graphics | Animated titles (pop, slide, bounce, typewriter...), lower-third name tags, subscribe banner, title cards, zoom-in emphasis, logo/watermark, 10 built-in stickers (heart, star, arrows, WOW, NEW, check, like...) or your own PNGs, progress bar |
| Effects and transitions | **59 transitions** with visual previews, one for the whole video or a different one after each clip. **14 effects** you place on the timeline: glitch, RGB split, camera shake, zoom pulse, flash, strobe, blur, pixelate, VHS, invert, black and white, mirror, light leak, dark edges (with strength + preview). Per clip: **slow motion, fast forward, freeze frame** |
| Audio | Voice clean-up (noise, rumble, loudness -16 LUFS), background music that ducks under your voice |
| Thumbnail | Picks the sharpest, best-lit frame (prefers faces) and designs the title on it. 5 styles. English or Hindi text |

**Tip - fix the subtitles first:** on the Subtitles tab press *Transcribe now*, correct any wrong words in the table, then press *Render video*.
The corrected text is used and nothing is transcribed twice.

## Good to know
* Best accuracy: clear voice, little background noise. Choose a bigger speech model (Subtitles tab) for difficult audio - it is slower.
* An NVIDIA GPU makes subtitles and encoding much faster (the app uses it automatically when it can).
* 9:16 from landscape footage: *Smart crop* follows the face. With no face found it centres. Use *9:16 focus* on a clip to set the point by hand.
* Hindi -> English uses Whisper's translation. English -> Hindi uses an offline translation pack (downloaded once automatically); tick *Allow online translation* only if you accept using Google Translate as a fallback.
* HDR phone footage is treated as normal video (colours may look flat; apply a LUT or raise contrast).
* Command line: `python -m vlogcraft.cli clip1.mp4 clip2.mp4 --preset "Reels / Shorts" --aspect 9:16 --aspect 16:9`
* Project menu: save/open projects, clear the cache (re-renders reuse cached work, so small changes are fast).

## Troubleshooting
* *"This ffmpeg build lacks ..."* - install a full ffmpeg (ffmpeg.org) and make sure it is on PATH.
* Hindi letters look separated in a thumbnail: `pip install --upgrade Pillow`.
* Slow? Lower the resolution or pick Quality: Draft while you experiment.
* Run the self-tests: `python tests/test_pipeline.py` (uses generated clips).

Fonts: Noto Sans / Noto Sans Devanagari / Anton, SIL Open Font License. Speech: faster-whisper (OpenAI Whisper models).


## Stabilisation, templates, security
- **Stabilise shaky footage** (Style and format, or per clip): Light / Standard / Strong / Tripod lock. Uses vidstab, with an OpenCV and a deshake fallback. Stronger modes crop slightly.
- **Templates from any video** (Templates tab or `--make-template video.mp4`): reads a video file you choose and extracts its aspect, fps, cutting rhythm, hard-cut vs dissolve, colour look and tempo into a small `.vctemplate` file (numbers only, no footage). Apply it to your clips: settings, a colour-matching LUT built from your footage, and a re-cut to the same rhythm. Save your own style as a template and share the file. It does not download from links; only analyse videos you may use.
- **Formats**: 16:9, 9:16, 1:1 and 4:5.
- **Privacy and security**: see `SECURITY.md` (offline guard, secure wipe, encrypted projects, safe sharing).
- **Phones**: VlogCraft is a desktop app (Windows, macOS, Linux). It does not run on Android or iOS.

## Development
```
pip install -r requirements.txt
python run_tests.py      # generates tiny sample videos and runs every test (also runs in GitHub Actions)
python run.py            # start the app
python -m vlogcraft.cli --help
```
Fonts in `vlogcraft/assets/fonts` are derived from Noto Sans / Anton under the SIL Open Font License (see `OFL-NotoSans.txt`). Code is MIT licensed (`LICENSE`).
