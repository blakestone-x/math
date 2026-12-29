import Iteration
import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Analysis.SpecialFunctions.Exp
namespace OP44
open Finset
open scoped BigOperators
universe u
variable {V:Type u} [DecidableEq V] [Fintype V]
variable {G:SimpleGraph V} [DecidableRel G.Adj] (D:Orientation G) [DecidableRel D.arc]

noncomputable def largeCount (β:ℝ) (n:ℕ):ℕ:=⌈(64/β)*Real.log ((n:ℝ)+1)⌉₊
noncomputable def smallCount (β:ℝ) (L:ℕ):ℕ:=⌈128*(L:ℝ)/(β*Real.log 2)⌉₊

theorem largeCount_bound (β:ℝ) (hβ:0<β) (hβmax:β≤32) (n L:ℕ) (hL:0<L):
    (1-β/32)^(largeCount β n)*((n:ℝ)^2/2)<16*(L:ℝ)^2:=by
  let A:=largeCount β n
  let x:ℝ:=(n:ℝ)+1
  have hx:0<x:=by dsimp [x]; positivity
  have hA:(64/β)*Real.log x≤(A:ℝ):=Nat.le_ceil _
  have hmul:2*Real.log x≤(β/32)*(A:ℝ):=by
    calc
      _ = (β/32)*((64/β)*Real.log x) := by field_simp; ring
      _ ≤ _ := mul_le_mul_of_nonneg_left hA (by positivity)
  have hc:0≤1-β/32:=by linarith
  have hcExp:1-β/32≤Real.exp (-(β/32)):=by
    linarith [Real.add_one_le_exp (-(β/32))]
  have hpow:(1-β/32)^A≤1/x^2:=by
    calc
      _≤(Real.exp (-(β/32)))^A:=pow_le_pow_left₀ hc hcExp _
      _=Real.exp (-(β/32)*(A:ℝ)):=by rw [mul_comm (-(β/32)) (A:ℝ),Real.exp_nat_mul]
      _≤Real.exp (-(2*Real.log x)):=Real.exp_le_exp.mpr (by linarith)
      _=1/x^2:=by
        rw [show -(2*Real.log x)=-(Real.log x+Real.log x) by ring,Real.exp_neg,Real.exp_add,Real.exp_log hx]
        simp [pow_two,one_div]
  have hn0:0≤(n:ℝ):=Nat.cast_nonneg _
  have hR:(1-β/32)^A*((n:ℝ)^2/2)≤(1:ℝ)/2:=by
    calc
      _≤(1/x^2)*((n:ℝ)^2/2):=mul_le_mul_of_nonneg_right hpow (by positivity)
      _≤_ := by
        have hs:0<x^2:=by positivity
        rw [div_mul_eq_mul_div] 
        apply (div_le_iff₀ hs).2
        dsimp [x]
        nlinarith
  have hLr:1≤(L:ℝ):=by exact_mod_cast (show 1≤L by omega)
  change (1-β/32)^A*((n:ℝ)^2/2)<16*(L:ℝ)^2
  exact hR.trans_lt (by nlinarith)

theorem smallCount_bound (β:ℝ) (hβ:0<β) (L:ℕ):
    32*(L:ℝ)^2≤(smallCount β L:ℝ)*(β*Real.log 2*(L:ℝ)/4):=by
  have hlog:0<Real.log 2:=Real.log_pos (by norm_num)
  have hB:128*(L:ℝ)/(β*Real.log 2)≤(smallCount β L:ℝ):=Nat.le_ceil _
  calc
    _ = (128*(L:ℝ)/(β*Real.log 2))*(β*Real.log 2*(L:ℝ)/4) := by field_simp; ring
    _ ≤ _ := mul_le_mul_of_nonneg_right hB (by positivity)

theorem deterministic_log_bound (L:ℕ) (hL:0<L) (β:ℝ) (hβ:0<β) (hβmax:β≤32)
    (hprop:PairConflictProperty (G:=G) L β):
    ∃ S:Finset V,locDom D S∧S.card≤
      largeCount β (Fintype.card V)+smallCount β L+3*L+1:=
  graph_deterministic_bound D L _ _ hL β hβ.le hβmax hprop
    (largeCount_bound β hβ hβmax _ L hL) (smallCount_bound β hβ L)

omit [DecidableRel G.Adj] in theorem coding_lower (S:Finset V) (h:locDom D S):
    Fintype.card V-S.card≤2^S.card-1:=by
  let U:=outside S
  have hMaps:Set.MapsTo (trace D S) (U:Set V) ((S.powerset.erase ∅:Finset (Finset V)):Set (Finset V)):=by
    intro v hv
    have hu:v∉S:=(mem_sdiff.mp hv).2
    exact mem_erase.mpr ⟨(h.2 v hu).ne_empty,mem_powerset.mpr (filter_subset _ _)⟩
  have hInj:Set.InjOn (trace D S) (U:Set V):=by
    intro u hu v hv he
    by_contra hne
    exact h.1 u v (mem_sdiff.mp hu).2 (mem_sdiff.mp hv).2 hne he
  have hcard:=card_le_card_of_injOn (s:=U) (t:=S.powerset.erase ∅) (trace D S) hMaps hInj
  rw [card_erase_of_mem (empty_mem_powerset _),card_powerset] at hcard
  unfold U outside at hcard
  rw [card_sdiff_of_subset (subset_univ _),card_univ] at hcard
  exact hcard

end OP44

#print axioms OP44.largeCount_bound
#print axioms OP44.smallCount_bound
#print axioms OP44.deterministic_log_bound
#print axioms OP44.coding_lower
