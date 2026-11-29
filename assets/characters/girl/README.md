# The girl

<img src="sheet.png" alt="Character sheet of the girl in six poses: sitting, smile, laugh, walk (holding a notebook), run and back view" width="540">

**Who she is:** quiet, confident and a step ahead. In the example story she has been leaving him notes for 256 days. Her handwriting (blue `#2b4f96`) is the only blue in a film, so blue always means her.

## Look

| Part | Design | Colour |
|---|---|---|
| Hair | long, wavy, falls behind the shoulders, full bangs, light highlight strokes; sways on a spring | `#4e4440`, highlights `#a59c96` |
| Headband | red bow with two loops on the crown | `#d9654a` |
| Top | knit cardigan (small dash texture), cropped at the waist, over a white turtleneck | `#efd391`, texture `#c9a25a` |
| Skirt | pale-blue plaid, A-line | `#bcc6dc`, lines `#8a9bc8` and white |
| Legs | bare legs, ribbed white knee socks, chunky white sneakers | skin `#ffd9c2` |
| Face (profile) | dot eye, short brow, pink blush under the eye, tiny nose tick, small mouth | blush `#f4a39b` |
| Prop | a notebook held to her chest | `#9fb4a2` |

**Proportions:** a big head (about 1/6 of the height), a short neck, slim limbs drawn as open double strokes. She is slightly shorter than him.

## Files

- `sheet.png`: the labelled sheet.
- `sitting.png`, `smile.png`, `laugh.png`, `walk.png`, `run.png`, `back.png`: one pose each, 540×640, transparent background, feet on the bottom edge. The sitting poses have no chair, so place one under them.

These are stills. In a video she is drawn live by code, so every pose and expression in between is available:

```ts
const girl = createSitter(layer, 'girl');     // kit/src/figure.ts
girl.draw(t, dt, { pitch, lean, handN, handF, smile, happy, shake, legs });
```

Back view: `createRear(layer, 'girl')` in `kit/src/scenes.ts`.

Regenerate the images with `scripts/make_character_assets.sh`. See [docs/characters.md](../../../docs/characters.md) for how she was designed and built.
