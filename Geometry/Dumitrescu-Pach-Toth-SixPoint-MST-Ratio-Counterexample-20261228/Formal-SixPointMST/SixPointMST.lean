import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Finset.Max
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic
open scoped BigOperators
set_option maxRecDepth 16384
set_option maxHeartbeats 0
namespace SixPointMST
abbrev V := Fin 6
abbrev E := Fin 15

def px : V → ℤ := ![1,3,5,1,0,2]
def py : V → ℤ := ![0,1,4,4,2,2]
def left : E → V := ![1,4,0,0,0,3,3,1,1,1,2,0,2,2,0]
def right : E → V := ![5,5,1,4,5,4,5,4,2,3,5,3,3,4,2]
def dsq (e : E) : ℤ :=
  (px (left e) - px (right e))^2 + (py (left e) - py (right e))^2
def lo : E → ℕ := ![1414,2000,2236,2236,2236,2236,2236,3162,3605,3605,3605,4000,4000,5385,5656]
def hi : E → ℕ := ![1415,2000,2237,2237,2237,2237,2237,3163,3606,3606,3606,4000,4000,5386,5657]
noncomputable def length (e : E) : ℝ := Real.sqrt (dsq e)
noncomputable def weight (T : Finset E) : ℝ := ∑ e ∈ T, length e

def cross (A : Finset V) (e : E) : Prop :=
  (left e ∈ A ∧ right e ∉ A) ∨ (right e ∈ A ∧ left e ∉ A)

def IsTree (U : Finset V) (T : Finset E) : Prop :=
  U.Nonempty ∧ T.card + 1 = U.card ∧
  (∀ e ∈ T, left e ∈ U ∧ right e ∈ U) ∧
  (∀ A ∈ U.powerset, A.Nonempty → A ≠ U → ∃ e ∈ T, cross A e)

instance (A : Finset V) (e : E) : Decidable (cross A e) := by unfold cross; infer_instance
instance (U : Finset V) (T : Finset E) : Decidable (IsTree U T) := by unfold IsTree; infer_instance

def encode (U : Finset V) : ℕ := ∑ i ∈ U, 2 ^ i.val
def certList : List (Finset E) := [{}, {}, {}, {2}, {}, {14}, {8}, {2,8}, {}, {11}, {9}, {2,9}, {12}, {11,12}, {8,9}, {2,8,9}, {}, {3}, {7}, {2,3}, {13}, {3,13}, {7,8}, {2,3,8}, {5}, {3,5}, {5,7}, {2,3,5}, {5,12}, {3,5,12}, {5,7,8}, {2,3,5,8}, {}, {4}, {0}, {0,2}, {10}, {4,10}, {0,8}, {0,2,8}, {6}, {4,6}, {0,6}, {0,2,6}, {6,10}, {4,6,10}, {0,6,8}, {0,2,6,8}, {1}, {1,3}, {0,1}, {0,1,2}, {1,10}, {1,3,10}, {0,1,8}, {0,1,2,8}, {1,5}, {1,3,5}, {0,1,5}, {0,1,2,5}, {1,5,10}, {1,3,5,10}, {0,1,5,8}, {0,1,2,5,8}]
def chosen (U : Finset V) : Finset E := certList[encode U]?.getD ∅

def full : Finset V := Finset.univ

theorem edge_ordered : ∀ e : E, left e < right e := by decide

theorem edge_complete : ∀ u v : V, u < v → ∃ e : E, left e = u ∧ right e = v := by decide
theorem edge_unique : ∀ e f : E, left e = left f → right e = right f → e = f := by decide

theorem distinct_points : ∀ u v : V, (px u,py u) = (px v,py v) → u = v := by decide

theorem chosen_valid : ∀ U ∈ full.powerset, U.Nonempty → IsTree U (chosen U) := by
  decide

theorem chosen_partition_bound : ∀ U ∈ full.powerset,
    U.Nonempty → U ≠ full →
    (∑ e ∈ chosen U, hi e) + (∑ e ∈ chosen (full \ U), hi e) ≤ 11449 := by
  decide

theorem interval_certificate : ∀ e : E,
    (lo e : ℤ)^2 ≤ 1000000*dsq e ∧ 1000000*dsq e ≤ (hi e : ℤ)^2 := by decide

