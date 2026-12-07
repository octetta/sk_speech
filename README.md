# sk_speech — v0.1.0

Header-only C99 **Klatt/Holmes formant synthesizer, ARPAbet phoneme DSL, and LPC speech-to-phoneme analyzer**.

## What This Is

`sk_speech.h` is a zero-dependency, header-only C99 speech DSP library extracted from [`octetta/sk3`](https://github.com/octetta/sk3) (`src/sk_dsp.h`):
- **5-pole parallel formant bank** (`+F1 - F2 + F3 - F4 + F5`) + Rosenberg-Klatt C1-continuous glottal pulse + 2D vowel morphing (`sk_formant_bank_set_xy`)
- **ARPAbet Phoneme DSL** (`sk_phoneme_compile_dsl_markers`) with 6 DECtalk/SAM-style voice personas (`Paul`, `Harry`, `Betty`, `SAM`, `Robot`, `Elf`), word cue markers, vibrato, and sentence declination
- **LPC Speech-to-Phoneme Analyzer** (`sk_speech_analyze_pcm`) — pure-C 10th-order LPC formant extractor that transcribes raw PCM audio back into phoneme DSL

## Why I'd Use It

- **Zero dependencies**: Pure C99 + `<math.h>`, no external TTS data files, neural weights, or OS speech APIs.
- **Floating-point sibling to `voder2k`**: High-sample-rate (`48 kHz`) Klatt/Holmes formant synthesis with 6 personas and reverse LPC analysis.

## Where octetta Uses It

- **[`octetta/sk3`](https://github.com/octetta/sk3)** (`src/vendor/sk_speech/`) — Powers `sk3`'s `tts!` speech synthesizer and `wave>phonemes` analyzer.
- **`octetta/ksynth`** — Formant vowel bank and phoneme synthesis primitives.

## Quick Example

```c
#include "sk_speech.h"
#include <stdio.h>

int main(void) {
    sk_phoneme_frame_t frames[64];
    int n = sk_phoneme_compile_dsl("HH:70 EH1:110 L:70 OW1:150", frames, 64, 120.0f);
    float pcm[48000];
    sk_rng_t rng;
    sk_rng_init(&rng, 1234);
    sk_speech_voice_t v = sk_speech_voice_paul();
    int rendered = sk_phoneme_render_frames_voice(frames, n, pcm, 48000, 48000.0f, &v, &rng);
    printf("rendered %d samples\n", rendered);
    return 0;
}
```

## Build & Test

```sh
make test
make examples
```

## Reference

See [PHONEMES.md](PHONEMES.md) for the complete ARPAbet phoneme table and DSL syntax.

## License

[MIT License](LICENSE)
