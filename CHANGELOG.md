# Changelog

All notable changes to FOLD CLI are documented in this file.

## [0.1.2] - 2026-12-29

### Added

- Nix flake package for `x86_64-linux` and `aarch64-linux`, with Ark and `xdg-utils` on `PATH`.
- Archive support: ZIP, TAR, and other supported archives open directly in Ark for browsing and extraction. Set `FOLD_ARCHIVER` to choose another archive viewer.
- Visible timed status notifications.
- `FOLD_ARCHIVER` documented in `--help` and the README.

### Changed

- Use Unicode box drawing on modern terminals; keep ASCII fallback for the Linux console, dumb terminals, and `FOLD_ASCII=1`.
- Updated the AUR recipe, Nix flake, README, and build docs for 0.1.2.
- Updated repository URLs to `Neptuniumnet/Fold-CLI`.

### Fixed

- Bounded file reads for text detection, previews, and content search so large files cannot exhaust memory.
- Paste and rename operations now refuse destination races.
- Content search results are marked when a safety limit stops the scan early.

## [0.1.1] - 2026-11-22

### Added

- Saved settings, compact theme picker, and optional file icons.
- Spotify, Tokyo Night, Rose Pine, and Dracula palettes.
- Kitty full-resolution image display, path copying, content search, and undo.
- Bookmarks and the clickable logo easter egg.

[0.1.2]: https://github.com/Neptuniumnet/Fold-CLI/compare/v0.1.1...v0.1.2
[0.1.1]: https://github.com/Neptuniumnet/Fold-CLI/releases/tag/v0.1.1
