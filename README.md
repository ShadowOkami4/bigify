<!--
  README in the Okami 2026 look. The pictures in docs/readme/parts/ are rendered from the brand kit:
  branding/github/bigify.html → node tools/export/github-bigify.mjs (in the ProjectSO27 kit)
-->
<div align="center">

<img src="docs/readme/parts/header.png" alt="Bigify: your music, on the big screen. A controller-first Spotify client for TVs, Steam Machines and Steam Deck." width="100%">

<br>

<a href="https://github.com/ShadowOkami4/bigify/releases/latest"><img src="docs/readme/parts/pill-download.png" alt="Download the latest release" height="38"></a>
<a href="docs/INSTALL.md"><img src="docs/readme/parts/pill-deck.png" alt="Steam Deck install guide" height="38"></a>
<a href="https://shadowokami.com"><img src="docs/readme/parts/pill-website.png" alt="Website: shadowokami.com" height="38"></a>
<a href="https://ko-fi.com/W7W31TOGEY"><img src="docs/readme/parts/pill-kofi.png" alt="Support me on Ko-fi" height="38"></a>

<br><br>

<a href="https://github.com/ShadowOkami4/bigify/releases"><img src="https://img.shields.io/github/v/release/ShadowOkami4/bigify?include_prereleases&label=release&color=a568ff&labelColor=15121a" alt="Release"></a>
<a href="https://github.com/ShadowOkami4/bigify/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/ShadowOkami4/bigify/ci.yml?branch=main&label=ci&color=ffaed9&labelColor=15121a" alt="CI"></a>
<a href="LICENSE"><img src="https://img.shields.io/badge/license-GPL--3.0--or--later-d6baff?labelColor=15121a" alt="License: GPL-3.0-or-later"></a>
<img src="https://img.shields.io/badge/platform-Linux%20%C2%B7%20SteamOS-a568ff?labelColor=15121a" alt="Platform: Linux and SteamOS">

</div>

<br>

<img src="docs/readme/parts/head-about.png" alt="What it is" width="100%">

Bigify turns a TV, a Steam Machine or a Steam Deck into a Spotify player you
run from the couch. It shows up as a TV in Spotify Connect, so you can hand
music over from your phone, and everything on screen works with a controller:
large type, title-safe margins, an always-visible focus ring and nothing that
needs a mouse.

