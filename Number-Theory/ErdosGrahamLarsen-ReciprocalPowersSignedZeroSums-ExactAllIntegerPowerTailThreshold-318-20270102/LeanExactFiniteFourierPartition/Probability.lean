import Denominator
open scoped BigOperators
namespace Erdos318
variable {A : Type*} [DecidableEq A]
theorem coinWeight_re (D V : Finset A) (P : ℝ) :
    (coinWeight D V (P:ℂ)).re=P^V.card*(1-P)^(D\V).card := by
  unfold coinWeight
  simp only [Finset.prod_const]
  have h : (1:ℂ)-(P:ℂ)=((1-P:ℝ):ℂ) := by push_cast; rfl
  rw [h,←Complex.ofReal_pow,←Complex.ofReal_pow,←Complex.ofReal_mul,Complex.ofReal_re]
theorem coinWeight_re_bound (D V : Finset A) {P p : ℝ} (hV : V⊆D)
    (hP0 : 0≤P) (hP1 : P≤1) (hp1 : P≤p) (hp2 : 1-P≤p) :
    (coinWeight D V (P:ℂ)).re≤p^D.card := by
  rw [coinWeight_re]
  have hp : 0≤p := hP0.trans hp1
  have h1 : P^V.card≤p^V.card := pow_le_pow_left₀ hP0 hp1 _
  have h2 : (1-P)^(D\V).card≤p^(D\V).card := pow_le_pow_left₀ (sub_nonneg.mpr hP1) hp2 _
  have hc : V.card+(D\V).card=D.card := by rw [Finset.card_sdiff,Finset.inter_eq_left.mpr hV]; exact Nat.add_sub_of_le (Finset.card_le_card hV)
  calc
    _ ≤ p^V.card*p^(D\V).card := mul_le_mul h1 h2 (pow_nonneg (sub_nonneg.mpr hP1) _) (pow_nonneg hp _)
    _ = _ := by rw [←pow_add,hc]
theorem two_residue_solutions {m : ℕ} [NeZero m] (D : Finset A) (f : A→ZMod m) (b : ZMod m)
    {P p : ℝ} (hP0 : 0≤P) (hP1 : P≤1) (hp1 : P≤p) (hp2 : 1-P≤p)
    (hFourier : (m:ℝ)*p^D.card<(∑ h : ZMod m,centeredCharProduct D (P:ℂ) f b h).re) :
    ∃ V W : Finset A,V⊆D ∧ W⊆D ∧ V≠W ∧ residueSum f V=b ∧ residueSum f W=b := by
  classical
  let S := D.powerset.filter (fun V=>residueSum f V=b)
  rw [finite_fourier_inversion] at hFourier
  have hpos : 0<(m:ℝ) := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne m)
  have hmass : p^D.card<∑ V∈S,(coinWeight D V (P:ℂ)).re := by
    simp only [Complex.mul_re,Complex.natCast_re,Complex.natCast_im,zero_mul,sub_zero,Complex.re_sum] at hFourier
    by_contra! hn
    have hh := mul_le_mul_of_nonneg_left hn hpos.le
    linarith
  have hcard : 1<S.card := by
    by_contra! hc
    have hle : (∑ V∈S,(coinWeight D V (P:ℂ)).re)≤p^D.card := calc
      _ ≤ ∑ _V∈S,p^D.card := Finset.sum_le_sum (fun V hV=>coinWeight_re_bound D V
        (Finset.mem_powerset.mp (Finset.mem_filter.mp hV).1) hP0 hP1 hp1 hp2)
      _ = (S.card:ℝ)*p^D.card := by simp
      _ ≤ _ := by have hh : (S.card:ℝ)≤1 := by exact_mod_cast hc
                  have hp : 0≤p := hP0.trans hp1
                  nlinarith [mul_nonneg (sub_nonneg.mpr hh) (pow_nonneg hp D.card)]
    linarith
  obtain ⟨V,hV,W,hW,hne⟩ := Finset.one_lt_card.mp hcard
  exact ⟨V,W,Finset.mem_powerset.mp (Finset.mem_filter.mp hV).1,
    Finset.mem_powerset.mp (Finset.mem_filter.mp hW).1,hne,(Finset.mem_filter.mp hV).2,(Finset.mem_filter.mp hW).2⟩
theorem two_reciprocal_solutions_from_fourier {m b : ℕ} [NeZero m] (D : Finset ℕ)
    (hb : b<m) (hdiv : ∀ d∈D,d∣m) (hsmall : weightSum reciprocalDenWeight D<1)
    {P p : ℝ} (hP0 : 0≤P) (hP1 : P≤1) (hp1 : P≤p) (hp2 : 1-P≤p)
    (hFourier : (m:ℝ)*p^D.card<
      (∑ h : ZMod m,centeredCharProduct D (P:ℂ) (fun d=>((m/d:ℕ):ZMod m)) (b:ZMod m) h).re) :
    ∃ V W : Finset ℕ,V⊆D ∧ W⊆D ∧ V≠W ∧
      weightSum reciprocalDenWeight V=(b:ℝ)/(m:ℝ) ∧ weightSum reciprocalDenWeight W=(b:ℝ)/(m:ℝ) := by
  obtain ⟨V,W,hV,hW,hne,hVr,hWr⟩ := two_residue_solutions D (fun d=>((m/d:ℕ):ZMod m))
    (b:ZMod m) hP0 hP1 hp1 hp2 hFourier
  have hm : 0<m := Nat.pos_of_ne_zero (NeZero.ne m)
  have hbound (U : Finset ℕ) (hU : U⊆D) : weightSum reciprocalDenWeight U<1 := by
    apply lt_of_le_of_lt _ hsmall
    exact Finset.sum_le_sum_of_subset_of_nonneg hU (fun i hi hni=>by unfold reciprocalDenWeight; positivity)
  refine ⟨V,W,hV,hW,hne,?_,?_⟩
  · exact exact_residue_to_reciprocal hm hb V (fun d hd=>hdiv d (hV hd)) (hbound V hV) hVr
  · exact exact_residue_to_reciprocal hm hb W (fun d hd=>hdiv d (hW hd)) (hbound W hW) hWr
end Erdos318

#print axioms Erdos318.coinWeight_re
#print axioms Erdos318.coinWeight_re_bound
#print axioms Erdos318.two_residue_solutions
#print axioms Erdos318.two_reciprocal_solutions_from_fourier
