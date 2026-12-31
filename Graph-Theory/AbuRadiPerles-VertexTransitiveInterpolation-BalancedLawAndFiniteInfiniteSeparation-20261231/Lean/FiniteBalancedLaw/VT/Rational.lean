import VT.Construction

open scoped BigOperators
namespace VT
noncomputable section
attribute [local instance] Classical.propDecidable

def RationalBalanced {V W : Type*} (G : Graph V) (H : Graph W) : Prop :=
  ∃ (m : ℕ) (F : Fin m → Hom G H) (q : Fin m → ℚ),
    (∀ i, 0≤q i) ∧ (∑ i, q i)=1 ∧
      ∀ v v' h, (∑ i, if F i v=h then q i else 0) = ∑ i, if F i v'=h then q i else 0

theorem frequency_filter {Ω V : Type*} [Fintype Ω] (f : Ω → V) (x : V) :
    frequency f x = (Finset.univ.filter fun i => f i=x).card := by
  classical
  unfold frequency
  rw [Nat.card_eq_fintype_card]
  exact Fintype.card_ofFinset _ (by intro i; simp only [Finset.mem_filter,Finset.mem_univ,true_and]; rfl)

theorem weighted_sigma_frequency {I V : Type*} [Fintype I] (k : I → ℕ) (f : I → V) (x : V) :
    frequency (fun z : Σ i, Fin (k i) => f z.1) x =
      ∑ i : I, if f i=x then k i else 0 := by
  classical
  let E : {z : (Σ i, Fin (k i)) // f z.1=x} ≃ (Σ i : {i : I // f i=x}, Fin (k i.val)) := {
    toFun := fun z => ⟨⟨z.val.1,z.property⟩,z.val.2⟩
    invFun := fun z => ⟨⟨z.1.val,z.2⟩,z.1.property⟩
    left_inv := fun _ => rfl
    right_inv := fun _ => rfl }
  unfold frequency
  rw [Nat.card_congr E,Nat.card_eq_fintype_card,Fintype.card_sigma]
  simp only [Fintype.card_fin]
  rw [← Finset.sum_subtype (Finset.univ.filter fun i => f i=x) (by simp) k,Finset.sum_filter]

theorem rational_counts {I : Type*} [Fintype I] (q : I → ℚ)
    (hq : ∀ i, 0≤q i) (hs : ∑ i, q i=1) :
    ∃ (D : ℕ) (k : I → ℕ), 0<D ∧ (∑ i, k i)=D ∧
      ∀ i, (k i : ℚ) = (D : ℚ)*q i := by
  classical
  let D := ∏ i, (q i).den
  let k (i : I) := (q i).num.toNat * (D/(q i).den)
  have hd : 0<D := Finset.prod_pos (fun i _ => (q i).den_pos)
  have hk (i : I) : (k i : ℚ) = (D : ℚ)*q i := by
    have hdiv : (q i).den ∣ D := Finset.dvd_prod_of_mem (fun j => (q j).den) (Finset.mem_univ i)
    have hden : ((q i).den : ℚ) ≠ 0 := by exact_mod_cast (q i).den_ne_zero
    have hnum : ((q i).num.toNat : ℚ) = ((q i).num : ℚ) := by
      exact_mod_cast Int.toNat_of_nonneg (Rat.num_nonneg.mpr (hq i))
    dsimp [k]
    rw [Nat.cast_mul,Nat.cast_div hdiv hden,hnum]
    calc
      _ = (D : ℚ)*((q i).num / (q i).den : ℚ) := by ring
      _ = _ := by rw [Rat.num_div_den]
  have hks : (∑ i, k i)=D := by
    have H : ((∑ i, k i : ℕ) : ℚ) = (D : ℚ) := by
      rw [Nat.cast_sum]
      simp_rw [hk]
      rw [← Finset.mul_sum,hs,mul_one]
    exact_mod_cast H
  exact ⟨D,k,hd,hks,hk⟩

theorem rational_balanced_iff {V W : Type*} (G : Graph V) (H : Graph W) :
    RationalBalanced G H ↔ Balanced G H := by
  classical
  constructor
  · rintro ⟨m,F,q,hq,hs,hb⟩
    obtain ⟨D,k,hD,hks,hk⟩ := rational_counts q hq hs
    have hcard : Fintype.card (Σ i : Fin m, Fin (k i)) = D := by
      simpa only [Fintype.card_sigma,Fintype.card_fin] using hks
    let e : Fin D ≃ (Σ i : Fin m, Fin (k i)) := (Fintype.equivOfCardEq (by simpa using hcard.symm))
    refine ⟨D,hD,fun i => F (e i).1,?_⟩
    intro v v' h
    change frequency (fun i => F (e i).1 v) h = frequency (fun i => F (e i).1 v') h
    rw [frequency_reindex e (fun z => F z.1 v) h,frequency_reindex e (fun z => F z.1 v') h,
      weighted_sigma_frequency k (fun i => F i v) h,weighted_sigma_frequency k (fun i => F i v') h]
    have H : ((∑ i : Fin m, if F i v=h then k i else 0 : ℕ) : ℚ) =
        ((∑ i : Fin m, if F i v'=h then k i else 0 : ℕ) : ℚ) := by
      simp only [Nat.cast_sum]
      have hh (w : V) :
          (∑ i : Fin m, ((if F i w=h then k i else 0 : ℕ) : ℚ)) =
          (D : ℚ)*(∑ i : Fin m, if F i w=h then q i else 0) := by
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro i _
        by_cases he : F i w=h <;> simp [he,hk]
      rw [hh,hh,hb v v' h]
    exact_mod_cast H
  · rintro ⟨D,hD,F,hb⟩
    have hd : (D : ℚ) ≠ 0 := by exact_mod_cast Nat.ne_of_gt hD
    refine ⟨D,F,fun _ => 1/(D : ℚ),fun _ => by positivity,?_,?_⟩
    · simp [Finset.sum_const,hd]
    · intro v v' h
      have hh (w : V) :
          (∑ i : Fin D, if F i w=h then 1/(D : ℚ) else 0) =
          (frequency (fun i => F i w) h : ℚ)/(D : ℚ) := by
        rw [frequency_filter,← Finset.sum_filter]
        simp [Finset.sum_const,div_eq_mul_inv]
      rw [hh,hh,hb v v' h]

universe u
theorem source_finite_rational_criterion {V W : Type u} [Nonempty V] [Fintype W]
    (G : Graph V) (H : Graph W) :
    (∃ (K : Type u) (_ : Finite K) (J : Graph K),
      Transitive J ∧ Nonempty (Hom G J) ∧ Nonempty (Hom J H)) ↔ RationalBalanced G H := by
  rw [rational_balanced_iff]
  exact finite_criterion G H

end
end VT

#print axioms VT.frequency_filter
#print axioms VT.weighted_sigma_frequency
#print axioms VT.rational_counts
#print axioms VT.rational_balanced_iff
#print axioms VT.source_finite_rational_criterion
