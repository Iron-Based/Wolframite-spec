# Build the Wolframite language specification.
#
# Requires asciidoctor (https://asciidoctor.org). `just pdf` additionally
# requires the asciidoctor-pdf gem.
default: build

# Render book.adoc to HTML next to the sources.
build:
    asciidoctor spec/spec/wfr-XXXX/book.adoc -D spec/spec/wfr-XXXX

# Render book.adoc to PDF next to the sources.
pdf:
    asciidoctor-pdf spec/spec/wfr-XXXX/book.adoc -D spec/spec/wfr-XXXX

# Remove generated renders (keeps the .adoc sources).
clean:
    rm -f spec/spec/wfr-XXXX/book.html spec/spec/wfr-XXXX/book.pdf
