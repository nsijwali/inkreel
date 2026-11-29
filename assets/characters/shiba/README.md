# The shiba

<img src="sheet.png" alt="The shiba in six poses: sitting, head tilt, happy with tongue out, looking down, tilt the other way, ears up" width="540">

The boy's dog, who listens to the story with the whole of her body. She comes from the ink-on-paper example [`kit/examples/sakura-park`](../../../kit/examples/sakura-park).

| Part | Design | Colour |
|---|---|---|
| Coat | tan with a cream chest, cheeks and paws | `#c98a4b`, cream `#f4e8d2` |
| Tail | curled over the back; wags on a spring | tan and cream |
| Tongue | out when she's happy | `#d9736f` |
| Line | open strokes (a back line, a chest line, a haunch arc, separate legs) over a flat fill, as in [docs/characters.md](../../../docs/characters.md) | ink |

She acts through a few cues: `tilt` (the quizzical head roll), `lean` (toward the book), `down` (looking at the ground), `wag` (how happy the tail is), `tongue` and `ears` (pricked forward).

**Files:** `sheet.png` (labelled), plus six transparent 540×640 PNGs: `sitting`, `head-tilt`, `happy`, `looking-down`, `tilt-other-way`, `ears-up`. In the sheet and the PNGs she faces left, as she does in the scene; mirror her with `scale(-1, 1)` to face right.

```ts
const dog = createDog(layer);                     // kit/examples/sakura-park/src/dog.ts
dog.draw(t, dt, { tilt: 17, lean: 0, down: 0, wag: 0.2, tongue: 0, ears: 1 });
```
