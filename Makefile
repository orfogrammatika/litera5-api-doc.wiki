.PHONY: all compile clean watch preview

PUML_FILES := $(shell find img -type f -name '*.puml')
PNG_FILES := $(patsubst %.puml, %.png, $(PUML_FILES))

all: $(PNG_FILES)

%.png: %.puml
	plantuml "$<"

clean:
	rm $(PNG_FILES)

rebuild: clean all

watch:
	while true; do find img -type f -name '*.puml' | entr -d make; done

preview:
	grip
