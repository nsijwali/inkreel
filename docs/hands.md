# Hands: how they are built, posed and moved

Hands are the first thing a viewer reads as wrong. The phone hands in the Hana film failed twice before they worked:

1. Rounded pink "paws" read as robotic.
2. Stretchy tapered tubes read as alien tentacles. They had no joints, so nothing could bend like a finger.

The version that works follows a few rules taken from real anatomy and from reference images of hands holding phones (sketches, flat vector and realistic). The code is in `kit/src/hands.ts`, and the scenes that use it are `hana_phone` and `hana_typing` in `kit/src/hana_scenes.ts` (functions `phoneScene` and `phone2`).

<img src="../assets/characters/hana/hand-grip.png" alt="Hana's right hand holding a phone: four fingertips curled over the left edge, the thumb over the screen" width="260"> <img src="../assets/characters/hana/hand-typing.png" alt="The thumb on the keyboard, bent at its tip joint" width="260"> <img src="../assets/characters/hana/hand-reach.png" alt="The thumb stretched up to the send button; the whole hand slides up instead of the thumb stretching" width="260">

## 1. Anatomy first: four fingers, one thumb, rigid bones

A digit is a chain of **rigid bones of fixed length** (phalanges) that meet at **hinges**. Nothing stretches. A pose is only ever a set of joint angles.

| Part | Bones | Hinges | How far they bend |
|---|---|---|---|
| Finger (×4) | proximal, middle, distal | MCP (knuckle), PIP (middle), DIP (tip) | PIP 0–110°, DIP 0–80°, **towards the palm only** |
| Thumb | metacarpal (inside the thumb mound), proximal, distal | CMC (wrist), MCP, IP | IP 0–50°, **towards the palm only** |

**Proportions** (phone-local units, where the screen is 360 × 700, so 1 cm ≈ 51 units):

- **Thumb:** the proximal bone is 172 long and the distal bone 138. Its width is 92 at the base and 84 at the tip. A thumb is about 1.2× as wide as a finger.
- **Fingertips:** 56–68 wide; the index and middle fingers are the widest, the little finger the narrowest.
- **The hand against the phone:** across the four fingers it is about as wide as the phone. Hands that are too small look childish; hands that are too thin look like sticks.

## 2. The one-hand phone grip (from the references)

Phone-grip references in every style agree on how a right hand holds a phone:

- **The phone sits in one hand**, tilted about 6°. The **wrist and forearm** come up from the lower right.
- **The palm** sits behind the phone. Its heel shows below the phone, along with two palm creases.
- **The four fingers wrap the opposite (left) edge.** The index finger is highest and the little finger lowest, near the bottom corner, with a slight fan of about −5° to +10°.
- **The thumb** comes from a thick mound at the lower right and works the screen. Its nail faces the viewer.
- **The phone is small enough that the whole hand fits in frame.** Here the scale is 1.2 at a 1080-wide frame, and the hand and sleeve run off the bottom.

For a **left hand**, mirror the whole group with `scale(-1 1)`. The fingers then wrap the right edge.

**Draw in this order:**

1. `handBehind()`: the sleeve, the palm and the heel of the hand. These sit behind the phone.
2. The phone itself.
3. `handFrontP(tip, press)`: the fingertips, the thumb mound and the thumb. These sit in front of the phone.

Draw the hand in the phone's own units inside the phone's transform. The hand then moves with every tilt and shake of the phone for free.

## 3. Fingers round an edge: foreshortening, not a U-turn

A finger can't fold 180°, so never draw one as a hook. Around the phone's edge:

- the proximal phalanx lies along the **back** of the phone, out of view
- the middle phalanx runs along the **side**, pointing at the camera, so it is foreshortened into a short rounded **knuckle bump** just outside the edge
- the distal phalanx lies on the **front bezel**, pointing inward, with its **nail up**

In `edgeTip(y, width, length, tilt)`, the knuckle is an ellipse about 0.3 × width out from the finger's origin. The distal phalanx starts there and points in, ending in the nail.

**The fingertips stop on the phone frame, never over the screen.** In a real grip, only the side edge shows the fingertips. The screen starts at x = 0 and the frame runs from −14 to 0. Each finger is shifted out by `dx = −4 − (length − 0.24 × width)`, so its tip cap ends at x ≈ −4. The first version let the tips reach about 50 units onto the screen. They hid the q/a/z keys and the start of the message box, so "are you still up?" read "re you".

## 4. Solving the thumb: IK with anatomical limits

