# Spring 2027 Kids-Free Vacation Presentation

A Reveal.js pitch deck for a 4-night, adults-only trip in spring 2027. The Top 5 resorts are the main pitch. Resorts #6 through #15 are in the appendix.

The site is static. There is no build step, no Node install, and no backend.

## Run it locally

You need `python3` and an internet connection. The deck loads Reveal.js, Chart.js, Leaflet, fonts, and map tiles from the web.

From the repository root:

```bash
./scripts/serve.sh
```

Open <http://localhost:8000>. Press `Ctrl+C` in the terminal to stop.

If port 8000 is taken, pick another one:

```bash
PORT=9000 ./scripts/serve.sh
```

If you see `permission denied`, run `chmod +x scripts/*.sh download_images.sh` once.

Do not open `index.html` by double-clicking it. Browsers block the deck from loading `slides.md` that way, so the slides come up empty.

After you edit `slides.md`, refresh the browser. If you still see the old version, do a hard refresh with `Cmd+Shift+R`.

## Present it

| Key | What it does |
| --- | --- |
| `→` / `←` | Next or previous topic |
| `↓` / `↑` | More detail on the current resort |
| `Space` | Next slide, including the detail slides |
| `F` | Full screen |
| `O` | Overview of every slide |
| `Esc` | Leave full screen, the overview, or a photo |

Click any photo to see it full screen.

To show it on the Android TV:

1. Connect the computer and the TV to the same Wi-Fi network.
2. Open the deck in Chrome. The local address works too.
3. Choose **Cast** from the Chrome menu, then pick the TV.
4. Press `F`.

## Images

The photos are in `assets/images/`. `assets/assets.txt` lists where each one came from, as `filename|url`.

```bash
./download_images.sh                     # download anything missing
./download_images.sh --top5              # only the main pitch images
./download_images.sh --force             # download everything again
./download_images.sh --force hotdog.jpg  # download one image again
```

To swap a photo, change its URL in `assets/assets.txt`, keep the filename, and run the last command with that filename. You can also drop your own JPEG into `assets/images/` under the same name.

Credits are in [assets/CREDITS.md](assets/CREDITS.md). The resort photos are the resorts' own marketing images and have no reuse license.

## Edit the deck

| File | What it holds |
| --- | --- |
| `slides.md` | All slide text |
| `index.html` | Reveal.js setup, chart numbers, and map pins |
| `assets/css/custom.css` | Styling |
| `AGENTS.md` | Rules for AI agents working in this repo |

In `slides.md`, `---` starts a new topic and `----` adds a detail slide below it. Keep a blank line above and below each one.

The cost figures are planning estimates. Check live prices before you book.

## Publish on GitHub Pages

1. Push the repository to GitHub.
2. Go to **Settings > Pages**.
3. Under **Build and deployment**, choose **Deploy from a branch**.
4. Pick `main` and `/ (root)`, then save.

The deck appears at `https://<username>.github.io/<repository>/` after a minute or two.

GitHub Pages publishes every file in the repository, not only the deck. Remove anything private before you push, including `spring_2027_vacation_chat_export.md`.
