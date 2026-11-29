# The boy

<img src="sheet.png" alt="Character sheet of the boy in six poses: sitting, smile, laugh, walk, run and back view" width="540">

**Who he is:** shy, a watcher, a little slow to notice things. In the example story he has looked at her for 47 days without saying a word. He has no handwriting colour of his own: his voice is the plain narration.

## Look

| Part | Design | Colour |
|---|---|---|
| Hair | short, side-swept with a fringe, light highlight strokes | `#4e4440`, highlights `#a59c96` |
| Top | open plaid overshirt over a white tee | plaid `#bcc6dc`, lines `#8a9bc8` and white |
| Trousers | white, with a cuff line at the ankle | paper white |
| Shoes | chunky white sneakers | paper white |
| Face (profile) | dot eye, short brow, pink blush under the eye, tiny nose tick, small mouth | skin `#ffd9c2`, blush `#f4a39b` |

**Proportions:** a big head (about 1/6 of the height), a short neck, slim limbs drawn as open double strokes. He is taller than her: his shoulders sit about 6 units higher.

## Files

- `sheet.png`: the labelled sheet.
- `sitting.png`, `smile.png`, `laugh.png`, `walk.png`, `run.png`, `back.png`: one pose each, 540×640, transparent background, feet on the bottom edge. The sitting poses have no chair, so place one under them.

These are stills. In a video he is drawn live by code:

```ts
const boy = createSitter(layer, 'boy');       // kit/src/figure.ts
boy.draw(t, dt, { pitch, lean, handN, handF, smile, happy, shake, legs });
```

Back view: `createRear(layer, 'boy')` in `kit/src/scenes.ts`.

Regenerate the images with `scripts/make_character_assets.sh`. See [docs/characters.md](../../../docs/characters.md) for how he was designed and built.
