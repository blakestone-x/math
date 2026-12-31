import Mai.Main
import Mathlib.Data.Fin.Tuple.Sort
open scoped BigOperators
namespace Mai
variable {d N : ℕ}

noncomputable def sortedProduct (g : Fin d→Fin (N+1)→ℝ) (f : Fin d→Fin (N+1)) : ℝ :=
  orderProduct g (f ∘ Tuple.sort f)

def SymmetricCP (g : Fin d→Fin (N+1)→ℝ) : Prop :=
  ∃ (T : Type) (_ : Fintype T) (w : T→ℝ) (z : T→Fin (N+1)→ℝ),
    (∀ s,0≤w s) ∧ (∀ s i,0≤z s i) ∧
    ∀ f : Fin d→Fin (N+1),
      ∑ s,w s*(∏ r,z s (f r))=sortedProduct g f

theorem CP_iff_symmetric (g : Fin d→Fin (N+1)→ℝ) :
    FiniteCP g ↔ SymmetricCP g := by
  constructor
  · rintro ⟨T,inst,w,z,hw,hz,he⟩
    refine ⟨T,inst,w,z,hw,hz,?_⟩
    intro f
    rw [sortedProduct,←he _ (Tuple.monotone_sort f)]
    apply Finset.sum_congr rfl
    intro s hs
    congr 1
    exact (Equiv.prod_comp (Tuple.sort f) (z s ∘ f)).symm
  · rintro ⟨T,inst,w,z,hw,hz,he⟩
    refine ⟨T,inst,w,z,hw,hz,?_⟩
    intro f hf
    rw [he,sortedProduct,(Tuple.sort_eq_refl_iff_monotone).mpr hf]
    rfl

theorem symmetric_grid_binary_iff (g : Fin d→Fin (N+1)→ℝ) (hg : ∀ r i,0<g r i) :
    SymmetricCP g ↔ ∀ j : Fin N,BinaryMoment d (rawMoment g j.castSucc j.succ) :=
  (CP_iff_symmetric g).symm.trans (finite_ordered_grid_iff_adjacent_binary g hg)

end Mai

#print axioms Mai.sortedProduct
#print axioms Mai.SymmetricCP
#print axioms Mai.CP_iff_symmetric
#print axioms Mai.symmetric_grid_binary_iff
