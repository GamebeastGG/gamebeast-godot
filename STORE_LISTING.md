# Godot Asset Library listing prep

Draft for submitting this addon to the Godot Asset Library (https://godotengine.org/asset-library/asset/submit). Nothing here has been submitted.

## Submission form fields

| Field | Value |
| --- | --- |
| Asset Name | Gamebeast: Analytics, A/B Testing, and Remote Config |
| Category | Scripts (Addons) |
| Godot version | 4.3 (the minimum supported version; CI tests 4.3, 4.4, 4.5, and 4.6) |
| Version | 0.1.0 (matches `addons/gamebeast/plugin.cfg` and `CHANGELOG.md`) |
| Repository host | GitHub |
| Repository URL | https://github.com/GamebeastGG/gamebeast-godot |
| Issues URL | https://github.com/GamebeastGG/gamebeast-godot/issues |
| Download commit | The full hash of the `main` commit to ship, taken after this file merges (for example from `git rev-parse origin/main`). Tag it `v0.1.0` as well so the release is easy to find. |
| Icon URL | https://raw.githubusercontent.com/GamebeastGG/gamebeast-godot/main/.github/icon.png (256x256 PNG, live once this file's pull request merges) |
| License | Proprietary (see LICENSE file). The repository uses the Gamebeast Community License, which isn't on the form's open-source list. |
| Description | See below (plain text, the form doesn't render Markdown) |

The download zip only contains `addons/gamebeast/`, `README.md`, `LICENSE`, and `CHANGELOG.md`: `.gitattributes` marks everything else `export-ignore`.

## Description (plain text)

Add analytics, experiments, and remote config to your Godot game in one step.

Gamebeast is an analytics and experimentation platform for apps, websites, and games. This addon is its Godot SDK, written in pure GDScript, so it runs on every platform Godot exports to (desktop, mobile, and Web) and in both the standard and .NET editions.

Enable the plugin, paste your SDK key in Project Settings > Gamebeast, and the SDK sets itself up at startup. Or call Gamebeast.setup() from your main scene to pass a player id and targeting properties.

Features:
- Analytics markers: send events with Gamebeast.markers.send_marker(). Markers are batched, retried with backoff, and saved to disk when the game quits or goes to the background, so they're sent on the next launch. send_position() sends world positions for heatmaps.
- Remote configurations: read values from the Gamebeast dashboard with typed getters, and react to live changes with observe(). Values are cached on the device.
- Experiments: configurations are evaluated per user, so A/B test groups are already applied to the values you read.
- Cohorts: await Gamebeast.cohorts.is_member(name) checks whether the local user is in a segment built on the dashboard.
- Web exports: unsent markers are flushed when the page is hidden, and UTM and deeplink attribution is read from the page URL.
- Heatmap dock: create heatmaps and upload top-down renders of your 2D or 3D scenes from the editor.
- C# projects can call the SDK through the Gamebeast autoload node.

AI agents can set up the addon and plan your events through the Gamebeast MCP server: https://docs.gamebeast.gg/docs/mcp

Docs: https://docs.gamebeast.gg/sdk/godot
A Gamebeast account is required. Sign up at https://dashboard.gamebeast.gg/.

## Previews (optional, up to three)

None are in the repository yet. Suggested: the Project Settings > Gamebeast page, the heatmap dock, and the dashboard showing markers from a Godot game. Images need a direct URL (raw.githubusercontent.com for files in this repo); videos need a YouTube link.

## What's still needed

- **Asset Library account:** register at https://godotengine.org/asset-library/asset and log in. No payment or tax details are needed for a free asset.
- **License copyright line:** the Asset Library requires the LICENSE file to include a copyright statement with the year(s) and copyright holder. `LICENSE` says "Copyright © Gamebeast Inc." without a year.
- **Download commit:** pick it after this merges, and push a `v0.1.0` tag.
- **Screenshots** for the previews (optional).
- **Support email**, if you want one in the description.