The thumb tip is placed exactly on its target, such as the centre of the key being typed. The joints are solved back from the tip:

1. **The hand slides toward far keys.** The MCP hinge moves by 30% of the target's x offset from the rest pose and 25% of its y offset.
2. **Clamp the reach.** With bones p and d, an IP bend of θ gives a tip distance of `√(p² + d² + 2pd·cos θ)`. Keep the distance between the value at θ = 50° and `p + d − 4`. If the target is closer or farther than that, move the MCP along the line to the tip. So the thumb never folds more than 50° and never locks dead straight.
3. **Two-bone IK** gives two possible IP hinges. Keep the one where the distal bone turns toward the palm, a counter-clockwise turn on screen for a right hand. That means `angle(IP→tip) − angle(MCP→IP)` must be ≤ 0. The other solution is a thumb bent backwards, the most broken-looking pose a thumb can have.
4. **The thumb mound** (the metacarpal) runs from a fixed wrist point to the MCP, so it stretches a little as the hand slides. Because it is a soft mass of muscle, the stretch reads as natural.

Elbows follow the same rule in `figure.ts`: of the two IK solutions, take the anatomical one.

## 5. One silhouette per digit

Drawing each bone with its own outline makes stacked rings at every joint. Draw a digit as **one shape**:

1. Outline pass: stroke every piece in ink at twice the line width.
2. Fill pass: fill every piece in skin on top.

The inner outlines vanish, so only the outer silhouette is left. The joints then show as **creases**: two short curved strokes across the dorsal side at about 50% opacity. `union()` does the outline and fill passes; the creases are added after it with `wrinkle()`.

Each bone is `phalanxD(length, w0, w1)`: rounded at both ends (the joints), with the sides bowed out by about 6%. Tapered straight sides read as tubes.

## 6. Nails

- About **half the digit's width** (±25% of the width from the centre line). Make them oval, with the free edge just inside the fingertip curve.
- **Pink** (`#f8d2c8`) with a soft brown outline (`#b98d80`, 1.8 px). Add a pale curve for the free edge and a small white highlight.
- Make them never white blocks, never full-width and never square. Big pale rectangles were the second thing that made the hands look fake.
- On fingers curled round an edge, the nails face the viewer, because the fingertip lies on the front.

## 7. Shading and detail (sparingly)

- One soft **shade stroke** (`#f2b8a0`, about 50% opacity) runs along the palm side of the thumb and the thumb mound.
- Two light **palm creases** go on the visible heel of the hand.
- The **sleeve cuff** is the character's sleeve colour, with a darker cuff band at the wrist.

## 8. Movement

- **Typing:** the thumb heads for the latest key pressed (any key pressed within the last 0.9 s). Its tip eases toward the key with a 50 ms time constant, `k = 1 − exp(−dt / 0.05)`. On each press the tip dips 4 units for ±60 ms.
- **Hovering:** the thumb lifts and holds still over its target (the message, or Send in the last typed line). Add a soft contact shadow under the tip while it is up.
- **Deleting:** the thumb sits on the delete key while the text disappears.
- **Idle:** in the message scene (`hana_phone`) the phone tilts by about ±0.3° around −6°; while typing (`hana_typing`) it holds a −6° tilt and sways by ±3 px. The hand moves with it, because it is drawn in the phone's units.

## 9. Checks before a render

Zoom into every hand shot (crop a still with ffmpeg) and check:

- Count four fingers and one thumb.
- Every bend happens at a hinge, within its limit, toward the palm.
- No digit is longer or thinner than in the rest pose. If it looks stretched, the reach clamp is off.
- There are no inner outlines at the joints; joints show only as creases.
- The nails are small, pink and oval, and face the viewer on the edge fingers.
- The fingertips end on the phone frame: nothing on the screen (keys, the message box, the first letters of the text) is hidden by a finger. Only the thumb may cover keys, and only the one it presses.
- The fingers are on the side opposite the thumb, and the wrist enters from the frame edge.

## API (`kit/src/hands.ts`)

| Function | What it draws |
|---|---|
| `handStyle(style)` | sets the colours (skin, skin shade, sleeve, sleeve shade, ink); `HANA_HAND` is Hana's |
| `handBehind()` | the sleeve, palm and heel, behind the phone |
| `handFrontP(tip, press)` | the four fingertips, the thumb mound and the solved thumb, in front of the phone; `tip` is in phone units, `press` 0..1 |
| `HAND_HOME` | the thumb's rest position |
| `edgeTip`, `phalanxD`, `union`, `nail` | the building blocks for other hand poses |