It is built with Rust and Qt Quick, plays through
[librespot](https://github.com/librespot-org/librespot), and follows Material 3
Expressive in the Okami look: violet and pink, soft cookie shapes, and colours
taken from the album art.

> [!NOTE]
> Bigify is an independent, community-developed open-source project. It is
> **not affiliated with, endorsed by or sponsored by Spotify**. A Spotify
> Premium account is required.

<br>

<img src="docs/readme/parts/head-look.png" alt="A look inside" width="100%">

<p align="center">
  <img src="docs/images/now-playing.png" alt="Now Playing: large cover art, title, artist, a wavy progress bar and the playback controls" width="100%">
</p>
<p align="center">
  <img src="docs/images/home.png" alt="Home with a jump back in banner and shelves of playlists" width="49%">
  <img src="docs/images/search.png" alt="Search with the on-screen keyboard and results" width="49%">
</p>
<p align="center">
  <img src="docs/images/library.png" alt="Library grid of playlists" width="49%">
  <img src="docs/images/lyrics.png" alt="Now Playing with synced lyrics" width="49%">
</p>
<p align="center"><sub>Captured from the built-in design preview with sample content.</sub></p>

<br>

<img src="docs/readme/parts/head-features.png" alt="Features" width="100%">

<p align="center">
  <img src="docs/readme/parts/card-playback.png" alt="Playback: shows up as a TV in Spotify, immersive Now Playing, synced lyrics, sign-in without typing." width="49%">
  <img src="docs/readme/parts/card-browsing.png" alt="Browsing: Home from your own listening, search with a D-pad keyboard, your playlists, albums, artists and Liked Songs." width="49%">
</p>
<p align="center">
  <img src="docs/readme/parts/card-tv.png" alt="Made for the TV: Steam Deck, Linux handhelds and home-theatre PCs, big type, a clear focus ring, colours from the cover art." width="49%">
  <img src="docs/readme/parts/card-light.png" alt="Calm and light: buttons show confirmed state, failures are reported, an idle screen draws nothing, covers are cached on disk." width="49%">
</p>

**Playback**
- **Spotify Connect.** Bigify appears as a TV device; hand music over from your
  phone and keep controlling it from there.
- **Sign in from your phone.** Pick "Bigify" in the Spotify app's device list;
  nothing has to be typed on the TV. Browser sign-in is available too.
- **Immersive Now Playing.** Large artwork over a blurred backdrop, wavy
  progress and an expressive play button. After a few seconds the controls
  fade away and only the music is left on screen.
- **Synced lyrics** from [LRCLIB](https://lrclib.net), fetched only when you
  open them.
- **Volume stays with the system.** Bigify plays at full level; the Steam Deck
  or TV volume decides how loud it is.

**Browsing**
- **Home** with jump back in, recently played, your playlists, top artists and
  saved albums. Only real data from your account, never invented
  recommendations. The last Home appears instantly on the next start.
- **Search** with a D-pad keyboard, and a **Library** of playlists, albums,
  artists and Liked Songs that loads more as you scroll.
- **Album, playlist and artist pages**, an "Up next" queue view, and saving to
  Liked Songs.

**Built for the TV**
- **Linux only.** Runs on Steam Deck, other Linux handhelds and home-theatre PCs.
- **Controller first.** Steam Deck, Xbox, PlayStation and Nintendo controllers
  are read directly. On-screen hints switch between controller buttons and
  keyboard keys depending on what you last used.
- **Scales cleanly** from Steam Deck (1280×800) to 1080p and 4K.
- **Dynamic colour** from the album art, with WCAG contrast enforced by tests.
- **Honest state.** Buttons show *confirmed* playback. Pending requests show
  progress, and failures are reported, never hidden.
- **Keeps going.** A dropped Spotify session reconnects on its own, and a song
  that never finishes loading is skipped with a notice.
- **Desktop integration** through MPRIS for media keys and system widgets.

What is and isn't possible with today's Spotify interfaces is listed in
[docs/LIMITATIONS.md](docs/LIMITATIONS.md).

<br>

<img src="docs/readme/parts/head-install.png" alt="Install" width="100%">

Download `bigify-<version>-x86_64.flatpak` from the
[latest release](https://github.com/ShadowOkami4/bigify/releases/latest) and
install it:

```sh
flatpak install --user ./bigify-*-x86_64.flatpak
```

Playback works as soon as you sign in. Home, Search and Library need a one-time
**library access** setup (*Settings → Set up library access*), in which you
register a free Spotify developer app. Spotify blocks third-party use of its
built-in access, so this step is required.

**Steam Deck / SteamOS:** [docs/INSTALL.md](docs/INSTALL.md) walks through
adding Bigify to Gaming Mode and the recommended controller layout.

<br>

<img src="docs/readme/parts/head-controls.png" alt="Controls" width="100%">

| Controller | Action | Keyboard |
| --- | --- | --- |
| D-pad / left stick | Move focus | Arrow keys |
| A / B | Select / back | Enter / Esc |
| X | Play / pause | Ctrl+P |
| Y | Lyrics (Now Playing) · add to queue (tracks) · go to results (Search) | L · Q · Tab |
| LB / RB | Previous / next track | Ctrl+← / Ctrl+→ |
| LT / RT | Back / forward 10 s | Ctrl+Shift+← / → |
| Start / Select | Now Playing / Up next | F2 / F3 |

Left from the start of any row takes you to the sidebar, and B steps back one
layer at a time. Steam Input tips and the full navigation model are in
[docs/CONTROLS.md](docs/CONTROLS.md).

<br>

<img src="docs/readme/parts/head-spotify.png" alt="How it reaches Spotify" width="100%">

| Feature | Powered by |
| --- | --- |
| Sign-in, playback, Spotify Connect | librespot |
| Home, Search, Library, queue | Spotify Web API, through **your own** Spotify app (one-time setup) |
| Lyrics | LRCLIB (sends only title, artist, album and duration) |

Spotify rate-limits third-party use of its own client's tokens, so a
user-registered app is the reliable and terms-compliant way to browse. The
background is in [ADR 0003](docs/adr/0003-web-api-access.md).

<br>

<img src="docs/readme/parts/head-privacy.png" alt="Privacy and security" width="100%">

- No credentials are stored in the source or written to logs. librespot keeps
  reusable credentials in `$XDG_STATE_HOME/bigify/credentials.json`, and the
  library access token lives next to it in `webapi-token.json` (both mode
  0600). *Settings → Sign out* deletes both, along with the cached Home.
- Logs never contain tokens or search queries. Modules that handle tokens are
  capped at `info`.
- Bigify talks only to Spotify and, when you open lyrics, to LRCLIB. Cover art
  is cached in `$XDG_CACHE_HOME/bigify/images` (up to 256 MiB).

<br>

<img src="docs/readme/parts/head-build.png" alt="Build from source" width="100%">

Bigify needs Rust 1.90+, Qt 6.8+ and PulseAudio, ALSA and udev headers. The
quickest start is Docker, which works on any OS:

```sh
docker build -t bigify-dev -f ci/Dockerfile .
ci/run.sh cargo build --release
```

Native builds for Debian, Fedora and Arch/SteamOS, the design preview and the
test suite are covered in [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md).

<br>

<img src="docs/readme/parts/head-docs.png" alt="Documentation" width="100%">

| | |
| --- | --- |
| [Architecture](docs/ARCHITECTURE.md) | Crates, threads and data flow |
| [Decision records](docs/adr/) | Why things are the way they are |
| [Design system](docs/DESIGN.md) | Tokens, type, colour and motion |
| [Controls](docs/CONTROLS.md) | Controller map and navigation model |
| [Limitations](docs/LIMITATIONS.md) | What Spotify's interfaces allow |
| [Install](docs/INSTALL.md) | Steam Deck and SteamOS guide |
| [Development](docs/DEVELOPMENT.md) | Building, testing, packaging |
| [Contributing](CONTRIBUTING.md) | How to help |

<br>

<img src="docs/readme/parts/head-made.png" alt="How it's made" width="100%">

> [!NOTE]
> **On AI-assisted development.** I needed Bigify for a party while I was still
> learning Rust, so it was built with a lot of help from AI coding assistants
> (LLMs). I use it, review it and test it, but expect rough edges. My goal is to
> understand and improve every part of it myself over time. Bug reports and
> pull requests are very welcome; see [Contributing](CONTRIBUTING.md).

If Bigify livened up your party too, you can support me on
[Ko-fi](https://ko-fi.com/W7W31TOGEY).

<br>

<img src="docs/readme/parts/head-license.png" alt="License" width="100%">

Bigify is licensed under the GPL-3.0-or-later; see [LICENSE](LICENSE) and
[ADR 0004](docs/adr/0004-license.md). librespot is MIT-licensed, and Qt is used
under the LGPL-3.0.

"Spotify" is a trademark of Spotify AB and is used here only to describe
compatibility.

<br>

<img src="docs/readme/parts/footer.png" alt="Turn it up. Sit back. github.com/ShadowOkami4/bigify" width="100%">
