# toise-dev.github.io

Source of the [toise.dev](https://toise.dev) website.

Static HTML, no build step. Edit `index.html` directly.

Colour tokens live in `assets/tokens.css`, shared by the homepage, the blog and
the 404. The blog's styles live in `assets/blog.css`: a post carries no inline
style. `DESIGN.md` says when to use each token.

Served via GitHub Pages, deployed automatically on push to `main`.

## Publishing a release post

1. Copy the latest post, e.g. `blog/v0.18.0/`, to `blog/vX.Y.Z/` and rewrite it.
   Keep the `<h1>` form "Announcing Toise X.Y.Z — title", the date in
   `<p class="meta">`, the `og:description`, and the Blog link in the header.
2. Run `python3 scripts/build-blog-index.py` from the repository root. It
   rebuilds the list in `blog/index.html`, adds the post to `sitemap.xml`,
   writes the Atom feed `blog/feed.xml`, and refreshes the generated block
   between `seo:begin` and `seo:end` in each post (Open Graph image and
   BlogPosting structured data). Never edit that block by hand.
3. Run `python3 scripts/check-site.py`. It checks every page outside `docs/`
   for broken internal links, absolute self-links, missing title or viewport,
   and every post for its metadata and its presence in the index and sitemap.
   The tests run with
   `python3 -m unittest scripts/test_check_site.py scripts/test_build_blog_index.py`.
4. Open a pull request against `main`.

The homepage Blog link points to `/blog/`, so it does not change per release.

See the main Toise project at
[github.com/toise-dev/toise](https://github.com/toise-dev/toise).

## License

Apache License 2.0. See [LICENSE](./LICENSE).
