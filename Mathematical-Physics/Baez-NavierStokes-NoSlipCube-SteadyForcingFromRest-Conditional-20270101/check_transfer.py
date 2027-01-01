"""Inventory the pinned conditional transfer and its stored proof reports.

This offline check uses only Python's standard library. It does not run
the Lean kernel. For actual replay see UPSTREAM.md and replay_transfer.py.
"""
from pathlib import Path
import hashlib
import re
import sys

sys.dont_write_bytecode = True
import replay_transfer as replay

here = Path(__file__).resolve().parent


def audit_sources():
    data = (here / "transfer-inputs.sha256").read_bytes()
    assert hashlib.sha256(data).hexdigest() == (
        "aeeedb0d9517d596432283b8f7e44904430c798b27dc213f5f4a1a7a54850ad5")
    paths = [t.split("  ", 1)[1] for t in data.decode().splitlines()]
    assert len(paths) == len(set(paths)) == 209 and paths == sorted(paths)
    assert all(p.startswith("lean/OAI/") and p.endswith(".lean") for p in paths)
    assert not any(p.endswith("/StableReturningProfiles.lean") for p in paths)
    print("209 pinned source entries. Existence of a stable class is a premise.")


def audit_transcripts():
    text = (here / "transfer-lean-run.txt").read_text(encoding="utf8")
    old = (here / "simultaneous-lean-run.txt").read_text(encoding="utf8")
    assert text.count("Exit 0") == 12
    logs = text + "\n" + old
    assert "sorryAx" not in logs and "error:" not in logs and "warning:" not in logs
    for pin in [replay.RELEASE, replay.MATHLIB, replay.TOOLCHAIN]:
        assert pin in text and pin in old
    reports = re.findall(r"'([^']+)' depends on axioms: \[([^]]+)\]", logs)
    assert len(reports) == 59 == len(set(name for name, _ in reports))
    assert all(value.split() == ["propext,", "Classical.choice,", "Quot.sound"]
               for name, value in reports)
    for module in replay.PROJECT:
        src = (here / (module + ".lean")).read_text(encoding="utf8")
        assert not re.search(r"^\s*(?:axiom|sorry|admit|unsafe|partial)\b", src, re.M)
        assert "BUILD/" + module + ".olean" in logs
        for printed in re.findall("^#print axioms (.+)$", src, re.M):
            assert any(name.endswith("." + printed) for name, _ in reports), printed
    print("59 standard-axiom reports across 13 modules, including Simultaneous.")


def audit_kernel_record():
    input_modules, *roots = replay.RUNS[0]
    s = (here / "kernel-replay.txt").read_text(encoding="utf8")
    assert re.findall(r"^Target: (.+)$", s, re.M) == roots
    assert "Importing " + input_modules + " for 12 target(s)." in s
    assert "Axioms in the proof closure: #[propext, Classical.choice, Quot.sound]" in s
    assert "Replaying 73713 constants in an empty kernel environment." in s
    assert s.strip().endswith("All targets present as theorems after fresh kernel replay.")
    print("Twelve roots and 73,713 declarations in the kernel replay record.")
    print("Inventory and report checks only. Use replay_transfer.py for Lean.")


if __name__ == "__main__":
    audit_sources()
    audit_transcripts()
    audit_kernel_record()
