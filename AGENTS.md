## Related repositories

Find local checkouts in the `workspace.library` entries of `.luarc.json` (machine-local, gitignored; `jq '."workspace.library"' .luarc.json`); ask if one is missing.

- DST-scripts: the game's scripts ("游戏源码", "原版", "上游"), with the contents of `scripts/` at its root. Each commit is one game build, so its history shows upstream updates.

Target the latest game build. Add compatibility code for older builds or third-party mods only when asked.

## Terminology

Name game and mod content by its in-game string in the language you are writing, in replies as well as files: English from the game's `STRINGS` (`strings.lua`), other languages from the game's matching `languages/*.po`. An option's name is its `label` in `modinfo.lua`.

## Code layout

This is a client-only mod: it changes only what the local player sees and hears.

- `modinfo.lua`: one entry in `configuration_options` per filter, sanity effect, or gear overlay. `README.md` lists the new settings; keep it in step.
- `main/filters.lua`: picks the filter for each vision state. A state's Global Filter value returns to normal vision, whose filter the Global Filter option sets; only Moggles can also drop the filter altogether.
- `main/insanity.lua`: insanity and enlightenment visuals, border, and sounds.
- `main/overlays.lua`: gear overlays.

Leave alone what tells the player about the game: storm overlays, damage and temperature overlays, night vision brightness, and the stage play blackout.

## Old settings

`settings_version` picks between the new settings and the old ones from 5.3.1. Until 6.0 removes them:

- `main/legacy.lua` and `main/upvalueutil.lua` run the old settings. Fix only crashes there; new features go to the new settings.
- `main/migration.lua` offers to convert the old settings each time the player enters a world from the main menu.
- `UpvalueUtil` depends on the names of vanilla locals, and a renamed local disables the hook with only a log line. After a game update, check that each name passed to it still exists in the vanilla file it targets.

6.0 removes these files, the `settings_version` option, and the options under Old Settings, with no fallback for players who have not migrated.

## Implementation

- Reach for vanilla interfaces and existing files first; add a helper, wrapper, component, or file only when none of them can hold the code.
- Guard only against states you can point to in the game source.

## Comments

- Write comments in the format `.lint/check-comments --help` describes. Head a copied upstream function with one that cites it and names the change that made the copy necessary.
- After DST-scripts updates, run `.lint/check-upstream`, recheck each reported fact against the new code, and update the version in its comment.

## Lua compatibility

Target DST's Lua 5.1 runtime plus `bit`, not LuaJIT extensions.

- Use Lua 5.1 syntax: no `goto`/labels, `\x`/`\z` escapes, floor division, or native bitwise operators. Use `bit` for bitwise operations.
- Use `unpack` and `loadstring` instead of `table.unpack` and string-based `load`. Pass arguments to `xpcall` through a closure.
- Forward a wrapped call's results through a function as `...`, or give `unpack` an explicit count; `unpack({ f() })` may drop results after a `nil`.
- Use `table.concat` for repeated strings with separators and `math.log(x) / math.log(base)` for other logarithm bases. Lua 5.1 silently ignores the extra arguments to `string.rep` and `math.log`.
- Access standard globals missing from the mod environment through `GLOBAL`, including `unpack`, `coroutine`, and `loadstring`.
- Keep coroutine yields outside C-call boundaries, including `pcall`/`xpcall`, metamethods, `table.sort` comparators, and `gsub` callbacks.
- Avoid relying on cross-runtime `math.random` sequences or out-of-range `%d` formatting.

`.lint/check-lua` checks the first rule, `table.unpack`, unpacked call results, and stylua formatting (fix with `stylua <file>`). The pre-commit hook runs it, `.lint/check-changelog`, and `.lint/check-comments`; enable the hook once per clone with `git config core.hooksPath .githooks`.

## Testing

Verify changed behavior with a simulation in a temporary directory outside the repository (e.g. `mktemp -d`); the repository keeps no test cases. Simulate on the game's Lua 5.1 runtime (`uv run --with lupa`, `lupa.lua51`) and load mod files the way `mods.lua` does.

For a refactor, compare old and new traces in order, including return values. Relax a comparison only for noise that old-vs-old also shows, and state it beside the result.

Simulations still only approximate DST, so list the engine-dependent behavior left to check in-game.

## Release notes

Release notes live in the `changelog` variable of `modinfo.lua`; there is no CHANGELOG file.

- Each language block opens with the current release's entries and no heading, since `description` already prepends "更新内容:" / "Changelog:".
- After a blank line, `最近更新：` / `Recent changes:` lists earlier entries of the current series, newest first. A series starts at the latest `x.y.0` release.
- Publish with `.workshop/publish.sh`, after a `--dry-run`.
- Bump the version when `.workshop/publish.sh --published-version` prints the `version` in `modinfo.lua`. The user picks X (major), Y (minor), or Z (patch); propose one if they did not.
- No bump, while the published version is below `version`: add the entries to the current release in a commit of their own, leaving Recent changes as is.
- Z bump (e.g. `5.3.1` → `5.3.2`): write the new entries at the top and move the previous release's entries to the top of Recent changes. The first patch of a series creates that section. Recent changes accumulates every entry since the series began.
- X or Y bump (e.g. `5.3.2` → `5.4.0`, `5.4.0` → `6.0.0`): replace the whole changelog with this release's entries and drop Recent changes.
- Commit a bump as `chore: bump version to X.Y.Z`, title only, carrying the release's changelog: its entries and the move into Recent changes. The commits it releases leave the changelog alone.
- Keep Chinese and English in lockstep: same entries, same order, moved and dropped together.
- Write each entry as a player-facing headline: one clause naming what changed, leaving out conditions, mechanics, and causes.
- Write both languages in the simple present, describing the game after the update. Chinese entries drop 了 (`修复…`); English entries without a subject start with the base verb (`Remove …`, `Fix …`).
