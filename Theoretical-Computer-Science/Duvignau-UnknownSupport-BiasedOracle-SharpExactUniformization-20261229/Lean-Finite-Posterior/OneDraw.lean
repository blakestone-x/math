import Integrated
namespace Duvignau
open scoped BigOperators
open Finset
/- Literal finite high/low pair comparison: no averaging assumption. -/
theorem finite_pair_mass {ι : Type*} [DecidableEq ι]
    (H L : Finset ι) (p : ι → ℝ) (K : ℝ)
    (hK : ∀ i∈H, ∀ j∈L, p i≤K*p j) :
    (L.card:ℝ)*(∑ i∈H,p i)≤K*(H.card:ℝ)*(∑ j∈L,p j) := by
  have h := Finset.sum_le_sum (s:=H) (f:=fun i => ∑ _j∈L,p i)
    (g:=fun _i => ∑ j∈L,K*p j)
    (fun i hi => Finset.sum_le_sum (fun j hj => hK i hi j hj))
  have hleft : (∑ i∈H,∑ _j∈L,p i)=(L.card:ℝ)*(∑ i∈H,p i) := by
    simp only [Finset.sum_const,nsmul_eq_mul,Finset.mul_sum]
  have hright : (∑ _i∈H,∑ j∈L,K*p j)=K*(H.card:ℝ)*(∑ j∈L,p j) := by
    simp only [←Finset.mul_sum,Finset.sum_const,nsmul_eq_mul]
    ring
  rw [hleft,hright] at h
  exact h

theorem mass_bias_bound (K θ m : ℝ) (hK : 1<K)
    (hθ : 0≤θ) (_hθ1 : θ≤1)
    (hcomparison : (1-θ)*m≤K*θ*(1-m)) :
    m-θ≤(K-1)*θ*(1-θ)/(1+(K-1)*θ) := by
  have hd : 0<1+(K-1)*θ := by nlinarith
  apply (le_div_iff₀ hd).2
  linarith [show (m-θ)*(1+(K-1)*θ) - (K-1)*θ*(1-θ) =
    (1-θ)*m-K*θ*(1-m) by ring]

theorem sharp_scalar_bound (K θ : ℝ) (hK : 1<K) (hθ : 0≤θ) :
    (K-1)*θ*(1-θ)/(1+(K-1)*θ)≤(Real.sqrt K-1)/(Real.sqrt K+1) := by
  have hk0 : 0≤K := by linarith
  have hs := Real.sq_sqrt hk0
  have hs0 := Real.sqrt_nonneg K
  have hs1 : 1<Real.sqrt K := by nlinarith
  have hd : 0<1+(K-1)*θ := by nlinarith
  apply (div_le_div_iff₀ hd (by positivity : 0<Real.sqrt K+1)).2
  set a := Real.sqrt K
  rw [←hs]
  have h := mul_nonneg (show 0≤a-1 by linarith)
    (sq_nonneg (1-(a+1)*θ))
  linarith [show (a-1)*(1+(a^2-1)*θ)-
    (a^2-1)*θ*(1-θ)*(a+1) =
    (a-1)*(1-(a+1)*θ)^2 by ring]

/- Every finite nonempty probability vector has the stated one-draw
   bound on its positive-deviation mass. H can be any subset of S,
   in particular all high atoms defining total variation. -/
theorem finite_single_draw {ι : Type*} [DecidableEq ι]
    (S H : Finset ι) (hs : H⊆S) (hne : S.Nonempty)
    (p : ι→ℝ) (K : ℝ) (hK : 1<K)
    (hp : ∑ i∈S,p i=1)
    (hratio : ∀ i∈S, ∀ j∈S, p i≤K*p j) :
    (∑ i∈H,p i)-(H.card:ℝ)/(S.card:ℝ) ≤
      (Real.sqrt K-1)/(Real.sqrt K+1) := by
  classical
  let L := S\H
  let θ := (H.card:ℝ)/(S.card:ℝ)
  let m := ∑ i∈H,p i
  have hN : 0<(S.card:ℝ) := by exact_mod_cast Finset.card_pos.mpr hne
  have hθ : 0≤θ := by dsimp [θ]; positivity
  have hθ1 : θ≤1 := by
    dsimp [θ]; apply (div_le_iff₀ hN).2
    simpa using (show (H.card:ℝ)≤(S.card:ℝ) by exact_mod_cast Finset.card_le_card hs)
  have hpL : (∑ j∈L,p j)=1-m := by
    have he := Finset.sum_sdiff hs (f:=p)
    dsimp [L,m]; linarith
  have hcard : (L.card:ℝ)=(S.card:ℝ)-(H.card:ℝ) := by
    have he : L.card+H.card=S.card := by dsimp [L]; rw [Finset.card_sdiff_of_subset hs]; exact Nat.sub_add_cancel (Finset.card_le_card hs)
    have he' : (L.card:ℝ)+(H.card:ℝ)=(S.card:ℝ) := by exact_mod_cast he
    linarith
  have hc := finite_pair_mass H L p K (fun i hi j hj => hratio i (hs hi) j (mem_sdiff.mp hj).1)
  rw [hpL,hcard] at hc
  have hc' : (1-θ)*m≤K*θ*(1-m) := by
    apply le_of_mul_le_mul_right _ hN
    dsimp [θ,m]
    convert hc using 1 <;> field_simp; ring
  exact (mass_bias_bound K θ m hK hθ hθ1 hc').trans (sharp_scalar_bound K θ hK hθ)


theorem scalar_bound_attained (K : ℝ) (hK : 1<K) :
    let θ := 1/(Real.sqrt K+1)
    (K-1)*θ*(1-θ)/(1+(K-1)*θ)=(Real.sqrt K-1)/(Real.sqrt K+1) := by
  dsimp
  have hs := Real.sq_sqrt (show 0≤K by linarith)
  have hs0 := Real.sqrt_nonneg K
  have hs1 : 1<Real.sqrt K := by nlinarith
  set a := Real.sqrt K
  rw [←hs]
  have ha : a+1≠0 := by positivity
  have he : 1+(a^2-1)*(1/(a+1))=a := by field_simp; ring
  have ha0 : a≠0 := by positivity
  rw [he]
  field_simp
  ring

end Duvignau

#print axioms Duvignau.finite_pair_mass
#print axioms Duvignau.mass_bias_bound
#print axioms Duvignau.sharp_scalar_bound
#print axioms Duvignau.finite_single_draw
#print axioms Duvignau.scalar_bound_attained
