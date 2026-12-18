<p align="center">
  <a href="https://norite.studio/">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="docs/brand/norite-lockup-dark.svg">
      <img alt="Norite" src="docs/brand/norite-lockup-light.svg" width="220">
    </picture>
  </a>
</p>

<p align="center">
  <img src="assets/app-icon/borniteui.svg" width="128" height="128" alt="BorniteUI icon: a bone interface glyph on a purple badge">
</p>

<h1 align="center">BorniteUI</h1>

<p align="center">
  <b>Interface design and prototyping — part of the Norite Suite.</b><br>
  Frames, auto layout, components and variants, vector networks, styles, variables and prototypes,<br>
  in a native app that opens instantly and works offline.
</p>

<p align="center">
  <img alt="Written in Rust" src="https://img.shields.io/badge/written%20in-Rust-5443B8?style=flat-square">
  <img alt="Platforms" src="https://img.shields.io/badge/runs%20on-macOS%20%C2%B7%20Windows%20%C2%B7%20Linux%20%C2%B7%20FreeBSD%20%C2%B7%20web-2A2A2D?style=flat-square">
  <img alt="License" src="https://img.shields.io/badge/license-MIT%20%2F%20Apache--2.0-141414?style=flat-square">
</p>

<p align="center">
  <a href="https://norite.studio/borniteui"><b>BorniteUI</b></a> ·
  <a href="https://norite.studio/docs/borniteui">Documentation</a> ·
  <a href="https://norite.studio/">Norite Suite</a>
</p>

<p align="center">
  <a href="#a-look-around">A look around</a> ·
  <a href="#made-in-borniteui">Made in BorniteUI</a> ·
  <a href="#features">Features</a> ·
  <a href="#built-for-agents">Agents</a> ·
  <a href="#under-the-hood">Under the hood</a> ·
  <a href="#get-started">Get started</a> ·
  <a href="#the-norite-suite">Norite Suite</a> ·
</p>

<br>

<table>
  <tr>
    <td width="25%" valign="top">
      <h3>🎛️ Familiar by design</h3>
      The toolbar, layers panel, Design panel, menus and shortcuts sit right where your hands expect them.
    </td>
    <td width="25%" valign="top">
      <h3>⚡ Native and fast</h3>
      A Rust engine with a persistent document model: edits touch only what changed, so creating a node in a 20,000-node file takes a fraction of a millisecond. No Electron, no web view.
    </td>
    <td width="25%" valign="top">
      <h3>🔌 Offline and private</h3>
      Your files are plain <code>.figcraft</code> archives on your own disk. No account, no telemetry, and nothing leaves your computer unless you share a file (<a href="#privacy-and-online-sharing">what sharing sends where</a>). SVG, PNG, JPG, WebP and PDF in and out; <code>.fig</code> files open (best effort), and so do designs exported as the public REST API file JSON, with their prototypes and variables.
    </td>
    <td width="25%" valign="top">
      <h3>🤖 Agent-ready</h3>
      Every menu item, tool and drag is a command, so the same engine runs from the UI, the CLI, a JSON control channel or an MCP server.
    </td>
  </tr>
</table>

<br>

## A look around

<table>
<tr>
<td width="50%" valign="top">
  <p align="center"><sub><b>Components and variants</b>: component sets, variant properties and the Assets panel · <code>examples/ridgeline-design-system.figcraft</code></sub></p>
</td>
<td width="50%" valign="top">
  <p align="center"><sub><b>Prototyping</b>: connections, transitions, back actions and a flow · <code>examples/ridgeline-onboarding.figcraft</code></sub></p>
</td>
</tr>
<tr>
<td width="50%" valign="top">
  <p align="center"><sub><b>Developer Mode</b>: ready-for-dev status, annotations and React code where component properties become props · <code>examples/ridgeline-app.figcraft</code></sub></p>
</td>
<td width="50%" valign="top">
  <p align="center"><sub><b>Vector networks</b>: points and handles, variable-width strokes, booleans that stay editable · <code>examples/glass-and-vectors.figcraft</code></sub></p>
</td>
</tr>
<tr>
<td width="50%" valign="top">
  <p align="center"><sub><b>Layout grids and styles, light theme</b>: a 12-column grid, paint, text, effect and grid styles, charts drawn from shapes · <code>examples/ridgeline-studio-dashboard.figcraft</code></sub></p>
