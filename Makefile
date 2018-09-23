mkfile_path := $(abspath $(lastword $(MAKEFILE_LIST)))
mkfile_dir := $(patsubst %/,%,$(dir $(mkfile_path)))

doc:
	podman run --rm -it -v "$(mkfile_dir):/antora:z" \
		antora/antora --html-url-extension-style=indexify site.yml

serve:
	$(info *** Make sure to refresh pages without cache ***)
	python3 -m http.server --directory "$(mkfile_dir)/public"

.DEFAULT_GOAL := doc
.PHONY: doc serve
