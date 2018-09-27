# Fedora Packaging Committee

Welcome!  This is the pagure instance for the Fedora Packaging Committee.

The pagure repository is used to store source of Packaging Guidelines,
track related issues
and accept changes via pull requests.

For more information on the committee and its processes,
see the page in the main Fedora wiki
[here](https://fedoraproject.org/wiki/Packaging_Committee).

You can view the actual packaging guidelines
[here](https://docs.fedoraproject.org/en-US/packaging-guidelines/).

## Packaging Guideline Development

### Building and viewing the guidelines locally

Prerequisites:

* `make`
* `podman`
* `python3`

Run following commands and open http://localhost:8000/

```
$ make
$ make serve
```

### Writing

[Antora](https://antora.org/) is used for
managing the various documents which comprise the guideliens
and integrating them into the rest of Fedora Documentation.

The guidelines themselves are written in
[AsciiDoc](https://asciidoc.org).
Some useful information about AsciiDoc can be found below:

* [AsciiDoc Syntax Quick Reference](https://asciidoctor.org/docs/asciidoc-syntax-quick-reference/)
* [AsciiDoc Writer's Guide](https://asciidoctor.org/docs/asciidoc-writers-guide/)

### Conventions and Preferences

The Packaging Committee tries to follow the following,
and it is preferred that pull requests do the same.

* Use [Semantic Line Breaks](http://sembr.org/) to make diffing simpler.
* Prefer `https://example.com[here]` over `link:https://example.com[here]`
* Prefer `[#some-ref]` over `[[some-ref]]`