</td>
<td width="50%" valign="top">
  <p align="center"><sub><b>Live sessions</b>: three apps on one <code>borniteui-server</code> file, with cursors, selections, cursor chat and spotlight</sub></p>
</td>
</tr>
<tr>
<td width="50%" valign="top">
  <p align="center"><sub><b>Boards</b>: a whiteboard file kind with sticky notes, templates, connectors, a shared timer and voting, in the same live sessions</sub></p>
</td>
<td width="50%" valign="top">
  <p align="center"><sub><b>Developer Mode measurements</b>: redlines placed between layers or along a side, saved in the file and following the layers · <code>examples/ridgeline-app.figcraft</code></sub></p>
</td>
</tr>
</table>

## Made in BorniteUI

Every design below was built entirely through BorniteUI's command API, the same one the MCP server
exposes to agents, and exported at 2x by BorniteUI's own renderer. The source files are in
[`examples/`](examples).

<table>
<tr>
<td width="33%" valign="top">
  <p align="center"><sub><b>Home, light</b></sub></p>
</td>
<td width="33%" valign="top">
  <p align="center"><sub><b>Trail detail</b></sub></p>
</td>
<td width="33%" valign="top">
  <p align="center"><sub><b>Home, dark</b>: the same frame in the Dark mode</sub></p>
</td>
</tr>
<tr>
<td colspan="3" valign="top">
  <p align="center"><sub><b>Ridgeline Studio</b>: a desktop dashboard on a 12-column grid, every chart made of shapes and vectors</sub></p>
</td>
</tr>
<tr>
<td colspan="2" valign="top">
  <p align="center"><sub><b>Glass weather</b>: glass and background blur, layer-blurred colour fields, a boolean cloud</sub></p>
</td>
<td width="33%" valign="top">
  <p align="center"><sub><b>Vector marks</b>: union, subtract and exclude, an angular gradient, a variable-width stroke</sub></p>
</td>
</tr>
<tr>
<td colspan="3" valign="top">
  <p align="center"><sub><b>Ridgeline UI</b>: colour ramps where every swatch is a paint style, exported through a slice</sub></p>
</td>
</tr>
</table>

## Features

