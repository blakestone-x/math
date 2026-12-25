# Independent rebuild of the public unequal-diagonal split algebra

**Result: PASS, fresh public-source replay.** 25 December 2026 UTC. This is independent re-compilation of the two exact Lean modules and standalone importer, not a formalization of the entire graphon theorem.

Immutable public source: [commit 88d06b5383750ba105aeb7a4dc83a0e943d4087f, formal directory](https://github.com/blakestone-x/math/tree/88d06b5383750ba105aeb7a4dc83a0e943d4087f/Combinatorics/Wang-Wang-Yue-Crossing-Triangle-Same-Density-Forcing-20261225/formal).

All ten public files (nine manifest entries and SHA256SUMS itself) were obtained at the exact commit using the GitHub contents API, not the author's local source or object files. SHA256SUMS SHA-256: 213dd5e8a23a9dcaa1b0528b189bbda388de6f7babfa782024ebefec3724ab1b. Every entry independently verified with `sha256sum -c SHA256SUMS` before and after build, all OK:

```
73d2b3336dc47dece4ef18c794c1c388be34efeed3ea949c847e3839be1719d4  Check.lean
145d7afa343af53537ca56d9000bb2a9ae9f40ae01f6139c8cfd12b75391465d  README.md
7c4c72c637d20e53723d31a1e955fadbb713956d110173c16283a6eff22bcad8  WWYBalance.lean
e40a67269d137744e1c3142353b66ec48f3cf2e342e0e063ac4cc3b7657455e1  WWYUnequalDiagonal.lean
56e1f7099f933f03454c7ab2043cfc81a67374db569614bf7864a5679ee0d9a4  author-compile-report.md
c1186ffd4bf57001298732a37bd786e132e661b9d30905c8bf5ad70d11736240  build.sh
81da166f668f55ae71dbc21eaecc1e533aaec9cb0f6e1d8f89147ccfdf0719f0  lake-manifest.json
dd6f25536394fa37eb8fd0c75c6d748c250389daf7d3525835f8a1782e19bb17  lakefile.lean
1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76  lean-toolchain
```

Compiler: Lean 4.30.0-rc1, x86_64-unknown-linux-gnu, commit 714601baf118066cbf3f282361339c6d06665b2a, Release. Reused a preinstalled Mathlib package cache, not any author theorem objects: the unmodified public build wrapper verified all nine package Git HEAD pins, including Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2, before compilation. This is a fresh proof-source/object build against verified dependency revisions and cached dependency objects, not a rebuild of Mathlib itself. The wrapper creates a new temporary proof-object directory and passes it first in LEAN_PATH. Actual invocation from staged formal folder:

```sh
sha256sum -c SHA256SUMS
WWY_DEPS="$PINNED_LEAN_PACKAGES" LEAN_BIN="$PINNED_LEAN_BINARY" bash build.sh
sha256sum -c SHA256SUMS
```

The environment variables above stand for the absolute local pinned package and compiler locations respectively. No modification of the public wrapper. No copying of prior WWY proof objects. Serial single-worker compilation.

Start 2026-12-25T10:49:27Z; finish 2026-12-25T10:52:27Z, shell exit 0. Exact observed outcomes:

```
EXIT0 WWYUnequalDiagonal
EXIT0 WWYBalance
PASS both proof modules and standalone importer
```

Two fresh .olean files generated (209,976 and 28,832 bytes respectively). Standalone imported Check.lean printed seven actual propositions and three axiom reports. Source modules emitted seven and nine axiom reports respectively; all 19 output reports (16 distinct declarations) had precisely [propext, Classical.choice, Quot.sound], with no sorryAx or additional axioms. Exact final checked theorem:

```lean
WWY.balanced_split_mismatch (t c α : ℝ) (ht : 0 < t) (hne : t ≠ 1)
  (hh : 0 < WWY.splitweight t) (hcpos : 0 < c)
  (hc2 : c ^ 2 = WWY.C t)
  (hbal : α * (WWY.splitrow t - WWY.hc t) = (1 - α) * (t ^ 3 - WWY.hc t)) :
  α * WWY.hc t + (1 - α) * t ^ 3 ≠
    (α ^ 2 * ((1 + WWY.splitweight t) / 2) + (1 - α) ^ 2 * t + 2 * α * (1 - α) * c) ^ 3
```

Also checked positive U and R, the exact quotient polynomial identity, both strict signs for t<1 and t>1 under their stated hypotheses, and nonforcing inequality. This independently reproduces the unequal-diagonal algebraic component of the manuscript. The graphon reduction that supplies the row-balance and cross-weight conditions and the remaining cases of the general structural classification are outside this formal component. No whole-paper Lean label. No external referee acceptance or novelty claim.
