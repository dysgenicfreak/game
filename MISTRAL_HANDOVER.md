# GoodNightHotel — developer handover

## Start here, Mistral

Open `project/project.godot` in Godot 3.2.3 Standard. Press F5, accept the disclaimer, choose New Game and an **empty** slot, customize the character and enter a name of at least three characters. Existing saves use the GoodNightHotel user-data directory and are shared with the Windows export. Leave occupied slots alone. Start with the bar entrance task below. Make a small commit that uses the existing scenes and character quest. There is no recovered design document establishing an ending or a complete feature list.

## Which files to use

| Artifact | Role |
|---|---|
| `project/` | Editable project. Keep its subdirectories together. The game resolves paths from this directory using `res://`. |
| `project/.import/` | Imported runtime resources from recovery. Keep the supplied baseline for the first run. |
| `tests/home_flow.gd` | Headless new-game and home-action regression test. Run only on a disposable save directory. |
| `GoodNightHotel.exe` | Original 32-bit Windows launcher, 41,302,012 bytes. |
| `GoodNightHotel.pck` | Updated game pack, 155,722,512 bytes. Contains all three home actions. |
| `project/gdre_export.log` | GDRE recovery report. Useful when debugging an asset that behaves differently from the export. |

SHA-256 identifiers for the two release files:

```text
9e4b26dd84a6ad2d371ef3192e317fe3d64afd1458711f067e92b68d805c953a  GoodNightHotel.exe
8940c17a303b566cef46bbbc93a55f14cdc4abd0c4d9db605bbe09b9517e5cd7  GoodNightHotel.pck
```

The older uploaded pack has SHA-256 `7cb2d9783344916df965bb93ecb8da3ef332419865e39e8074e2a50108e26e9a`. It predates the home actions. All 4,025 entries of that pack passed checksum verification. Recovery decompiled 434 scripts. The source project contains 437 GDScript files, 361 scene files including add-on scenes, and 77 Dialogic timelines. GDRE reported 57 lossy resource conversions and could not reconstruct 15 translation keys. Keep the compiled translation resources under `project/localization/`. Preserve the existing credits and dependency notices. The project includes third-party add-ons, fonts and other media. The owner selected MIT for game-owned code. Third-party components retain their own terms. Art, music, fonts and other media are outside this code-license grant.

## What already works

| Interaction | Entry point | Expected result |
|---|---|---|
| Watch TV | Home entrance → TV | Cancelling leaves time and happiness unchanged. Confirming advances one hour and adds five happiness up to the normal cap. |
| Cook dinner | Home entrance → kitchen | Cancelling consumes nothing. Confirming consumes one chicken, applies its existing food effects and advances half an hour. No chicken shows a supermarket hint. |
| Check budget | Home entrance → table | Displays current cash and monthly rent. Reading the budget costs nothing. |

Both the recovered source and the updated pack passed the headless new-game and home flow. The test emits the real button signals. After entering the world it selects the home entrance via the area manager. This checks game logic, not hitboxes, rendering, sound, every route on the map or the Windows executable itself.

## Where to change things

All paths in this table are relative to `project/`.

| Path | Responsibility |
|---|---|
| `Interface/Disclaimer.tscn`, `Scenes/MainMenu/` | Startup, new game, continue, save-slot selection. |
| `Scenes/Game.tscn`, `Scenes/MainScreen.gd` | World scene, entities, area managers and intro. Read the script attached to the scene when tracing startup. |
| `Scripts/AreaManager.gd`, `Scripts/Classes/LocationManager.gd` | Move between areas and rooms, manage on-screen entities and location music. |
| `Scenes/Areas/Home/HomeEntrance/HomeEntranceScene.gd` and sibling `HomeEntrance.tscn` | Complete example of reusing an existing hotspot, prompting the player, applying time or inventory changes, and saving. |
| `Scripts/Player.gd` | Time, money, inventory, stats, dates and player serialization. The existing clock method is spelled `increace_time`. |
| `Scripts/GameData.gd` | Autoloaded save coordinator, slot selection, shared signals and entity lookups. `load_game(index)` selects and reads a slot. Calling `load_game()` can also apply the data to the live world. |
| `Resources/ShopItems/` | Item definitions. Chicken already has food and health effects. Reuse `Player.use_item` when consuming it. |
| `dialogic/timelines/`, `Scenes/Lilly.gd` | Dialogue content and Lilly's quest state. Reuse an existing named timeline where one exists. |
| `Scenes/Areas/Supermarket/SupermarketShift/` | A working shift with customer generation, basket scoring, payout and time progression. |

## Next implementation — the bar entrance

The original `Scenes/Areas/Bar/BarEntrance/BarEntranceScene.tscn` contains three buttons titled “Work in progress”. The TV signal reaches an empty handler. The staff door and table have textures and hitboxes but no pressed-signal connections. The following behaviors are proposed extensions. Existing quest and shift behavior is identified separately.

