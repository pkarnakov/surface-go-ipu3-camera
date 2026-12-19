# make server: serve test/ on http://localhost:8000 for test/camtest.html
# (Chromium hides camera ids and labels from file:// pages). Local only.
PORT ?= 8000

.PHONY: server
server:
	@echo "open http://localhost:$(PORT)/camtest.html (Ctrl-C to stop)"
	python3 -m http.server -b 127.0.0.1 -d test $(PORT)
