# Independent exact Lean replay: Lian–Xue Conjecture 3.4 complete index-104 counterexample

December 25, 2026. Recovery4 independent proof source replay. All three exact source modules and modern standalone import actually compiled and exited 0. Fresh directory [local compiler path], no previous theorem objects reused. Exact sources obtained from frozen author notes named in author manifest Lian-Xue-Conjecture34-Full-Counterexample-Lean430-Author-PASS-Manifest-20261225.md, checked byte hashes independently. All source modules free of standalone sorry, admit, axiom, native_decide tokens. Pinned official Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2, with same dependency cache previously verified against exact FPT dependency lock (public prior receipt). Source files 10,547 + 7,169 + 9,222 bytes, exact hashes below.

Exact invocation in fresh proof source directory; dependency objects prebuilt, no author proof objects on LEAN_PATH:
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
  test -s "$f.olean"
done
cat > LXIndependentImport.lean <<'EOF'
module
public import LianXue104Counterexample
#check LX104.counterexample_LX34
#print axioms LX104.counterexample_LX34
EOF
lean -j1 --root="$p" LXIndependentImport.lean
```
All 3 compiled cleanly (warnings only unused variables ha0 hb0 hc0), 18 source axiom reports plus one standalone importer axiom report use only subsets of propext, Classical.choice, Quot.sound. No new axioms. The standalone importer prints the actual proposition: compact convex H, nonempty interior, discrete topology on additive subgroup lattice, span over ℝ equals entire RTriple, every real point lies in a translate, every closed convex covering subset equals H, all four explicit tetrahedron vertices in lattice, Q interior nonempty, and entire translated Q lies within H interior. Inspecting definitions confirms Q is convexHull of range of explicit four vertices; RTriple is actual ℝ×ℝ×ℝ. Thus an actual geometric counterexample, not a finite-model certificate only. The lattice definition is a genuine AddSubgroup, not a mere set. Independence here means separate rebuild on pinned installed dependency cache; no claim of public-commit checkout until publicly released and rebuilt.

Actual full log and exact object hashes, plus first definition lines for scope inspection:
9b4a4cefe4829b648adad21bde974b2b72f2ff76a1175f980edf8b5f1ab13db1  replay.log
Fri Dec 25 08:45:34 UTC 2026
Lean (version 4.30.0-rc1, x86_64-unknown-linux-gnu, commit 714601baf118066cbf3f282361339c6d06665b2a, Release)
a090f46da78e9af11fee348cd7ee47bf8dd219d2
BEGIN LianXue104 Fri Dec 25 08:45:34 UTC 2026
'LX104.whole_table_cert' depends on axioms: [propext, Quot.sound]
'LX104.cover_fraction' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.cover_H' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.forced_residue_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.tetrahedron_arithmetic' depends on axioms: [propext]
'LX104.tetrahedron_strict' depends on axioms: [propext, Classical.choice, Quot.sound]
PASS LianXue104 Fri Dec 25 08:45:53 UTC 2026
BEGIN LianXue104Minimality Fri Dec 25 08:45:53 UTC 2026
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
PASS LianXue104Minimality Fri Dec 25 08:45:59 UTC 2026
BEGIN LianXue104Counterexample Fri Dec 25 08:45:59 UTC 2026
'LX104.H_closed' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.H_convex' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.H_compact' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.lattice_discrete' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.lattice_full_rank' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.Q_full_dim' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.shifted_Q_inside' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX104.counterexample_LX34' depends on axioms: [propext, Classical.choice, Quot.sound]
PASS LianXue104Counterexample Fri Dec 25 08:46:05 UTC 2026
LX104.counterexample_LX34 :
  IsCompact LX104.H ∧
    Convex ℝ LX104.H ∧
      (interior LX104.H).Nonempty ∧
        DiscreteTopology ↥LX104.lattice ∧
          Submodule.span ℝ ↑LX104.lattice = ⊤ ∧
            (∀ (p : LX104.RTriple), ∃ h ∈ LX104.H, ∃ l ∈ ↑LX104.lattice, p = h + l) ∧
              (∀ C ⊆ LX104.H,
                  IsClosed C →
                    Convex ℝ C → (∀ (p : LX104.RTriple), ∃ h ∈ C, ∃ l ∈ ↑LX104.lattice, p = h + l) → C = LX104.H) ∧
                (∀ (i : Fin 4), LX104.vertices i ∈ LX104.lattice) ∧
                  (interior LX104.Q).Nonempty ∧ ∀ q ∈ LX104.Q, LX104.shift + q ∈ interior LX104.H
'LX104.counterexample_LX34' depends on axioms: [propext, Classical.choice, Quot.sound]
IMPORT_PASS Fri Dec 25 08:46:06 UTC 2026
a5b723a7afcad31a7ba16aeb7ea01287ffcb84b558bdf9c744bba2c8c11514f8  LXIndependentImport.lean
b207146525cdd6a314acc836711668f591f3665c33943818f983708381239161  LianXue104.lean
5ca761840f5957fb7200928494d53134ce01153a00830ab911dc2b70e1bb8996  LianXue104Counterexample.lean
badf8276a434e792e4e069d0421b2d717a3ddab42ec6442023a5a3eb60224723  LianXue104Minimality.lean
9215e5397522d4524c0096d741bdaad3e2f5f57dedd614d00e6483f1f584e1db  LianXue104.olean
ee03f27f3cbfa111af5352f080932c00d4349db9d8305aef2bb67bba36a435f3  LianXue104Counterexample.olean
9bffb09f48ca6f39e5075f3f649a701c17d9c37c6fa0752570803c0ba76bec0a  LianXue104Minimality.olean
module

public import LianXue104Minimality
public import Mathlib.Analysis.Convex.Hull
public import Mathlib.Analysis.Convex.Topology
public import Mathlib.LinearAlgebra.AffineSpace.AffineEquiv
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.Module.Basic
public import Mathlib.Topology.Order.Compact
public import Mathlib.Analysis.Normed.Group.Real

@[expose] public section

namespace LX104

open Set
noncomputable section
open scoped BigOperators Topology

def ell (a b c : ℝ) : RTriple→ₗ[ℝ]ℝ where
  toFun p := a*p.1+b*p.2.1+c*p.2.2
  map_add' x y := by simp; ring
  map_smul' r x := by simp; ring

theorem ell_continuous (a b c : ℝ) : Continuous (ell a b c) := by
  change Continuous (fun p : RTriple=>a*p.1+b*p.2.1+c*p.2.2)
  fun_prop

def normals : Fin 7→RTriple := ![(1,0,0),(0,1,0),(0,0,1),(1,1,0),(1,0,1),(0,1,1),(1,1,1)]
def lo : Fin 7→ℝ := ![0,0,0,1,1,1,2]
def hi : Fin 7→ℝ := ![9,9,9,10,10,10,11]
def row (i : Fin 7) := ell (normals i).1 (normals i).2.1 (normals i).2.2

theorem H_eq_rows : H=⋂ i : Fin 7,(row i) ⁻¹' Icc (lo i) (hi i) := by
  ext p
  simp only [H,mem_setOf_eq,mem_iInter,mem_preimage,mem_Icc]
  rw [Fin.forall_fin_succ]
  repeat rw [Fin.forall_fin_succ]
  simp [insideH,row,ell,normals,lo,hi]
  tauto

theorem H_closed : IsClosed H := by
  rw [H_eq_rows]
  exact isClosed_iInter fun i=>isClosed_Icc.preimage (ell_continuous _ _ _)

theorem H_convex : Convex ℝ H := by
  rw [H_eq_rows]
  exact convex_iInter fun i=>(convex_Icc _ _).linear_preimage (row i)

theorem H_compact : IsCompact H := by
  have h : IsCompact (Icc (0:ℝ) 9 ×ˢ (Icc (0:ℝ) 9 ×ˢ Icc (0:ℝ) 9)) :=
    isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)
  apply h.of_isClosed_subset H_closed
  intro x hx
  obtain ⟨h0,h1,h2,h3,h4,h5,_,_,_,_,_,_,_,_⟩:=hx
  exact ⟨⟨h0,h1⟩,⟨h2,h3⟩,⟨h4,h5⟩⟩

def Hstrict : Set RTriple := {p | strictH p.1 p.2.1 p.2.2}

theorem Hstrict_eq_rows : Hstrict=⋂ i : Fin 7,(row i) ⁻¹' Ioo (lo i) (hi i) := by
  ext p
  simp only [Hstrict,mem_setOf_eq,mem_iInter,mem_preimage,mem_Ioo]
  repeat rw [Fin.forall_fin_succ]
  simp [strictH,row,ell,normals,lo,hi]
  tauto

theorem Hstrict_open : IsOpen Hstrict := by
  rw [Hstrict_eq_rows]
  exact isOpen_iInter_of_finite fun i=>isOpen_Ioo.preimage (ell_continuous _ _ _)

