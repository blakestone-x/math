import Periodic
import Mathlib.Algebra.Order.Archimedean.Basic
open scoped BigOperators
namespace PinwheelDyadic
variable {I : Type*} [Fintype I]

theorem pow_growth (k : ℕ) : (k:ℚ)+1≤(2:ℚ)^k := by
  induction k with
  | zero => norm_num
  | succ k ih =>
    rw [pow_succ]
    push_cast
    have hk : (0:ℚ)≤k := by positivity
    linarith

theorem choose_large (w : ℕ) (hw : 0<w) (M C ε : ℚ) (_hC : 0≤C) (hε : 0<ε) :
    ∃ k : ℕ,1≤k ∧ M<(w:ℚ)*2^k ∧ C/((w:ℚ)*2^k)^2<ε := by
  obtain ⟨n,hn⟩ := exists_nat_gt (max 1 (max M (C/ε)))
  refine ⟨n,?_,?_,?_⟩
  have h1 : (1:ℚ)<n := lt_of_le_of_lt (le_max_left _ _) hn
  · exact_mod_cast (le_of_lt h1)
  · have hw' : (1:ℚ)≤w := by exact_mod_cast hw
    have hpow := pow_growth n
    have hp : (0:ℚ)≤2^n := by positivity
    have hh := mul_le_mul_of_nonneg_right hw' hp
    have hm : M<(n:ℚ) := lt_of_le_of_lt ((le_max_left _ _).trans (le_max_right _ _)) hn
    linarith
  · let T := (w:ℚ)*2^n
    have hw' : (1:ℚ)≤w := by exact_mod_cast hw
    have hpow := pow_growth n
    have hp : (0:ℚ)≤2^n := by positivity
    have hh := mul_le_mul_of_nonneg_right hw' hp
    have hT : 1<T := by
      have hn1 : (1:ℚ)<n := (le_max_left _ _).trans_lt hn
      dsimp [T]; linarith
    have hc : C/ε<(n:ℚ) := lt_of_le_of_lt ((le_max_right _ _).trans (le_max_right _ _)) hn
    have hnT : (n:ℚ)<T := by dsimp [T]; linarith
    have hcT := hc.trans hnT
    have h1 := (div_lt_iff₀ hε).mp hcT
    change C/T^2<ε
    apply (div_lt_iff₀ (by positivity : 0<T^2)).mpr
    have hh' : T≤T^2 := by nlinarith
    have he := mul_le_mul_of_nonneg_left hh' (le_of_lt hε)
    linarith

theorem output_density {w : ℕ} (k : ℕ) (b δ : I→ℤ) :
    ∑ j : I⊕(Fin k×Fin w), (1:ℚ)/(minGap (w:=w) k b δ j : ℚ) = totalDensity w k (fun i=>(b i:ℚ)) (fun i=>(δ i:ℚ)) := by
  rw [Fintype.sum_sum_type]
  simp [totalDensity,minGap]

-- A single arbitrary ε has an actual word, positive binary integer gaps, and exact strict near-unit density.
theorem near_unit_word {w : ℕ} [NeZero w] (sched : ℤ→Fin w→I) (b δ : I→ℤ) (hD : Daily sched b δ)
    (hsat : ∑ i,(1:ℚ)/(b i:ℚ)=(w:ℚ)) (Δ : ℕ) (hΔ : ∀ i,δ i≤(Δ:ℤ))
    (hpos : ∃ i,0<δ i) (ε : ℚ) (hε : 0<ε) (M : ℚ) :
    ∃ k : ℕ,1≤k ∧ M<(w:ℚ)*2^k ∧
      (∀ j : I⊕(Fin k×Fin w),0<minGap (w:=w) k b δ j) ∧
      (∀ n m : ℤ,n<m→placement k sched n=placement k sched m→minGap (w:=w) k b δ (placement k sched n)≤m-n) ∧
      1<(∑ j : I⊕(Fin k×Fin w), (1:ℚ)/(minGap (w:=w) k b δ j : ℚ)) ∧
      (∑ j : I⊕(Fin k×Fin w), (1:ℚ)/(minGap (w:=w) k b δ j : ℚ))<1+ε := by
  let C : ℚ := 2*(Fintype.card I:ℚ)*Δ
  obtain ⟨k,hk,hM,hC⟩ := choose_large w (Nat.pos_of_ne_zero (NeZero.ne w)) (max M (2*Δ)) C ε (by positivity [C]) hε
  have hlarge : 2*(Δ:ℚ)<(w:ℚ)*2^k := (le_max_right _ _).trans_lt hM
  have hb : ∀ i,1≤b i := fun i=>by have hh:0<b i:=(hD.1 i).1; omega
  have hδ : ∀ i,0≤δ i := fun i=>(hD.1 i).2
  have hlargeZ : 2*(Δ:ℤ)<(w:ℤ)*2^k := by exact_mod_cast hlarge
  refine ⟨k,hk,(le_max_left _ _).trans_lt hM,minGap_positive k b δ hb (fun i=>by have hh:=hΔ i; omega),placement_valid k sched b δ hD,?_⟩
  rw [output_density]
  apply density_near_one w k (Nat.pos_of_ne_zero (NeZero.ne w)) (fun i=>(b i:ℚ)) (fun i=>(δ i:ℚ)) Δ ε hsat
  · intro i; exact_mod_cast hb i
  · intro i; exact_mod_cast hδ i
  · intro i; exact_mod_cast hΔ i
  · exact hlarge
  · obtain ⟨i,hi⟩:=hpos; exact ⟨i,by exact_mod_cast hi⟩
  · exact hC
end PinwheelDyadic

#print axioms PinwheelDyadic.pow_growth
#print axioms PinwheelDyadic.choose_large
#print axioms PinwheelDyadic.output_density
#print axioms PinwheelDyadic.near_unit_word
