# Portfolio

Personal site of Rohit Gowlapalli. Plain HTML and CSS, with no build step or dependencies.

| Path | What it is |
| --- | --- |
| `index.html` | All the content |
| `style.css` | All the styling |
| `images/` | Photo, project figures (SVG) and favicon |
| `data/` | Resume PDF |

## Preview

Open `index.html` in a browser, or run `python3 -m http.server` and go to http://localhost:8000.

## Deploy

GitHub Pages serves the `gh-pages` branch. After committing to `master`, run:

```sh
./deploy.sh
```

It pushes `master`, then publishes the same files to `gh-pages`.

## Adding a project

Copy an `<article class="project">` block in `index.html`, change the text and links, and put a 960x600 (8:5) image in `images/`.
