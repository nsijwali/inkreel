# webtoon-story-video

**An [Agent Skill](https://agentskills.io) that turns a short story into a silent, read-along video:** handwritten lines on screen over animated Korean-webtoon line art. The output is vertical 1080×1920, ready for YouTube Shorts, Reels or TikTok.

You (or your agent) write the story as a few lines of Python. The bundled kit draws the scenes, times every line so it can be read, adds the sound, renders an MP4 and checks the result. It all runs on your machine, with no API keys and no cloud. **It's deterministic: the same story file always renders the same video.**

<img src="assets/preview.png" alt="Six frames from the example story 'Day 88': lockers in a school corridor, a note reading 'I know. :)', a taped note in a textbook, the girl by a ginkgo-filled window, the two walking to school, and the back view holding hands under the words 'Day 1.'" width="900">

<sub>Frames from the bundled example "Day 88" (<a href="assets/day88-preview.mp4">watch the silent preview</a>).</sub>

## Quick start

```bash
git clone https://github.com/nsijwali/webtoon-story-video ~/.claude/skills/webtoon-story-video
~/.claude/skills/webtoon-story-video/scripts/check_setup.sh      # lists anything missing; installs nothing
```

Then ask your agent (Claude Code or any client that supports Agent Skills):

> *Make a silent webtoon story video about two kids who keep missing the same bus.*

The agent writes the script and **shows it to you first**. Once you approve it, it renders stills to check, then the full video, then a QA report.

## What you get

- **Original characters.** A teen couple, drawn live in code: sitting, walking, running and seen from behind, with smiles and laughs (and elbows that bend the right way). A third character, Hana, comes as a designed sheet.
- **14 ready-made scenes.** A Korean school and neighbourhood in autumn: a locker corridor, a classroom with the Taegukgi, a library with a fast-forwarding clock, a music room with a janggu, a ginkgo street walk, a back shot holding hands, and more.
- **Handwritten everything.** Captions, notes and signs share one pen font (Nanum Pen Script) and sit straight on the picture, with no cards or boxes. Notes and letters are drawn in a sketch style with hatched shadows, tape and pins.
- **Timing you can read.** Each line holds 1 s + 0.3 s per word once it's complete. Related lines stack, and reveals get a screen of their own.
- **Sound.** Your music bed, with breaths before reveals and true silence before the punchline, plus quiet generated cues (paper, pen, creaks, ticks). It's mastered to −14 LUFS.
- **Optional narration.** Attach a voice file to any line: the line waits for the voice, and the music ducks under it.
- **Checks.** A timeline linter before rendering, and a QA report after: hook legibility, loudness, the planned silence, and contact sheets.

## A story is a few lines of Python

```python
TITLE = "Rain Check"
start_scene("class", "cut to the note")
text("t1", "Every day, she sat two rows ahead.", 84, "hook")       # the hook must land by 3 s

start_scene("note", "next morning", tr="dissolve", dur=0.25)
beat("unfold", 0.05)
text("a", "Then one day, a note.")
text("n1", "Walk me home?", 140, hand=True, extra=0.6)            # her handwriting, already written

start_scene("street", "cut behind them")
beat("walk"); beat("run", 1.0); beat("meet", 3.4)                 # he runs in and falls into step
text("b", "So I did.", 72, extra=2.4)

start_scene("back", "end"); beat("go")
text("c", "Every day after.", 96, extra=1.6)
```

Each `start_scene` picks a scene from the library, and each `beat` names a moment the drawing reacts to. `text` adds a line: the kit works out how long it stays up. [SKILL.md](SKILL.md) has the full scene catalogue, with the beats each scene uses.

## Two examples

| | Story | Preview (silent, 540p) |
|---|---|---|
| **Day 88** · 80 s | For 47 days he watched her. On day 88 she left a note: "I know. :)". It ends with the two of them walking to school, holding hands. Uses 12 scenes. | [`day88-preview.mp4`](assets/day88-preview.mp4) · [story file](kit/examples/day88_story.py) · [script](kit/examples/day88_script.md) |
| **Rain Check** · 22 s | A note reading "Walk me home?" and the walk that follows. Four scenes, which shows how little a story needs. | [`rain-check-preview.mp4`](assets/rain-check-preview.mp4) · [story file](kit/examples/rain_check_story.py) |

<img src="assets/rain-check-preview.png" alt="Four frames from Rain Check: the classroom, the note 'Walk me home?', the street walk, and the back shot under 'Every day after.'" width="600">

## The characters

Each character has its own folder in [`assets/characters/`](assets/characters), with a sheet, transparent PNGs and a README that covers the palette and design notes.

| [The girl](assets/characters/girl) | [The boy](assets/characters/boy) | [Hana (하나), 17](assets/characters/hana) |
|---|---|---|
| <img src="assets/characters/girl/sheet.png" alt="The girl in six poses" width="260"> | <img src="assets/characters/boy/sheet.png" alt="The boy in six poses" width="260"> | <img src="assets/characters/hana/sheet.png" alt="Hana's character sheet" width="300"> |
| Long wavy hair, a red bow, a yellow cardigan, a plaid skirt. Animated in the kit. | Side-swept hair, an open plaid shirt, white trousers. Animated in the kit. | A girl no one notices: a pink hoodie, with bangs that hide her eyes. Designed; not yet animated. |

## Make a video by hand

```bash
cp -r ~/.claude/skills/webtoon-story-video/kit ./my-story && cd my-story
cp examples/rain_check_story.py story.py                 # start from an example
./render.sh story.py still 2 8 13 19                     # quick stills -> stills/
MUSIC=~/Music/track.mp3 ./render.sh story.py my-story    # full render -> my-story.mp4 (about 3 min per 80 s)
python3 tools/qa_video.py my-story.mp4 --out qa --beats timeline.json
```

## Requirements

- macOS or Linux (developed and tested on macOS)
- Node.js ≥ 22.18. It runs TypeScript natively, so there's no `npm install`.
- ffmpeg
- Google Chrome or Chromium, used headless to capture frames. Set `CHROME=/path/to/chrome` if it isn't found.
- Python 3 with `numpy`, plus `pillow` for the QA report:
  ```bash
  pip install numpy pillow
  ```

## How it was made

The docs explain the craft, not just the code:

| Doc | What's inside |
|---|---|
| [method.md](docs/method.md) | The director method (script → timeline → stills → render → QA → critic), and why every render is identical |
| [characters.md](docs/characters.md) | How the characters were designed from references and built from a few drawing primitives, and recipes for new characters and creatures (dog, cat, bird) |
| [emotions.md](docs/emotions.md) | How feelings carry without a voice: pose, staging, pacing, silence, light and the story arc |
| [narration.md](docs/narration.md) | Adding voice lines: automatic timing and music ducking |
| [music-and-references.md](docs/music-and-references.md) | Where to find music and free reference images, how the sound cues are generated, and the font |

## Music and references

- **Music:** none is bundled, and the preview videos are silent. Pass your own track with `MUSIC=/path/to/track.mp3`, and only use music you have the rights to. The original Day 88 video used a free, open-source track from the [ElevenLabs](https://elevenlabs.io/) music library. Without a track, the video has the quiet sound cues only.
- **References:** free reference images for new characters and places are available at [magnific.com](https://www.magnific.com/). Use them to decide proportions, colours and signature details, then draw your own; don't trace them or ship them. [characters.md](docs/characters.md) shows how.

## Troubleshooting

- **`Chrome not found`:** set `CHROME` to your browser binary, for example `CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"`.
- **`no scene builder "x"`:** the id in `start_scene` must be a scene name from the catalogue in [SKILL.md](SKILL.md), or pass `builder="..."`.
- **A line leaves too fast:** you don't need to adjust it, because holds are computed automatically. Run `python3 tools/check_timeline.py timeline.json` to see any warnings.
- **Port 8748 in use:** run with `PORT=8800 ./render.sh …`.

## Credits and licence

MIT, © 2026 Nitin Sijwali. See [LICENSE](LICENSE).

This project builds on:
- [line-art-animation](licenses/line-art-animation-MIT.txt) (MIT, JDhruv14): the pen, limb, gait and capture library
- [video-director](https://github.com/win4r/video-director) (MIT, win4r): the direction method and the timeline/QA tools
- [Nanum Pen Script](https://fonts.google.com/specimen/Nanum+Pen+Script) (SIL OFL 1.1, Sandoll / NAVER): the handwriting font

Details are in [licenses/NOTICE.md](licenses/NOTICE.md).
