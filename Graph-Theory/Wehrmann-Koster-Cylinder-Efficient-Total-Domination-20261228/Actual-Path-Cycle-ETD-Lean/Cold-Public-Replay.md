# Independent cold public checkout replay: all three cylinder graph classifications

**PASS, 2026-12-27 at approximately 21:27 UTC.** This run started from a fresh sparse Git clone of the publicly available exact proof commit, independently cloned the exact Mathlib commit into an empty directory, let Lake clone all eight pinned auxiliary repositories, downloaded and decompressed a new official Mathlib Azure cache for the actual imports into an empty dedicated cache directory, and ran the public unmodified build.sh. It passed all seven modules and the independent standalone importer. It did not reuse any previous project objects or Mathlib dependency cache artifacts. It reused the exact already-installed official Lean release binary, whose reported compiler commit was checked against the public wrapper pin. This is a clean public checkout reproduction with fresh official dependency cache, not a source rebuild of the entire Mathlib ecosystem, and not a public CI run.

## Public identities and outputs
Public proof commit: [8269c526bd0ecf079c8bc5f31c6f72893c4dd341](https://github.com/blakestone-x/math/commit/8269c526bd0ecf079c8bc5f31c6f72893c4dd341). Folder `Graph-Theory/Wehrmann-Koster-Cylinder-Efficient-Total-Domination-20261228/Actual-Path-Cycle-ETD-Lean`. Public Mathlib commit: [a090f46da78e9af11fee348cd7ee47bf8dd219d2](https://github.com/leanprover-community/mathlib4/tree/a090f46da78e9af11fee348cd7ee47bf8dd219d2). Lean 4.30.0-rc1, compiler commit 714601baf118066cbf3f282361339c6d06665b2a. Lake 5.0.0-src+714601b.

The official cache command downloaded and decompressed 3319 files, EXIT0. The unmodified public build script exited 0 for CylinderETD, CylinderETDGraph, CylinderDomatic, CylinderDomaticCompose, CylinderKing, CylinderInjectiveGraph, CylinderInjectiveMinimum, followed by the standalone importer PASS. In total 472 axiom lines, 236 distinct declarations (200 depend on standard propext/Classical.choice/Quot.sound, 35 depend on propext/Quot.sound, one on propext only). No warnings/errors. Both proof and Mathlib git status were clean after the run. All exact public source hashes matched the independently frozen author files, including the Check and build wrapper.

Raw public-build.log SHA256: `0ad8c21077b25cfb957dd49daf52c5b13a8b0399786ab568650f4072fdfcc167`.
Raw cache-get.log SHA256: `363bc0f03e45bbd50a65473fd7c84b039031d4eaae71313cb38d497d7e3b4e96`.
These hashes refer to the actual success logs (including terminal escape characters in the cache output). The exact log hashes and output counts were independently checked after the run.

## Reproduce independently
Use Git, Bash, and the official Lean 4.30.0-rc1 toolchain. With LEAN_BIN set to the absolute pinned compiler and its bin directory first on PATH, run:

```bash
set -euo pipefail
work="$(mktemp -d)"
proof="$work/proof"
mathlib="$work/mathlib"
git init "$proof"
git -C "$proof" remote add origin https://github.com/blakestone-x/math.git
git -C "$proof" sparse-checkout init --cone
folder=Graph-Theory/Wehrmann-Koster-Cylinder-Efficient-Total-Domination-20261228/Actual-Path-Cycle-ETD-Lean
git -C "$proof" sparse-checkout set "$folder"
git -C "$proof" -c protocol.version=2 fetch --depth 1 --filter=blob:none origin 8269c526bd0ecf079c8bc5f31c6f72893c4dd341
git -C "$proof" checkout --detach FETCH_HEAD
git init "$mathlib"
git -C "$mathlib" remote add origin https://github.com/leanprover-community/mathlib4.git
git -C "$mathlib" fetch --depth 1 origin a090f46da78e9af11fee348cd7ee47bf8dd219d2
git -C "$mathlib" checkout --detach FETCH_HEAD
export PATH="$(dirname "$LEAN_BIN"):$PATH"
export MATHLIB_CACHE_DIR="$work/new-mathlib-cache"
export XDG_CACHE_HOME="$work/new-xdg-cache"
(
  cd "$mathlib"
  lake exe cache get Mathlib.Data.ZMod.Basic Mathlib.Data.Nat.Prime.Basic Mathlib.Tactic Mathlib.Combinatorics.SimpleGraph.Prod Mathlib.Combinatorics.SimpleGraph.Circulant Mathlib.Algebra.BigOperators.Group.Finset.Basic
) 2>&1 | tee "$work/cache-get.log"
mkdir "$work/dep-links"
ln -s "$mathlib" "$work/dep-links/mathlib"
for name in Cli LeanSearchClient Qq aesop batteries importGraph plausible proofwidgets; do
  ln -s "$mathlib/.lake/packages/$name" "$work/dep-links/$name"
done
export CYLINDER_ETD_DEPS="$work/dep-links"
unset LEAN_PATH
(
  cd "$proof/$folder"
  bash ./build.sh
) 2>&1 | tee "$work/public-build.log"
```

The wrapper validates all nine dependency source commits before compilation; do not advance the manifest. Official cache downloads need network and sufficient free disk space.

## Source/theorem fidelity check
The original article Wehrmann–Koster, *Efficient total domination and related invariants in torus graphs*, Discrete Applied Mathematics 389 (2026), 106–118, DOI 10.1016/j.dam.2026.03.047 ([primary published text](https://www.sciencedirect.com/science/article/pii/S0166218X26001964)), §6 at lines 502–507 directly identifies the three unresolved cylinder questions on P_m □ C_n for m≥2,n≥3, mentions earlier partial ETD work (Kuziak–Peterin–Yero), and distinguishes them from torus results. Its §1.2 defines ETD1 and all ETkD using exact open-neighbor intersection counts, total-domatic partition equivalent to coupon coloring; §1.3 defines injectivity on every open neighborhood. The actual checked public theorem signatures implement these definitions exactly:
- `CylinderETD.actualCylinder_ETD_classification`: ∃ finite vertex subset S with exactly positive integer k selected open neighbors at every vertex, iff complete parity/divisibility classification; includes ETD1 and extends to every positive k.
- `CylinderDomatic.total_domatic_exact`: IsGreatest k admitting an actual coloring into Fin k that sees every color at each open neighborhood, exact three exceptional cases.
- `CylinderInjective.injective_chromatic_exact`: IsLeast k admitting actual open-neighborhood injectivity, exact formula all m,n.

The graph is defined as the actual Mathlib path graph Cartesian product with the cycle on ZMod n, with exact adjacency bridge; total-domatic and injective extrema are equivalent to source definitions (not ordinary proper coloring or graph-square coloring). The broader torus and signed total Roman problems are not claimed here. Earlier partial ETD cases credited; no outside novelty or peer acceptance asserted.

## Small separately verified examples
Fixed height four, circumference n=5,6,8, respectively (ETD1 existence, total-domatic number, injective chromatic number) = (yes,3,4), (no,3,5), (no,2,4). These were independently verified by exhaustive finite CSP and direct positive witness checks; see the separate illustration audit. Additionally nine literal Lean instantiations against the fresh public checkout objects passed EXIT0, no warnings/errors, as a separate small reviewer check. They illustrate the complete theorem and are not a new research result.
