# Music, sound and references

## Music

**No music is bundled.** Pass a track you have the rights to use:

```bash
MUSIC=/path/to/track.mp3 ./render.sh story.py my-story
```

- Choose something gentle and mostly instrumental, at least as long as the film. 60–100 s tracks with a soft start work best.
- The kit fades it in, pulls it down for a breath before reveals (`dips` in the story), cuts it to true silence before the punchline (`silence`), fades it out at the end, and masters the mix to −14 LUFS, ≤ −1 dBTP.
- **Where the example's music came from:** the Day 88 video used "Beyond the Veil of Light", a free, open-source track downloaded from **[ElevenLabs](https://elevenlabs.io/)**' music library. Free music libraries like that one are a good source; check the current terms of each track before you publish. The track itself is not included in this repo.

### Lyric videos: timing each word to the song

For a video whose captions are a song's lines (`lyric()` in the story; see `kit/examples/hana_story.py`), every word should appear when it is sung.

1. **Cut the excerpt** you will use, with its own fades and silence padded to the film's length. Then set `MUSIC_PREFADED = True` in the story so `sound.py` adds no fades of its own:
   ```bash
   ffmpeg -ss 57.0 -i song.mp3 -t 66.5 -af "afade=t=in:d=0.4,afade=t=out:st=62.2:d=2.3,apad=whole_dur=66.5" -ac 2 -ar 48000 excerpt.wav
   ```
2. **Get word timestamps** with [faster-whisper](https://github.com/SYSTRAN/faster-whisper). Use the `medium` model, and pass the lyrics as `initial_prompt`, because singing confuses smaller models:
   ```python
   import numpy as np, subprocess
   from faster_whisper import WhisperModel
   pcm = subprocess.run(["ffmpeg", "-v", "error", "-i", "excerpt.wav", "-ac", "1", "-ar", "16000", "-f", "f32le", "-"], capture_output=True).stdout
   model = WhisperModel("medium", device="cpu", compute_type="int8")
   segs, _ = model.transcribe(np.frombuffer(pcm, np.float32), language="en", vad_filter=False,
                              word_timestamps=True, initial_prompt="<the lyrics, as plain text>")
   for s in segs:
       for w in s.words:
           print(f"{w.start:7.2f} {w.word}")
   ```
   Times from the excerpt are already video times. If you transcribe the full song, subtract the excerpt's start.
3. **Check the times.** Whisper drifts on held notes and repeats, and it sometimes invents words over instrumental parts. Compare its times with the song's published captions or your own ear, and correct any line that is off by more than about 0.1 s.
4. **Write each line** as `lyric(id, text, [word times], to=...)`. Let `to` fall just before the next line's first word. The renderer also clears every sung line before the next one starts, so no two lines ever overlap.

The music you use must be yours to use. A song being publicly viewable (on YouTube, for example) does not license it for your video, and expect a Content ID claim if you upload with a commercial track.

## Sound cues

Sound cues are generated in Python (`sound.py`) from fixed random seeds, so no sample files are needed and every render sounds identical.

| Cue | How it's made |
|---|---|
| `creak`, `door`, `chair` | A train of tiny "stick-slip" clicks at a wobbling pitch, filtered |
| `paper_tap`, `unfold`, `page` | Filtered noise with a crinkly on/off texture; a page turn ends with a soft slap |
| `pen`, `pencil` | High filtered noise pulsed like strokes |
| `tick` | A 40 ms click with a short ping |
| `tear` | Noise with crackle bursts |

Place them with `sfx.append({"at": seconds, "what": "page"})` in the story. Use them sparingly, on beats only.

To add a new cue, write a generator function in `sound.py` and register it in `GEN` with a gain.

### Using sound files instead (earshot and other libraries)

A cue can also play a sound file. Give it a `file` in place of `what`, plus an optional `gain` (default 0.25, about the level of the generated cues):

```python
sfx.append({"at": 7.4, "file": "sfx/slide.wav", "gain": 0.4})
```

Any format ffmpeg reads works. A good source is [earshot](https://github.com/Leonxlnx/earshot), an open-source sound-effects tool: it produces a folder of WAV files plus a `manifest.json` that lists each sound's name, category and length (for example a paper `slide`, a door `thump`, a `tick` or a soft `whoosh`). Copy the files you use into your project folder, check the licence of anything you didn't make yourself, and keep cues quiet and on beats only. File cues follow the same rules as generated ones: they are placed from the timeline, and nothing plays during the planned silence.

## Reference images

Free illustration references for characters, notes and places are available at **[magnific.com](https://www.magnific.com/)**. Check each image's licence and attribution terms.

Use references to decide proportions, palette, signature items and face grammar, then draw your own (see [characters.md](characters.md)). Don't trace them or ship them, and don't put reference images in your repo.

## Font

Nanum Pen Script (Sandoll / NAVER, SIL Open Font License 1.1) is bundled in `kit/fonts/` with its licence. It covers Latin and Hangul, so captions, notes and Korean signs share one handwriting.
