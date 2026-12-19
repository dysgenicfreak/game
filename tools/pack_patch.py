"""Create or apply a GoodNightHotel PCK delta using the zstd CLI.

Inputs are a base pack and either a target pack or a patch. The output is a
new file. Base and target digests prevent applying a patch to the wrong build.
"""
import argparse
import hashlib
import os
from pathlib import Path
import shutil
import subprocess
import tempfile

MAGIC = b"GNH-PATCH-1\n"


def digest(path: Path) -> bytes:
    hasher = hashlib.sha256()
    with path.open("rb") as stream:
        for block in iter(lambda: stream.read(1024 * 1024), b""):
            hasher.update(block)
    return hasher.digest()


def run(mode: str, base: Path, other: Path, output: Path) -> None:
    executable = shutil.which("zstd")
    if not executable:
        raise ValueError("Install the zstd command-line tool and add it to PATH.")
    if output.exists():
        raise ValueError("Choose a new output filename.")
    command = [executable, "-q", "--long=29", "--patch-from=" + str(base.resolve()), "-c"]
    with tempfile.TemporaryDirectory(dir=output.parent) as work:
        result = Path(work) / "result"
        with result.open("wb") as target:
            if mode == "create":
                target.write(MAGIC + digest(base) + digest(other))
                target.flush()
                subprocess.run(command + ["--", str(other.resolve())], stdout=target, check=True)
            else:
                with other.open("rb", buffering=0) as patch:
                    if patch.read(len(MAGIC)) != MAGIC or patch.read(32) != digest(base):
                        raise ValueError("Wrong patch format or base pack.")
                    expected = patch.read(32)
                    subprocess.run(command + ["-d"], stdin=patch, stdout=target, check=True)
        if mode == "apply" and digest(result) != expected:
            raise ValueError("Reconstructed pack failed its checksum.")
        os.link(result, output)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mode", choices=["create", "apply"])
    parser.add_argument("base", type=Path)
    parser.add_argument("input", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    try:
        run(args.mode, args.base, args.input, args.output)
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        parser.exit(1, f"{error}\n")
    print(f"Created {args.output} ({args.output.stat().st_size:,} bytes)")
