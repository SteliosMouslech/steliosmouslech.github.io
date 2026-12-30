# steliosmouslech.github.io

Source of the personal academic website of Stylianos G. Mouslech, built with
[Jekyll](https://jekyllrb.com/) and the [al-folio](https://github.com/alshedivat/al-folio) theme (v1.2).

Published with GitHub Pages at <https://steliosmouslech.github.io/>. See [Publishing](#publishing).

## Preview

```bash
bin/serve
```

Then open <http://localhost:8080>. Edits reload in the browser automatically; changes to
`_config.yml` need a restart. Stop the server with Ctrl+C.

- The server listens on 127.0.0.1 only, so it is not reachable from the network.
- To view it from a laptop, use VS Code's port forwarding, or
  `ssh -L 8080:localhost:8080 -L 35729:localhost:35729 <this-machine>` and open
  <http://localhost:8080>.
- The preview is built into `.site-dev/`; `_site/` holds the production build.

## Build and check

| Command                 | What it does                                                                  |
| ----------------------- | ----------------------------------------------------------------------------- |
| `bin/build`             | Production build into `_site/` (the same steps as the deploy workflow)        |
| `bin/check`             | `bin/build`, then internal links, anchors and images, then the al-folio audit |
| `bin/check --external`  | As above, and requests every external link once                               |
| `npm run lint:prettier` | Formatting check                                                              |

## Setup on a new machine

You need Ruby 3.3, Bundler 4.0.6, Node 20 and ImageMagick.

```bash
bundle config set --local path vendor/bundle
bundle install
npm ci
```

If these tools come from a conda environment, name it in `bin/env.local.sh` (not committed; see
the comment in `bin/env.sh`). On a machine with Docker, `docker compose up` serves the site at
<http://localhost:8080> instead. This route has not been tested here.

## Where to edit

| What                                                  | File                                                          |
| ----------------------------------------------------- | ------------------------------------------------------------- |
| Subtitle, biography, homepage research list           | `_pages/about.md`                                             |
| Research page text and its two related publications   | `_pages/research.md` (written by hand, not from the bib file) |
| Publications                                          | `_bibliography/papers.bib`                                    |
| CV                                                    | `assets/pdf/cv.pdf` (replace the file)                        |
| Icons under the photo (Scholar, GitHub, CV, LinkedIn) | `_data/socials.yml`                                           |
| Software cards                                        | `_projects/*.md` (title, description, image, repository link) |
| News on the homepage                                  | `_news/*.md` (one file per item: date and one sentence)       |
| Portrait                                              | `assets/img/prof_pic.jpg` (square, at least 400 px)           |
| Name, site description, keywords, URL                 | `_config.yml`                                                 |
| Favicon                                               | `assets/img/favicon.svg`, `assets/img/apple-touch-icon.png`   |

The icons appear in the order of `_data/socials.yml`; the file also lists email, ORCID and the KU
Leuven profile as commented lines. Their size is set in `_sass/_custom.scss`.

Each news item is one file in `_news/` with a `date`, `inline: true` and one sentence. The homepage shows
the five newest (`announcements: limit` in `_pages/about.md`).

Each Software card is one file in `_projects/`. `importance` sets the order, `img` the picture and
`redirect` where the card links to (the repository).

### Publications

Each paper is one entry in `_bibliography/papers.bib`. Its fields decide where it appears:

| Field                                    | Effect                                                                                                                 |
| ---------------------------------------- | ---------------------------------------------------------------------------------------------------------------------- |
| `selected = {true}`                      | Listed under "Selected publications" on the homepage                                                                   |
| `abbr`                                   | Venue badge (for example `NeurIPS`)                                                                                    |
| `note`                                   | A line under the venue explaining the marks, e.g. `* Joint first authors (equal contribution)`; hidden in the Bib view |
| `preview`                                | Figure under the venue badge; the file goes in `assets/img/publication_preview/`                                       |
| `bibtex_show = {true}`                   | Adds the "Bib" button                                                                                                  |
| `doi`, `arxiv`, `pdf`, `code`, `website` | The link buttons                                                                                                       |
| `month`                                  | Needed for ordering within a year (`jan` … `dec`)                                                                      |

Every entry appears on the Publications page, newest first. `pmid` and `cite_url` are kept in the
file for reference but are not shown.

- **Equal contribution:** add `*` straight after the surname in `author`, for example
  `Mouslech*, Stylianos G.` The mark is shown as a superscript and is removed from the Bib view.
- **Lower-case particles:** wrap a surname that has them in braces, for example
  `{van der Schagt}, Anne-Lisanne`, so that "van der" is not dropped.

Fields that are not standard BibTeX (`selected`, `abbr`, `note`, `preview` and the link
fields) are left out of the Bib view; the list is under `filtered_bibtex_keywords` in `_config.yml`.

### CV

The CV is the PDF `assets/pdf/cv.pdf`: replace that file to update it (use a version without a phone
number, since anyone can read it). The CV item in the menu and the CV icon under the photo open it
directly, and `/cv/` forwards to it.

## Design

The site uses al-folio's default look: white background, Roboto, blue accent (lighter blue in dark mode),
light/dark toggle. Colours and fonts come from the theme gems. The few additions (icon size, a wider publication figure column on desktop) are in `_sass/_custom.scss`.

Fonts and icon libraries are listed under `third_party_libraries` in `_config.yml` with
`download: true`: each build downloads them into `assets/libs/` (git-ignored) and the pages load
them from the site, so visitors' browsers make no requests to Google Fonts or jsDelivr. There is no
analytics, tracking, cookies, comments or search.

Figures: the NeuroAtlas figure is Figure 1 of the arXiv paper (CC BY 4.0). The Clinical Chemistry
figure is Figure 1 of the accepted manuscript. The UrineAI picture is `GUI.png` from its repository.

### Changes to the theme

al-folio v1.2 ships its layouts and styles as Ruby gems. These local files change it:

| File                           | Purpose                                                                                                                                                           |
| ------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `_layouts/about.liquid`        | The theme's homepage, with the icons under the photo and capitalised headings (News has no page of its own); name not in bold, with `nickname` from `_config.yml` |
| `_includes/header.liquid`      | The theme's menu; a page with `redirect:` (the CV) links straight to its target; name not in bold                                                                 |
| `_includes/projects.liquid`    | The theme's project card, with the GitHub icon next to the title                                                                                                  |
| `_layouts/bib.liquid`          | The theme's publication entry, plus a one-sentence takeaway (bib field `takeaway`) on the Publications page only                                                  |
| `assets/css/main.scss`         | The theme's stylesheet entry, plus one line that loads `_sass/_custom.scss`                                                                                       |
| `_sass/_custom.scss`           | Your name in bold in author lists; smaller icons; publication figures in a 3/12 column (theme: 2/12) on screens 576 px and wider                                  |
| `_pages/software.md`           | The theme's projects page, two cards per row                                                                                                                      |
| `_plugins/bib_output_fixes.rb` | Keyboard-accessible "Bib" buttons; https arXiv links                                                                                                              |

`.al-folio-overrides.yml` records which theme version each of these files was checked against.

To update the theme:

1. Raise the versions in `Gemfile`, then run `bundle update`.
2. Run `bin/check`.
3. If it reports the override as stale, compare it with
   `bundle exec al-folio upgrade overrides diff _layouts/about.liquid`, adjust the file, and record
   it with `bundle exec al-folio upgrade overrides accept _layouts/about.liquid`.

## Publishing

Every push to `main` publishes the site at <https://steliosmouslech.github.io/>: the workflow
`.github/workflows/deploy.yml` builds it and writes the result to the `gh-pages` branch, which GitHub
Pages serves (**Settings → Pages → Deploy from a branch → `gh-pages`, `/ (root)`**). Changes to only
`README.md` or `LICENSE` do not start a build. Run `bin/check` before pushing.

## Licence

- The al-folio theme is under the MIT licence: see `LICENSE`, kept unchanged.
- Roboto, Roboto Slab, Font Awesome Free and Academicons are downloaded at build time under their
  own open licences.
- The text, portrait and publication information are © Stylianos G. Mouslech.
