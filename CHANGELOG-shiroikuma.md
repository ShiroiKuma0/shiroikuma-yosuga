# Changelog

This file carries the release history of **白い熊 縁** (shiroikuma-yosuga), 白い熊's fork of
[Memento](https://github.com/ripose-jp/Memento). Upstream keeps no changelog of its own — its
releases are listed at <https://github.com/ripose-jp/Memento/releases>. Every entry below is the
delta since the previous fork release. Every release up to `2.0.2+…+044` is built on the same upstream state,
`master` at `67ba6a9a` (`v2.0.2-10`); from the first build after `2.0.2+043` on, the version names
that commit: `2.0.2+2026-07-14.04-21.g67ba6a9a+044`.
Release tags carry no `v`; from `2.0.2+032` on, the build counter is zero-padded to three digits.

## 2.1.0+2026-11-21.06-29.g27b786b7+001 — 2026-12-22

### 白い熊 縁

- **Rebased onto upstream Memento 2.1.0** (`27b786b7`, one commit past the `v2.1.0` release); the version is now `2.1.0+2026-11-21.06-29.g27b786b7+NNN` and the counter restarted at `+000`. Build `+000` was not released; this release is `+001`.
- Our patches ported to upstream's new structure: the recents fix and the late track-list refresh to the reworked player (`handle()`), the popup's entry-button icons to the new C++ audio-file model, the OCR click handling to the new mouse press/release forwarding, the clean exit beside the new fullscreen controller.
- The new theme combo box gets the same `currentIndex = indexOfValue(...)` sync as the other option pages.
- Japanese for upstream's new strings (the theme setting).
- **The update check compares whole versions** — upstream version, then the date of the pinned upstream commit, then the build counter — and offers a release only when it is really newer than the running build. Before, it only asked whether the release's upstream version was the same: a build ahead of the latest release was offered the older release as new, and a newer build on the same upstream version was never offered. The dialog now grows to fit a long pinned version, and wraps beyond the window's width.

### Upstream Memento 67ba6a9a..27b786b7 (v2.1.0)

- **Player rendering rebuilt on `QQuickRhiItem`** for all render paths: one common path on every platform, OpenGL on GNU/Linux as before; Direct3D 11 rendering on Windows; the Metal renderer reworked on macOS.
- **Qt 6.10 is required** (plus the ShaderTools module on macOS).
- **Audio sources moved from QML to C++** (`src/audio/`); fix for JSON audio sources breaking “Add to Anki”.
- **Dark and light themes** can be set on Windows and macOS (GNU/Linux ignores the colour scheme, so the setting is hidden there).
- **Fullscreen** handled by its own controller: leaving fullscreen restores a maximized window; loading a file no longer fullscreens the player on macOS.
- **Custom OSCs** can use the app's mouse presses.
- Player menu: subtitle file types fixed.
- Definition list: an extra cache buffer removed, for performance.
- All translations updated (Korean, Chinese).
- Packaging and CI: Arch and Gentoo packages at v2.1.0, workflow actions updated, a Clang warning suppressed.

## 2.0.2+2026-07-14.04-21.g67ba6a9a+044 — 2026-12-22

### 白い熊 縁

- **The version names the upstream commit** — `<upstream version>+<date>.<HH-MM>.g<sha>+<NNN>`, e.g. `2.0.2+2026-07-14.04-21.g67ba6a9a+044`, in the package version, the file name and on the About page. The pin is the upstream commit the fork is rebased on (committer time, UTC); the counter restarts at `+000` whenever that commit changes.
- **A build never overwrites an older package** — the build script stops when the `.deb` it would write exists already.
- **Correction mode knows two dubs** — a film may now hold one track of the [subtitles](https://github.com/ShiroiKuma0/shiroikuma-subtitles) tool per Japanese dub (subtitles 2.7.0: the hidden track tag `SHIROIKUMA_SUBTITLES_DUB`, a track without it being dub 1; the dub number is the place of its audio track among the film's Japanese audio tracks). Before, such a film ended with fix-mkv's exit code 3. The tool's track is found by its tags, never by the name 日本語.
  - **Which dub** — a review SRT names it itself (`<film>.dub2.possible-ja-CORRECTIONS-review.srt` is dub 2). Opening the film takes the one dub that has a review SRT; if several have one, the film is loaded first and the dub of the audio track that plays is taken, dub 1 when that track is not Japanese. Nothing is guessed: a dub without a tagged track or without a review SRT is refused with a message.
  - **Files of a dub of their own** — for dub 2 and later the working copy is `<film>.dub2.ja-whisper-working.srt` and the resume state `~/.local/share/shiroikuma-yosuga/review/<film>.dub2.json`, so the corrections of two dubs of one film can never mix, whatever audio track is switched to. Dub 1 keeps the old names.
  - **Audio and panel** — in a film with several tagged tracks the audio track of the corrected dub is selected when the mode starts, and the review panel shows `日本語 2` beside the counter.
  - **Fix MKV** passes `--dub K` whenever the film has more than one tagged track or the dub is not the first; a film with one track is fixed exactly as before.
- **Normal play follows the playing dub** — in a film with the tool's tracks for several dubs, the tool's track that is the primary subtitle is switched to the one of the dub that plays, on load and whenever the audio track is changed; any other subtitle choice is left alone. When the review or working SRT beside a film is dropped from the track list, the film's track of the playing dub is selected in its place. Editing a line in normal play keeps the track's dub tag, as it keeps its other tags.
- **Japanese interface** — the whole app is translated into Japanese (551 strings, upstream's and the fork's): Settings → Options → Application → “Interface language” has a new entry 日本語, and “System” picks it on a Japanese desktop. Upstream ships Korean and Chinese only.
- This changelog moved from `CHANGELOG.md` to `CHANGELOG-shiroikuma.md`.

## 2.0.2+043 — 2026-11-03

### 白い熊 縁

- **Correction mode** — `shiroikuma-yosuga --review=<film or review SRT>` (also `--review <file>`) works through the cues the [subtitles](https://github.com/ShiroiKuma0/shiroikuma-subtitles) tool leaves beside a film in `<film>.possible-ja-CORRECTIONS-review.srt`. The other file is found by the base name; with no review SRT the film simply plays.
- **Dolphin action “Correct subtitles with “白い熊 縁””** — installed by the package as `/usr/share/kio/servicemenus/shiroikuma-yosuga-review.desktop` for MKV and SRT files, top-level, and keyed `PlayYosugaCorrect` so it sorts directly under a “Play with 白い熊 縁” action keyed `PlayYosuga`.
- **The working copy** — the film must hold exactly one Japanese `S_TEXT/UTF8` track tagged `SHIROIKUMA_SUBTITLES` (otherwise the mode refuses with a message and the film plays normally). It is extracted to `<film>.ja-whisper-working.srt` beside the film and selected as the primary subtitle, so every right-click correction is an instant rewrite of that file — no remux per line. In this mode the editor refuses edits to any other track. The review SRT is parsed only and never loaded into mpv, so it can never be written to.
- **Review panel** — a yellow-edged panel at the top left shows the `n/N` counter, how many cues are checked, and the current cue's note (`[直]` / `[?]` / `候補` / `EN:` lines), with ◀ ▶ buttons; the player's subtitle-seek buttons step through the review cues too. A cue counts as checked once playback reaches it.
- **Landing on the right line** — next/previous seek to just before the cue, but never inside an earlier primary line (lines only 80 ms apart are common): playback lands after it, or on the cue start when lines touch, so `sub-pause.lua` pauses at the end of the line being checked. The counter follows the button press, not the position, until playback reaches the cue.
- **Script and track handling in the mode** — `sub-auto` is switched off while the mode runs, and `sub-skip`'s minimum interval is raised so it never jumps to the next Japanese line instead of the next cue; both are restored afterwards. The Second Track is English SDH where the film has one.
- **Resume** — progress (checked cues, the SHA-256 of the track as extracted) is kept in `~/.local/share/shiroikuma-yosuga/review/<film>.json`; reopening continues at the first unchecked cue. If the film's track has changed since the working copy was taken (an edit in normal play), a dialog offers Re-extract or Abort — corrections are never merged silently.
- **Fix MKV** — appears once every cue is checked. It closes the film and runs `subtitles fix-mkv FILM WORKING --review REVIEW --expect-sha256 HEX` (found on the `PATH` or in `~/0/bin`, with a plain message if it is missing), showing its `PROGRESS` lines in a yellow-bordered progress dialog. Success needs exit code 0 and a final `VERIFIED`; then the state file is removed and the tool deletes the review and working SRTs. Any failure shows the reason (exit codes 2–7 and the tool's `Error:` lines) and deletes nothing.
- **Normal play keeps the film's own 日本語 track** — mpv's `sub-auto=fuzzy` loads the review and working SRTs beside a film and prefers them over the embedded track (it even reads `ja-whisper-working` as Japanese). Outside correction mode both are now dropped from the track list on every load, and if one had been picked the film's Japanese track (the one titled 日本語 first) is selected instead.
- **Editing an embedded track keeps its tags** — the right-click editor's Matroska remux now carries the edited track's own tags over (statistics tags left to mkvmerge), so `SHIROIKUMA_SUBTITLES` survives an edit in normal play. Track UIDs above 2^63 are matched exactly.
- **Second Track prefers English SDH** — by mpv's hearing-impaired flag or an `SDH`/`CC`/“hearing” title; then the first English text track; image tracks (PGS, DVD) only as a last resort.
- Fix: correction mode no longer switches itself off on launch when mpv's `path` property lags behind the file-loaded event.

## 2.0.2+038 — 2026-11-02

### 白い熊 縁

- **The package recommends `mkvtoolnix`** — editing a subtitle track embedded in a Matroska file runs `mkvextract` and `mkvmerge`; `apt` now installs them alongside the player, so the edit no longer fails with "`mkvmerge` is not installed" on a machine without them.

## 2.0.2+037 — 2026-11-02

### 白い熊 縁

- **Right-click a subtitle to edit it** — right-clicking the subtitle line pauses playback and opens an inline editor over it holding mpv's raw text (before the search regex filter and newline replacement). Enter saves, Shift+Enter breaks the line, Escape or a click elsewhere cancels; player shortcuts are held off while the editor is open. Playback resumes afterwards if it was running.
- **The edit is saved to the subtitle's source, whole** — every save writes the complete subtitle stream anew. An external `.srt`, `.vtt`, `.ass` or `.ssa` file is rewritten atomically, keeping its encoding, BOM and line endings (files that are not valid UTF-8/UTF-16 are refused rather than risked). A track embedded in a Matroska file (`.mkv`, `.mka`, `.mks`, `.mk3d`, `.webm`) is extracted with `mkvextract`, edited, and muxed back with `mkvmerge` into a hidden `.<name>.yosuga-edit-<id>.<ext>` beside the original — every other track, attachment, chapter and tag carried over, the edited track in its old position with its language, name, default/forced/enabled and accessibility flags — which then replaces the original by a single `rename()`. The free space for that copy is checked first; on any failure the partial file is removed and the original is untouched. The line is found by its start time and whitespace-insensitive text; formatting that wraps the whole line (`{\an8}`, `<i>…</i>`, leading ASS override blocks) is kept. SRT, ASS/SSA and WebVTT tracks are supported and keep their format; image subtitles and embedded tracks of other containers are refused with a message.
- **The file reloads in place after a save** — mpv reopens the same playlist entry at the same position and pause state; the audio, video, subtitle and Second Track selections are restored by file and track number, hand-added external subtitle files are re-added, and the subtitle list built up for embedded tracks comes back with the edit in it. The window is not refitted and playback does not auto-start during the reload; the playlist is untouched.
- **Progress dialog for saves** — a centred dialog in the palette colours with the yellow border shows each stage: reading the subtitle track, writing the new file (with the progress mkvtoolnix reports in `--gui-mode`), reloading. Input to the player is held off while it is open; a failed save shows its reason with an OK button. Saves of plain subtitle files finish too quickly to show it.
- `mkvtoolnix` (`mkvmerge`, `mkvextract`) is needed for editing embedded tracks.

## 2.0.2+035 — 2026-10-11

### 白い熊 縁

- **Fix: invisible buttons in dictionary entries** — the `org.kde.desktop` Quick style the fork keeps draws only themed icon names, so the app's own `image://colored-image` icons came out blank: the speaker (play audio), Anki add, Anki open-duplicates and kanji/kana buttons were present but invisible. They now carry theme icon names (`audio-volume-high`/`audio-volume-muted`, also in the audio-source menus; `list-add` regardless of the system-icons setting; `view-list-details`), and the kanji/kana toggle shows `漢字`/`かな` text.
- **Copy button on every term entry** (`edit-copy`) — a menu of the entry as plain text, each row showing exactly what it copies: the expression (`正面衝突`); the expression with its reading (`正面衝突【しょうめんしょうとつ】`); and that plus the translation (`正面衝突【しょうめんしょうとつ】 — head-on collision`). The translation is the glosses of every definition, de-duplicated case-insensitively and joined by `; `; structured-content glossaries are flattened to text with ruby readings and images dropped. Rows that would repeat the one above (kana-only words, entries without glosses) are left out.
- **Share via Jami** (`document-share`) — the same three texts; picking one copies it and brings the desktop Jami client to the front, ready to pick any chat (group chats included) and paste. A running Jami is woken through its own single-instance local socket (named by the SHA-256 of `Jami` + `jami.net`) exactly as a second `jami` launch would wake it, so no second Jami process is ever spawned; `jami` is started only when nothing is listening. An error dialog appears if it cannot be started.

## 2.0.2+032 — 2026-09-19

### 白い熊 縁

- **First English subtitle track selected as the Second Track by default** — on every file load the fork sets `secondary-sid` to the first English subtitle track: by language tag (`en`, `eng`, regional variants such as `en-US`) or, for tracks without a usable tag, by a title that is the bare code or contains "English" — the common case of an embedded track labelled just `en`. With `slang=jpn` this gives Japanese below and English above without opening the Subtitle menu. A file whose only English track is already the primary is left alone (mpv refuses to select one track in both slots). The track list is refreshed synchronously in the file-loaded handler, since mpv's observed `track-list/count` arrives after the regular events and not at all when consecutive files have the same number of tracks.
- **Zero-padded build numbering** — the build counter is padded to three digits in the deb version, the artifact name and the release tag (`2.0.2+032`), so file lists and tags sort in build order. Older tags stay as published (`2.0.2+30`); dpkg orders `2.0.2+032` after `2.0.2+31`, so upgrading in place works.
- **About window shows the full version** — `Version 2.0.2+032` instead of the bare upstream `2.0.2`; the padded counter is compiled in as `MEMENTO_BUILD_NUMBER` and exposed as `Features.buildNumber`.

## 2.0.2+30 — 2026-07-24

### 白い熊 縁

- **The mouse forward button (BTN_EXTRA / X11 button 9) starts OCR selection** — exactly like the Start OCR keybind, including reusing a held frozen frame for rescans. The button is no longer forwarded to mpv.

## 2.0.2+29 — 2026-07-24

### 白い熊 縁

- **Drag over the held frame starts the next selection** — while the frozen frame is displayed, the selection overlay stays interactive: a left press re-enters OCR mode implicitly (dismissing any open popup) and a drag selects the next region, so scanning several words from one subtitle needs no repeated Start OCR. A bare click still only dismisses the popup and keeps the frame; right-click and Escape abandon it. The crosshair cursor shown over the held frame now matches what the mouse actually does.

## 2.0.2+28 — 2026-07-24

### 白い熊 縁

- **Built-in MangaOCR subtitle scanning** — `MEMENTO_OCR_SUPPORT` is now compiled into the deb (GPU-accelerated via the `manga-ocr` Python stack, `kha-white/manga-ocr-base`), aimed at bitmap subtitle tracks (Blu-ray PGS, DVD) that hover lookup cannot read.
- **Frozen-frame scanning** — Ctrl+L freezes the player: the composed window (video + mpv subtitles + the fork's QML subtitle overlays) is grabbed and cropped to the player, correctly under fractional display scaling (1.25×), then displayed over the video and OCRed. This is what the user sees, pixel for pixel — an mpv re-render at the pause-at-subtitle-end boundary drops the line, and is not used. Scans and rescans are immune to mpv scripts (auto-pause, sub-skip) seeking or unpausing underneath; the player is re-paused if anything unpauses it mid-selection.
- **OCR results in the definition popup** — recognition opens the regular dictionary popup anchored just above the selection rectangle (below only when there is no room), instead of the docked auxiliary search pane. OCR results ignore playback pause/position noise, so script activity cannot clear them.
- **Deliberate dismissal flow** — while the frozen frame is up, a click only closes the popup; the frame (and its subtitle) stays for further Ctrl+L scans of the same line. A key press (space, seek keys), a later click, Escape, or a file change releases it and forwards control to the player.
- **Model warm-up at mode entry** — the OCR model starts loading the moment Ctrl+L is pressed, so the selection drag absorbs the one-time load; later scans are sub-second.
- **Fully offline model loads** — when the configured model is already in the local Hugging Face cache, the app sets `HF_HUB_OFFLINE=1` at startup: no Hub version pings, no unauthenticated-request warnings. First-run downloads still work; user-set `HF_HUB_OFFLINE`/`TRANSFORMERS_OFFLINE` are respected.
- **OCR packaging** — the deb bundles `libmocr`/`libmocr++` (dev headers pruned), `dpkg-shlibdeps` resolves the bundled libraries so `libpython3.12t64` lands in `Depends`, and the postinst probes for the `manga_ocr` package (system site and the installing user's `~/.local` via `SUDO_USER`) and prints the pip reminder only when it is genuinely missing.
- **Yellow popup lining** — `MementoPalette.border` is the fork yellow (`#FFFF00`): the dictionary popup border, the separators between entries, kanji grids and thumbnail borders all follow the black-yellow identity.

## 2.0.2+16 — 2026-07-22

### 白い熊 縁

- **Fix: files passed on the command line reliably enter the recents list.** The QML `fileLoaded` handler read `player.state.path`, an asynchronously propagated mpv property — for command-line-loaded files (e.g. the 自由動画 study export spawning the player) the load event won the race, the path read back empty, and the file never registered. The `MPV_EVENT_FILE_LOADED` handler now fetches the path synchronously from mpv and carries it in the `fileLoaded` signal, and recents are persisted to disk immediately on add instead of only at clean shutdown.

## 2.0.2+15 — 2026-07-22

### 白い熊 縁

- **Fix: held secondary subtitle no longer invents a black background.** The overlay painted mpv's `sub-back-color` unconditionally — but mpv 0.41 defaults that option to `#AF000000` (near-opaque black) and only paints it in the box border styles, so the held line showed a black box that neither mpv's own render nor the app settings ever display. The overlay now reads `sub-border-style` and matches mpv's rules exactly: no background with the default `outline-and-shadow`, `sub-back-color` for `background-box`, the outline color for `opaque-box`.

## 2.0.2+14 — 2026-07-22

### 白い熊 縁

#### Secondary subtitle
- **Held secondary subtitle**: the secondary (e.g. English) line is cached and kept on screen past its own mpv timing window, for as long as the primary (Japanese) line it overlapped is still up — fixes the empty top pane with pause-at-subtitle-end.
- The held line renders with **mpv's own subtitle style** — `sub-font`, `sub-color`, `sub-border-color`/size, `sub-back-color`, bold/italic, `sub-font-size × sub-scale` (720-line-relative), `mpv.conf` respected; mpv color strings parsed in both `#(AA)RRGGBB` and `r/g/b[/a]` float forms.
- **Secondary subtitle top offset** setting (Interface ▸ Subtitle, fraction of window height, default 0.02). Applied to both renderers — mpv's native secondary subtitle via `secondary-sub-pos` (pushed live on change and on every file load) and the held overlay. The offset is absolute and only clamped by the menu height, so an offset that clears the top toolbar never jumps when the toolbar fades in — same behavior the primary subtitle's bottom offset always had.

#### Dictionary popup styling (Interface ▸ Search / Tag Colors / Popup)
- **Per-category point size**: a Size spinbox for each of the six search categories — term expression, term reading, conjugation explanation, tag, glossary, kanji — editing the size stored in the existing font settings (existing configs carry over).
- **Per-category text color** for the same six categories. Default "transparent" = theme text color (tags default to the white the chips always used), so appearance is unchanged until set.
- **Popup background color** next to popup width/height. Default transparent = theme window color; the chosen color also feeds the canvas color that structured glossary rendering uses for contrast decisions. Applies to the hover popup, the subtitle-list popup, and the auxiliary search pane.
- **All eleven tag-chip background colors configurable** in a new Tag Colors box: name, expression, popular, frequent, archaism, dictionary, frequency, part of speech, search, pitch accent dictionary, and other (fallback). The dictionary and frequency colors also drive the dictionary-name and frequency chips. Defaults are upstream's colors.
- Fix: the glossary text had **no explicit color** upstream (`TextEdit` black regardless of theme) — it now follows the theme text color when unset.

#### Icon
- The crescent's yellow trace thickened from ~2% to ~5.5% of the icon width (matching the 自由動画 house line weight) so it stays visible at taskbar sizes; `memento.ico` regenerated at all seven sizes from the SVG.

## 2.0.2+8 — 2026-07-22

### 白い熊 縁

First release, built on upstream Memento `2.0.2` (master tip, `v2.0.2-10-g67ba6a9`). Everything on top of stock:

#### Packaging & build pipeline
- Native **amd64 `.deb`** package `shiroikuma-yosuga` — upstream ships no Linux binary package. Built against system Qt 6.9.2 and libmpv 0.41 via `_scripts/build-fork.sh`: CMake/Ninja release build (`MEMENTO_RELEASE_BUILD=ON`, `MEMENTO_QAPPLICATION=ON`), staged `DESTDIR` install, `dpkg-deb`.
- Runtime `Depends` computed with `dpkg-shlibdeps`, **plus** the `qml6-module-*` runtime modules the QML engine loads as plugins (invisible to shlibdeps — the deb installs and runs on a fresh system). `Recommends: yt-dlp, fonts-noto-cjk`.
- Fork versioning `<upstream version>+<N>` (`fork.properties` build counter, bumped every build, reset on a new upstream version); artifact naming `shiroikuma-yosuga_<ver>_amd64.deb`.
- Binary installs as `/usr/bin/shiroikuma-yosuga` (via the upstream `MEMENTO_OUTPUT_NAME` hook; CMake target and internal namespaces stay `memento` for rebase hygiene).
- Fork workflow codified: `master` mirrors upstream ff-only, all work rebased on `custom`; repo skills for the canonical build and the proceed-gated upstream sync.

#### Fixes upstream lacks
- **App starts on Qt 6.9.2 at all**: stock (incl. the `v2.0.2` release) binds the read-only `ComboBox.currentValue` on eight option-page combos and aliases it in the Anki note editor (`AnkiNoteBox.qml` `currentDeck`/`currentModel`) — the 6.9.2 QML engine rejects the whole component tree (`QQmlApplicationEngine failed to load component`). Replaced every site with the supported `currentIndex = indexOfValue(...)` sync; the Anki deck/model selections re-resolve when the async lists arrive.
- **Clean exit**: closing the main window left the process running (`^C` required) — the app keeps a 1×1 X helper window alive, so Qt's last-window-closed auto-quit never fires. The root window now quits explicitly on close; mpv core, Lua-script and decoder threads all shut down within a second (verified under Xvfb + openbox).
- **Quiet launch**: upstream force-switches the QML style to `org.kde.breeze`, whose ComboBox `SafeArea` margin bindings throw four TypeErrors per ComboBox on Qt 6.9.2, flooding the console. The fork keeps the platform default (`org.kde.desktop` on KDE — zero QML errors, measured against Fusion/Basic/breeze); `QT_QUICK_CONTROLS_STYLE` still overrides.

#### Identity & branding
- Black-yellow traced icon: the Memento crescent as a black-fill / yellow `#FFFF00` edge-trace on a black rounded card — launcher SVG and a regenerated multi-size window `.ico` (16–256 px).
- App label **白い熊 縁** everywhere: desktop entry, window title, About window, `&About` menu, preference-path hints, first-launch Auto Update dialog, Anki marker help and template-processor help, subtitle/audio option texts, console diagnostics (SQLite error, settings-migration warning), `--help` usage.
- Desktop entry: `Name=白い熊 縁`, `Exec=shiroikuma-yosuga`.
- All GitHub links point at this repo (About window, update-check constants, CMake homepage); the About window credits the upstream project with a link. The in-app update check reads this repo's releases and understands the fork's `<ver>+<N>` tag scheme.
- Fork README telling the fork's story; license headers and internal namespaces untouched (GPL-2.0).

### Upstream Memento v2.0.2..67ba6a9a

The base is upstream `master` ten commits past the `v2.0.2` release:

- `src/definition`: major refactor, support for details tags, and monochrome.
- `src/qml/controls/playermenu`: action to toggle furigana.
- `src/qml/controls/subtitletext`: show furigana generated by MeCab.
- `src/quick/furiganaparser`: remove redundant furigana characters.
- `src/anki/notebuilder`: `{furigana}` and `{furigana-plain}` made tighter.
- `src/setting/settings`: fix the missing search prefix for the Anki checkbox.
- Linux packaging: builds updated to 2.0.2; `kimageformats` as an optional dependency (Arch, Gentoo); Gentoo ebuilds fixed.
