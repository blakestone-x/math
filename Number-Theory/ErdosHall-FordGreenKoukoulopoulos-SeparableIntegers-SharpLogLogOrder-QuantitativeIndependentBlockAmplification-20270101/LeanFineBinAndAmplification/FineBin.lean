import DivisorReflection
import Mathlib.Algebra.BigOperators.Associated
import Mathlib.RingTheory.Coprime.Lemmas
open Finset
namespace ErdosHall
noncomputable section
theorem prime_prod_mem_iff {ι : Type*} [DecidableEq ι] (q : ι → ℕ) (s : Finset ι) (i : ι)
    (hp : ∀ j, (q j).Prime) (hinj : Function.Injective q) :
    q i ∣ ∏ j ∈ s, q j ↔ i ∈ s := by
  constructor
  · intro h
    obtain ⟨j,hjs,hj⟩ := ((hp i).prime.dvd_finset_prod_iff q).1 h
    have he : q i = q j := ((hp j).eq_one_or_self_of_dvd _ hj).resolve_left (hp i).ne_one
    exact hinj he ▸ hjs
  · intro hi
    exact Finset.dvd_prod_of_mem q hi
theorem prime_product_injective {ι : Type*} [DecidableEq ι] (q : ι → ℕ) (hp : ∀ j, (q j).Prime)
    (hinj : Function.Injective q) : Function.Injective (fun s : Finset ι => ∏ j ∈ s, q j) := by
  intro s t h
  change (∏ j ∈ s, q j) = ∏ j ∈ t, q j at h
  ext i
  rw [←prime_prod_mem_iff q s i hp hinj, ←prime_prod_mem_iff q t i hp hinj,h]
theorem bin_log_estimate {ι : Type*} (q b : ι → ℕ) (s : Finset ι) (K : ℝ)
    (hp : ∀ j, (q j).Prime)
    (hbin : ∀ j ∈ s, (b j:ℝ)/K < Real.log (q j : ℝ) ∧ Real.log (q j : ℝ) ≤ (b j+1:ℝ)/K) :
    (∑ j ∈ s, (b j:ℝ))/K ≤ Real.log ((∏ j ∈ s, q j : ℕ):ℝ) ∧
    Real.log ((∏ j ∈ s, q j : ℕ):ℝ) ≤ (∑ j ∈ s, (b j:ℝ))/K + s.card/K := by
  rw [Nat.cast_prod, Real.log_prod (fun j _ => by exact_mod_cast (hp j).ne_zero)]
  constructor
  · rw [Finset.sum_div]
    exact Finset.sum_le_sum (fun j hj => (hbin j hj).1.le)
  · have h := Finset.sum_le_sum (fun j hj => (hbin j hj).2)
    simpa only [add_div,Finset.sum_add_distrib,Finset.sum_const,nsmul_eq_mul, Finset.sum_div, mul_one_div] using h
theorem fine_bin_product_interior {ι : Type*} [DecidableEq ι] (q : ι → ℕ)
    (s : Finset ι) (n p : ℕ) (hn : 0 < n) (hp : p.Prime) (hpd : p ∣ n)
    (hq : ∀ j, (q j).Prime) (hd : ∀ j, q j ∣ n)
    (hgt : ∀ j, p < q j) (hinj : Function.Injective q) (hne : s.Nonempty) :
    (∏ j ∈ s, q j) ∣ n ∧ p < (∏ j ∈ s, q j) ∧ (∏ j ∈ s, q j) < n := by
  have hdiv : (∏ j ∈ s, q j) ∣ n := by
    apply Finset.prod_dvd_of_isRelPrime
    · intro i hi j hj hij
      exact Nat.coprime_iff_isRelPrime.mp ((hq i).coprime_iff_not_dvd.mpr
        (fun h => hij (hinj (((hq j).eq_one_or_self_of_dvd _ h).resolve_left (hq i).ne_one))))
    · intro i hi; exact hd i
  obtain ⟨i,hi⟩ := hne
  have hpos : 0 < ∏ j ∈ s, q j := Finset.prod_pos (fun j _ => (hq j).pos)
  have hlt : p < ∏ j ∈ s, q j := (hgt i).trans_le (Nat.le_of_dvd hpos (Finset.dvd_prod_of_mem q hi))
  have hle := Nat.le_of_dvd hn hdiv
  refine ⟨hdiv,hlt, lt_of_le_of_ne hle ?_⟩
  intro he
  have h : p ∣ ∏ j ∈ s, q j := he.symm ▸ hpd
  obtain ⟨j,_,hj⟩ := (hp.prime.dvd_finset_prod_iff q).1 h
  exact (ne_of_lt (hgt j)) (((hq j).eq_one_or_self_of_dvd p hj).resolve_left hp.ne_one)
