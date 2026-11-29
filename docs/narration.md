# Adding narration (optional)

The style is built to work silently, because feeds autoplay muted. Narration is an extra layer on top: **keep the on-screen text even when there is a voice**.

## How

1. Record or generate one audio file per line you want spoken (wav, aiff, mp3 or m4a). It can be your own recording or any text-to-speech you have the rights to use.
2. Attach each file to its line in `story.py`:
   ```python
   text("t1", "Every day, she sat two rows ahead.", 84, "hook", voice="vo/t1.wav")
   stack([("x", "I didn't sleep.", 72, "vo/x.wav"), ("y", "Had I scared her?", 72, "vo/y.wav")])
   ```
3. Render as usual. Nothing else changes.

## What the kit does with it

- **Timing:** the voice starts when its line starts to arrive. The line stays on screen until the voice ends plus 0.6 s, or for the normal read time if that is longer (`plan.py` measures each file with `ffprobe`).
- **Mix:** the music ducks about 10 dB under the voice, with soft 0.15 s ramps. Sound cues are not ducked.
- **Loudness:** the whole mix is still mastered to −14 LUFS, ≤ −1 dBTP (when `MUSIC` is set).
- **Determinism:** the same files in give the same mix out. Voice files are placed at their planned times; nothing is generated live.

## Tips

- Keep narrated lines short. One breath per line works well.
- Leave the punchline unspoken, or speak it after the silence. In "Day 88", "You're slow." lands harder as text alone.
- If a line runs long, split it with `stack()` rather than speeding up the voice.
- For a first-person story, record it in a natural, quiet voice close to the mic. Over-acting fights the gentle style.
