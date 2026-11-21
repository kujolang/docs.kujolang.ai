"""Verify the metadata contract on every generated canonical docs page."""

import json
import sys
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import unquote, urlsplit
from xml.etree import ElementTree


class Page(HTMLParser):
    def __init__(self, path: Path):
        super().__init__()
        self.meta = {}
        self.canonicals = []
        self.title = ""
        self.heading_count = 0
        self.schema = []
        self.read_title = False
        self.read_schema = False
        self.feed(path.read_text(encoding="utf-8"))
        self.close()

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        if tag == "meta":
            name = attrs.get("name") or attrs.get("property")
            if name:
                self.meta.setdefault(name, []).append(attrs.get("content"))
        elif tag == "link" and attrs.get("rel") == "canonical":
            self.canonicals.append(attrs["href"])
        elif tag == "h1":
            self.heading_count += 1
        elif tag == "title":
            self.read_title = True
        elif tag == "script" and attrs.get("type") == "application/ld+json":
            self.read_schema = True

    def handle_endtag(self, tag):
        if tag == "title":
            self.read_title = False
        elif tag == "script":
            self.read_schema = False

    def handle_data(self, data):
        if self.read_title:
            self.title += data
        if self.read_schema:
            self.schema.append(json.loads(data))

    def field(self, name):
        values = self.meta.get(name, [])
        assert len(values) == 1 and values[0], (name, values)
        return values[0]


output = Path(sys.argv[1])
sitemap = ElementTree.parse(output / "sitemap.xml")
urls = [element.text for element in sitemap.findall(".//{*}loc")]
assert len(urls) == len(set(urls)) and urls, "invalid sitemap inventory"
titles = set()
descriptions = set()

for url in urls:
    route = unquote(urlsplit(url).path)
    page = Page(output / route.lstrip("/") / "index.html")
    try:
        assert page.canonicals == [url]
        assert page.field("og:url") == url
        assert page.heading_count == 1
        assert "noindex" not in " ".join(page.meta.get("robots", []))
        social_title = page.field("og:title")
        assert social_title != "Kujo Docs" and social_title == page.field("twitter:title")
        assert page.title == (social_title if route == "/" else f"{social_title} | Kujo Docs")
        description = page.field("description")
        assert description == page.field("og:description") == page.field("twitter:description")
        assert page.title not in titles and description not in descriptions
        assert page.field("og:image") == page.field("twitter:image")
        assert page.field("og:image:type") == "image/jpeg"
        assert page.field("twitter:card") == "summary_large_image"
        assert (output / urlsplit(page.field("og:image")).path.lstrip("/")).is_file()
        schema, = page.schema
        assert schema["url"] == url and schema["description"] == description
        if route == "/":
            assert schema["@type"] == "WebSite" and schema["name"] == "Kujo Docs"
        else:
            assert schema["@type"] in {"CollectionPage", "TechArticle", "WebPage"}
            assert schema["name"] == social_title
        titles.add(page.title)
        descriptions.add(description)
    except AssertionError as error:
        raise AssertionError(f"invalid SEO metadata for {url}: {error}") from error

error_page = Page(output / "404.html")
assert error_page.field("robots") == "noindex"
assert not error_page.canonicals and not error_page.schema
assert all(urlsplit(url).path != "/404.html" for url in urls)
print(f"Docs SEO metadata contract passed for {len(urls)} canonical pages and 404.html")
