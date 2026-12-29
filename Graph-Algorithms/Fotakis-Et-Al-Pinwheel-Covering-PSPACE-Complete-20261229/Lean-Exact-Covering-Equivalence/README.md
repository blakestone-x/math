# Exact mathematical Pinwheel covering equivalence in Lean

**Status:** The full mathematical correctness equivalence of the explicit transformed instance is Lean kernel verified, including arbitrary one-sided schedules rather than assumed periodic words. Source compiler/hardness, bit-size reduction complexity and PSPACE-class inference remain prose.

The top theorem is `PinwheelDaily.exact_covering_equivalence` in [Equivalence.lean](Equivalence.lean). For a finite job set, width w>0, positive periods b_i≤bmax≤L, b_i dividing L, ascent allowance δ_i≤Δ, saturated sum of reciprocals equal to w, frame T=w·2^k and the explicitly stated numerical frame thresholds, it proves:

- a literal perpetual Daily phase/rank profile satisfying original due days, unique per-job/per-rank assignment and ascent rules exists **if and only if**
- an arbitrary one-sided word over the explicit payload and clock labels exists, satisfying all repeated-label minimum-gap inequalities.

The reverse direction first periodizes an arbitrary one-sided word, extracts exact finite gap and day profiles, and extends to perpetual Daily via repeated finite last-rank states (Lw^n). The forward direction proves rank saturation and constructs the actual min-gap word. The precise frame inequalities are part of the formal statement; no general theorem extrapolated beyond them.

## Verification

Four cumulative packages cover 217 named declarations and 434 direct-plus-importer axiom reports. The third [actual arbitrary-word reverse package](../Lean-Actual-Arbitrary-Word-Reverse/README.md) adds 79 names/158 reports. This fourth package has 23 new declarations/46 reports (32 standard-three, 2 propext/Quot.sound, 6 propext, 6 none). Fresh author and research director replay rebuilt 29 predecessor modules and 4 new modules, then ran the standalone importer. No warnings, errors, admissions or new axioms. Director root full log SHA-256 ac871284206004fc3ab714915d16f0392cd8c76ccbc57dc46e023c03c1b07d05; author log SHA-256 d65e2d5b5493145c8ad81055ca6ce89015242b1133cb07d5ce850981bc527f99.

Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib and all dependency pins in build.sh. After preparing the pinned built dependency packages, run from this directory:

```bash
PINWHEEL_CORE_SRC=../Lean-Actual-Finite-Reverse-Slack \
PINWHEEL_DYADIC_SRC=../Lean-Actual-Dyadic-Completeness \
PINWHEEL_REVERSE_SRC=../Lean-Actual-Arbitrary-Word-Reverse \
CLONECHAIN_DEPS=/path/to/pinned/.lake/packages \
LEAN_BIN=/path/to/pinned/lean bash build.sh
```

The script creates a fresh temporary proof build and checks dependency revisions. No precompiled local proof objects are included. This formalizes the mathematical equivalence only, not the source hardness compiler, choice of polynomial-bit frame/encoding construction, or PSPACE inference. Developed with substantial AI assistance; external expert review and priority remain open.


**Subsequent formal size bounds:** [Explicit polynomial frame selection, alphabet count and gap magnitudes](../Lean-Explicit-Polynomial-Output-Size/README.md). The earlier scope statement is retained for this fourth packet; machine encoding/time are still prose.
