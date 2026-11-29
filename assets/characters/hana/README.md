# Hana (하나), 17

<img src="sheet.png" alt="Hana's character sheet: front and side views, three scene panels (unseen, the screen, the daydream), four face expressions and a colour palette" width="900">

**Who she is:** a quiet girl no one notices. She has a crush on someone she only knows online. That someone ("you") is never drawn: they appear only as a blurred profile picture, a username and a voice-note waveform. She types messages and then deletes them, and daydreams about flying to him.

She uses the same webtoon language as [the girl](../girl) and [the boy](../boy): about 95 units tall, a big head (rx 7, ry 8), dot eyes, pink blush, flat fills and a clean dark outline.

## Look

| Part | Design | Colour |
|---|---|---|
| Hair | black bob with heavy blunt bangs that **hide her eyes in public**. Her eyes show only when she looks at her screen, and the bangs fall back when she lies down. Tucked behind her right ear | `#2c2a30`, highlight `#6f7680` |
| Hoodie | oversized baby-pink hoodie with sweater-paw sleeves, a kangaroo pocket and drawstrings | `#f8c8d4`, hood shade `#e9a9ba` |
| Skirt | black, pleated | `#2a2d33`, pleats `#4a4e56` |
| Legs | bare legs with full thighs (thigh 7.6 tapering to a 3.9 knee, a calf curve of 4.4 at the back in profile, a 2.2 ankle); short white ankle socks; chunky white sneakers | skin `#ffd9c2`, socks `#fbfaf7` |
| Details | a small silver hoop earring, a white earbud with its wire always running to her pocket (her line to "you"), and a red paper plane on her phone strap (the flight she dreams of) | plane `#d9654a` |
| Face | dot eyes, pink blush, small mouth | blush `#f4a39b` |

## Poses and moods

| Image | Shows |
|---|---|
| `front.png`, `side.png` | the turnaround |
| `scene-unseen.png` | in public: shoulders up, hands in her pocket, toes turned in, faceless people walking past in a dusk haze |
| `scene-screen.png` | lying on her back on the bed, phone held above her face, elbows down, knees up, in a candlelit room with fairy lights. The phone is the only light, warm gold `#ffd27a` |
| `scene-daydream.png` | on her toes, arms open, eyes closed, in golden-hour light |
| `face-hidden.png`, `face-at-screen.png`, `face-typing.png`, `face-dreaming.png` | hidden behind her bangs; looking at the screen (eye glint, smile); typing… then deleting (pressed mouth, sweat drop); dreaming (eyes closed) |

**Backgrounds:** warm light, a little dim. Each panel is darkened by about 20–28%, and the screen glow is warm gold, never teal.

## Files

- `sheet.png`: the full sheet, 2400×1400.
- `sheet.html`: its source. The sheet is drawn as SVG by a small script; open it in Chrome to regenerate the PNG. It uses the bundled pen font from `kit/fonts/`.
- `front.png`, `side.png` and the four `face-*.png` files have transparent backgrounds. The three `scene-*.png` panels include their backgrounds.

**Status:** Hana exists as a designed sheet; she is not yet rigged as an animated character in the kit. To animate her, follow [docs/characters.md](../../../docs/characters.md). Build her the same way as `createSitter()` in `kit/src/figure.ts`, using the shapes and colours above, then add her poses as scene builders.
