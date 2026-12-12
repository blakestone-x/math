#!/usr/bin/env python3
"""Replay only the first twelve frozen theta234-free seeds."""
import argparse
from hashlib import sha256
from pathlib import Path
import resource
import subprocess
from tempfile import TemporaryDirectory

DUMP_SHA = "fbcec5b6b0892a4c686d7e15c22f1e6ea47430195d0829d94bc3ce4930a19fe2"
RULES_SHA = "e775da8e096ef5ab85757a4bb39cac75097a6d8bbed1e1753eb57d40c2c5d6f9"
PREFLIGHT_SHA = "f1f395b8686df6fc95ffcf53a29fa0ca11fa208f13c12d9bdd043272cdf45df2"
WITNESS_LOG = (
    b"theta-free witness range 0..12 seeds 12 pentagon-surviving 5759502 "
    b"all-transfer-filtered 5627956 direct-witnesses 131546 audited 131546\n"
    b"greedy 131546 trials 131719 steps 3076621 fallback 0 exact 0 exact nodes 0\n"
)


def guard(path, expected, limit):
    with path.open("rb") as f:
        raw = f.read(limit + 1)
    if len(raw) > limit or sha256(raw).hexdigest() != expected:
        raise SystemExit(f"not the frozen input: {path}")
    return raw


def limits():
    resource.setrlimit(resource.RLIMIT_CPU, (20, 20))
    resource.setrlimit(resource.RLIMIT_AS, (100_000 * 1024, 100_000 * 1024))


def run(command):
    try:
        check = subprocess.run(list(map(str, command)), capture_output=True,
                               timeout=25, preexec_fn=limits)
    except subprocess.TimeoutExpired as exc:
        for partial in (exc.stdout, exc.stderr):
            if partial:
                print(partial.decode(errors="replace"), end="")
        raise SystemExit("wall-time limit reached before verification") from exc
    if check.returncode:
        for output in (check.stdout, check.stderr):
            if output:
                print(output.decode(errors="replace"), end="")
        raise SystemExit(f"bounded verifier failed: exit {check.returncode}")
    return check


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("census", type=Path)
    cli.add_argument("preflight", type=Path)
    cli.add_argument("witness", type=Path)
    cli.add_argument("rules", type=Path)
    cli.add_argument("dump", type=Path)
    args = cli.parse_args()
    guard(args.rules, RULES_SHA, 64 * 1024)
    frozen = guard(args.dump, DUMP_SHA, 1024*1024)
    regen = run((args.census.resolve(), "--dump"))
    if regen.stderr or regen.stdout != frozen:
        raise SystemExit("regenerated census not byte-identical to frozen capped dump")
    print(f"regenerated capped census exactly matches SHA-256 {DUMP_SHA}", flush=True)
    with TemporaryDirectory() as directory:
        d = Path(directory)
        regenerated = d / "regenerated.txt"
        regenerated.write_bytes(regen.stdout)
        first = run((args.preflight.resolve(), args.rules.resolve(), regenerated))
        if sha256(first.stdout).hexdigest() != PREFLIGHT_SHA:
            raise SystemExit("unexpected exact preflight output")
        print(first.stderr.decode(), end="")
        print(first.stdout.decode().splitlines()[-1], flush=True)
        measured = d / "measured-12.txt"
        measured.write_bytes(first.stdout)
        final = run((args.witness.resolve(), args.rules.resolve(), measured, 0, 12))
    if final.stderr or final.stdout != WITNESS_LOG:
        raise SystemExit("unexpected exact matching-witness output")
    print(final.stdout.decode(), end="")
    print("verified [0,12): 13,290,816 decorations, 131,546 direct audits, zero fallback")


if __name__ == "__main__":
    main()
