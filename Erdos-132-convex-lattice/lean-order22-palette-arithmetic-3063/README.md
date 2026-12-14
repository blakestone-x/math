# Lean 4 check of the original 22-point palette arithmetic (3063)

The file `Palette.lean` machine-checks the bookkeeping implication used in the original 22-point palette guard. Entry r of the list of nondiameter class counts represents the number of original unordered pairs with that realized distance. The other inputs are the actual diameter-pair count, its lower bound 2, the nondiameter class lower bound 23, and the upper bound 22·21/2 = 231 on the total mass of these disjoint original classes. The conclusion is that the number of list entries plus one (adding the diameter label) is at most ten. The file includes an abstract induction for the class mass, then the exact specialized arithmetic.

This does not define the geometric sites or prove that they yield this representation, that the diameter is rare, that at least two diameter pairs exist in the geometric branch, or any remaining geometric cases. In particular this does not formalize 3044, 3052, or an all-orders statement. The exact source contains no sorry/admit and has no additional axioms; the two literal Lean axiom reports are in replay.txt.

## Replay

Tested using the official [Lean 4.8.0 release](https://github.com/leanprover/lean4/releases/tag/v4.8.0), [Linux x86-64 archive](https://github.com/leanprover/lean4/releases/download/v4.8.0/lean-4.8.0-linux.tar.zst), executable version output `Lean (version 4.8.0, x86_64-unknown-linux-gnu, commit df668f00e6c0, Release)`. The release was unpacked in private temporary scratch. No project or Mathlib packages are needed.

From this packet directory with that `lean` executable on PATH:

~~~sh
sha256sum -c 3063.sha256
(
  lean --version
  lean Palette.lean
  status=$?
  printf 'exit=%s\n' "$status"
  exit "$status"
) | diff -u replay.txt -
~~~

For a shell pipeline that propagates compiler failures, enable `set -o pipefail` in Bash before the replay. No source or project files in the math repository were modified to obtain this author replay.
