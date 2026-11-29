# The sakura-park boy

<img src="sheet.png" alt="The boy in six poses: reading, page turn, showing the book, looking down, looking up, toe tap" width="540">

A first-grader who reads a picture book to his dog under a cherry tree. He comes from the ink-on-paper example [`kit/examples/sakura-park`](../../../kit/examples/sakura-park), and the style is different from the school kids: one thin ink line, a faceless round head, and a few flat colours.

| Part | Design | Colour |
|---|---|---|
| Cap | yellow school cap with a short brim | `#e9c34a` |
| Shirt | navy-and-white striped T-shirt (an SVG pattern) | stripes `#3c5374` |
| Shorts | navy shorts, ankle socks, black shoes | `#33465e` |
| Book | red picture book with a little yellow sun inside | `#b3412d`, `#e9c34a` |
| Head | small round head, no face; the cap and a hair tuft say who he is | paper with an ink line |

He sits with his knees up and his back against the trunk. Every pose is driven by one cue object: `pitch` (head down or up), `show` (turn the book toward the dog), `turn` (page-turn progress), `page` (which spread is open) and `tap` (toe tap).

**Files:** `sheet.png` (labelled), plus six transparent 540×640 PNGs: `reading`, `page-turn`, `showing-book`, `looking-down`, `looking-up`, `toe-tap`.

```ts
const kid = createKid(layer, 'url(#kstripes)');   // kit/examples/sakura-park/src/kid.ts
kid.draw(t, dt, { pitch: 18, show: 0, turn: -1, page: 0, tap: 0 });
```

To regenerate the images: `cd kit/examples/sakura-park && ./render.sh sheets`.
