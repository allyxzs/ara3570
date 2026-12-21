CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3570-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3570 demo
grafico:
	./bin/ara3570 grafico assets/grafico.svg
serve:
	./bin/ara3570 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3570 demo
	./bin/ara3570 grafico /tmp/ara3570-grafico.svg
	diff assets/grafico.svg /tmp/ara3570-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3570-bin
clean:
	rm -f bin/ara3570-bin
