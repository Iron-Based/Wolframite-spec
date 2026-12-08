# Wolframite specification

This repository holds the Wolframite language specification. The working draft
lives in [`spec/wfr-XXXX/`](spec/wfr-XXXX/book.adoc) — `XXXX` instead of a year
because the syntax has not been frozen yet.

## Layout

```
spec/
├── wfr-XXXX/          # the working draft (AsciiDoc, one file per chapter)
│   ├── book.adoc      # master document: front matter + includes
│   ├── 01-lexical.adoc
│   ├── 02-syntax.adoc
│   ├── 03-bootstrap-core.adoc
│   ├── 04-types-memory.adoc
│   ├── 05-stdlib.adoc
│   ├── 06-platform.adoc
│   └── 07-tooling.adoc
├── draft/             # earlier thinking, to be sorted or dropped
├── proposals/         # pre-draft proposal texts
└── grammars/          # machine-readable grammar, when it earns its keep
```

`draft/`, `proposals/`, and `grammars/` are reserved by the layout and currently
empty; the language is specified well enough by the draft chapters alone.

## Building

Requires [asciidoctor](https://asciidoctor.org):

```sh
just build   # HTML next to the sources
just pdf     # PDF, needs the asciidoctor-pdf gem
```

## Status

Draft. The requirement keywords (MUST/SHOULD/MAY) describe where the stable
specification is expected to land; nothing here binds anyone yet. Open questions
are collected in an appendix of the draft rather than hidden in footnotes.

The upstream docs (`docs/syntax.md`, `docs/semantics.md`, `docs/runtime.md` in the
main repository) describe the language as implemented; this specification is the
normative distillation of those documents, verified against the compiler where the
two could disagree.
