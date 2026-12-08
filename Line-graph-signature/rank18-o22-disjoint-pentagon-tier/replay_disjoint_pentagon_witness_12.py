#!/usr/bin/env python3
"""Replay only the first twelve frozen disjoint-pentagon seeds."""
import argparse
from hashlib import sha256
from pathlib import Path
import resource
import subprocess
from tempfile import TemporaryDirectory

DUMP_SHA = "ccf1a92243692aeb1de06eeda38f1ab91e01b496610785a8ee3803055290b4a7"
RULES_SHA = "e775da8e096ef5ab85757a4bb39cac75097a6d8bbed1e1753eb57d40c2c5d6f9"
PREFLIGHT_SHA = "2f59be7a333e3fa481c70e0353483ebf52393e8157bdfca2a39e659ff0e3f4b4"
WITNESS_LOG = (
    b"theta-free witness range 0..12 seeds 12 pentagon-surviving 3281338 "
    b"all-transfer-filtered 3173243 direct-witnesses 108095 audited 108095\n"
    b"greedy 108095 trials 108350 steps 2457956 fallback 0 exact 0 exact nodes 0\n"
)


def guard(path, expected, limit):
    with path.open("rb") as f:
        raw = f.read(limit + 1)
    if len(raw) > limit or sha256(raw).hexdigest() != expected:
        raise SystemExit(f"not the frozen input: {path}")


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
    cli.add_argument("preflight", type=Path)
    cli.add_argument("witness", type=Path)
    cli.add_argument("rules", type=Path)
    cli.add_argument("dump", type=Path)
    args = cli.parse_args()
    guard(args.rules, RULES_SHA, 64 * 1024)
    guard(args.dump, DUMP_SHA, 1024 * 1024)
    first = run((args.preflight.resolve(), args.rules.resolve(), args.dump.resolve()))
    if sha256(first.stdout).hexdigest() != PREFLIGHT_SHA:
        raise SystemExit("unexpected exact preflight output")
    print(first.stderr.decode(), end="")
    print(first.stdout.decode().splitlines()[-1], flush=True)
    with TemporaryDirectory() as directory:
        measured = Path(directory) / "measured-12.txt"
        measured.write_bytes(first.stdout)
        final = run((args.witness.resolve(), args.rules.resolve(), measured, 0, 12))
    if final.stderr or final.stdout != WITNESS_LOG:
        raise SystemExit("unexpected exact matching-witness output")
    print(final.stdout.decode(), end="")
    print("verified [0,12): 13,290,816 decorations, 108,095 direct audits, zero fallback")


if __name__ == "__main__":
    main()
