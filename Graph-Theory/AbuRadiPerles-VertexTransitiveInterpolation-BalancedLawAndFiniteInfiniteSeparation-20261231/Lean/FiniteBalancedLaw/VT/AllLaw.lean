import VT.RealFeasible

open scoped BigOperators
namespace VT
noncomputable section
attribute [local instance] Classical.propDecidable

theorem Hom.extensional {V W : Type*} {G : Graph V} {H : Graph W}
    {a b : Hom G H} (h : a.toFun=b.toFun) : a=b := by
  cases a; cases b
  congr

instance {V W : Type*} [Finite V] [Finite W] (G : Graph V) (H : Graph W) :
    Finite (Hom G H) :=
  Finite.of_injective Hom.toFun (fun _ _ => Hom.extensional)

noncomputable instance {V W : Type*} [Finite V] [Finite W] (G : Graph V) (H : Graph W) :
    Fintype (Hom G H) := Fintype.ofFinite _

def LawBalanced {V W : Type*} [Finite V] [Finite W] (G : Graph V) (H : Graph W) : Prop :=
  ∃ q : Hom G H → ℝ, (∀ f, 0≤q f) ∧ (∑ f, q f)=1 ∧
    ∀ v v' h, (∑ f, if f v=h then q f else 0) = ∑ f, if f v'=h then q f else 0

theorem indexed_law_iff {V W : Type*} [Finite V] [Finite W] (G : Graph V) (H : Graph W) :
    RealBalanced G H ↔ LawBalanced G H := by
  classical
  constructor
  · rintro ⟨m,F,q,hq,hs,hb⟩
    let Q (f : Hom G H) := ∑ i : Fin m, if F i=f then q i else 0
    refine ⟨Q,fun f => Finset.sum_nonneg fun i _ => by split <;> simp_all,?_,?_⟩
    · unfold Q
      rw [Finset.sum_comm]
      simpa [Finset.sum_ite_eq] using hs
    · intro v v' h
      have H (w : V) :
          (∑ f : Hom G H, if f w=h then Q f else 0) =
            ∑ i : Fin m, if F i w=h then q i else 0 := by
        calc
          _ = ∑ f : Hom G H, ∑ i : Fin m,
            if F i=f then (if f w=h then q i else 0) else 0 := by
            apply Finset.sum_congr rfl
            intro f _
            by_cases he : f w=h
            · simp [he,Q]
            · simp [he]
          _ = ∑ i : Fin m, ∑ f : Hom G H,
            if F i=f then (if f w=h then q i else 0) else 0 := Finset.sum_comm
          _ = _ := by simp [Finset.sum_ite_eq]
      rw [H,H,hb v v' h]
  · rintro ⟨q,hq,hs,hb⟩
    let m := Fintype.card (Hom G H)
    let e : Fin m ≃ Hom G H := (Fintype.equivFin _).symm
    refine ⟨m,fun i => e i,fun i => q (e i),fun i => hq _,?_,?_⟩
    · rw [Equiv.sum_comp e q,hs]
    · intro v v' h
      change (∑ i, (fun f : Hom G H => if f v=h then q f else 0) (e i)) =
        ∑ i, (fun f : Hom G H => if f v'=h then q f else 0) (e i)
      rw [Equiv.sum_comp e (fun f : Hom G H => if f v=h then q f else 0),
          Equiv.sum_comp e (fun f : Hom G H => if f v'=h then q f else 0),hb v v' h]

universe u
theorem source_finite_balanced_law_iff {V W : Type u} [Fintype V] [Nonempty V] [Fintype W]
    (G : Graph V) (H : Graph W) :
    (∃ (K : Type u) (_ : Finite K) (J : Graph K),
      Transitive J ∧ Nonempty (Hom G J) ∧ Nonempty (Hom J H)) ↔ LawBalanced G H := by
  rw [← indexed_law_iff]
  exact source_finite_real_criterion G H

theorem law_to_cayley_certificate {V W : Type*} [Finite V] [Finite W] [DecidableEq V]
    (G : Graph V) (H : Graph W) (v₀ : V) (h : LawBalanced G H) :
    ∃ (D : ℕ) (hD : 0<D) (F : Fin D → Hom G H)
      (hb : ∀ v v' h, frequency (fun i => F i v) h = frequency (fun i => F i v') h),
      let p := basePerms v₀ F hb
      let J := cayley G (generator p) (gen_ne (basePerms_ne v₀ hD F hb))
      Transitive J ∧ Nonempty (Hom G J) ∧ Nonempty (Hom J H) ∧
      Nat.card (generated p) ≤ D.factorial ∧
      (∀ x : generated p, Nat.card {y // J.Adj x y} ≤ Nat.card {ab : V × V // G.Adj ab.1 ab.2}) ∧
      (Connected G → Connected J) := by
  have H := (rational_balanced_iff G H).1 ((real_rational_balanced_iff G H).1 ((indexed_law_iff G H).2 h))
  obtain ⟨D,hD,F,hb⟩ := H
  exact ⟨D,hD,F,hb,balanced_cayley v₀ hD F hb⟩

end
end VT

#print axioms VT.Hom.extensional
#print axioms VT.indexed_law_iff
#print axioms VT.source_finite_balanced_law_iff
#print axioms VT.law_to_cayley_certificate
