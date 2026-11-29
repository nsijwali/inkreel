# Music, sound and references

## Music

**No music is bundled.** Pass a track you have the rights to use:

```bash
MUSIC=/path/to/track.mp3 ./render.sh story.py my-story
```

- Choose something gentle and mostly instrumental, at least as long as the film. 60–100 s tracks with a soft start work best.
- The kit fades it in, pulls it down for a breath before reveals (`dips` in the story), cuts it to true silence before the punchline (`silence`), fades it out at the end, and masters the mix to −14 LUFS, ≤ −1 dBTP.
- **Where the example's music came from:** the Day 88 video used "Beyond the Veil of Light", a free, open-source track downloaded from **[ElevenLabs](https://elevenlabs.io/)**' music library. Free music libraries like that one are a good source; check the current terms of each track before you publish. The track itself is not included in this repo.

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
