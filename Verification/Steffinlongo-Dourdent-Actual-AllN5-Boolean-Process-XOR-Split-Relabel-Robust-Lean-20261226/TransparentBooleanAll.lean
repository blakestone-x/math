import TransparentBoolean
import TransparentBooleanSplit
namespace TransparentBooleanAll
open TransparentBooleanSplit
abbrev NoGlobalPast {I : Type*} (w : Configuration I → Configuration I) : Prop :=
  ∀ i : I, ∃ k : I, k ≠ i ∧ ∃ x y : Configuration I,
    x k ≠ y k ∧ (∀ j ≠ k, x j = y j) ∧ w x i ≠ w y i

abbrev Transparent {I : Type*} (w : Configuration I → Configuration I) : Prop :=
  ∃ i : I, ∀ a b : Configuration I,
    a i ≠ b i → (∀ j ≠ i, a j = b j) → w a i = true → w a = w b

theorem all_n (n : ℕ) (hn : 5 ≤ n) :
    ∃ w : Configuration (Fin n) → Configuration (Fin n),
      Consistent w ∧ Robust w ∧ NoGlobalPast w ∧
      (∀ out inp : Fin n → Bool ≃ Bool,
        Consistent (relabel out inp w) ∧ Robust (relabel out inp w) ∧
        NoGlobalPast (relabel out inp w) ∧ ¬ Transparent (relabel out inp w)) := by
  have hbase : ∃ w : Configuration (Fin 5) → Configuration (Fin 5),
      Consistent w ∧ Robust w :=
    ⟨TransparentBoolean.base, TransparentBoolean.base_consistent, TransparentBoolean.base_robust⟩
  have hh : n-5+5=n := Nat.sub_add_cancel hn
  have hsize := all_larger hbase (n-5)
  rw [hh] at hsize
  obtain ⟨w,hc,hr⟩ := hsize
  refine ⟨w,hc,hr,actual_no_global_past w hc hr,?_⟩
  intro out inp
  have hrc := relabel_consistent out inp w hc
  have hrr := relabel_robust out inp w hr
  exact ⟨hrc,hrr,actual_no_global_past _ hrc hrr,not_transparent _ hrr⟩

#print axioms all_n
end TransparentBooleanAll
