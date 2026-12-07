#include "sk_speech.h"
#include <assert.h>
#include <stdio.h>

int main(void) {
    sk_phoneme_frame_t frames[64];
    int n = sk_phoneme_compile_dsl("HH:70 EH1:110 L:70 OW1:150", frames, 64, 120.0f);
    assert(n == 4);

    float pcm[48000];
    sk_rng_t rng;
    sk_rng_init(&rng, 1234567);
    sk_speech_voice_t v = sk_speech_voice_paul();
    int rendered = sk_phoneme_render_frames_voice(frames, n, pcm, 48000, 48000.0f, &v, &rng);
    assert(rendered > 10000);

    char dsl[512];
    int alen = sk_speech_analyze_pcm(pcm, rendered, 48000.0f, dsl, sizeof(dsl));
    assert(alen > 0);
    printf("PASS sk_speech v%s: rendered %d samples, analyzed DSL: %s\n",
           SK_SPEECH_VERSION, rendered, dsl);
    return 0;
}
