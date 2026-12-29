import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic
namespace Duvignau
open scoped BigOperators
open Finset

/- The output's status is represented by two classes of completions.
   Each completion chooses its high-frequency subset from the remaining
   non-output labels; the output contributes K^r if high, 1 otherwise. -/
noncomputable def highWeight (h l r : ℕ) (K : ℝ) : ℝ :=
  ∑ _A ∈ (univ : Finset (Fin (h+l-1))).powersetCard (h-1), K^r

noncomputable def lowWeight (h l : ℕ) : ℝ :=
  ∑ _A ∈ (univ : Finset (Fin (h+l-1))).powersetCard h, 1

noncomputable def posterior (h l r : ℕ) (K : ℝ) : ℝ :=
  highWeight h l r K/(highWeight h l r K+lowWeight h l)

theorem highWeight_eq (h l r : ℕ) (K : ℝ) :
    highWeight h l r K = ((h+l-1).choose (h-1) : ℝ)*K^r := by
  simp [highWeight,Finset.card_powersetCard,nsmul_eq_mul]

theorem lowWeight_eq (h l : ℕ) :
    lowWeight h l = ((h+l-1).choose h : ℝ) := by
  simp [lowWeight,Finset.card_powersetCard]

theorem completion_count_ratio (h l : ℕ) (hh : 0<h) :
    ((h+l-1).choose h : ℝ)*h = ((h+l-1).choose (h-1) : ℝ)*l := by
  have he := Nat.choose_succ_right_eq (h+l-1) (h-1)
  have h1 : h-1+1=h := by omega
  have h2 : h+l-1-(h-1)=l := by omega
  rw [h1,h2] at he
  exact_mod_cast he

