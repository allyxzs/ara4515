CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4515-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4515 demo
grafico:
	./bin/ara4515 grafico assets/grafico.svg
serve:
	./bin/ara4515 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4515 demo
	./bin/ara4515 grafico /tmp/ara4515-grafico.svg
	diff assets/grafico.svg /tmp/ara4515-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4515-bin
clean:
	rm -f bin/ara4515-bin
