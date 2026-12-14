# Fonts

Three self-hosted, subset variable fonts. No third-party font service is used.

| File | Family | Axes |
| :--- | :--- | :--- |
| `fraunces-roman.woff2` | Fraunces | `opsz`, `wght` |
| `fraunces-italic.woff2` | Fraunces Italic | `opsz`, `wght` |
| `inter.woff2` | Inter | `wght` |

The subsets cover Latin-1, Latin Extended-A, common punctuation, arrows, and the Greek characters used on the page.

## License

Fraunces: Copyright 2018 The Fraunces Project Authors. Inter: Copyright 2020 The Inter Project Authors. Both are licensed under the SIL Open Font License 1.1; see `OFL-Fraunces.txt` and `OFL-Inter.txt`.

## Regenerating

The files were produced from the Google Fonts Latin woff2 files with `fonttools`:

```sh
pyftsubset source-fraunces-roman.woff2 \
  --output-file=fraunces-roman.woff2 \
  --flavor=woff2 \
  --layout-features='kern,liga,clig,calt,ccmp,locl,mark,mkmk' \
  --unicodes='U+0020-007E,U+00A0-00FF,U+0100-017F,U+2000-206F,U+20AC,U+2122,U+2190-2199,U+2212,U+2215,U+2248,U+2260,U+03A3,U+03BC,U+03C3'
```

Repeat for the other two files. If you add content in another script, extend the unicode range or the browser will fall back to a system font.
