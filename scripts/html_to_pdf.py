#!/usr/bin/env python3
"""Export docs/index.html to PDF using PyMuPDF Story."""
import fitz
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
HTML = ROOT / "docs" / "index.html"
OUT = ROOT / "文档" / "新安回响——合作方项目介绍（网页版）.pdf"

def main():
    html = HTML.read_text(encoding="utf-8")
    # MuPDF CSS subset: simplify unsupported selectors
    html = html.replace(".flow span:not(.arrow)", ".flow span")
    base = HTML.parent.as_uri() + "/"
    html = html.replace('src="assets/', f'src="{base}assets/')

    story = fitz.Story(html=html, archive=str(HTML.parent))
    writer = fitz.DocumentWriter(str(OUT))
    mediabox = fitz.paper_rect("a4")
    where = mediabox + (36, 36, -36, -36)
    pages = 0
    while True:
        pages += 1
        device = writer.begin_page(mediabox)
        more, _ = story.place(where)
        story.draw(device)
        writer.end_page()
        if not more:
            break
    writer.close()
    print(f"Exported {pages} pages -> {OUT} ({OUT.stat().st_size / 1024 / 1024:.2f} MB)")


if __name__ == "__main__":
    main()
