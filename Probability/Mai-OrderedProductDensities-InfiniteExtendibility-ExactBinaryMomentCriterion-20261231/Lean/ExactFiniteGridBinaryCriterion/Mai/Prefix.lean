import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic
open scoped BigOperators
namespace Mai
variable {d N : ℕ}

def preSet (k : ℕ) : Finset (Fin d) := Finset.univ.filter (fun r=>r.val<k)

theorem prefix_card (k : ℕ) (hk : k≤d) : (preSet (d:=d) k).card=k := by
  let incl : Fin k ↪ Fin d := ⟨fun i=>⟨i.val,lt_of_lt_of_le i.isLt hk⟩,fun i j h=>Fin.ext (congrArg (@Fin.val d) h)⟩
  have h : preSet (d:=d) k=Finset.univ.map incl := by
    ext r
    simp only [preSet,Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_map]
    constructor
    · intro hr
      exact ⟨⟨r.val,hr⟩,rfl⟩
    · rintro ⟨s,rfl⟩
      exact s.isLt
  rw [h,Finset.card_map,Finset.card_univ,Fintype.card_fin]

theorem monotone_cut_prefix (f : Fin d→Fin (N+1)) (hf : Monotone f) (j : Fin N) :
    ∃ k≤d,∀ r, f r≤j.castSucc ↔ r.val<k := by
  classical
  by_cases h : ∃ r, ¬ f r≤j.castSucc
  · let S := Finset.univ.filter (fun r : Fin d=>¬ f r≤j.castSucc)
    have hs : S.Nonempty := by obtain ⟨r,hr⟩:=h; exact ⟨r,by exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,hr⟩⟩
    let r0 := S.min' hs
    have hr0 : r0∈S := Finset.min'_mem _ _
    have h0 : ¬f r0≤j.castSucc := (Finset.mem_filter.mp hr0).2
    refine ⟨r0.val,r0.isLt.le,fun r=>?_⟩
    constructor
    · intro hr
      by_contra! hn
      exact h0 (le_trans (hf hn) hr)
    · intro hr
      by_contra! hn
      have hmem : r∈S := by exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,not_le_of_gt hn⟩
      have hle : r0≤r := Finset.min'_le _ _ hmem
      exact (not_le_of_gt hr) hle
  · refine ⟨d,le_refl _,fun r=>⟨fun _=>r.isLt,fun _=>?_⟩⟩
    exact not_not.mp (fun hn=>h ⟨r,hn⟩)

def cutProduct (a b : ℝ) (k : ℕ) : ℝ :=
  ∏ r : Fin d, if r.val<k then a else b

theorem cutProduct_eq (a b : ℝ) (k : ℕ) (hk : k≤d) :
    cutProduct (d:=d) a b k=a^k*b^(d-k) := by
  classical
  rw [cutProduct,←Finset.prod_filter_mul_prod_filter_not (p:=fun r : Fin d=>r.val<k) (s:=Finset.univ)]
  congr 1
  · rw [Finset.prod_eq_pow_card (b:=a)]
    · exact congrArg (a^·) (prefix_card (d:=d) k hk)
    · intro r hr; simp [(Finset.mem_filter.mp hr).2]
  · rw [Finset.prod_eq_pow_card (b:=b)]
    · have hc := Finset.card_filter_add_card_filter_not (s:=(Finset.univ : Finset (Fin d))) (p:=fun r=>r.val<k)
      rw [show (Finset.univ.filter fun r : Fin d=>r.val<k).card=k from prefix_card k hk,
        Finset.card_univ,Fintype.card_fin] at hc
      congr 1; omega
    · intro r hr; simp [(Finset.mem_filter.mp hr).2]

end Mai

#print axioms Mai.preSet
#print axioms Mai.prefix_card
#print axioms Mai.monotone_cut_prefix
#print axioms Mai.cutProduct
#print axioms Mai.cutProduct_eq
