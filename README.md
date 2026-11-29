# webtoon-story-video

An [Agent Skill](https://agentskills.io) for Claude Code and compatible agents that makes **silent, read-along story videos** for vertical 1080×1920 YouTube Shorts, Reels or TikTok. The story is told only with short handwritten lines on screen over animated, Korean-webtoon line-art scenes. You (or the agent) write the storyline as a small Python file. The bundled kit draws it, times every line so it can be read, renders it to MP4 and checks the result. Everything runs locally and is deterministic: the same story file always renders the same video.

<img src="assets/preview.png" alt="Six frames from the example story 'Day 88': lockers in a school corridor, a note reading 'I know. :)', a taped note in a textbook, the girl by a ginkgo-filled window, the two walking to school, and the back view holding hands under the words 'Day 1.'" width="900">

<sub>Frames from the bundled example story, <code>kit/examples/day88_story.py</code>.</sub>

## What you get

- **Two original characters**, a teen couple in profile, walking, running and seen from behind. Webtoon faces with smiles and laughs, and elbows that bend the right way.
- **14 ready scenes** in a Korean school and neighbourhood in autumn: a locker corridor, a classroom with the Taegukgi, a library with a fast-forwarding clock, a music room with a janggu, a ginkgo street walk, a back shot holding hands, and more.
- **Handwritten captions** (Nanum Pen Script) placed straight on the picture with no cards. Notes and letters are drawn in a sketch style with hatched shadows, tape and pins.
- **Timing rules built in.** Each line holds 1 s + 0.3 s per word once fully shown, related lines stack, and reveals get their own screen.
- **Optional narration.** Attach a voice file to any line; the line holds until the voice ends, and the music ducks under it.
- **Sound.** An optional music bed with breaths before reveals, true silence before the punchline, and quiet generated cues (paper, pen, creaks, ticks). It's mastered to −14 LUFS.
- **Checks.** A timeline linter, plus a post-render QA report: hook legibility, loudness, the planned silence, and contact sheets.

## The characters

Each character has its own folder in [`assets/characters/`](assets/characters), with a sheet, transparent PNGs and a README that covers the palette and design notes. The girl and the boy are animated in the kit (six poses each):

| [The girl](assets/characters/girl) | [The boy](assets/characters/boy) |
|---|---|
| <img src="assets/characters/girl/sheet.png" width="300"> | <img src="assets/characters/boy/sheet.png" width="300"> |

[**Hana (하나), 17**](assets/characters/hana) is a third character in the same style: a girl no one notices, in a baby-pink hoodie with bangs that hide her eyes. She has a full sheet, a turnaround, three mood scenes and four expressions. She is designed but not yet animated in the kit.

<img src="assets/characters/hana/sheet.png" width="600">

## Two examples

| Example | Story file | Preview (silent, 540p) |
|---|---|---|
| **Day 88**, 80 s. For 47 days he watched her; on day 88 she left a note: "I know. :)". It ends with the two of them walking to school holding hands. | [`kit/examples/day88_story.py`](kit/examples/day88_story.py) · [script](kit/examples/day88_script.md) | [`assets/day88-preview.mp4`](assets/day88-preview.mp4) |
| **Rain Check**, 22 s. Four scenes: a classroom, a note reading "Walk me home?", the walk, and the back shot. Shows how little a story file needs. | [`kit/examples/rain_check_story.py`](kit/examples/rain_check_story.py) | [`assets/rain-check-preview.mp4`](assets/rain-check-preview.mp4) |

<img src="assets/rain-check-preview.png" alt="Four frames from Rain Check: the classroom, the note 'Walk me home?', the street walk, and the back shot under 'Every day after.'" width="600">

## How it was made (docs)

- [docs/method.md](docs/method.md): the director method (script, timeline, stills, render, QA, critic), and why every render is identical.
- [docs/characters.md](docs/characters.md): how the characters were designed from references and built from a few drawing primitives, and how to make a new character or creature (dog, cat, bird).
- [docs/emotions.md](docs/emotions.md): how feelings carry without a voice, through pose, staging, pacing, light and the story arc.
- [docs/narration.md](docs/narration.md): adding optional voice lines, with auto timing and music ducking.
- [docs/music-and-references.md](docs/music-and-references.md): music, the generated sound cues, free reference images ([magnific.com](https://www.magnific.com/)), and the font.

## Requirements

- macOS or Linux
- Node ≥ 22.18. It runs TypeScript natively, so there's no npm install.
- ffmpeg
- Google Chrome or Chromium, used headless for frame capture. Set `CHROME=/path` if it isn't found.
- Python 3 with `numpy`, and `pillow` for the QA tool:
  ```bash
  pip install numpy pillow
  ```

Run `scripts/check_setup.sh` to see what's missing. It installs nothing.

## Install

The folder name must match the skill name, `webtoon-story-video`:

```bash
git clone https://github.com/nsijwali/webtoon-story-video ~/.claude/skills/webtoon-story-video
~/.claude/skills/webtoon-story-video/scripts/check_setup.sh
```

Then ask your agent something like *"make a silent webtoon story video about two kids who keep missing the same bus"*. It writes the script, shows it to you first, and builds the video once you approve.

## Use it by hand

```bash
cp -r ~/.claude/skills/webtoon-story-video/kit ./my-story && cd my-story
cp examples/day88_story.py story.py          # or write your own (see SKILL.md)
./render.sh story.py still 3 14 25           # quick stills, in stills/
MUSIC=~/Music/track.mp3 ./render.sh story.py my-story   # full render, about 3 min for 80 s
python3 tools/qa_video.py my-story.mp4 --out qa --beats timeline.json
```

A story is a short list of scenes and lines:

```python
TITLE = "Rain Check"
start_scene("class", "cut to the note")
text("t1", "Every day, she sat two rows ahead.", 84, "hook")
start_scene("note", "next morning", tr="dissolve", dur=0.25)
beat("unfold", 0.05)
text("a", "Then one day, a note.")
text("n1", "Walk me home?", 140, hand=True, extra=0.6)
start_scene("street", "cut behind them"); beat("walk"); beat("run", 1.0); beat("meet", 3.4)
text("b", "So I did.", 72, extra=2.4)
start_scene("back", "end"); beat("go")
text("c", "Every day after.", 96, extra=1.6)
```

[SKILL.md](SKILL.md) covers the full workflow, the scene catalogue with each scene's beats, the character API and the style rules.

## Music

No music is bundled, and the preview videos are silent. The original Day 88 video used a free, open-source track from [ElevenLabs](https://elevenlabs.io/)' music library (see [docs/music-and-references.md](docs/music-and-references.md)). Pass your own track with `MUSIC=/path/to/track.mp3` and use music you have the rights to. Without it, the video has the quiet sound cues only.

## Licence

MIT, see [LICENSE](LICENSE). Bundled third-party pieces are listed in [licenses/NOTICE.md](licenses/NOTICE.md):
- the line-art library and capture script (MIT)
- the timeline and QA tools, and the direction method, from [video-director](https://github.com/win4r/video-director) (MIT)
- the Nanum Pen Script font (SIL OFL 1.1)
