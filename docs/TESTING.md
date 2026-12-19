# Develop and test GoodNightHotel

## First run on Windows

Clone the repo and open the project with Godot **3.2.3 Standard**. Choose Import in Project Manager, select `project/project.godot`, and press F5. The editor reads the working files. Save a scene or script, stop the game, and press F5 again. This is the normal edit loop; no EXE build or PCK export is needed. Use F6 for self-contained scenes. Bar rooms and character interactions depend on the world and its autoloads, so use F5 for those.

For an isolated local playtest profile, close Godot and run this once from the repo root in PowerShell (if you already have an override, merge the two application settings into it):

```powershell
Copy-Item -NoClobber .\tools\playtest-profile.cfg .\project\override.cfg
```

The source build now uses `%APPDATA%\GoodNightHotel-Playtest`. The normal Windows game uses `%APPDATA%\GoodNightHotel`. The local override is ignored by Git. Use a clean worktree to make public exports. To keep a repeatable checkpoint, close the game and copy the entire **playtest** profile directory to a named folder outside the repo. To revisit it, close the game, rename the current playtest directory as a backup and copy the checkpoint back under the original name. Keep slot files and Dialogic's definitions/state together.

## Story and resource controls

Start or continue a save. Once the game world is loaded, choose **Pause → Story & Cheats**, or use **Ctrl+F10** (also works during dialogue). Enable cheats. The switch is off each time the world scene is created. These controls ship in standard player builds too.

* **Jump to event.** Select a timeline by name, then a numbered event. The list reads the actual Dialogic resources and includes new timelines automatically. Jump closes the current dialogue and starts the selected event. A multiline source event maps to its first runtime line. Earlier events, rewards, relationship flags and scene setup are skipped. Subsequent events run normally, including game-changing callbacks. To test a route with its correct prerequisites, restore a checkpoint from before that route and play through it once.
* **Grant.** Choose cash, XP, energy or a shop item, enter a quantity from 1 to 1,000,000, and click Grant. Energy respects the existing cap. Items use inventory stacking and capacity rules. Grants save to the active slot. Closing the menu resumes play.

## Branch, test and release

1. Branch from the current main for one playable change. Use real signals and existing state/save APIs. Keep intended balance changes and unrelated recovery fixes in separate commits.
2. Play the changed interaction in the editor on a test profile. Exercise cancellation, depleted resources, repeat input and reloading. Keep a known-good checkpoint from an older release for save-compatibility testing.
3. Run the headless checks from the repository root on Linux with Python 3 and the official Godot 3.2.3 headless binary. Pass the path of the binary as the argument, for example `python3 tools/run_checks.py ./Godot_v3.2.3-stable_linux_headless.64`. Each test gets its own temporary user directory. GitHub Actions runs the same command for project/test PRs. These checks exercise gameplay state. Also check rendering, button hitboxes, keyboard focus, audio and quitting on Windows before releasing.
4. Push the branch and open a PR. A developer updates their source checkout with `git pull --ff-only` on main after merge. Git transfers the changed objects; scripts, dialogue and scenes stay individually editable.
5. For a packaged content release, use a clean checkout, select the matching export preset, and **Export PCK/Zip** to make a new PCK. Keep the compatible EXE. A change to the native engine or export template needs a matching executable. Smoke-test the exported pack before posting it.

## Small downloads for packaged builds

`tools/pack_patch.py` creates an offline binary delta between two exported packs. This reduces the player's download; the maintainer still exports the new target PCK once. Source iteration skips that step. Publish a full PCK for new installations alongside optional deltas for specific older releases.

With Python 3 and the Zstandard CLI (`zstd` on PATH), put the release files in the current directory and run these PowerShell commands from the repo root:

```powershell
python .\tools\pack_patch.py create .\old.pck .\new.pck .\update.gnhpatch
python .\tools\pack_patch.py apply .\old.pck .\update.gnhpatch .\updated.pck
Get-FileHash .\updated.pck -Algorithm SHA256
```

The updater checks both the base and reconstructed bytes and writes a fresh output filename. Run it on a filesystem supporting hard links (e.g. NTFS). Compare the result against the new release checksum. Close the game, retain a backup, then put the verified file beside the matching EXE as `GoodNightHotel.pck`. If a delta is larger than the full pack, distribute the full pack.

## References

[Godot 3.2 command-line workflow](https://docs.godotengine.org/en/3.2/getting_started/editor/command_line_tutorial.html) · [Godot pack exports](https://docs.godotengine.org/en/3.2/getting_started/workflow/export/exporting_pcks.html) · [Recovery and game systems](../MISTRAL_HANDOVER.md)