theorem length_bounds (e : E) : (lo e : ℝ) ≤ 1000*length e ∧ 1000*length e ≤ hi e := by
  have h := interval_certificate e
  have hD : 0 ≤ (dsq e : ℝ) := by
    unfold dsq
    push_cast
    positivity
  have h1 : (lo e : ℝ)^2 ≤ 1000000*(dsq e : ℝ) := by exact_mod_cast h.1
  have h2 : 1000000*(dsq e : ℝ) ≤ (hi e : ℝ)^2 := by exact_mod_cast h.2
  have hs := Real.sq_sqrt hD
  unfold length
  constructor <;> nlinarith [Real.sqrt_nonneg (dsq e : ℝ),show (0:ℝ) ≤ lo e by positivity,show (0:ℝ) ≤ hi e by positivity]

theorem chosen_upper (U : Finset V) (hU : U.Nonempty) (hf : U ≠ full) :
    1000*(weight (chosen U) + weight (chosen (full \ U))) ≤ 11449 := by
  have hcert := chosen_partition_bound U (Finset.mem_powerset.mpr (Finset.subset_univ _)) hU hf
  have h1 (T : Finset E) : 1000*weight T ≤ ∑ e ∈ T, (hi e : ℝ) := by
    unfold weight
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum (fun e _ => (length_bounds e).2)
  have hcast : (∑ e ∈ chosen U, (hi e : ℝ)) + (∑ e ∈ chosen (full \ U), (hi e : ℝ)) ≤ 11449 := by exact_mod_cast hcert
  linarith [h1 (chosen U),h1 (chosen (full \ U))]

def bonus (e : E) : ℤ := if left e = 2 ∨ right e = 2 then 1369 else 0
def discount0 (e : E) : ℤ := if e = 0 then 822 else 0
def discount1 (e : E) : ℤ := if e = 1 then 236 else 0

theorem lo_pointwise : ∀ e : E, (2236:ℤ) - discount0 e - discount1 e + bonus e ≤ lo e := by decide

