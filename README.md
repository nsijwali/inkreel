# inkreel

inkreel is an [Agent Skill](https://agentskills.io) for making short illustrated videos from hand-drawn line art. It renders vertical 1080×1920 clips for YouTube Shorts, Reels or TikTok, and it comes with characters, scenes and two styles to start from: silent read-along stories told in handwritten text, and wordless ambient scenes in ink on paper.

You or your agent write the story as a few lines of Python. The kit draws the scenes, times every line so it can be read, adds the sound, renders an MP4 and checks it. Everything runs on your machine without API keys, and the same story file always renders the same video.

<img src="assets/preview.png" alt="Six frames from the example story 'Day 88': lockers in a school corridor, a note reading 'I know. :)', a taped note in a textbook, the girl by a ginkgo-filled window, the two walking to school, and the back view holding hands under the words 'Day 1.'" width="900">

<sub>Frames from the example story "Day 88" (<a href="assets/day88-preview.mp4">watch with sound</a>).</sub>

## Quick start

In Claude Code, install it as a plugin:

```
/plugin marketplace add nsijwali/inkreel
/plugin install inkreel@inkreel
```

Then ask the agent to run the skill's `scripts/check_setup.sh` to see what's missing.

Or clone it as a plain skill (works with any client that supports Agent Skills):

```bash
git clone https://github.com/nsijwali/inkreel ~/.claude/skills/inkreel
~/.claude/skills/inkreel/scripts/check_setup.sh      # lists anything missing; installs nothing
```

Then ask your agent (Claude Code, or any client that supports Agent Skills) something like:

> *Make a silent story video about two kids who keep missing the same bus.*

The agent writes the script and shows it to you before it builds anything. After you approve it, the agent renders a few stills to check the look, then the full video, then a QA report.

## What's in the kit

The story couple is drawn live in code. They can sit, walk, run and be seen from behind, and they smile and laugh (with elbows that bend the right way). A boy and his shiba from the ink-style park scene come with their own poses, and a third story character, Hana, is fully animated, with eleven scenes of her own and hands that hold and type on a phone like real hands ([how the hands are built](docs/hands.md)).

There are 14 ready-made scenes set in a Korean school and neighbourhood in autumn: a locker corridor, a classroom with the Taegukgi, a library whose clock fast-forwards, a music room with a janggu, a street lined with ginkgo trees, and a back shot of the couple holding hands. The park scene adds a cherry tree, a pagoda, a red bridge and stone lanterns.

Captions, notes and signs share one handwriting font, Nanum Pen Script, and sit directly on the drawing with no boxes behind them. Notes and letters look like quick pencil sketches, with hatched shadows, tape and push-pins.

Each line stays on screen for 1 s plus 0.3 s per word once it has fully appeared. Related lines can share a screen, and reveals get one to themselves. Under that, you can add a music bed of your own, which dips before reveals and drops to silence before the punchline, and you can attach a voice file to any line for narration. The kit generates quiet sound cues (paper, pen, creaks, clock ticks), or plays sound files you supply, for example from an [earshot](https://github.com/Leonxlnx/earshot) kit, and masters the mix to −14 LUFS.

A timeline check runs before rendering, and a QA report runs after it. The report covers whether the hook is readable, the loudness, the planned silence, and contact sheets of the frames.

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

`start_scene` picks a scene from the library, `beat` names a moment the drawing reacts to, and `text` adds a line; the kit works out how long each line stays up. [SKILL.md](SKILL.md) lists every scene and the beats it uses.

## Examples

| | What happens | Files |
|---|---|---|
| Day 88 (80 s) | For 47 days he watched her. On day 88 she left a note that said "I know. :)", and the film ends with the two of them walking to school holding hands. It uses 12 scenes. | [preview](assets/day88-preview.mp4), [story file](kit/examples/day88_story.py), [script](kit/examples/day88_script.md) |
| Rain Check (22 s) | A note asks "Walk me home?", and he does. Four scenes in about 20 lines of story. | [preview](assets/rain-check-preview.mp4), [story file](kit/examples/rain_check_story.py) |
| Hana (66.5 s) | A lyric-style story: a girl no one notices types messages to someone she only knows online, deletes every one, and daydreams of flying to his city. Each word appears at its sung time (the preview is the original film; the story file ships placeholder words, so time your own song with Whisper). It uses 15 shots across 11 scenes. | [preview](assets/hana-preview.mp4), [story file](kit/examples/hana_story.py), [character](assets/characters/hana) |
| Sakura park (24 s) | A boy reads a picture book to his shiba under a cherry tree in a Japanese park while the afternoon turns to golden hour. There are no words; it's an ink-on-paper mood piece with its own render script. | [preview](assets/sakura-park-preview.mp4), [folder](kit/examples/sakura-park) |

<img src="assets/rain-check-preview.png" alt="Four frames from Rain Check: the classroom, the note 'Walk me home?', the street walk, and the back shot under 'Every day after.'" width="600">

<img src="assets/sakura-park-preview.png" alt="Five frames from the sakura park scene: a boy in a yellow cap reads to his shiba under a cherry tree, from afternoon into golden hour" width="750">

Day 88, Hana and Sakura park previews are the original films with sound, at 720p. The Rain Check preview is silent and 540p.

## Characters

Every character has a folder in [`assets/characters/`](assets/characters) with a sheet, transparent PNGs of each pose and a README covering the colours and design notes. New characters go in the same layout.

| [The girl](assets/characters/girl) | [The boy](assets/characters/boy) | [Hana (하나), 17](assets/characters/hana) |
|---|---|---|
| <img src="assets/characters/girl/sheet.png" alt="The girl in six poses" width="260"> | <img src="assets/characters/boy/sheet.png" alt="The boy in six poses" width="260"> | <img src="assets/characters/hana/sheet.png" alt="Hana's character sheet" width="300"> |
| Long wavy hair, a red bow, a yellow cardigan and a plaid skirt. Animated in the kit. | Side-swept hair, an open plaid shirt and white trousers. Animated in the kit. | A girl no one notices, in a pink hoodie, with bangs that hide her eyes. Designed but not yet animated. |

| [The sakura-park boy](assets/characters/sakura-boy) | [The shiba](assets/characters/shiba) |
|---|---|
| <img src="assets/characters/sakura-boy/sheet.png" alt="The sakura-park boy in six poses" width="260"> | <img src="assets/characters/shiba/sheet.png" alt="The shiba in six poses" width="260"> |
| A first-grader in a yellow school cap and a striped shirt, drawn faceless in thin ink. He reads, turns pages and shows the book to his dog. | Tan and cream, with a curled tail. She tilts her head, leans in, wags and pricks her ears. |

## Make a video by hand

These commands assume the clone install. If you installed the plugin, the kit lives under `~/.claude/plugins/cache/inkreel/inkreel/<version>/`, or you can clone the repo anywhere and use that path.

```bash
cp -r ~/.claude/skills/inkreel/kit ./my-story && cd my-story
cp examples/rain_check_story.py story.py                 # start from an example
./render.sh story.py still 2 8 13 19                     # quick stills -> stills/
MUSIC=~/Music/track.mp3 ./render.sh story.py my-story    # full render -> my-story.mp4 (about 3 min per 80 s)
python3 tools/qa_video.py my-story.mp4 --out qa --beats timeline.json
```

The park scene renders from its own folder: `cd kit/examples/sakura-park && ./render.sh`.

## Requirements

- macOS or Linux (developed and tested on macOS)
- Node.js 22.18 or newer, which runs TypeScript directly, so there's no `npm install`
- ffmpeg
- Google Chrome or Chromium, used headless to capture frames (set `CHROME=/path/to/chrome` if it isn't found)
- Python 3 with `numpy`, plus `pillow` for the QA report:
  ```bash
  pip install numpy pillow
  ```

## How it was made

| Doc | What it covers |
|---|---|
| [method.md](docs/method.md) | The order of work (script, timeline, stills, render, QA, then a fresh review), and why every render comes out identical |
| [characters.md](docs/characters.md) | How the characters were designed from references and built from a few drawing primitives, with recipes for new characters and animals |
| [emotions.md](docs/emotions.md) | How a silent film carries feeling through pose, staging, pacing, silence and light |
| [narration.md](docs/narration.md) | Adding voice lines, with automatic timing and music ducking |
| [music-and-references.md](docs/music-and-references.md) | Where to find music and free reference images, how the sound cues are generated, and the font |

## Music and references

No music is bundled. Pass your own track with `MUSIC=/path/to/track.mp3`, and use only music you have the rights to; without a track, the video has the quiet sound cues alone. The original Day 88 video used a free, open-source track from the [ElevenLabs](https://elevenlabs.io/) music library.

For new characters and places, [magnific.com](https://www.magnific.com/) has free reference images. Use them to settle proportions, colours and the one or two details that make a character recognisable, then draw your own; don't trace or ship them. [characters.md](docs/characters.md) walks through the process.

## Troubleshooting

- `Chrome not found`: set `CHROME` to your browser binary, for example `CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"`.
- `no scene builder "x"`: the id in `start_scene` has to be a scene from the catalogue in [SKILL.md](SKILL.md), or pass `builder="..."`.
- A line seems to leave too early: holds are computed for you, so run `python3 tools/check_timeline.py timeline.json` and read its warnings.
- Port 8748 is in use: run with `PORT=8800 ./render.sh …`.

## Support

inkreel is free and MIT licensed. If it saves you time, you can [sponsor the project on GitHub](https://github.com/sponsors/nsijwali) or [send a tip via PayPal](https://www.paypal.me/sijwalinitin). Starring the repo and sharing a video you made helps just as much.

## Credits and licence

MIT, © 2026 Nitin Sijwali. See [LICENSE](LICENSE).

inkreel builds on:

- [line-art-animation](licenses/line-art-animation-MIT.txt) by JDhruv14 (MIT), the pen, limb, gait and capture library
- [video-director](https://github.com/win4r/video-director) by win4r (MIT), the direction method and the timeline and QA tools
- [Nanum Pen Script](https://fonts.google.com/specimen/Nanum+Pen+Script) by Sandoll and NAVER (SIL OFL 1.1), the handwriting font

[licenses/NOTICE.md](licenses/NOTICE.md) has the details.
