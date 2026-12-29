.PHONY: all build test install clean

HLC ?= hlc
PREFIX ?= $(HOME)/.local
DESTDIR ?=
BUILD_DIR = build
BIN = $(BUILD_DIR)/sightline

all: build

build:
	mkdir -p $(BUILD_DIR)
	$(HLC) build -O2 -o $(BIN)

test:
	$(HLC) test tests/

install: build
	install -d "$(DESTDIR)$(PREFIX)/bin"
	install -m 755 "$(BIN)" "$(DESTDIR)$(PREFIX)/bin/sightline"

clean:
	rm -rf $(BUILD_DIR)
