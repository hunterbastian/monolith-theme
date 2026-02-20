# Monolith

A minimal alpine-inspired Obsidian theme with cool mountain tones, clean spacing, and code-first readability.

## Design goals

- Minimal visual noise
- Strong readability in both light and dark modes
- Calm "alpine" palette (snow, stone, pine, sky)
- Better developer ergonomics for inline code and fenced blocks

## Local install

1. Open your vault path, then go to `.obsidian/themes/`.
2. Create a folder named `Monolith`.
3. Copy `manifest.json` and `theme.css` from this repo into that folder.
4. In Obsidian, open `Settings -> Appearance -> Themes` and select `Monolith`.

## Development loop

1. Keep this repo open in your editor.
2. Copy updated `theme.css` into your vault theme folder.
3. In Obsidian, switch themes away and back (or reload app) to force refresh.

## Community publish checklist

- Ensure `manifest.json` fields are final (`author`, `authorUrl`, `version`).
- Add preview images (light + dark) to the repo.
- Write concise release notes for changes.
- Submit theme via Obsidian's community theme contribution process.

## Release hygiene (versioned updates)

This theme uses [semantic versioning](https://semver.org/) `MAJOR.MINOR.PATCH`.

- MAJOR: breaking theme-level visual changes (major UI redesign or changed class/variable assumptions).
- MINOR: visible updates and feature additions.
- PATCH: polish and bugfix updates.

Use `CHANGELOG.md` for all release notes.

### Recommended release flow

1) Update `theme.css` and test both light and dark themes in Obsidian.
2) Add a short note to `CHANGELOG.md` under a new version heading.
3) Bump `manifest.json` `version` to the target version.
4) Commit the release changes and tag with the same semantic version.

```bash
git add theme.css manifest.json CHANGELOG.md
git commit -m "chore: release vX.Y.Z"
git tag -a vX.Y.Z -m "Release vX.Y.Z"
git push
git push origin vX.Y.Z
```

### Current repo status

- This folder currently has no local `.git` repository initialized, so I couldn't create git tags here yet.
- Add this repository to git first (`git init` in repo root), then the tag workflow above will work.

## Optional next steps

- Add Style Settings support for user-tunable accents
- Create alternate palettes ("ice", "pine dusk", "granite")
- Expand syntax colors for your preferred languages
