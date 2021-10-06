mkfile_path := $(abspath $(lastword $(MAKEFILE_LIST)))
mkfile_dir := $(patsubst %/,%,$(dir $(mkfile_path)))

doc:
	podman run --rm -it -v "$(mkfile_dir):/antora:z" \
		antora/antora --html-url-extension-style=indexify site.yml

.ONESHELL:
serve:
	@cd "$(mkfile_dir)/public"
	$(info *** Make sure to refresh pages without cache ***)
	python3 -m http.server

linkcheck:
	linkchecker http://localhost:8000 --complete --check-extern --no-robots \
		--ignore-url "www.drupal.org"

.DEFAULT_GOAL := doc
.PHONY: doc linkcheck serve
