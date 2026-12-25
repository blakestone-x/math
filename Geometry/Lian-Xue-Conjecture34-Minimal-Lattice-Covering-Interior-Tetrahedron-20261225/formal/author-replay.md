# Lian–Xue index-104 counterexample: actual Lean 4.30 full author verification

Status: PASS all three modules with actual exit0, 2026-12-25 08:44 UTC. The final theorem `LX104.counterexample_LX34` is the **complete mathematical counterexample**, not merely finite search or a conditional wrapper: a compact convex body H with nonempty interior, a discrete additive subgroup spanning ambient RTriple over ℝ, actual all-real-point covering, inclusion-minimality among all closed convex covering subsets, an explicit finite lattice tetrahedron with nonempty interior, and its entire translate contained in interior H. RTriple is ℝ×ℝ×ℝ with its actual product topology and real vector structure, equivalent to Euclidean 3-space. The tetrahedron vertices are the four-element range of the explicit list [0,p1−p0,p2−p0,p3−p0], whose hull is Q. This is exactly the negation of the geometric assertion of Lian–Xue arXiv2606.14584v3 Conj3.4 / v1 Conj3.3, not a theorem about a finite discretization. The theorem is independently authored, no source code borrowed from Google DeepMind FormalConjectures issue/PR.

Mathematical source (dual internal audits previously): Lian-Xue-Conjecture34-Minimal-Lattice-Covering-Interior-Tetrahedron-Index104-Audited-Public-Release-v2-20261225.md (SHA428dededc5a6f19e7c9e3847c08953cdb642cddc26668152821c5d17683b8278). Priority provisional; no external submission or PR.

## Exact source manifest (compile in listed order)

- LianXue104.lean: LianXue104-Lean430-Verified-20261225.lean, 10547 B, SHA256 b207146525cdd6a314acc836711668f591f3665c33943818f983708381239161
- LianXue104Minimality.lean: LianXue104Minimality-Lean430-Verified-20261225.lean, 7169 B, SHA256 badf8276a434e792e4e069d0421b2d717a3ddab42ec6442023a5a3eb60224723
- LianXue104Counterexample.lean: LianXue104Counterexample-Lean430-Verified-20261225.lean, 9222 B, SHA256 5ca761840f5957fb7200928494d53134ce01153a00830ab911dc2b70e1bb8996

All three compiled in isolated exact directory [local compiler path] using pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. No native_decide, sorry or declared axioms. Kernel decide on explicit finite 104-row table and fixed exact tetrahedron arithmetic. Analytic coverage of exceptions and all real points, closure of forced open sets, topology and actual compact convex geometry checked. The only warnings are unused positive lower-bound assumptions in forced_open (stronger than needed); they are genuine assumptions and not missing proofs. 
Dependency cache from [local compiler path], pinned as in FPT modern formal subtree. Compiler serialized. Rebuild in fresh directory containing exact three sources:
```bash
set -euo pipefail
w=[local compiler root]
p="$PWD"
export PATH="$w/lean-4.30.0-rc1-linux/bin:$PATH"
lp="$p"
for d in "$w"/simplex-pegden-cold/.lake/packages/*/.lake/build/lib/lean; do lp="$lp:$d"; done
export LEAN_PATH="$lp"
for f in LianXue104 LianXue104Minimality LianXue104Counterexample; do
  lean -j1 --root="$p" -o "$f.olean" "$f.lean"
done
```

Independent fresh source replay pending; author compiler released. Public package build should preserve exact three files and dependency pin, avoid claiming public build until actual public replay. No license ambiguity or external contributor code.

## Author output (18 explicit kernel axiom reports, standard axioms only)
```
10547 LianXue104.lean
 9222 LianXue104Counterexample.lean
 7169 LianXue104Minimality.lean
26938 total
b207146525cdd6a314acc836711668f591f3665c33943818f983708381239161  LianXue104.lean
5ca761840f5957fb7200928494d53134ce01153a00830ab911dc2b70e1bb8996  LianXue104Counterexample.lean
badf8276a434e792e4e069d0421b2d717a3ddab42ec6442023a5a3eb60224723  LianXue104Minimality.lean
-rw-r--r-- 1 agent agent 91K Dec 25 02:42 LianXue104.olean
-rw-r--r-- 1 agent agent 93K Dec 25 02:44 LianXue104Counterexample.olean
-rw-r--r-- 1 agent agent 34K Dec 25 02:43 LianXue104Minimality.olean
'LX104.whole_table_cert' depends on axioms: [propext, Quot.sound]
'LX104.cover_fraction' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.cover_H' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.forced_residue_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.tetrahedron_arithmetic' depends on axioms: [propext]
'LX104.tetrahedron_strict' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.H_closed' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.H_convex' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.H_compact' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.lattice_discrete' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.lattice_full_rank' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.Q_full_dim' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.shifted_Q_inside' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.counterexample_LX34' depends on axioms: [propext, Classical.choice, Quot.sound]
LianXue104Minimality.lean:45:29: warning: unused variable `ha0`

Note: This linter can be disabled with `set_option linter.unusedVariables false`
LianXue104Minimality.lean:46:5: warning: unused variable `hb0`

Note: This linter can be disabled with `set_option linter.unusedVariables false`
LianXue104Minimality.lean:46:29: warning: unused variable `hc0`

Note: This linter can be disabled with `set_option linter.unusedVariables false`
'LX104.root_res_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.forced_open' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.forced_closed' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.H_minimal' depends on axioms: [propext, Classical.choice, Quot.sound]
a090f46da78e9af11fee348cd7ee47bf8dd219d2
Lean (version 4.30.0-rc1, x86_64-unknown-linux-gnu, commit 714601baf118066cbf3f282361339c6d06665b2a, Release)
```
