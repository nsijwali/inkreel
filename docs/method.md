# The method: how a story becomes a video, and why every render is the same

The kit follows the **video-director** method (github.com/win4r/video-director, MIT): treatment, then timeline, then gates, then measured QA, then an independent critic. It's paired with the **line-art-animation** drawing engine (MIT, JDhruv14), which supplies the ink pen, open-stroke limbs, gait solver and deterministic capture. The original work was done with a "hyperframes-director" skill, which combines video-director's direction with HyperFrames' rendering rules. This kit keeps the direction and swaps in the line-art engine for drawing.

## The phases

| Phase | What happens | Gate before moving on |
|---|---|---|
| 1. Script | The story as plain text: scenes, every on-screen line, the notes, the cover line | The user says yes |
| 2. Timeline | `story.py` → `plan.py` → `timeline.json`. Every scene, beat, line, dip, silence and sound cue gets a time in seconds | `tools/check_timeline.py` reports 0 errors |
| 3. Stills | `./render.sh story.py still …`: one frame per scene, plus zoomed crops of each pose and each note | You have looked at every still |
| 4. Render | `./render.sh story.py name`: frames, sound, mastering, MP4 | — |
| 5. QA | `tools/qa_video.py`: hook size and contrast, loudness, true peak, planned silence, flashes, contact sheets | All checks pass, or each failure is explained |
| 6. Critic | A fresh agent that never saw the build looks only at the `qa/` sheets, retells the story, and lists must-fix items | No must-fix items left (one fix round) |

## One clock

`timeline.json` is the only clock. Pictures, captions, sound cues, music dips, the silence and the voice lines all read their times from it. To retime anything, edit `story.py` and re-run `plan.py`; everything else follows.

## Determinism: same story in, same video out

- **The time source is fixed.** Every frame is a pure function of `t`. The page runs in `?debug` mode, and `capture.ts` advances time with `__step(1/30)`, in exact 1/60 s sub-steps, before each screenshot. Machine speed never changes the result.
- **There is no randomness.** All variety (books on shelves, leaf positions, sound noise) comes from seeded generators: `seeded()` in TypeScript and `np.random.default_rng(seed)` in Python. Don't use `Math.random()`, `Date.now()`, timers or CSS transitions.
- **Springs are deterministic too.** Hair sway, head turns and smiles use springs stepped with the fixed `dt`, so they settle the same way on every run.
- **Fonts are bundled.** Nanum Pen Script ships in `fonts/` and is preloaded before capture.
- **Sound is placed from the timeline.** The music bed, dips, silence and cues are all placed from `timeline.json`. Cues are generated from fixed seeds, and voice files are mixed at their planned times.

The only thing that can differ between machines is the browser's text rasterisation, which can shift by a pixel at most.
