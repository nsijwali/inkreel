---
name: inkreel
description: Make short illustrated videos (vertical 9:16 Shorts/Reels/TikTok) from hand-drawn line-art characters and scenes, rendered locally and deterministically. Covers silent read-along stories told in handwritten on-screen text (Korean-webtoon teen couple, school scenes, sketch notes, optional narration and music) and wordless ambient scenes in an ink-on-paper style (a boy reading to his shiba in a sakura park). Use for "silent story video", "text story short", "webtoon short", "animated illustration video", "line-art scene", "make another one like Day 88 or the sakura park clip", or when the user wants to reuse these characters, scenes, notes or the pipeline. A story is a small Python file; the bundled kit draws, times, renders and checks it.
---

# inkreel

A kit for short illustrated videos drawn in line art. It has two starting points, and it grows as new characters and scenes are added:

1. **Story videos** (`kit/`). Silent, read-along stories told with short handwritten lines over animated scenes. You write the storyline, and the kit supplies the look, the characters, a scene library, the timing rules and a one-command renderer. Most of this file is about them.
2. **Ambient scenes** (`kit/examples/sakura-park/`). A wordless 24 s scene in an ink-on-paper style: a boy reading to his shiba under a cherry tree, from afternoon into golden hour. Copy it for mood pieces and loops. Its README explains it.

Both use the same drawing library (`kit/lib`), the same deterministic capture (`kit/capture.ts`) and the same way of building sound. The output is a 1080×1920, 30 fps MP4.

## Requirements

