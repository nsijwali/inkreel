---
name: webtoon-story-video
description: Make a silent, text-on-screen illustrated story video (vertical 9:16 Short/Reel/TikTok) in a Korean-webtoon look - a teen couple drawn in clean line art, handwritten pen-font captions with no cards, sketch-style notes and letters, a Korean school and neighbourhood in autumn, an optional music bed with quiet sound cues. Use for any storyline in this style ("silent love story video", "text story short", "webtoon short", "story told only with on-screen text", "make another one like Day 88"). The story is a small Python file; the bundled kit draws, times, renders and checks it locally.
---

# Webtoon story video

A kit for **silent, read-along story videos**. The story is told only with short handwritten lines on screen over animated line-art scenes. You write the storyline; the kit supplies the look, two characters, a scene library, the timing rules and a one-command renderer. The output is a 1080×1920 30 fps MP4.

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

**Asset images:** `assets/characters/<girl|boy>/` has a sheet, six transparent pose PNGs and a README per character. Regenerate them with `scripts/make_character_assets.sh`. `assets/characters/hana/` is a third, designed-only character (sheet, turnaround, moods, faces); rig her like `createSitter()` before using her in a scene.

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

The examples are `kit/examples/day88_story.py` (80 s, the full arc) and `kit/examples/rain_check_story.py` (22 s, a minimal four-scene story).

## Files

`kit/`:
- **Story and build:** `plan.py` (story → timeline, read-time rules), `examples/` (the "Day 88" story and its script), `render.sh`, `build.mjs`, `capture.ts`.
- **Page and drawing:** `index.html` (caption CSS), `src/main.ts` (captions, scene switching), `src/scenes.ts`, `src/figure.ts`, `src/korea.ts`, `lib/` (pen, limbs, gait, springs).
- **Sound, cover, font and checks:** `sound.py`, `cover.html`, `fonts/`, `tools/` (`check_timeline.py`, `qa_video.py`).

Third-party licences are in `licenses/`.
