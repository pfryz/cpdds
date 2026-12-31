"""Finish a single opaque Cairo plot using the embedded font metrics."""

from pathlib import Path
import re
import sys

from pypdf import PdfReader, PdfWriter
from pypdf.generic import DecodedStreamObject


# Cairo can round letter positions to whole points. Use the embedded
# font's widths for ordinary words, keeping the centre and end position.
# Skip wide gaps between labels, non-Latin glyphs and mathematical runs.
LITERAL = rb"\((?:\\.|[^()\\])*\)"
RUN = re.compile(rb"\[((?:" + LITERAL + rb"|-?\d+(?:\.\d+)?|\s)+)\]TJ")


def natural_spacing(match):
    body = match[1]
    word = b"".join(v[1:-1] for v in re.findall(LITERAL, body))
    if not re.fullmatch(rb"[a-zA-Z][a-zA-Z .,:|/-]+", word):
        return match[0]
    shifts = re.findall(rb"-?\d+(?:\.\d+)?", re.sub(LITERAL, b" ", body))
    if not shifts or max(abs(float(t)) for t in shifts) > 110:
        return match[0]
    offset = b"%.3f" % (sum(map(float, shifts)) / 2)
    return b"[" + offset + b"(" + word + b")" + offset + b"]TJ"


def opaque_copy(source, dest):
    doc = PdfReader(source)
    if len(doc.pages) != 1:
        raise ValueError(f"Expected one page in {source}")
    page = doc.pages[0]
    resources = page["/Resources"]
    # Only accept flat vector artwork. Reject images, nested forms, masks
    # and patterns so that a transparent element cannot escape inspection.
    if set(resources) - {"/ExtGState", "/Font", "/ProcSet"}:
        raise ValueError(f"Unexpected graphic resources in {source}")
    for ref in resources.get("/ExtGState", {}).values():
        state = ref.get_object()
        if (any(state.get(key, 1) != 1 for key in ("/CA", "/ca")) or
                state.get("/SMask", "/None") != "/None" or
                state.get("/BM", "/Normal") != "/Normal"):
            raise ValueError(f"Transparency in {source}")
    if b"BI" in page.get_contents().get_data().split():
        raise ValueError(f"Inline image in {source}")

    # Cairo marks even opaque pages as groups. Drop this redundant wrapper
    # only after checking the graphics states. Leave all geometry alone.
    content = page.get_contents().get_data()
    if "/Group" in page:
        writer = PdfWriter()
        out = writer.add_page(page, excluded_keys=["/Group"])
        content = RUN.sub(natural_spacing, content)
        stream = DecodedStreamObject()
        stream.set_data(content)
        out.replace_contents(stream)
        out.compress_content_streams()
        writer.write(dest)
    else:
        dest.write_bytes(source.read_bytes())
    result = PdfReader(dest).pages[0]
    if ("/Group" in result or page.mediabox != result.mediabox or
            result.get_contents().get_data() != content):
        raise ValueError(f"The artwork changed in {dest}")


if __name__ == "__main__":
    opaque_copy(Path(sys.argv[1]), Path(sys.argv[2]))
