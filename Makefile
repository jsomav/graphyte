all: plantuml setup install

install:
	chmod +x graphyte/graphyte.py graphyte/graphyte_gen.py

PLANTUML_VERSION ?= 1.2024.7

plantuml:
	curl -fsSL -o graphyte/utils/plantuml.jar \
	  https://github.com/plantuml/plantuml/releases/download/v$(PLANTUML_VERSION)/plantuml-$(PLANTUML_VERSION).jar

setup:
	pip3 install -U .