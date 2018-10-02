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

.DEFAULT_GOAL := doc
.PHONY: doc serve
