# Nine-direction symmetric no-Kuhn counterexample: actual Lean4.30 author PASS

Status: all 13 modules compiled actual exit0, 2026-12-25 09:16 UTC. Exact source freezes below; 243264 source bytes, 13 local .olean objects, 96 explicit #print axioms reports and all use only standard Lean axioms propext, Classical.choice, Quot.sound (or a subset). No sorry, native_decide, novel axioms, hidden numerical assumptions, or external conjecture code. Independent fresh replay and public source build pending. Author used only one compiler process at a time.

## Actual final theorem and scope

`LX9.symmetric_no_Kuhn_counterexample` is an actual real-geometric formal theorem:
- explicit 44-integer-halfspace body K in Point = ℝ×ℝ×ℝ, compact, convex, symmetric, nonempty topological interior;
- for every real point p, there exists an integer coordinate triple z with p-castZ z∈K (actual full ℤ³ covering);
- for every three integer vectors a,b,c with absolute integer determinant 1, it is false that each of the six Kuhn-step tetrahedral vertex sets has a containing real translate in K. By convexity equivalently no full containing simplex family.

This directly formally refutes the necessary symmetric covering assertions of Lian–Xue arXiv2606.14584v1 Conjectures6.1/6.3. The manuscript's general ordinary-minimal symmetric subbody lemma (and v1 Conj1.4 deduction) remains prose-verified, NOT Lean formalized. The formal K is the intersection of the listed 44 symmetric supporting halfspaces including coordinate bounds. These are the valid integer supporting rows for the manuscript's convex hull with added coordinate bounds; the equality of this formal polyhedron to that convex hull is not formalized or needed. The formal statement independently constructs the halfspace body and proves coverage and impossibility, not merely conditional on hull equivalence or an external periodic degree theorem. Point uses product topology and real vector operations; integer triples are standard lattice coordinates; determinant±1 is exactly the basis condition. We have not imported external Formal Conjectures code.

Mathematical release exact reviewed source: ../manuscript.md SHA536c5233496b2577fa4b022aec42098d61ef77253c631cf675a06f0b94b2ece1. This includes distinct direct image-chain proof (Xue general chain criterion prior expressly credited), exact integer checker, and minimality lemma. The new Lean proof instead uses a completely separate explicit closed-cube Farkas certificate. A non-proof numerical LP and polyhedron splitting algorithm discovered candidate rational implication weights; Lean checks every weight, equality, sign, and inequality exactly, so correctness does not depend on solver accuracy, geometry heuristic, or floating-point arithmetic.

## Module map and exact source manifest

Compile the supplied source files in this order.

- LX9LinearCert.lean
- LX9Base.lean
- LX9Leaves0.lean
- LX9Leaves1.lean
- LX9Leaves2.lean
- LX9Leaves3.lean
- LX9Leaves4.lean
- LX9Leaves5.lean
- LX9Leaves6.lean
- LX9Leaves7.lean
- LX9CoverTree.lean
- LX9Directions.lean
- LX9Counterexample.lean

- LX9LinearCert: soundness of nonnegative integer linear combinations with positive denominator, verified arbitrary real points, row translation, leaf and closed split nodes.
- LX9Base: 44 supporting halfspaces and 6 closed unit cube inequalities.
- LX9Leaves0…7: 79 actual leaf proofs, 44 implications per leaf = 3476 concrete certificates with kernel decide. 
- LX9CoverTree: 78 closed split nodes and actual `cover_cube` for every point satisfying cube constraints, includes all boundaries; no topological degree or genericity needed.
- LX9Directions: symmetric rows, actual real-point differences imply exact short-direction bound, finite lattice coordinates in 19-element signed list including zero, exact Fin3×Fin3×Fin5 search, all Fin19³ basis choices rejected by appropriate forbidden tetrahedron embedding (19 separately kernel-decided cases).
- LX9Counterexample: all-real floor-remainder covering, body compact/convex/symmetric/nonempty interior; actual translation Farkas inequalities for both forbidden tetrahedra; final `no_Kuhn` and `symmetric_no_Kuhn_counterexample`.

