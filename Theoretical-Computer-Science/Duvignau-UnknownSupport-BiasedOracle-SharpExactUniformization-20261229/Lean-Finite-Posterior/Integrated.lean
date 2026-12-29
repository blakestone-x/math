import Posterior
namespace Duvignau
open scoped BigOperators
open Finset

theorem posterior_nonneg (h l r : ℕ) (K : ℝ) (hK : 0<K) :
    0≤posterior h l r K := by
  have hh : 0≤highWeight h l r K := by rw [highWeight_eq]; positivity
  have hl : 0≤lowWeight h l := by rw [lowWeight_eq]; positivity
  exact div_nonneg hh (add_nonneg hh hl)

/- A finite stopped-transcript mixture with revealed non-output statuses.
   The short posterior is calculated from completion sets, not assumed.
   Long atoms may aggregate arbitrary stopping histories using any
   nonnegative conditional high-status probability. -/
theorem exact_finite_stopping_lower {ι : Type*} [DecidableEq ι]
    (s : Finset ι) (w q : ι → ℝ) (t M h l r : ι → ℕ)
    (n : ℕ) (K : ℝ) (hn : 2≤n) (hK : 1<K)
    (hw : ∀ i∈s, 0≤w i) (hq : ∀ i∈s, 0≤q i)
    (hW : ∑ i∈s,w i=1)
    (hQ : ∑ i∈s,w i*q i=(↑(n/2):ℝ)/n)
    (hshort : ∀ i∈s, (t i:ℝ)≤(K-1)/(4*K)*n →
      1≤M i ∧ M i≤t i ∧ 1≤r i ∧ n/2≤h i+M i-1 ∧ l i≤n-n/2 ∧
      q i=posterior (h i) (l i) (r i) K) :
    (n:ℝ)*(K-1)^2/(8*K*(K+1))≤∑ i∈s,w i*t i := by
  classical
  let short := s.filter (fun i => (t i:ℝ)≤(K-1)/(4*K)*n)
  have hsub : short⊆s := filter_subset _ _
  have hQ' : ∑ i∈s,w i*q i≤1/2 := by
    rw [hQ]
    have hh : 2*(↑(n/2):ℝ)≤(n:ℝ) := by exact_mod_cast (show 2*(n/2)≤n by omega)
    apply (div_le_iff₀ (by positivity : 0<(n:ℝ))).2
    linarith
  apply finite_mixture_lower s short hsub w q (fun i => (t i:ℝ)) hw hq
    (fun i _ => by positivity) hW hQ' (n:ℝ) K (by positivity) hK
  · intro i hi
    have himem := mem_filter.mp hi
    obtain ⟨hM1,hMt,hr,hh,hl,he⟩ := hshort i himem.1 himem.2
    have hMr : (M i:ℝ)≤(t i:ℝ) := by exact_mod_cast hMt
    rw [he]
    exact short_posterior n (M i) (h i) (l i) (r i) K hn hK hr
      (hMr.trans himem.2) hM1 hh hl
  · intro i hi
    have hm := mem_sdiff.mp hi
    by_contra! hlt
    exact hm.2 (mem_filter.mpr ⟨hm.1,hlt.le⟩)

end Duvignau

#print axioms Duvignau.posterior_nonneg
#print axioms Duvignau.exact_finite_stopping_lower
