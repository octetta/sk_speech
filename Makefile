CC ?= cc
CFLAGS ?= -O2 -Wall -Wextra -std=c99

speech_test: examples/speech_test.c sk_speech.h
	$(CC) $(CFLAGS) -I. examples/speech_test.c -o speech_test -lm

test: speech_test
	./speech_test

clean:
	rm -f speech_test
