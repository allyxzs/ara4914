CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4914-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4914 demo
grafico:
	./bin/ara4914 grafico assets/grafico.svg
serve:
	./bin/ara4914 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4914 demo
	./bin/ara4914 grafico /tmp/ara4914-grafico.svg
	diff assets/grafico.svg /tmp/ara4914-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4914-bin
clean:
	rm -f bin/ara4914-bin
