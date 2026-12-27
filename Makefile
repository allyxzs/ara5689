CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5689-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5689 demo
grafico:
	./bin/ara5689 grafico assets/grafico.svg
serve:
	./bin/ara5689 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5689 demo
	./bin/ara5689 grafico /tmp/ara5689-grafico.svg
	diff assets/grafico.svg /tmp/ara5689-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5689-bin
clean:
	rm -f bin/ara5689-bin