- Node ≥ 22.18 (runs TypeScript directly; there's no npm install)
- ffmpeg
- Google Chrome or Chromium (headless capture; set `CHROME=/path` if it isn't found)
- Python 3 with numpy, plus Pillow for the QA tool

Run `scripts/check_setup.sh` to see what's missing.

## Workflow (follow it in order)

1. **Script first.** Write the story as a readable script: the scenes, every on-screen line, the notes she writes, and the cover text. Show it to the user and **wait for approval** before building anything. If the user edits the script, polish the grammar but keep their beats and numbers.
2. **Set up a project.** Copy the kit; never edit the skill's own copy.
   ```bash
   cp -r <skill-dir>/kit ./my-story && cd my-story
   ```
3. **Write `story.py`** with the helpers in `plan.py`. Start from `examples/day88_story.py`.
4. **Check the timing.**
   ```bash
   python3 plan.py story.py
   python3 tools/check_timeline.py timeline.json
   ```
   Fix every error.
5. **Render stills.**
   ```bash
   ./render.sh story.py still 2 9 15 …
   ```
   Take one still per scene and look at each one. Zoom in on every pose (hands, elbows) and on the text. Fix problems before the full render.
6. **Full render.**
   ```bash
   MUSIC=/path/track.mp3 ./render.sh story.py my-story
   ```
   This takes about 3 min per 80 s on a laptop. With `MUSIC` set, the mix is mastered to −14 LUFS, ≤ −1 dBTP; without it you get the quiet cues only.
7. **QA.**
   ```bash
   python3 tools/qa_video.py my-story.mp4 --out qa --beats timeline.json
   ```
   The hook, loudness and planned-silence checks must pass. Look at the contact sheets in `qa/`. You can't hear the audio, so say so when you report.
8. **Cover.** Edit `cover.html` (the cover line, the note text) and screenshot it with headless Chrome at 1080×1920. Use a designed cover, never a frame grab.

**Narration (optional):** pass `voice="vo/line.wav"` to `text()`, or add a 4th item to a `stack()` tuple. The line holds until the voice ends, and the music ducks about 10 dB. Keep the captions anyway, because feeds autoplay muted. See `docs/narration.md`.

**References:** for a new look, collect free references (for example from magnific.com; check each licence). Decide proportions, palette, signature items and face grammar from them, then draw original linework. Never trace or ship them. See `docs/characters.md`.

## Writing `story.py`

```python
TITLE = "Rain Check"; COVER = "She asked: walk me home?"
start_scene("class", "why the cut")                        # id = scene builder name (or builder="...")
wait(0.2)
text("t1", "Every day, she sat two rows ahead.", 84, "hook")       # the hook must be readable by 3 s
start_scene("note", "next morning", tr="dissolve", dur=0.25)       # dissolves only for time jumps
beat("unfold", 0.05); wait(0.3)
text("a", "Then one day, a note.")
text("n1", "Walk me home?", 140, hand=True, extra=0.6)             # her note: shown already written
stack([("x", "I didn't sleep.", 72), ("y", "Had I scared her?", 72)])   # related lines share a screen
dips.append({"from": 10.0, "to": 11.2, "gain": 0.25})              # music breath before a reveal
silence = {"from": 60.6, "to": 61.2}; hero_t = 61.2                # true silence before the punchline
sfx.append({"at": 7.4, "what": "creak"})   # creak paper_tap unfold pen page tick chair pencil door tear
sfx.append({"at": 9.0, "file": "sfx/slide.wav", "gain": 0.4})   # or a sound file (e.g. an earshot kit)
```

- `text(..., lines=[...])` sets how a note or printed page breaks.
- `inworld=True` (set on the returned dict) means printed text on a page; see the `book` scene.
- Scenes take their note and page text **from the story**, so nothing story-specific lives in the scene code.
- **The read-time rule is built in:** each line holds max(1.5, 1.0 + 0.3 × words) seconds once complete. Don't shorten holds to hit a length. Cut lines instead: one idea per screen, and reveals alone on their own screen. 60–80 s is a good length.

## Scene catalogue (`src/scenes.ts`): builder name → beats it uses

| builder | what it shows | beats |
|---|---|---|
| `locker` | school corridor, Hangul-named lockers, window views; a locker opens and a folded note falls | `open`, `fall`, `land`; optional `days` (a time-lapse tint with faster leaves until `open`) |
| `note` | close-up note unfolding, writing already on it (single line, auto-fits) | `unfold` |
| `class` | classroom: green board + Taegukgi, him two rows behind her | optional `sink` (he slumps) |
| `textbook` | open textbook; a page turns to reveal a taped note (up to 3 lines) | `cover` |
| `library` | shelves and signs, golden window, the clock fast-forwards 4:00→4:10, an empty chair with a book | `four`, `sweep`, `tenpast`, `push` |
| `book` | page close-up: dog-ear unfolds, pencil underline of the printed lines; flips to the back cover with a pinned note | `dogear`, `underline`, `flip` |
| `door` | music-room door swings open onto light; notice board, yard window | `push` |
| `room` | music room: piano + janggu, window seat, her with a notebook | `shift` (she lifts it) |
| `twist` | close on her by the window; she looks up and smiles | `look` |
| `laugh` | both on the window seat, laughing | `laugh` |
| `street` | next-morning street, side view: she walks, he runs in and falls into step; camera tracks, parallax | `walk`, `run`, `meet` |
| `back` | from behind, holding hands, walking up a ginkgo avenue to the school gate | `go` |
| `tally` | notebook of tally marks counted group by group | `count`, `counted` |
| `black` | black ending; a fresh page slides in | `page` |

To reuse a look twice, give the scenes distinct ids and the same `builder=`.

Signs, names and the board date are set in the builders: change them per story.

**A new scene:** copy the closest builder.
- Draw once at the top, animate in `draw(t)` from the beats `B.*`, and return `cam(t)` → `[zoom, fx, fy]`.
- Keep drawings below y ≈ 760, because the band y 170–730 is for the captions.
- Everything must be a pure function of `t`: use `seeded()` for any randomness, and no timers or `Math.random`.
- Register the builder in `BUILDERS` at the bottom of `scenes.ts`.

## Characters (`src/figure.ts`)

- `createSitter(parent, 'girl' | 'boy')` draws a profile character in figure space. Place it with `translate(x y) scale(S)`, where S ≈ 3–3.4 for wide shots and 5.6 for a close-up.
- Per frame, call `draw(t, dt, { pitch, lean, handN, handF, smile 0..1, happy 0..1, shake, legs? })`.
- For walking or running, pass `legs` from `lib/gait.ts`, relative to the hip; see `street`.
- `.prop` is a layer under the near arm for held things.
- The back view is `createRear()` in `scenes.ts`.
- **Look:**
  - Korean webtoon proportions: big head (~1/6 of the height), dot eyes, pink blush, small mouths; a laugh is an open mouth with ^ ^ eyes.
  - Her: long wavy dark hair, red bow headband, yellow knit cardigan over a white turtleneck, pale-blue plaid skirt, ribbed white knee socks, white sneakers.
  - Him: side-swept hair, an open periwinkle plaid shirt over a white tee, white trousers, white sneakers.
- **Elbows always fold down and back.** Use `elbow()`, never a fixed IK bend. In back views, a reaching arm is a gentle near-straight curve.

**Asset images:** every character has a folder in `assets/characters/` with a sheet, transparent PNGs and a README:
- `girl/`, `boy/`: the story couple. Regenerate them with `scripts/make_character_assets.sh`.
- `sakura-boy/`, `shiba/`: the ambient park pair, drawn by `kit/examples/sakura-park/src/kid.ts` and `dog.ts`. Regenerate them with `./render.sh sheets` in that folder.
- `hana/`: designed only (sheet, turnaround, moods, faces). Rig her like `createSitter()` before you use her in a scene.

When you add a character, give it its own folder in the same layout.

## Style rules (keep them; they are what makes it work)

- **Captions:** plain text directly on the drawing, with no cards, boxes, banners or colour effects.
  - The font is **Nanum Pen Script** (bundled, SIL OFL) at about 1.5× size with a light stroke. Use it for captions, notes, Hangul signs and the cover.
  - The only print-style text is a printed book page.
- **Her handwriting is blue `#2b4f96`**, and blue means only her.
- **Notes** are **already written** when shown; they never write themselves on.
- **Notes and letters** use `sketchNote()`: a hatched lavender shadow, wavy edges with hatch strokes, a curled corner, and tape or a push-pin. They are ordinary paper notes, not sticky notes.
- **Setting** is a South Korean school in autumn (`src/korea.ts`):
  - `outside()` window views with ginkgo trees, falling leaves, apartment blocks (101동…) and hills.
  - `hangul()` signs; `taegukgi`, `bananaMilk`, `janggu`, `ginkgoTree`, `apartment`.
- **Camera:**
  - Clean cuts; 0.25 s dissolves only for time jumps.
  - Pushes ≤ 1.12× on cubic-bezier(0.22, 1, 0.36, 1) (`glide()`), and never move scenery into the caption band.
  - Add small life between shots: light, posture, leaves.
- **Sound** (`sound.py`, placed from `timeline.json`):
  - Pull the music down before reveals, and use true digital silence before the punchline.
  - Use quiet generated cues on beats only.
- Vertical 1080×1920 only.

## Deeper docs

- `docs/method.md`: the phases, the gates and the determinism rules.
- `docs/characters.md`: how the characters are built, and recipes for new creatures.
- `docs/emotions.md`: how feelings carry without a voice.
- `docs/narration.md`, `docs/music-and-references.md`.

The examples are `kit/examples/day88_story.py` (80 s, the full arc), `kit/examples/rain_check_story.py` (22 s, a minimal four-scene story) and `kit/examples/sakura-park/` (24 s, a wordless ink scene with its own render script).

## Files

`kit/`:
- **Story and build:** `plan.py` (story → timeline, read-time rules), `examples/` (the "Day 88" story and its script), `render.sh`, `build.mjs`, `capture.ts`.
- **Page and drawing:** `index.html` (caption CSS), `src/main.ts` (captions, scene switching), `src/scenes.ts`, `src/figure.ts`, `src/korea.ts`, `lib/` (pen, limbs, gait, springs).
- **Sound, cover, font and checks:** `sound.py`, `cover.html`, `fonts/`, `tools/` (`check_timeline.py`, `qa_video.py`).

Third-party licences are in `licenses/`.