<table>
  <tr>
    <td width="50%" valign="top">
      <h3>Layouts that build themselves</h3>
      Auto layout in both directions, with wrap and grid (fixed, hug and `fr` tracks, cells that span), padding, gaps, alignment including text baselines, Hug / Fill / Fixed sizing, min and max sizes, absolute positioning, drag handles for padding and spacing right on the canvas, and arrow keys that move children through the flow, grid cells and nested frames. Constraints and layout grids for everything else. Select layers in a regular row, column or grid and drag the ring at a layer's centre to move it to another place, the others closing up with their gaps kept (Cmd/Ctrl swaps the two instead); Shift-click rings to mark several layers (a marked ring is filled, Shift-click again to unmark) and drag any marked one to move them all together. Escape cancels the drag, and each move is one undo step.
    </td>
    <td width="50%" valign="top">
      <h3>Components that scale</h3>
      Main components, instances with overrides that survive edits, component sets with variants, properties, swap instance, detach, reset overrides and go to main component, and an Assets panel with live thumbnails, search and drag-to-canvas into frames and auto layout. Local styles and variables (colour, number, string, boolean) with modes, aliases and scopes, edited in a Variables table and bound to fills, strokes, effects, layout grids and instance properties. Fills, strokes, effects and layout grids reorder by dragging their rows.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>Vectors without compromise</h3>
      Real vector networks: the Pen and Pencil tools, vector edit mode with its own tools (pen that extends and branches paths, bend, paint bucket fills for any closed area, lasso, cut), point panel with handle mirroring and per-point corner radius, join, split and heal-on-delete, the shape builder (click or drag across the regions of overlapping shapes, strokes and open paths to merge them, Alt to remove them), boolean groups (union, subtract, intersect, exclude) whose operands stay editable on the canvas with the result following every drag, an operation per operand, flatten, outline stroke, arrowheads, dashes, per-side strokes and variable width strokes (width profile presets, and a Variable width tool that drags width points along the path, one side at a time with Alt). Rectangles with smooth (squircle) corners, polygons, stars, and arcs and rings shaped with on-canvas sweep, start and ratio handles or the Design panel's Arc fields.
    </td>
    <td width="50%" valign="top">
      <h3>Paints and effects</h3>
      Solid, linear, radial, angular and diamond gradients with on-canvas handles, image fills (fill, fit, crop, tile) with adjustments and presets, video fills (MP4 and MOV with H.264, and WebM with VP9, VP8 or AV1, in the desktop app) that you play, pause and scrub from the fill picker to preview them on the canvas without changing the file, multiple fills and strokes, every blend mode, drop and inner shadows (spread offsets the outline exactly), layer and background blur (uniform or progressive), noise (mono, duo, multi), texture, shader (generated waves, rings, swirl or plasma between two colours) and glass (refraction, dispersion, frost, light), masks. Turn on **Preferences ▸ Show new masks by default** to keep the mask layer visible under the layers it masks. You can change **Show mask** for an individual mask in Appearance. Files are sRGB or Display P3, with exports tagged with the file's colour profile.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h3>Type that sets beautifully</h3>
      Text edited in place on the canvas (with inline IME composition), mixed styles within a paragraph, auto width and auto height, line height, letter and paragraph spacing, decoration, case, lists, OpenType features, variable font axes and text styles, right-to-left and mixed-direction text (Arabic, Hebrew) with the Unicode bidi algorithm, shaped with HarfRust and the open fonts from craft-fonts plus your system fonts.
    </td>
    <td width="50%" valign="top">
      <h3>Prototype and hand off</h3>
      Connections, triggers, actions and Smart Animate-style transitions, variables with conditionals (if / else if / else built in the interaction editor, expressions like <code>count + 1</code>), flows, a presentation view with device frames, hotspot hints and an Inspect panel, a live preview pane, and a click-through export as one HTML file that opens offline in any browser. Alt to measure distances and padding on the canvas, Inspect mode with measurements, annotations in colour-coded categories, a ready-for-dev list with a focus view and Compare changes (before / after with property-level diffs since a frame was marked ready), and code (CSS, HTML, React, Vue, Leptos, SwiftUI, Compose, Android XML, ArkUI, Flutter, Uno C# Markup) where components take their properties as parameters, comment threads pinned to frames (replies, @mentions, reactions, read state) and named version history. Export any layer at any scale to PNG, JPG, WebP, SVG or PDF.
    </td>
  </tr>
</table>

<br>

## Built for agents

Every menu item, tool and gesture runs a command from one registry of 400+ commands. The UI, the CLI, the JSON control channel and the MCP server all call the same commands, so anything you can click, a script or an AI agent can do too.

```sh
# Headless: render and export
borniteui-cli render landing.figcraft -o landing.png --scale 2
borniteui-cli export landing.figcraft -o out/ --format svg

# Run a script of commands without a window
borniteui-cli run build-card.json --out card.figcraft

# Every command, with its parameters
borniteui-cli commands --filter autoLayout

# Let an agent work in the open window over MCP (once agents are on in Preferences › AI agents)
borniteui-cli mcp --automation-read-root AGENT_FOLDER --automation-write-root AGENT_FOLDER
# Or headless: the files its calls name stay inside these folders (docs/mcp.md lists the exceptions)
borniteui-cli mcp --headless --automation-read-root DIR --automation-write-root DIR
```

The desktop app also offers a loopback-only control channel (`borniteui --control <port>`) for inspecting UI state, driving tools with pointer and key events, and taking screenshots. See [`docs/control-protocol.md`](docs/control-protocol.md), [`docs/mcp.md`](docs/mcp.md) and [`docs/cli.md`](docs/cli.md).

## Under the hood

- **Engine first:** a pure-data document model and a command engine, with a thin, swappable egui UI on top. Layering is checked at build time across the workspace crates (`cargo xtask layers`).
- **Persistent data:** the document lives in an immutable ordered map, so undo snapshots are cheap and layout, component sync and text measurement only revisit what changed.
- **Its own renderer:** tiny-skia on every core for the canvas and exports, with layer blending, effects and masks; booleans from linesweeper, geometry from kurbo, text from skrifa and HarfRust.
- **Runs in the browser:** the whole engine and UI compile to WebAssembly.
- **Accessible:** screen readers get names, roles, values and states for the tools, layer rows, fields, dropdowns, tabs and menus (AccessKit on desktop), a board's stickies, shapes, text, code blocks and connectors are read by their text in reading order (top to bottom, then left to right, with each section a region that holds its own objects), F6 moves the keyboard between the toolbar, layers, canvas and properties (Tab within them, Escape back to the canvas), the system's reduce-motion setting is honoured, and panel text meets WCAG AA contrast in both themes. The interface accent (selection, focus, active tools, primary buttons) is a preference: green, blue, purple, orange or any hex colour, with each theme deriving readable shades from it.
- **Languages:** English, Russian and Turkish (reviewed by native speakers), and Spanish, French, German, Brazilian Portuguese, Japanese, Korean, Simplified Chinese, Czech, Indonesian, Georgian, Vietnamese and Bosnian drafts, picked in Preferences or taken from the system or browser and switched live; adding a language is one catalog file ([`docs/translating.md`](docs/translating.md)).
- **Plugins:** sandboxed WebAssembly plugins (a metered, pure-Rust interpreter with a memory cap and no file or network access, in the browser too) that act through the same commands, each run one undo step, within the permissions their manifest asks for. A Rust SDK and nine example plugins are in [`plugins/`](plugins) — including Watchface layer names (`theme-names`), which checks layer names against our team's naming convention for a Theme Studio handoff, and Tick ring (`tick-ring`), which draws a dial's minute ticks and hour batons; see [`docs/plugins.md`](docs/plugins.md).
- **Live sessions (preview):** share the open file from the app (Share ▸ Start sharing: online through a server, or on your local network), give the others the short join code it shows (or the invite link), and edit it together: everyone's changes sync live, with cursors, selections, avatars and follow, and undo takes back only your own changes. Others join from the desktop app (invite links open it) or from the browser build. See [`docs/collab-protocol.md`](docs/collab-protocol.md).
- **A server of your own (preview):** `borniteui-server` keeps a team's files, publishes them from the app (File ▸ Publish to server…, or Share ▸ Online with your server in Preferences) and hands out share links and join codes that let people edit or only view; files survive restarts and apps reconnect where they were. No accounts yet: links are the access. Releases ship it for Linux, and the desktop app joins over `wss://`; [hosting it on a rented Linux server](docs/server.md#deploy-on-a-linux-server) takes a systemd unit and Caddy or nginx (or Docker). See [`docs/server.md`](docs/server.md).
- **Never crashes:** no `unwrap`, `expect` or `panic` in shipped code, enforced by clippy; commands run behind a guard so a bug fails one action, not your session.
- **Clean-room:** implemented from public documentation and observed behaviour only. No proprietary code, file formats, icons or images.

## Get started

```sh
git clone https://github.com/Tera-Tech-Group/borniteui
cd borniteui
cargo run --release -p figcraft            # the desktop app
cargo run --release -p figcraft-server     # the collaboration server (docs/server.md)
cargo test --workspace                     # the test suite
cargo xtask ci                             # fmt, clippy, tests, layering and asset checks
```

Fonts for the UI and the Text tool come from [craft-fonts](https://github.com/storytold/craft-fonts), cloned next to this repository (`../craft-fonts`); without it BorniteUI falls back to your system fonts.

```sh
git clone https://github.com/storytold/craft-fonts ../craft-fonts
```

If you clone it after a first build, run `cargo clean -p figcraft-text` once so the next build embeds the fonts.

**Start from a template.** The home screen's Templates tab has nine starter files (a mobile app, a landing page, a dashboard, a design system starter, a wireframe kit, social post sizes, presentation slides, an icon set starter with 54 line icons and a watch face starter), also under File ▸ New from template…. They are built in code from original, synthetic content, so scripts and agents can open them too: `file.newFromTemplate {template}` ([`docs/mcp.md`](docs/mcp.md#starter-templates)).

**Choose a file's cover.** Select a frame, or on a board a section, and choose Object ▸ Set as thumbnail (`object.setThumbnail {id}`). The next save shows only that layer in the file's thumbnail and on its Home card. To use the first-page overview again, right-click the chosen frame or section on the canvas, choose Restore default thumbnail, and save. The layer stays in the file.

For the web build, install [trunk](https://trunkrs.dev/) and run `cargo xtask wasm`.

New contributors and AI agents: start with [`AGENTS.md`](AGENTS.md), then [`docs/`](docs/).

The [latest GitHub release](https://github.com/Tera-Tech-Group/borniteui/releases/latest) includes macOS
(universal, signed and notarized), Windows (x64 and ARM64), Linux (AppImage, Debian, RPM, Flatpak, Arch
Linux, and tarball), FreeBSD (x86_64 and ARM64), and web builds. For 32-bit Windows,
[BorniteUI v0.16.0](https://github.com/Tera-Tech-Group/borniteui/releases/tag/v0.16.0) was the last release
with both an x86 MSI and portable ZIP. Maintainers can find build, signing, and publication instructions
in [`docs/releasing.md`](docs/releasing.md).

Current prebuilt FreeBSD downloads require FreeBSD 15.1 or later; they are not compatible with FreeBSD 14.x.

On macOS (11 Big Sur or later) and Linux, [Homebrew](https://brew.sh) installs the app, and `brew upgrade` keeps it current:

```sh
brew install --cask borniteui
```

> [!IMPORTANT]

## Privacy and online sharing

BorniteUI works offline: it has no account and no telemetry, and it contacts no server until you
share or join a file. Live sessions are a **preview**. Before you share anything that matters,
know what sharing does:

- **Share ▸ Online uploads the file to a server.** By default that is the public server at
  `collab.craftapps.dev`; you can set another one, or your own, in Preferences (and a build can
  ship without it: [`docs/releasing.md`](docs/releasing.md#the-default-server)). The file stays on
  the server after you stop sharing, until you remove it (Share ▸ Advanced ▸ Remove from server…)
  or nobody has opened it for a while (14 days on the default server), when the server deletes it.
- **It is not end-to-end encrypted.** The connection to the server is encrypted (TLS), but the
  server stores the file unencrypted and whoever runs the server can read it. Don't share
  confidential work through a server you don't trust; run your own
  ([`docs/server.md`](docs/server.md)) or share on the local network instead.
- **The code or link is the access.** There are no accounts: anyone who has an edit code or link
  can open and change the file, anyone with a view code or link can open it. Stop sharing revokes
  them and disconnects everyone else.
- **Share ▸ Local network involves no server**, but it is not encrypted either: your app hosts
  the session and others connect to it directly, so use it on networks you trust.
- **No guarantees.** The public server is offered as is, without backups or uptime promises, and
  files on it can be removed. Keep your own saved copy of anything you share.

The default server's terms are in [`docs/online-sharing-terms.md`](docs/online-sharing-terms.md).

## The Norite Suite

BorniteUI is the interface-design app in the [Norite Suite](https://norite.studio/): free,
open-source software written from scratch in Rust, able to stand on its own.

It runs natively on macOS, Windows, Linux and FreeBSD, in the browser through WebAssembly, and
through the same commands an agent can call. The suite's site is
[norite.studio](https://norite.studio/), and BorniteUI's page is
[norite.studio/borniteui](https://norite.studio/borniteui).

<br>

<h3 align="center">Come make things with us</h3>

<p align="center">
  developers who just want a button to look right, illustrators, filmmakers, type nerds, and
  plenty of people still working out what they like to make. Share what you're building, ask for
  help, tell us what's broken or what you wish BorniteUI could do. You're welcome here.
</p>

<p align="center">
  <a href="https://norite.studio/">Norite Suite</a> ·
  <a href="https://norite.studio/borniteui">BorniteUI</a>
</p>

---

## License and credits

BorniteUI is dual-licensed under [MIT](LICENSE-MIT) or [Apache-2.0](LICENSE-APACHE), at your option.
Required notices are in [NOTICE](NOTICE).

Every icon in BorniteUI is drawn in code or made for this project. Authors, sources and licenses
for bundled files are listed in [ATTRIBUTION.md](ATTRIBUTION.md).

The Norite and BorniteUI names, wordmarks, marks and app icons in [`docs/brand/`](docs/brand/) and
[`assets/app-icon/`](assets/app-icon/) are Norite trademarks. They are not covered by the MIT or
Apache-2.0 license. Their terms are in [`docs/brand/LICENSE-brand.txt`](docs/brand/LICENSE-brand.txt).

<p align="center">
  <a href="https://norite.studio/"><img alt="Norite" src="docs/brand/norite-mark-ink-transparent.svg" width="28"></a><br>
  <sub>Made by <a href="https://norite.studio/">Norite</a>.</sub>
</p>

## Star history

[![Star History Chart](https://api.star-history.com/svg?repos=Tera-Tech-Group/borniteui&type=Date&legend=top-left)](https://www.star-history.com/?repos=Tera-Tech-Group%2Fborniteui&type=date&legend=top-left)
