# Hooligan KC — Godot 4 reserve / v0.2

Original, fictional 18+ arcade-stealth crime thriller set in a stylized industrial district inspired by Kansas City. Darius, Reece, and Ellis are adult friends. This project is not a reproduction of a film, novel, or existing game. The Foundry resolution is non-graphic.

**Release status:** standalone source release candidate. Runtime and visual testing remain outstanding; no production deployment is verified.

## Run locally
Open Godot 4, import this directory's project.godot, and run the project. The project creates its own input map and uses the GL Compatibility renderer. No asset downloads are required.

Desktop: WASD move, mouse look, Shift sprint, Alt dash, Space jump, E interact, Escape release mouse, left click to recapture. The age confirmation is a local content acknowledgment, not legal age verification.

## 13-level campaign
See [CAMPAIGN.md](CAMPAIGN.md) for the original all-Black adult cast, 13 distinct authored objectives, and cinematic color/layout direction. The runtime uses the chapter spec and a sequential progression state; source is still awaiting Godot import and playtesting.

## Original first-level vertical slice
- Procedural, self-contained industrial blockout with collisions and night lighting.
- Darius player controller, Reece and Ellis follower proxies.
- Three interactive cash crates, one home deposit marker, a $500 run objective.
- Carried cash and home cash are separate. The home total persists for the session; run progress resets. Captured runs lose carried cash only.
- Heat, family suspicion, stamina, curfew counter.
- Fictional patrol/chase AI with obstruction check and a one-shot capture guard. Heat reaching 100 triggers jail, dealer capture triggers the Foundry.
- The fictional antagonist selects one of three non-graphic failure labels; no explicit mechanical injury is shown.
- Debug-only F7 increases heat by 25, F8 triggers dealer capture, F9 triggers jail. Do not expose debug shortcuts in a release build.

## Verification
From the repository root, run with the Godot editor/debug binary:

    godot --headless --editor --path . --import
    godot --headless --path . res://tests/hk_smoke.tscn

Then play through all thirteen chapters (the smoke scene also exercises every objective mode, but does not validate a rendered level). In chapter one: accept content notice; move/jump/dash and check camera collision; collect cash twice and bank at home; check complete and replay; use F8 and F9 in separate runs; confirm retry clears capture guard and carried cash and keeps home total; verify collision, squad following and performance. Inspect debug logs; do not release until import, smoke and manual tests pass.

## Scope and limits
This is an unexecuted source candidate because the development executor failed to start. Proxy capsules, primitive architecture, text-only outcomes and waypoint AI are placeholders. No real street data, production Living City integration, police character models, voiceover, original audio, advanced animation, navmesh, online co-op, persistent disk saves, touch controls, or modeled dungeon machinery are included. No third-party assets or unpinned shared scripts enter res://. The original supplied poster is not included in the source tree. The game is entirely isolated in this repository and uses the HkGameState autoload. No existing game, menu, release pipeline, or map has been changed.

## Repository metadata

Original Blueback Gaming / Howard Rice Media 18+ Godot 4 arcade-stealth crime thriller inspired by Kansas City. All-Black adult cast and 13 distinct campaign objectives; standalone procedural 3D prototype.

- Studio: Blueback Gaming
- Creative credit: Howard Rice Media
- Campaign: 13 sequences
- Topics: blueback-gaming, howard-rice-media, godot, godot4, gdscript, 3d-game, stealth-game, kansas-city, original-game
- Source provenance and verification status: `game-metadata.json`.

## Latest release validation

Godot 4.3 project import, thirteen distinct campaign-objective smoke checks, release-mode Web export, and headless Chromium WebGL startup all passed.

[GitHub Actions validation evidence](https://github.com/therealstablegenius/hooligan-kc/actions/runs/52460851251). Tested browser preview only; no public deployment has been verified. Remaining: manual full campaign playthrough; visual quality and performance across devices; physical keyboard/mouse and mobile compatibility; production assets and narration.


## Cinematic audio reserve (2026-12-29)
On branch `reserve/cinematic-audio-20261229`: all 13 campaign chapters have runtime device text-to-speech with matching captions, pause/stop/replay and mute/volume controls. Device voice availability varies; these are not recorded cast performances. The source of record for recorded music remains the original Sound workflow; soundtrack transfer is pending. No shared-site publishing is included in this branch.
