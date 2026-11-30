
CC=g++

# Homebrew installs SFML 2 as the keg-only formula sfml@2, outside the default search paths
ifneq ($(shell command -v brew 2>/dev/null),)
BREW_PREFIX := $(shell brew --prefix)
SFML_PREFIX := $(shell brew --prefix sfml@2)
FLAGS = -I$(SFML_PREFIX)/include -I$(BREW_PREFIX)/include -L$(SFML_PREFIX)/lib -L$(BREW_PREFIX)/lib
endif

all:
	$(CC) -O2 -o polargrapher polargrapher.cpp $(FLAGS) -lmuparser -lsfml-graphics -lsfml-window -lsfml-system -lm
