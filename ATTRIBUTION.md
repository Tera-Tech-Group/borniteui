# Attribution

Every asset bundled in this repository (images, icons, fonts, data files) is listed here with its
author, source and licence. `cargo xtask assets` fails if a file under `assets/`, `docs/brand/` or
`docs/images/` is missing from this list.

BorniteUI's user-interface icons are drawn in code (`crates/ui-egui/src/icons.rs`): original work,
MIT OR Apache-2.0. The optional libraries below are for use in documents.

## Assets in this repository

| Path | Author | Source | Licence | Notes |
|---|---|---|---|---|
| `assets/app-icon/` | Norite | Norite brand kit v3; PNG, ICO, ICNS and hicolor files rendered from `borniteui.svg` | Norite trademark (`docs/brand/LICENSE-brand.txt`), not open source | BorniteUI badge. Nightly frames move the badge one third of the way toward black |
| `docs/brand/` | Norite | Norite brand kit v3 | Norite trademark (`docs/brand/LICENSE-brand.txt`), not open source | Lockup, mark and wordmark |
| `assets/libraries/` (`ui-kit.json`, `ui-kit.figcraft`) | BorniteUI contributors | Original work: the built-in UI kit library, made in BorniteUI by running the command script `ui-kit.json` with `borniteui-cli run` (see [`assets/libraries/README.md`](assets/libraries/README.md)); invented copy, shapes and colours, no images, no embedded fonts, no third-party kit | MIT OR Apache-2.0 | Text names Inter (OFL, from craft-fonts or the system); the font itself is not embedded |
| `examples/*.figcraft` | BorniteUI contributors | Synthetic demo documents built through BorniteUI's command API; invented copy, shapes and vectors drawn from scratch, no images or embedded fonts | MIT OR Apache-2.0 | Text uses Inter (OFL, from craft-fonts or the system); no third-party artwork |

## Icon libraries downloaded on request

| Path | Author | Source | Licence | Notes |
|---|---|---|---|---|
| `BorniteUI/Icons/hugeicons/` (app data) | Hugeicons | [Hugeicons Free, Stroke Rounded](https://github.com/hugeicons/hugeicons/tree/main/packages/core-free-icons), [@hugeicons/core-free-icons 4.5.0](https://registry.npmjs.org/@hugeicons/core-free-icons/-/core-free-icons-4.5.0.tgz) | MIT, copyright (c) 2025 Hugeicons, full text in `NOTICE` | On request, BorniteUI verifies the archive, converts the icon data to SVG and keeps `LICENSE.md` as `LICENSE` beside the icons. No icons are bundled. |
| `crates/engine/src/icons_tests.rs` (`MARK`) | BorniteUI contributors | Original synthetic path and circle in the package's data format, packed by `tgz` in the test | MIT OR Apache-2.0 | No third-party geometry |

## Fonts (build input, not in this repository)

Release builds embed fonts from the optional craft-fonts build input
([storytold/craft-fonts](https://github.com/storytold/craft-fonts), `CRAFT_FONTS_DIR`). Its own
`ATTRIBUTION.md` and licence files are authoritative; the packages ship each font's licence.

| Family | Licence | Upstream |
|---|---|---|
| Figtree (the interface font) | SIL Open Font License 1.1 | https://github.com/erikdkennedy/figtree |
| Inter | SIL Open Font License 1.1 | https://github.com/rsms/inter |
| Archivo | SIL Open Font License 1.1 | [Google Fonts / Archivo](https://github.com/google/fonts/tree/6c70c829f09ea345d3590406693220ea35c6553f/ofl/archivo) |
| Roboto, Montserrat, Lato, Open Sans, Poppins, Nunito Sans, Merriweather, Playfair Display, Carlito, Caladea | SIL Open Font License 1.1 | Google Fonts / upstream repositories (see craft-fonts) |
| Liberation Sans, Serif, Mono | SIL Open Font License 1.1 | https://github.com/liberationfonts |
| BIZ UDPGothic, BIZ UDMincho, Shippori Mincho, Noto Sans Arabic, Noto Sans Georgian | SIL Open Font License 1.1 | Google Fonts (see craft-fonts) |
| Noto Sans Thai, Lao, Hebrew, Devanagari, Bengali, Gurmukhi, Gujarati, Oriya, Tamil, Telugu, Kannada, Malayalam (script fallbacks) | SIL Open Font License 1.1 | Google Fonts / notofonts (see craft-fonts) |

The central catalog also contains Adobe-authored Source Sans 3 and Source Serif 4.
BorniteUI filters both families from every build in accordance with its asset policy.

egui's default fonts (compiled into the `egui`/`epaint` crates) keep their own licences (OFL / Apache-2.0 / Ubuntu Font Licence); see those crates.

## FreeBSD package dependencies (not bundled)

The FreeBSD `.pkg` declares these system packages as dependencies in
[`packaging/freebsd/runtime-deps`](packaging/freebsd/runtime-deps). `pkg` installs them from the
FreeBSD package repository; no file of theirs is in this repository or in the package. Licences
are as the FreeBSD ports declare them.

| Package | Licence | FreeBSD port | Use |
|---|---|---|---|
| `fontconfig` | MIT | `x11-fonts/fontconfig` | System font lookup (fontique) |
| `libX11`, `libXcursor`, `libXi` | MIT | `x11/libX11`, `x11/libXcursor`, `x11/libXi` | X11 windowing and input (winit) |
| `libxkbcommon` | MIT | `x11/libxkbcommon` | Keyboard layouts (winit) |
| `wayland` | MIT | `graphics/wayland` | Wayland windowing (winit) |
| `vulkan-loader` | Apache-2.0 | `graphics/vulkan-loader` | Vulkan rendering (wgpu) |
| `libglvnd` | MIT AND Apache-2.0 | `graphics/libglvnd` | `libEGL.so.1` and `libGL.so.1` for the OpenGL fallback |
| `mesa-libs`, `mesa-dri` | MIT | `graphics/mesa-libs`, `graphics/mesa-dri` | EGL implementation and GPU drivers |

## egui dependency font icons

| Asset | Author | Source | Licence | Use |
|---|---|---|---|---|
| `epaint_default_fonts::EGUI_ICONS`, `epaint_default_fonts::EMOJI_ICON` (dependency font inputs) | John Slegers | [egui 6d518fc7](https://github.com/storytold/egui/tree/6d518fc799681571963842f95b55a6b68431b15a/crates/epaint_default_fonts/fonts), [emoji-icon-font](https://github.com/jslegers/emoji-icon-font) | MIT (Copyright (c) 2014 John Slegers; full upstream text in `NOTICE`) | egui-icons.ttf is the five-glyph subset, included by default_fonts independently of monochrome_emoji_fonts; emoji-icon-font.ttf is the full monochrome fallback. Dependency assets unmodified here; no font file copied into this repository. |

## Arabic interface catalog

| Path | Contributor | Source | Licence | Review |
|---|---|---|---|---|
| `crates/ui-egui/locales/ar.toml` | @hussain-hz with OpenAI Codex (AI-assisted) | Original Arabic wording from BorniteUI's English catalog and engine command labels; no proprietary localisation consulted | MIT OR Apache-2.0 | Draft; native-speaker review and maintainer approval pending |