theorem ordered_triple_equal_count_obstruction (n m a b c : ℕ)
    (hn : 0 < n) (hm : 0 < m) (hCount : divisorCount m = divisorCount n)
    (ha : a ∈ n.divisors) (hb : b ∈ n.divisors) (hc : c ∈ n.divisors)
    (horder : n.minFac < a ∧ a < b ∧ b < c ∧ c < n)
    (hclose : Real.log (c:ℝ)-Real.log (a:ℝ) < Real.log (1+1/(n.minFac:ℝ))) :
    ¬ Interlock m n := by
  intro h
  obtain ⟨i,hi,hia⟩ := divisorAt_surjective n a ha
  obtain ⟨j,hj,hjb⟩ := divisorAt_surjective n b hb
  obtain ⟨l,hl,hlc⟩ := divisorAt_surjective n c hc
  have hij : i < j := by
    by_contra! H
    have := divisorAt_le n j i H hi
    omega
  have hjl : j < l := by
    by_contra! H
    have := divisorAt_le n l j H hj
    omega
  have hN : 1 < divisorCount n := by omega
  have hmin := divisorAt_one_minFac n hn hN
  have hi2 : 2 ≤ i := by
    by_contra! H
    have := divisorAt_le n i 1 (by omega) hN
    omega
  have hk : divisorCount n-1 + 1=divisorCount n := by omega
  have hlast := divisorAt_last n hn
  have hlk : l < divisorCount n-1 := by
    by_contra! H
    have H' : l=divisorCount n-1 := by omega
    rw [H'] at hlc
    omega
  have hspan := actual_equal_count_obstruction n m (divisorCount n-1) hn hm hk.symm
    (hCount.trans hk.symm) (by omega) h (i+1) (by omega) (by omega)
  have hn1 : 1 < n := by
    have hgt := horder.1; have hlt := horder.2.1; have hlt' := horder.2.2.1; have hlt'' := horder.2.2.2
    omega
  have hm1 : 1 < m := by
    have h := divisorAt_nontrivial m 1 hm (by omega) (by omega)
    exact h.trans_le (Nat.le_of_dvd hm (Nat.dvd_of_mem_divisors (divisorAt_mem m 1 (by omega))))
  have hp := Nat.minFac_prime (by omega : n≠1)
  have hq := Nat.minFac_prime (by omega : m≠1)
  have hne : n.minFac ≠ m.minFac := by
    intro he
    rw [he,sub_self,abs_zero] at hspan
    exact lt_irrefl _ hspan.1
  have hgap := log_integer_spacing n.minFac n.minFac m.minFac hp.two_le hq.two_le le_rfl hne
  have hlog : logDivisor n (i+1+1) ≤ Real.log (c:ℝ) := by
    rw [←hlc]
    rcases eq_or_lt_of_le (show i+1+1 ≤ l by omega) with he|he
    · subst l; rfl
    · exact (logDivisor_strict n _ _ he hl).le
  have hleft : logDivisor n (i+1-1)=Real.log (a:ℝ) := by simpa [logDivisor] using congrArg (fun x : ℕ => Real.log (x:ℝ)) hia
  rw [hleft] at hspan
  linarith [hspan.2.1]
theorem log_spacing_lower (p : ℕ) (hp : 1 ≤ p) :
    1/(2*(p:ℝ)) ≤ Real.log (1+1/(p:ℝ)) := by
  have hp' : (1:ℝ) ≤ p := by exact_mod_cast hp
  have hp0 : 0 < (p:ℝ) := by linarith
  have h0 : 0 < 1+1/(p:ℝ) := by positivity
  have h := Real.one_sub_inv_le_log_of_pos h0
  apply le_trans _ h
  have he : 1-(1+1/(p:ℝ))⁻¹ = 1/((p:ℝ)+1) := by field_simp; ring
  rw [he]
  exact one_div_le_one_div_of_le (by positivity) (by linarith)
theorem three_sorted {a b c : ℕ} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    ∃ x y z : ℕ, x<y ∧ y<z ∧ x∈({a,b,c}:Finset ℕ) ∧ y∈({a,b,c}:Finset ℕ) ∧ z∈({a,b,c}:Finset ℕ) := by
  rcases lt_or_gt_of_ne hab with h₁|h₁ <;> rcases lt_or_gt_of_ne hac with h₂|h₂ <;> rcases lt_or_gt_of_ne hbc with h₃|h₃
  · exact ⟨a,b,c,h₁,h₃,by simp,by simp,by simp⟩
  · exact ⟨a,c,b,h₂,h₃,by simp,by simp,by simp⟩
  · omega
  · exact ⟨c,a,b,h₂,h₁,by simp,by simp,by simp⟩
  · exact ⟨b,a,c,h₁,h₂,by simp,by simp,by simp⟩
  · omega
  · exact ⟨b,c,a,h₃,h₂,by simp,by simp,by simp⟩
  · exact ⟨c,b,a,h₃,h₁,by simp,by simp,by simp⟩
theorem fine_bin_three_subsets_no_equal_partner {ι : Type*} [DecidableEq ι]
    (q b : ι → ℕ) (E F G : Finset ι) (n m p : ℕ) (K M : ℝ)
    (hn : 1 < n) (hm : 0 < m) (hmin : p = n.minFac)
    (hq : ∀ j, (q j).Prime) (hd : ∀ j, q j ∣ n) (hgt : ∀ j, p < q j)
    (hinj : Function.Injective q) (hK : 0 < K) (hb : ∀ j, 0 < b j)
    (hbin : ∀ j, (b j:ℝ)/K < Real.log (q j:ℝ) ∧ Real.log (q j:ℝ) ≤ (b j+1:ℝ)/K)
    (hEF : E≠F) (hEG : E≠G) (hFG : F≠G)
    (hsEF : ∑ j ∈ E, b j = ∑ j ∈ F, b j)
    (hsEG : ∑ j ∈ E, b j = ∑ j ∈ G, b j)
    (hcE : (E.card:ℝ) ≤ M) (hcF : (F.card:ℝ) ≤ M) (hcG : (G.card:ℝ) ≤ M)
    (hmesh : M/K ≤ 1/(100*(p:ℝ))) (hCount : divisorCount m=divisorCount n) :
    ¬ Interlock m n := by
  have hp : p.Prime := by rw [hmin]; exact Nat.minFac_prime (by omega)
  have hpd : p ∣ n := by rw [hmin]; exact Nat.minFac_dvd n
  let d : Finset ι → ℕ := fun s => ∏ j ∈ s, q j
  let T : ℝ := (∑ j ∈ E, (b j:ℝ))/K
  have hS : ∀ s : Finset ι, s.Nonempty → 0 < ∑ j ∈ s, b j := by
    intro s hs
    exact Finset.sum_pos (fun j _ => hb j) hs
  have hnE : E.Nonempty := by
    by_contra! he
    have he' : E = ∅ := he
    have hf : F.Nonempty := Finset.nonempty_iff_ne_empty.mpr (he' ▸ hEF.symm)
    have h := hS F hf
    rw [←hsEF,he',Finset.sum_empty] at h
    omega
  have hnF : F.Nonempty := by
    by_contra! he
    have he' : F = ∅ := he
    have h := hS E hnE
    rw [hsEF,he',Finset.sum_empty] at h
    omega
  have hnG : G.Nonempty := by
    by_contra! he
    have he' : G = ∅ := he
    have h := hS E hnE
    rw [hsEG,he',Finset.sum_empty] at h
    omega
  have hdata : ∀ s ∈ ({E,F,G}:Finset (Finset ι)),
      d s ∈ n.divisors ∧ p<d s ∧ d s<n ∧ T≤Real.log (d s:ℝ) ∧ Real.log (d s:ℝ)≤T+M/K := by
    intro s hs
    simp only [Finset.mem_insert, Finset.mem_singleton] at hs
    have hne : s.Nonempty := by rcases hs with rfl|rfl|rfl <;> assumption
    have hsc : (s.card:ℝ)≤M := by rcases hs with rfl|rfl|rfl <;> assumption
    have hsu : ∑ j ∈ s,b j = ∑ j ∈ E,b j := by rcases hs with rfl|rfl|rfl <;> first | rfl | exact hsEF.symm | exact hsEG.symm
    have hcast : ∑ j ∈ s, (b j:ℝ) = ∑ j ∈ E,(b j:ℝ) := by exact_mod_cast hsu
    obtain ⟨hds,hps,hns⟩ := fine_bin_product_interior q s n p (by omega) hp hpd hq hd hgt hinj hne
    have hh := bin_log_estimate q b s K hq (fun j _ => hbin j)
    rw [hcast] at hh
    exact ⟨Nat.mem_divisors.mpr ⟨hds,by omega⟩,hps,hns,hh.1,hh.2.trans (by dsimp [T]; gcongr)⟩
  have hinjd := prime_product_injective q hq hinj
  obtain ⟨x,y,z,hxy,hyz,hx,hy,hz⟩ := three_sorted (fun h => hEF (hinjd h)) (fun h => hEG (hinjd h)) (fun h => hFG (hinjd h))
  have hget : ∀ a ∈ ({d E,d F,d G}:Finset ℕ),
      a ∈ n.divisors ∧ p<a ∧ a<n ∧ T≤Real.log (a:ℝ) ∧ Real.log (a:ℝ)≤T+M/K := by
    intro a ha
    simp only [Finset.mem_insert,Finset.mem_singleton] at ha
    rcases ha with rfl|rfl|rfl
    · exact hdata E (by simp)
    · exact hdata F (by simp)
    · exact hdata G (by simp)
  have hx' := hget x hx
  have hy' := hget y hy
  have hz' := hget z hz
  apply ordered_triple_equal_count_obstruction n m x y z (by omega) hm hCount hx'.1 hy'.1 hz'.1
  · exact ⟨hmin ▸ hx'.2.1,hxy,hyz,hz'.2.2.1⟩
  · have hsp := log_spacing_lower p hp.one_lt.le
    have hp0 : 0 < (p:ℝ) := by exact_mod_cast hp.pos
    have hh : 1/(100*(p:ℝ)) < 1/(2*(p:ℝ)) := one_div_lt_one_div_of_lt (by positivity) (by linarith)
    rw [←hmin]
    linarith [hx'.2.2.2.1,hz'.2.2.2.2]
theorem disjoint_log_bins_injective {ι : Type*} (q b : ι → ℕ) (K : ℝ)
    (hK : 0 < K) (hb : Function.Injective b)
    (hbin : ∀ j, (b j:ℝ)/K < Real.log (q j:ℝ) ∧ Real.log (q j:ℝ) ≤ (b j+1:ℝ)/K) :
    Function.Injective q := by
  intro i j he
  apply hb
  by_contra hne
  rcases lt_or_gt_of_ne hne with H|H
  · have h : (b i:ℝ)+1 ≤ b j := by exact_mod_cast (show b i+1≤b j by omega)
    have h' := div_le_div_of_nonneg_right h hK.le
    have h₁ := (hbin i).2; have h₂ := (hbin j).1
    rw [he] at h₁
    linarith
  · have h : (b j:ℝ)+1 ≤ b i := by exact_mod_cast (show b j+1≤b i by omega)
    have h' := div_le_div_of_nonneg_right h hK.le
    have h₁ := (hbin j).2; have h₂ := (hbin i).1
    rw [he] at h₂
    linarith
end
end ErdosHall

#print axioms ErdosHall.prime_prod_mem_iff
#print axioms ErdosHall.prime_product_injective
#print axioms ErdosHall.bin_log_estimate
#print axioms ErdosHall.fine_bin_product_interior
#print axioms ErdosHall.ordered_triple_equal_count_obstruction
#print axioms ErdosHall.log_spacing_lower
#print axioms ErdosHall.three_sorted
#print axioms ErdosHall.fine_bin_three_subsets_no_equal_partner
#print axioms ErdosHall.disjoint_log_bins_injective