1. **TV — connect the existing repair quest.** Inspect `Scenes/Lilly.gd::tv_quest`, `fix_tv`, and `Scenes/Areas/Bar/BarEntrance/TvScreen.gd`. The latter already shows off, static or the repaired broadcast according to the bar's hours and Lilly's saved flag. Have the click respect those three states. For an open bar with an unrepaired TV, use the existing quest entry point. Read the timelines referenced by `bar_tv_fixed` and `bar_tv_not_fixed` before connecting them. Leave antenna removal, rewards, quest completion and saving in the existing quest handler. Repeated clicks on a repaired set must not consume another antenna or award progress twice.
2. **Staff door — add a shift board.** Wire `Illuminator/StaffDoorButton.pressed` to the entrance script. Read `Interface/BarAreaManagerr.gd` for opening hours, completed-shift state and saved totals. Reuse the game's message popup to show whether a shift is available and the existing six-energy requirement. Keep the Work button as the shift entry point. Its handler already checks hours, energy and whether the player has worked. Exercise the overnight boundary using the manager's actual open/close values.
3. **Table — make it an optional break.** Wire `Illuminator/TableButton.pressed` and update its tooltip. A proposed balance is thirty minutes for two energy, capped at the existing player limit. Confirm before changing state. On cancellation, charge nothing. Reuse the existing time, counter and save mechanisms. Check closing-time rollover, capped energy and rapid repeat clicks.
4. **Next candidate.** The gym bathroom door already emits a pressed signal, but `Scenes/Areas/Gym/GymEntrance/GymEnranceScene.gd::_on_BathroomDoorButton_pressed` contains only `pass`. Decide its gameplay purpose separately. Other `pass` statements can be intentional hooks. Trace the connected scene before treating one as unfinished content.

For each change, keep the patch in the location script and scene unless a new persistent field is genuinely necessary. If a field is needed, add a default in the load path so older saves work. Exercise open and closed states, cancel/confirm, depleted inventory or energy, duplicate clicks, and leaving and returning to the room. Keep one existing save fixture unchanged for comparison.

## Run the regression test

The baseline used the official Godot 3.2.3 Linux headless binary. From the repository root in Bash, place that binary on PATH under its distributed name, then run:

```bash
test_data=$(mktemp -d)
mkdir -p "$test_data/GoodNightHotel"
touch "$test_data/.disposable-test"
XDG_DATA_HOME="$test_data" LANG=en_US.UTF-8 timeout 40s Godot_v3.2.3-stable_linux_headless.64 --path project -s "$PWD/tests/home_flow.gd"
```

Require `SMOKE PASS` in the output and a clean process exit. Repeat against the candidate release pack with a fresh disposable directory, using `--main-pack /absolute/path/to/GoodNightHotel.pck` in place of `--path project`. The project and pack tests check the transition to the world, cancel and confirm behavior, food use, capped happiness, the budget dialog and saved time. Use the GUI on Windows for hover, click alignment, sound, fullscreen and quitting.

Known baseline diagnostics on a fresh save include a missing player node before the world is instantiated, an unopened-file/empty-JSON read during initialization, and resource-in-use warnings during headless shutdown. They also occurred before the new bar work. If fixing them, isolate the first failing call and rerun with both an empty profile and an existing save. The editor copy already corrects an editor-only item-ID enum parse error in `Interface/Views/ItemSlot.gd`.

## Export and publish

The original executable reports a custom Godot 3.2.52 build, while the verified development baseline uses official 3.2.3. Keep the first content change on that baseline. For a fresh build, install export templates matching the editor. Select **Project → Export → WindowsPatreon** for the supplied edition (its custom feature is `patreon`); the separate **Windows Desktop** preset builds the other edition. Choose a fresh output directory and export GoodNightHotel.exe. Test the resulting EXE and PCK together. The supplied release pair uses the original executable with the patched pack; a fresh stock-template export is a new candidate build.

The source belongs on the repository branch as individual files. Publish the EXE and PCK as two separate GitHub Release assets. The PCK exceeds GitHub's 100 MiB regular Git blob limit. For first publication from the fallback Git bundle, place the bundle and both binaries in the same directory, open PowerShell in that directory and run the following with a GitHub account that has write access. These publication commands require authentication; they are not part of the gameplay test.

```powershell
git clone --branch main .\GoodNightHotel-source.bundle game-source
Set-Location .\game-source
git remote set-url origin https://github.com/dysgenicfreak/game.git
git ls-remote --heads origin
```

If the remote is still empty, run:

```powershell
git push -u origin main
gh release create v0.2.2-home.1 ..\GoodNightHotel.exe ..\GoodNightHotel.pck --repo dysgenicfreak/game --target main --title "GoodNightHotel V0.2.2 alpha - home actions" --notes "Place the EXE and PCK together, then launch GoodNightHotel.exe."
gh release view v0.2.2-home.1 --repo dysgenicfreak/game --json assets,url
```

If main has acquired commits, clone the remote into a separate directory, create a recovery branch based on its main, import this source commit with `git cherry-pick` after fetching the bundle, resolve overlaps, and open a PR. Publish the release against the merged commit. Never force-push over existing work. If the tag or release already exists, inspect its assets and checksums before uploading. Keep the MIT license and the scope described in README.md with the code.