Exact author source hashes/byte counts:
```
1287 LX9Base.lean
  8972 LX9Counterexample.lean
 26466 LX9CoverTree.lean
  7628 LX9Directions.lean
 24690 LX9Leaves0.lean
 23757 LX9Leaves1.lean
 25140 LX9Leaves2.lean
 25350 LX9Leaves3.lean
 24198 LX9Leaves4.lean
 24376 LX9Leaves5.lean
 25258 LX9Leaves6.lean
 20499 LX9Leaves7.lean
  5643 LX9LinearCert.lean
243264 total
c18cabacaf62645297b46ab5ef243178a41f29b39566d23599f41fc2e90e604c  LX9Base.lean
dbf69e04f97e6b020cde9ea2cd6b81ed3e89fb5266178e9ab43d7b460d7312c9  LX9Counterexample.lean
cc86a0ab30ae0beaa3104ddc044bd7f41bee9fbb70269140191ec13f09fc04fc  LX9CoverTree.lean
3d19ebe9fb69894fc6b531ea4ce8985a72e14d08e8dcf6e5de955511ee8a0b46  LX9Directions.lean
7fca28f0cef42a6a65c6dc41ffb7799fdc7d6b21200aababd301c4fb8f9b427c  LX9Leaves0.lean
413aef92f9cf0141dd7539f3b4716d36da045ae5003d31f7f36eae22c8ae860e  LX9Leaves1.lean
027a4ddbafac1f376650a911336b919103c05b069f34650b49c83a3d4c85cd94  LX9Leaves2.lean
b7bc3cdad1e5edea89af7c547065ee3371ffb4ac4daaa01784bcd00f4b175d7b  LX9Leaves3.lean
72a10acdbdd5b16b3a2df33e77cb2a87f77c5a046d8c8a01366909cf8f9796d7  LX9Leaves4.lean
06e4e43a6e7ec2fa34021432339935c3043f0355810a8a5952d9b06df5013f83  LX9Leaves5.lean
4498e6bc932f2f9dcbcd13972dfee9f31560cdf56a0ba611f8f8ac0f90466914  LX9Leaves6.lean
6eb3ed0d74b2029bcdcdc2594426aa3b3e79212b3c20dc6db7b46b86ba51d095  LX9Leaves7.lean
f910f4cdbf93fcad51d69241fb54cb3173333cf973c2b57776fdc7d848fb1598  LX9LinearCert.lean
96
13
```

## Build pins and replay

Lean version 4.30.0-rc1; commit 714601baf118066cbf3f282361339c6d06665b2a.
Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2, dependencies pinned exactly as FPT modern formal and previous LX104: Cli f7d0ca7c926cdde0562af20394dd25d028b839a5; LeanSearchClient c5d5b8fe6e5158def25cd28eb94e4141ad97c843; Qq 7aa86cb20b8458748dc24d55dab2d7ea01161057; aesop f74c7555aaa94eadd7b7bff9170f7983f92aac21; batteries bf597c77bf9b8e66720d724928207f5911533113; importGraph 4411c5f89c797401c609b3a946c8874569e69731; plausible 264309b5c0c10e569025a53ab6440a45c03133e4; proofwidgets 82d457fb3bdd9efadbae06608ff337d689efdddf.

Author exact sources compiled serially in /path/to/author-proof-source with pinned binary and shared Mathlib dependency cache from /path/to/pinned-dependencies/.lake/packages, no prior proof objects outside this isolated directory. Direct author command:
```bash
set -euo pipefail
w=/path/to/working-directory
p="$PWD"
export PATH="$w/lean-4.30.0-rc1-linux/bin:$PATH"
lp="$p"
for d in "$w"/simplex-pegden-cold/.lake/packages/*/.lake/build/lib/lean; do lp="$lp:$d"; done
export LEAN_PATH="$lp"
for f in LX9LinearCert LX9Base LX9Leaves{0..7} LX9CoverTree LX9Directions LX9Counterexample; do
  lean -j1 --root="$p" -o "$f.olean" "$f.lean"
done
```

Reusable wrapper sources: build.sh, Check.lean, lean-toolchain, and lakefile.toml. The independent replay is documented separately. The wrapper verifies 9 Git pins, Lean version, copies exact sources to new temporary directory, serially builds all 13 from zero proof objects and executes actual independent importer (modern module syntax).
With the pinned Mathlib dependencies already built, run:
```bash
LX9_DEPS=/path/to/cache/.lake/packages LEAN_BIN=/path/to/lean bash build.sh
```
For a fresh mathlib project, use the supplied toolchain/lakefile, obtain exact dependency pins (same Mathlib commit and its manifest) and compiled Mathlib cache (lake update, lake exe cache get), then use wrapper. Wrapper intentionally stops when a dependency revision differs. It does not silently fall back to old local proof objects. Independent source replay should use fresh separate directory and one active compiler at a time. Do not claim clean public build until actual public sources replay.

## Author axiom reports (96)

```
'LX9.K_compact' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.K_convex' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.K_interior_nonempty' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.K_symmetric' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.U1_forbidden' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.U2_forbidden' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.checkRows_sound' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.cover_all' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.cover_cube' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.cover_leaf' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.cover_node' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.goodCert_sound' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf0' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf1' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf10' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf11' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf12' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf13' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf14' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf15' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf16' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf17' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf18' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf19' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf2' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf20' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf21' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf22' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf23' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf24' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf25' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf26' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf27' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf28' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf29' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf3' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf30' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf31' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf32' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf33' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf34' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf35' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf36' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf37' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf38' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf39' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf4' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf40' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf41' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf42' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf43' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf44' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf45' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf46' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf47' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf48' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf49' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf5' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf50' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf51' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf52' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf53' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf54' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf55' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf56' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf57' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf58' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf59' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf6' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf60' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf61' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf62' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf63' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf64' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf65' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf66' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf67' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf68' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf69' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf7' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf70' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf71' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf72' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf73' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf74' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf75' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf76' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf77' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf78' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf8' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.leaf9' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.no_Kuhn' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.reject_table' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.short_of_pair' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.short_table' depends on axioms: [propext, Quot.sound]
'LX9.symmetric_no_Kuhn_counterexample' depends on axioms: [propext, Classical.choice, Quot.sound]
```