theorem posterior_eq (h l r : ℕ) (K : ℝ) (hh : 0<h) (hK : 0<K) :
    posterior h l r K = ((h:ℝ)*K^r)/((h:ℝ)*K^r+l) := by
  have hc : 0<((h+l-1).choose (h-1) : ℝ) := by
    exact_mod_cast Nat.choose_pos (show h-1≤h+l-1 by omega)
  have hL : 0≤lowWeight h l := by rw [lowWeight_eq]; positivity
  have hH : 0<highWeight h l r K := by rw [highWeight_eq]; positivity
  have hpos : 0<(h:ℝ)*K^r+l := by positivity
  unfold posterior
  apply (div_eq_div_iff (ne_of_gt (by linarith : 0<highWeight h l r K+lowWeight h l)) hpos.ne').2
  rw [highWeight_eq,lowWeight_eq]
  have he := completion_count_ratio h l hh
  linear_combination -K^r*he

theorem short_posterior (n M h l r : ℕ) (K : ℝ)
    (hn : 2≤n) (hK : 1<K) (hr : 1≤r)
    (hM : (M:ℝ) ≤ (K-1)/(4*K)*n) (hM1 : 1≤M)
    (hh : n/2 ≤ h+M-1) (hl : l≤n-n/2) :
    (K+1)/(K+3) ≤ posterior h l r K := by
  have hK0 : 0<K := by linarith
  have ha1 : (K-1)/(4*K)<1/4 := by
    apply (div_lt_iff₀ (by positivity : 0<4*K)).2
    linarith
  have hMs : (M:ℝ)<(n:ℝ)/4 := by
    have hn' : 0<(n:ℝ) := by positivity
    nlinarith [mul_lt_mul_of_pos_right ha1 hn']
  have hfloor : n≤2*(n/2)+1 := by omega
  have hMnat : 1≤M := hM1
  have hh' : n/2+1≤h+M := by omega
  have hfloorR : (n:ℝ)≤2*(↑(n/2):ℝ)+1 := by exact_mod_cast hfloor
  have hhR : (↑(n/2):ℝ)+1≤h+M := by exact_mod_cast hh'
  have hlR : (l:ℝ)≤(n:ℝ)-↑(n/2) := by
    have hcast : (l:ℝ)+↑(n/2)≤(n:ℝ) := by exact_mod_cast (show l+n/2≤n by omega)
    linarith
  have hhpos : 0<h := by
    by_contra hn0
    have hzero : h=0 := by omega
    simp [hzero] at hhR
    linarith
  rw [posterior_eq h l r K hhpos hK0]
  have hpow : K≤K^r := by
    obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : r≠0)
    rw [pow_succ]
    exact le_mul_of_one_le_left (le_of_lt hK0) (one_le_pow₀ hK.le)
  have hMmul : (M:ℝ)*(4*K)≤(K-1)*n := calc
    (M:ℝ)*(4*K) ≤ ((K-1)/(4*K)*n)*(4*K) := mul_le_mul_of_nonneg_right hM (by positivity)
    _ = (K-1)*n := by field_simp
  have h2h : (n:ℝ)+1-2*M≤2*h := by linarith
  have h2l : 2*(l:ℝ)≤n+1 := by linarith
  have h1 := mul_le_mul_of_nonneg_left h2h hK0.le
  have h2 := mul_le_mul_of_nonneg_left h2l (show 0≤K+1 by positivity)
  have hratio : (K+1)*l≤2*K*h := by nlinarith
  have hpow' := mul_le_mul_of_nonneg_right hpow (show 0≤(h:ℝ) by positivity)
  apply (div_le_div_iff₀ (by positivity : 0<K+3)
    (by positivity : 0<(h:ℝ)*K^r+l)).2
  nlinarith [hratio,hpow']

/- Exact finite averaging over stopped transcripts. Every short atom has
   posterior bound, while all posterior masses are nonnegative. -/
theorem finite_mixture_lower {ι : Type*} [DecidableEq ι] (s short : Finset ι) (hs : short⊆s)
    (w q t : ι → ℝ) (hw : ∀ i∈s, 0≤w i)
    (hq : ∀ i∈s, 0≤q i) (ht : ∀ i∈s, 0≤t i)
    (hW : ∑ i∈s,w i=1) (hQ : ∑ i∈s,w i*q i≤1/2)
    (n K : ℝ) (hn : 0≤n) (hK : 1<K)
    (hshort : ∀ i∈short,(K+1)/(K+3)≤q i)
    (hlong : ∀ i∈s\short,(K-1)/(4*K)*n≤t i) :
    n*(K-1)^2/(8*K*(K+1))≤∑ i∈s,w i*t i := by
  classical
  have hKs : 0<K := by linarith
  let a := (K+1)/(K+3)
  let b := (K-1)/(4*K)*n
  have ha : 0<a := by dsimp [a]; positivity
  have hb : 0≤b := by
    dsimp [b]
    exact mul_nonneg (div_nonneg (by linarith) (by positivity)) hn
  have hQshort : a*(∑ i∈short,w i)≤∑ i∈s,w i*q i := by
    rw [Finset.mul_sum]
    calc
      _ ≤ ∑ i∈short,w i*q i := by
        apply Finset.sum_le_sum
        intro i hi
        rw [mul_comm a]
        exact mul_le_mul_of_nonneg_left (hshort i hi) (hw i (hs hi))
      _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg hs (fun i hi _ => mul_nonneg (hw i hi) (hq i hi))
  have hlongW : (K-1)/(2*(K+1))≤∑ i∈s\short,w i := by
    have hsplit := Finset.sum_sdiff hs (f:=w)
    have he : (∑ i∈s\short,w i)+(∑ i∈short,w i)=1 := hsplit.trans hW
    have ht' : a*(∑ i∈short,w i)≤1/2 := hQshort.trans hQ
    have hbound : (∑ i∈short,w i)≤(K+3)/(2*(K+1)) := by
      dsimp [a] at ht'
      apply (le_div_iff₀ (by positivity : 0<2*(K+1))).2
      have hineq : (K+1)*(∑ i∈short,w i)≤(K+3)/2 := by
        have hd : (K+1)*(∑ i∈short,w i)/(K+3)≤1/2 := by
          convert ht' using 1 ; ring
        have hh := (div_le_iff₀ (by positivity : 0<K+3)).1 hd
        linarith
      nlinarith
    apply (div_le_iff₀ (by positivity : 0<2*(K+1))).2
    have hineq := (le_div_iff₀ (by positivity : 0<2*(K+1))).1 hbound
    nlinarith
  calc
    _ = b*((K-1)/(2*(K+1))) := by dsimp [b]; field_simp; ring
    _ ≤ b*(∑ i∈s\short,w i) := mul_le_mul_of_nonneg_left hlongW hb
    _ ≤ ∑ i∈s\short,w i*t i := by
      rw [Finset.mul_sum]
      apply Finset.sum_le_sum
      intro i hi
      rw [mul_comm b]
      exact mul_le_mul_of_nonneg_left (hlong i hi) (hw i (Finset.mem_sdiff.mp hi).1)
    _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg Finset.sdiff_subset
      (fun i hi _ => mul_nonneg (hw i hi) (ht i hi))
end Duvignau

#print axioms Duvignau.highWeight_eq
#print axioms Duvignau.lowWeight_eq
#print axioms Duvignau.completion_count_ratio
#print axioms Duvignau.posterior_eq
#print axioms Duvignau.short_posterior
#print axioms Duvignau.finite_mixture_lower