theorem full_tree_lower (T : Finset E) (hT : IsTree full T) :
    11491 ≤ 1000 * weight T := by
  have hcard : T.card = 5 := by
    have h := hT.2.1
    simp [full] at h
    omega
  have hc : ({2} : Finset V) ∈ full.powerset :=
    Finset.mem_powerset.mpr (Finset.subset_univ _)
  obtain ⟨e,he,hcross⟩ := hT.2.2.2 {2} hc (by simp) (by decide)
  have hinc : left e = 2 ∨ right e = 2 := by
    unfold cross at hcross
    simpa only [Finset.mem_singleton] using (hcross.elim (fun h => Or.inl h.1) (fun h => Or.inr h.1))
  have hb : 1369 ≤ ∑ e ∈ T, bonus e := by
    have h : bonus e ≤ ∑ e ∈ T, bonus e :=
      Finset.single_le_sum (fun i _ => by unfold bonus; split <;> norm_num) he
    simpa [bonus,hinc] using h
  have hd0 : ∑ e ∈ T, discount0 e ≤ 822 := by
    simp [discount0, Finset.sum_ite_eq']
    split <;> norm_num
  have hd1 : ∑ e ∈ T, discount1 e ≤ 236 := by
    simp [discount1, Finset.sum_ite_eq']
    split <;> norm_num
  have h := Finset.sum_le_sum (fun e (_ : e ∈ T) => lo_pointwise e)
  simp only [Finset.sum_add_distrib,Finset.sum_sub_distrib,Finset.sum_const,hcard,nsmul_eq_mul,Nat.cast_ofNat] at h
  have hL : (11491 : ℤ) ≤ ∑ e ∈ T, (lo e : ℤ) := by omega
  have hr : (11491 : ℝ) ≤ ∑ e ∈ T, (lo e : ℝ) := by exact_mod_cast hL
  have h2 : ∑ e ∈ T, (lo e : ℝ) ≤ 1000*weight T := by
    unfold weight
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum (fun e _ => (length_bounds e).1)
  exact hr.trans h2

theorem counterexample (U : Finset V) (hU : U.Nonempty) (hf : U ≠ full)
    (T : Finset E) (hT : IsTree full T) :
    ∃ R B : Finset E, IsTree U R ∧ IsTree (full \ U) B ∧ weight R + weight B < weight T := by
  have hB : (full \ U).Nonempty := by
    by_contra h
    apply hf
    apply Finset.Subset.antisymm (Finset.subset_univ _)
    intro x hx
    by_contra hn
    exact h ⟨x, Finset.mem_sdiff.mpr ⟨hx,hn⟩⟩
  refine ⟨chosen U,chosen (full \ U),chosen_valid U (Finset.mem_powerset.mpr (Finset.subset_univ _)) hU,
    chosen_valid _ (Finset.mem_powerset.mpr (Finset.subset_univ _)) hB,?_⟩
  linarith [chosen_upper U hU hf, full_tree_lower T hT]


def IsMinimum (U : Finset V) (T : Finset E) : Prop :=
  IsTree U T ∧ ∀ S : Finset E, IsTree U S → weight T ≤ weight S

theorem minimum_exists (U : Finset V) (hU : U.Nonempty) :
    ∃ T, IsMinimum U T := by
  classical
  let F : Finset (Finset E) := Finset.univ.powerset.filter (IsTree U)
  have hF : F.Nonempty := by
    refine ⟨chosen U, Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr (Finset.subset_univ _),?_⟩⟩
    exact chosen_valid U (Finset.mem_powerset.mpr (Finset.subset_univ _)) hU
  obtain ⟨T,hT,hm⟩ := Finset.exists_min_image F weight hF
  exact ⟨T,(Finset.mem_filter.mp hT).2,fun S hS => hm S (Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr (Finset.subset_univ _),hS⟩)⟩

theorem actual_MST_counterexample :
    (∃ T, IsMinimum full T) ∧
    ∀ U : Finset V, U.Nonempty → U ≠ full →
      (∃ R, IsMinimum U R) ∧ (∃ B, IsMinimum (full \ U) B) ∧
      ∀ T R B : Finset E, IsMinimum full T → IsMinimum U R →
        IsMinimum (full \ U) B → weight R + weight B < weight T := by
  constructor
  · exact minimum_exists full ⟨0,by simp [full]⟩
  intro U hU hf
  have hB : (full \ U).Nonempty := by
    by_contra h
    apply hf
    apply Finset.Subset.antisymm (Finset.subset_univ _)
    intro x hx
    by_contra hn
    exact h ⟨x, Finset.mem_sdiff.mpr ⟨hx,hn⟩⟩
  refine ⟨minimum_exists U hU,minimum_exists _ hB,?_⟩
  intro T R B hT hR hBB
  obtain ⟨R',B',hR',hB',hs⟩ := counterexample U hU hf T hT.1
  linarith [hR.2 R' hR',hBB.2 B' hB']


theorem ratio_uniform (U : Finset V) (hU : U.Nonempty) (hf : U ≠ full)
    (T R B : Finset E) (hT : IsMinimum full T) (hR : IsMinimum U R)
    (hB : IsMinimum (full \ U) B) :
    (weight R + weight B)/weight T ≤ (11449 : ℝ)/11491 ∧
    (weight R + weight B)/weight T < 1 := by
  have hneed : 0 < weight T := by linarith [full_tree_lower T hT.1]
  have hBc : (full \ U).Nonempty := hB.1.1
  have hupper : 1000*(weight R + weight B) ≤ 11449 := by
    linarith [chosen_upper U hU hf,
    hR.2 _ (chosen_valid U (Finset.mem_powerset.mpr (Finset.subset_univ _)) hU),
    hB.2 _ (chosen_valid _ (Finset.mem_powerset.mpr (Finset.subset_univ _)) hBc)]
  have hratio : (weight R + weight B)/weight T ≤ (11449 : ℝ)/11491 := by
    apply (div_le_iff₀ hneed).mpr
    linarith [full_tree_lower T hT.1]
  exact ⟨hratio,hratio.trans_lt (by norm_num)⟩


end SixPointMST

#print axioms SixPointMST.V
#print axioms SixPointMST.E
#print axioms SixPointMST.px
#print axioms SixPointMST.py
#print axioms SixPointMST.left
#print axioms SixPointMST.right
#print axioms SixPointMST.dsq
#print axioms SixPointMST.lo
#print axioms SixPointMST.hi
#print axioms SixPointMST.length
#print axioms SixPointMST.weight
#print axioms SixPointMST.cross
#print axioms SixPointMST.IsTree
#print axioms SixPointMST.encode
#print axioms SixPointMST.certList
#print axioms SixPointMST.chosen
#print axioms SixPointMST.full
#print axioms SixPointMST.edge_ordered
#print axioms SixPointMST.edge_complete
#print axioms SixPointMST.edge_unique
#print axioms SixPointMST.distinct_points
#print axioms SixPointMST.chosen_valid
#print axioms SixPointMST.chosen_partition_bound
#print axioms SixPointMST.interval_certificate
#print axioms SixPointMST.length_bounds
#print axioms SixPointMST.chosen_upper
#print axioms SixPointMST.bonus
#print axioms SixPointMST.discount0
#print axioms SixPointMST.discount1
#print axioms SixPointMST.lo_pointwise
#print axioms SixPointMST.full_tree_lower
#print axioms SixPointMST.counterexample
#print axioms SixPointMST.IsMinimum
#print axioms SixPointMST.minimum_exists
#print axioms SixPointMST.actual_MST_counterexample
#print axioms SixPointMST.ratio_uniform
