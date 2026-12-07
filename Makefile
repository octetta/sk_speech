CC ?= cc
CFLAGS ?= -O2 -Wall -Wextra -std=c99

.PHONY: test examples clean

test: speech_test
	./speech_test

examples: speech_example vowel_example

speech_test: examples/speech_test.c sk_speech.h
	$(CC) $(CFLAGS) -I. examples/speech_test.c -o speech_test -lm

speech_example: examples/speech_example.c sk_speech.h
	$(CC) $(CFLAGS) -I. examples/speech_example.c -o speech_example -lm

vowel_example: examples/vowel_example.c sk_speech.h
	$(CC) $(CFLAGS) -I. examples/vowel_example.c -o vowel_example -lm

clean:
	rm -f speech_test speech_example vowel_example
