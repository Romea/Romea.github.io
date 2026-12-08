# R-LEAF

Robotics Laboratory for the Environment and Autonomous Farming, INRAE.

[Visit the website](https://rleaf.mathnum.inrae.fr)

## Local preview

With Docker and Compose installed, from the repository:

```sh
git pull --ff-only
docker compose up
```

Open http://localhost:8777. Edits reload automatically. Press Ctrl+C to stop.
To build without starting the server:

```sh
docker compose run --rm site build
```

Compose fetches `ghcr.io/romea/rleaf-site:preview` automatically.
Generated files stay in the container; your checkout is read-only there.

Or use Ruby 3.4 and Bundler:

```sh
bundle install
bundle exec jekyll serve
```

Open http://localhost:4000.

## Content

- `_people/` and `_data/authors.yml`: team profiles.
- `_research/`: article pages and the automatic homepage selection. Copy `template.md`
  for a new paper; choose one or two `research_tags`, e.g. `[Control, Energy]`.
- `_data/research_tags.yml`: tag names and colours. Add `Simulation: blue` under
  `tags` to create a tag. Choose blue, teal, purple, brown or green, or define a
  dark colour under `colors`. Backgrounds and borders are automatic. Only tags
  used by a paper appear in the Research filter.
- `_data/research_areas.yml`: research themes.
- `_data/projects.yml`: projects led by Johann.
- `_bibliography/references.bib`: GitHub Actions refreshes it from HAL and Semantic Scholar
  on builds and every Monday. A member's papers are included by adding `semantic_scholar_id` (and
  optionally `hal_id`) in `_data/authors.yml`. Publications lists only papers co-authored by
  Johann (`query` in `_config.yml`); each member's page lists all of their papers. Entries are
  never deleted automatically; to hide a wrong one, keep it and add `scope={hidden}`. Google
  Scholar has no API, so it is not a source.
- Photos can be added at any size: pages crop them, and the build compresses JPEGs and removes
  their metadata. Use `image_fit: contain` for a diagram that must stay complete.
- `_resources/`: student information, guides and tutorials. Copy `template.md`
  for a new tutorial and use your own author ID.

Drafts in `_drafts/` are excluded from the site.

## Check before publishing

```sh
bundle exec ruby scripts/test_publications.rb
JEKYLL_ENV=production bundle exec jekyll build
python3 scripts/check_site.py
```

Built with Jekyll, Minimal Mistakes and Jekyll Scholar.
