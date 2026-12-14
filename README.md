# borgmaan.github.io

Personal site for Andrew Borgman: analytics, biostatistics, decision science, and the occasional dovetail.

## What is here

| Path | What it is |
| :--- | :--- |
| `index.html` | One-page site. Hand-written HTML, no framework. |
| `css/site.css` | All styling, including light and dark themes. |
| `cv/` | LaTeX source and compiled public CV. |
| `404.html` | A custom 404 with a bad statistics joke. |
| `favicon.svg` | A small normal curve. |

## Preview locally

```sh
python3 -m http.server 8000
# open http://localhost:8000
```

## Rebuild the CV

```sh
make -C cv          # produces cv/andrew_borgman_cv.pdf
```

Edit `cv/andrew_borgman_cv.tex`. The public PDF deliberately omits a phone number and street address and uses region-level location (West Michigan).

## Deploy

Push to `master`. GitHub Pages serves the repository root.

## Privacy rules for this repo

This is a public site and a public repository, so:

- No street address, phone number, or precise home location.
- Use region-level location only: "West Michigan."
- Professional contact channels only: email, LinkedIn, GitHub, ORCID.
- Keep local drafts and source materials in `tmp/`, which is git-ignored.
- Do not add analytics, tracking pixels, or third-party embeds that collect visitor data.

The site itself sets no cookies and loads no trackers. The only external requests are Google Fonts and the links you click.
