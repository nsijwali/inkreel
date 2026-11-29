# How the characters (and any new creature) are made

The two kids were designed in four steps. Use the same steps for a new character, an animal or any creature.

## 1. Start from references; don't trace them

Collect 2–4 reference images of the look you want. Free illustration references are available at **[magnific.com](https://www.magnific.com/)**: search terms like "korean drawing style character", "couple sketch" or "sticky note sketch" work well. Check each image's licence and attribution terms.

References are for **reading decisions, not copying lines**. From the references the original kids were built from, we took:

- **Proportions:** a big head (about 1/6 of the height) and a short neck, giving a young, webtoon feel.
- **Face grammar:** dot eyes, a short brow, a pink blush under the eye, a tiny nose tick and a small mouth. Emotion comes from the mouth and the eyes.
- **Signature items:** something a viewer can recognise at thumbnail size. For her that's the red bow headband, the yellow cardigan and the plaid skirt; for him, the plaid overshirt and white trousers.
- **A colour palette:** sample it once and write the hex values into the code (`SKIN`, `HAIR`, `CARDIGAN`, `PLAID`…).

## 2. Draw in figure space with a few primitives

Each character is code in `src/figure.ts`, drawn in its own coordinate space. The origin is the hip, the character faces +x, and a standing figure is about 95 units tall. It is placed in a scene with one transform.

| Primitive | Used for |
|---|---|
| `limb(width)` | Arms and legs: two separate pen lines with a fill between, open at the ends. This open double stroke is the style's signature. |
| `solid(limb, colour)` | Sleeves, trousers and skin-coloured legs. |
| `paint(colour)` / `shape()` | Torso, skirt, head, hair, shoes (flat colour, or paper with an ink line). |
| SVG patterns | Plaid (`#plaid`) and knit texture (`#knit`). These are made once and reused, so the cloth moves with the body. |
| `el('ellipse')` / small paths | The face: eye, brow, blush, nose and mouth, inside a head group that tilts as one piece. |

The order you draw in sets the depth: far arm, far leg, back hair, torso, near leg, head, near arm.

## 3. Make it move with mechanics, not sine waves

- **Arms** use two-bone IK to a hand target. `elbow()` always picks the solution where the elbow folds **down and back toward the body**. Elbows never bow up and out; a hoop-shaped arm reads as broken anatomy immediately.
- **Walking and running** use the `gait()` solver. The planted foot stays still on the ground, and the hip height comes from what the legs can reach. A run blends into a walk over 0.6 s.
- **Hair, head turns and smiles** follow springs, so they lag a moment and settle: her hair swings after she looks up, and a smile grows in rather than popping.
- **Breathing** is a slow spring on the shoulders, which keeps still shots alive.
- **The back view** is a separate small rig (`createRear()`), because a profile rig can't simply turn around. It has a hair-only head and alternating legs, and the joined hands sit in the gap between the two figures.

## 4. Check at zoom, fix and lock

Render stills and zoom in on every pose (`./render.sh story.py still …`). These fixes were found this way while making the originals:

- The first figures had no faces. The owner wanted the reference faces, so dot eyes, blush and mouths were added.
- The knee socks read as black at small sizes, so the outline was made lighter and fewer rib lines were drawn.
- Arms looped upward. `elbow()` now picks the down-and-back solution.
- Her hair from behind was hidden by her cardigan, so it is now drawn after the body.
- The joined hands were hidden between the two bodies, so the figures were moved slightly apart.

## Making a new creature (a dog, a cat, a bird)

Use the same primitives and process. These recipes come from the line-art style:

- **Dog:** a back line and a separate belly line (open strokes, not a closed outline), single-stroke legs ending in ink-dot feet, and a small head with one ear. The tail follows a spring driven by the walk.
- **Cat:** sitting, it's a closed paper shape with a few colour patches. The tail curls on a slow spring, and the ears twitch on a timed beat.
- **Bird:** a body oval, a cap blot and a tail line. Wings are two strokes flapped by a keyed curve. Hops follow a short arc.

Give each creature a `draw(t, dt, pose)` function like the kids, place it with one transform, and add its beats to the story. Something that reacts (ears up, head turning toward the girl) reads as alive; something on a constant loop reads as a screensaver.

## Hands

Hands get their own guide: [hands.md](hands.md). In short:

- 4 fingers and 1 thumb, built from rigid bones that bend only at hinges, toward the palm, within their limits.
- Solve the thumb with IK and keep the anatomical solution, as with elbows.
- Draw each digit as one silhouette, so joints show as creases.
- Nails are small, pink and oval.
- Collect hand-pose references (a phone grip, gestures) before drawing, the same way as for a character.

