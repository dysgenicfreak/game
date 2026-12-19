"""Run the game's headless tests with the supplied Linux Godot binary.

Each GDScript gets a fresh disposable save directory. Require its success
marker because a Godot script error can leave the process running.
"""
import argparse
import os
from pathlib import Path
import subprocess
import tempfile


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("engine", type=Path)
    engine = parser.parse_args().engine.resolve(strict=True)
    repo = Path(__file__).resolve().parents[1]
    tests = sorted((repo / "tests").glob("*.gd"))
    for index, test in enumerate(tests, 1):
        print(f"[{index}/{len(tests)}] {test.name}", flush=True)
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            (root / ".disposable-test").touch()
            for name in ("GoodNightHotel", "config", "cache"):
                (root / name).mkdir()
            env = dict(os.environ, XDG_DATA_HOME=tmp, XDG_CACHE_HOME=str(root / "cache"),
                       XDG_CONFIG_HOME=str(root / "config"), LANG="en_US.UTF-8")
            project = repo / "project"
            if (project / "override.cfg").exists():
                # Test the current source while leaving the editor's local profile intact.
                mirror = root / "project"
                mirror.mkdir()
                for entry in project.iterdir():
                    if entry.name != "override.cfg":
                        (mirror / entry.name).symlink_to(entry, target_is_directory=entry.is_dir())
                project = mirror
            try:
                result = subprocess.run([str(engine), "--path", str(project), "-s", str(test)],
                                        env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                        text=True, errors="replace", timeout=150)
            except subprocess.TimeoutExpired as exc:
                print((exc.stdout or b"").decode(errors="replace"))
                print(f"{test.name} timed out")
                return 1
            lines = result.stdout.splitlines()
            if result.returncode or "SCRIPT ERROR:" in result.stdout or not any(
                line in ("PLAYTEST PASS", "SMOKE PASS") for line in lines
            ):
                print(result.stdout)
                return 1
    print(f"{len(tests)} tests passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
