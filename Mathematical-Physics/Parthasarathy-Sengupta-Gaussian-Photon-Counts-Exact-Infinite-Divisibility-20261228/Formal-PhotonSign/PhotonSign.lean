import Mathlib.Tactic
import Mathlib.Analysis.SpecificLimits.Normed

set_option linter.unusedSimpArgs false
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
namespace PhotonSign
noncomputable section
open scoped BigOperators
open Filter Finset

variable {I : Type*} [Fintype I]

def spectral (lambda : ℝ) : ℝ := (lambda-1/2)/(lambda+1/2)
def displacement (a tauSq : ℝ) : ℝ := tauSq*(1-a)^2

def coeff (a u : I→ℝ) (k : ℕ) : ℝ :=
  (∑ i,a i^k)+(k:ℝ)*(∑ i,u i*a i^(k-1))

def levyCoeff (a u : I→ℝ) (k : ℕ) : ℝ := coeff a u k/(2*(k:ℝ))

theorem spectral_bounds (lambda : ℝ) (hl : 0<lambda) :
    -1<spectral lambda ∧ spectral lambda<1 := by
  unfold spectral
  have hp : 0<lambda+1/2 := by linarith
  exact ⟨(lt_div_iff₀ hp).2 (by linarith),(div_lt_iff₀ hp).2 (by linarith)⟩

theorem spectral_mono (x y : ℝ) (hx : 0<x) (hy : x≤y) :
    spectral x≤spectral y := by
  unfold spectral
  apply (div_le_div_iff₀ (by linarith) (by linarith)).2
  nlinarith

theorem spectral_reciprocal (x : ℝ) (hx : 0<x) :
    spectral (1/(4*x))= -spectral x := by
  unfold spectral
  field_simp
  ring

theorem spectral_pair_dominance (lambda : I→ℝ) (e : I ≃ I)
    (hl : ∀ i,0<lambda i) (hp : ∀ i,1/(4*lambda (e i))≤lambda i) :
    ∀ i,-spectral (lambda (e i))≤spectral (lambda i) := by
  intro i
  rw [←spectral_reciprocal _ (hl _)]
  exact spectral_mono _ _ (div_pos (by norm_num) (mul_pos (by norm_num) (hl _))) (hp i)

theorem displacement_nonneg (a tauSq : ℝ) (ht : 0≤tauSq) :
    0≤displacement a tauSq := mul_nonneg ht (sq_nonneg _)

theorem odd_covariance_nonnegative (a : I→ℝ) (e : I ≃ I)
    (hp : ∀ i,-a (e i)≤a i) (k : ℕ) (hk : Odd k) :
    0≤∑ i,a i^k := by
  have he : ∀ i,-(a (e i)^k)≤a i^k := by
    intro i
    rw [←hk.neg_pow]
    exact hk.pow_le_pow.mpr (hp i)
  have h := Finset.sum_le_sum (s:=Finset.univ) (fun i _=>he i)
  rw [Finset.sum_neg_distrib,Equiv.sum_comp e (fun i=>a i^k)] at h
  linarith

theorem odd_coeff_nonnegative (a u : I→ℝ) (e : I ≃ I)
    (hp : ∀ i,-a (e i)≤a i) (hu : ∀ i,0≤u i) (k : ℕ) (hk : Odd k) :
    0≤coeff a u k := by
  have hke : Even (k-1) := by
    obtain ⟨j,hj⟩ := hk
    exact ⟨j,by omega⟩
  exact add_nonneg (odd_covariance_nonnegative a e hp k hk)
    (mul_nonneg (Nat.cast_nonneg _) (Finset.sum_nonneg (fun i _=>mul_nonneg (hu i) (hke.pow_nonneg _))))

theorem all_coeff_iff_even (a u : I→ℝ) (e : I ≃ I)
    (hp : ∀ i,-a (e i)≤a i) (hu : ∀ i,0≤u i) :
    (∀ k : ℕ,0<k→0≤coeff a u k) ↔ (∀ k : ℕ,0<k→Even k→0≤coeff a u k) := by
  refine ⟨fun h k hk _=>h k hk,?_⟩
  intro h k hk
  rcases Nat.even_or_odd k with he|ho
  · exact h k hk he
  · exact odd_coeff_nonnegative a u e hp hu k ho

theorem centered_coeff_nonnegative (a : I→ℝ) (e : I ≃ I)
    (hp : ∀ i,-a (e i)≤a i) (k : ℕ) :
    0≤coeff a (fun _=>0) k := by
  rcases Nat.even_or_odd k with he|ho
  · have hh : 0≤∑ i,a i^k := Finset.sum_nonneg (fun i _=>he.pow_nonneg _)
    simpa [coeff] using hh
  · exact odd_coeff_nonnegative a (fun _=>0) e hp (fun _=>le_rfl) k ho

theorem classical_coeff_nonnegative (a u : I→ℝ) (ha : ∀ i,0≤a i)
    (hu : ∀ i,0≤u i) (k : ℕ) : 0≤coeff a u k :=
  add_nonneg (Finset.sum_nonneg (fun i _=>pow_nonneg (ha i) _))
    (mul_nonneg (Nat.cast_nonneg _) (Finset.sum_nonneg (fun i _=>mul_nonneg (hu i) (pow_nonneg (ha i) _))))

def pairA (a : ℝ) : Fin 2→ℝ := ![a,-a]
def pairU (p q : ℝ) : Fin 2→ℝ := ![p,q]

theorem pair_even_formula (a p q : ℝ) (k : ℕ) (hk : 0<k) (he : Even k) :
    coeff (pairA a) (pairU p q) k = a^(k-1)*(2*a+(k:ℝ)*(p-q)) := by
  have ho : Odd (k-1) := by
    obtain ⟨j,hj⟩ := he
    exact ⟨j-1,by omega⟩
  simp [coeff,Fin.sum_univ_two,pairA,pairU,he.neg_pow,ho.neg_pow]
  rw [show a^k=a^(k-1)*a by rw [←pow_succ]; congr 1; omega]
  ring

theorem pure_pair_even_iff (a p q : ℝ) (ha : 0<a) :
    (∀ k : ℕ,0<k→Even k→0≤coeff (pairA a) (pairU p q) k) ↔ q≤p := by
  constructor
  · intro h
    by_contra hne
    have hpos : 0<q-p := by linarith
    obtain ⟨m,hm⟩ := exists_nat_gt (2*a/(q-p))
    have hm' : 2*a<(m:ℝ)*(q-p) := (div_lt_iff₀ hpos).1 hm
    let k := 2*m+2
    have hk : 0<k := by omega
    have he : Even k := ⟨m+1,by omega⟩
    have hnon := h k hk he
    rw [pair_even_formula a p q k hk he] at hnon
    have hnon' := nonneg_of_mul_nonneg_right hnon (pow_pos ha _)
    have hkm : (m:ℝ)≤k := by exact_mod_cast (show m≤k by omega)
    have hd := mul_le_mul_of_nonneg_right hkm hpos.le
    nlinarith
  · intro h k hk he
    rw [pair_even_formula a p q k hk he]
    exact mul_nonneg (pow_nonneg ha.le _) (add_nonneg (by linarith) (mul_nonneg (Nat.cast_nonneg _) (sub_nonneg.mpr h)))

def pairSwap : Fin 2 ≃ Fin 2 := Equiv.swap 0 1

theorem pure_pair_all_iff (a p q : ℝ) (ha : 0<a) (hp : 0≤p) (hq : 0≤q) :
    (∀ k : ℕ,0<k→0≤coeff (pairA a) (pairU p q) k) ↔ q≤p := by
  rw [all_coeff_iff_even (pairA a) (pairU p q) pairSwap]
  · exact pure_pair_even_iff a p q ha
  · intro i
    fin_cases i <;> simp [pairA,pairSwap,Equiv.swap_apply_def]
  · intro i
    fin_cases i <;> simp [pairU,hp,hq]

theorem mixed_pair_even_iff (a b p q : ℝ) (ha : 0<a) (hb : 0<b) (k : ℕ) (hk : 0<k) (he : Even k) :
    0≤coeff (fun i : Fin 2=>![a,-b] i) (pairU p q) k ↔
      q ≤ (a^k+b^k)/((k:ℝ)*b^(k-1)) + p*(a/b)^(k-1) := by
  have hpow : 0<b^(k-1) := pow_pos hb _
  have hkn : 0<(k:ℝ) := by exact_mod_cast hk
  have hden : 0<(k:ℝ)*b^(k-1) := mul_pos hkn hpow
  have ho : Odd (k-1) := by obtain ⟨j,hj⟩ := he; exact ⟨j-1,by omega⟩
  simp [coeff,Fin.sum_univ_two,pairU,he.neg_pow,ho.neg_pow,div_pow]
  rw [show (a^k+b^k)/((k:ℝ)*b^(k-1)) + p*(a^(k-1)/b^(k-1)) =
      (a^k+b^k+(k:ℝ)*p*a^(k-1))/((k:ℝ)*b^(k-1)) by field_simp]
  rw [le_div_iff₀ hden]
  constructor <;> intro h <;> nlinarith

theorem source_counterexample :
    spectral (3/2)=1/2 ∧ spectral (1/6)= -(1/2) ∧
    (3/2:ℝ)*(1/6)=1/4 ∧
    (4:ℝ)*(1-1/2)>1*(1+1/2) ∧
    levyCoeff (pairA (1/2)) (pairU (displacement (1/2) 4) (displacement (-1/2) 1)) 2= -(3/16) := by
  norm_num [spectral,levyCoeff,coeff,pairA,pairU,displacement,Fin.sum_univ_two]

theorem no_uniform_even_cutoff (a : ℝ) (ha : 0<a) (M : ℕ) :
    ∃ p q : ℝ,0≤p ∧ 0≤q ∧
      (∀ k : ℕ,0<k→k≤M→Even k→0<coeff (pairA a) (pairU p q) k) ∧
      ¬(∀ k : ℕ,0<k→Even k→0≤coeff (pairA a) (pairU p q) k) := by
  let q : ℝ := a/((M:ℝ)+1)
  have hm : 0<(M:ℝ)+1 := by positivity
  have hq : 0<q := div_pos ha hm
  refine ⟨0,q,le_rfl,hq.le,?_,?_⟩
  · intro k hk hkm he
    rw [pair_even_formula a 0 q k hk he]
    apply mul_pos (pow_pos ha _)
    have hkm' : (k:ℝ)≤M := by exact_mod_cast hkm
    have hqrel : ((M:ℝ)+1)*q=a := by dsimp [q]; field_simp
    have hle := mul_le_mul_of_nonneg_right hkm' hq.le
    nlinarith
  · intro h
    have he := (pure_pair_even_iff a 0 q ha).1 h
    linarith

def magnitudes (a : I→ℝ) : Finset ℝ :=
  Finset.univ.image (fun i=>|a i|)

def magCount (a : I→ℝ) (q : ℝ) : ℕ :=
  (Finset.univ.filter fun i=>|a i|=q).card

def signedWeight (a u : I→ℝ) (i : I) : ℝ := if 0≤a i then u i else -u i

def magDiff (a u : I→ℝ) (q : ℝ) : ℝ :=
  ∑ i∈Finset.univ.filter (fun i=>|a i|=q),signedWeight a u i

theorem magnitude_nonneg (a : I→ℝ) (q : ℝ) (hq : q∈magnitudes a) : 0≤q := by
  obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hq
  exact abs_nonneg _

theorem magCount_pos (a : I→ℝ) (q : ℝ) (hq : q∈magnitudes a) :
    0<magCount a q := by
  obtain ⟨i,_,hi⟩ := Finset.mem_image.mp hq
  exact Finset.card_pos.mpr ⟨i,by simp [hi]⟩

theorem magnitude_fiber_formula (a u : I→ℝ) (q : ℝ) (k : ℕ) (hk : 0<k) (he : Even k) :
    (∑ i∈Finset.univ.filter (fun i=>|a i|=q), (a i^k+(k:ℝ)*u i*a i^(k-1))) =
      q^(k-1)*(q*(magCount a q:ℝ)+(k:ℝ)*magDiff a u q) := by
  have ho : Odd (k-1) := by obtain ⟨j,hj⟩ := he; exact ⟨j-1,by omega⟩
  let S := Finset.univ.filter (fun i=>|a i|=q)
  calc
    _ = ∑ i∈S,q^(k-1)*(q+(k:ℝ)*signedWeight a u i) := by
      apply Finset.sum_congr rfl
      intro i hi
      have hq : |a i|=q := (Finset.mem_filter.mp hi).2
      by_cases h : 0≤a i
      · have ha : a i=q := (abs_of_nonneg h).symm.trans hq
        rw [ha,show q^k=q^(k-1)*q by rw [←pow_succ]; congr 1; omega]
        simp [signedWeight,h]
        ring
      · have ha : a i= -q := by rw [abs_of_nonpos (le_of_not_ge h)] at hq; linarith
        have ha' : a i^k=q^k := by rw [ha,he.neg_pow]
        have hp : a i^(k-1)= -(q^(k-1)) := by rw [ha,ho.neg_pow]
        rw [ha',hp,show q^k=q^(k-1)*q by rw [←pow_succ]; congr 1; omega]
        simp [signedWeight,h]
        ring
    _ = _ := by
      rw [←Finset.mul_sum,Finset.sum_add_distrib,←Finset.mul_sum]
      simp [S,magCount,magDiff,mul_comm]

theorem coeff_grouped (a u : I→ℝ) (k : ℕ) (hk : 0<k) (he : Even k) :
    coeff a u k =
      ∑ q∈magnitudes a,q^(k-1)*(q*(magCount a q:ℝ)+(k:ℝ)*magDiff a u q) := by
  have hm : ∀ i∈(Finset.univ : Finset I),|a i|∈magnitudes a :=
    fun i hi=>Finset.mem_image.mpr ⟨i,hi,rfl⟩
  unfold coeff
  rw [Finset.mul_sum,←Finset.sum_add_distrib]
  calc
    _ = ∑ i,(a i^k+(k:ℝ)*u i*a i^(k-1)) := by
      apply Finset.sum_congr rfl
      intro i hi
      ring
    _ = ∑ q∈magnitudes a,∑ i∈Finset.univ.filter (fun i=>|a i|=q),
        (a i^k+(k:ℝ)*u i*a i^(k-1)) :=
      (Finset.sum_fiberwise_of_maps_to hm _).symm
    _ = _ := Finset.sum_congr rfl (fun q _=>magnitude_fiber_formula a u q k hk he)

theorem magDiff_formula (a u : I→ℝ) (q : ℝ) (hq : 0<q) :
    magDiff a u q =
      (∑ i∈Finset.univ.filter (fun i=>a i=q),u i) -
      ∑ i∈Finset.univ.filter (fun i=>a i= -q),u i := by
  classical
  have hfilter : (Finset.univ.filter fun i : I=>|a i|=q)=
      (Finset.univ.filter fun i : I=>a i=q) ∪ (Finset.univ.filter fun i : I=>a i= -q) := by
    ext i
    simp [abs_eq (le_of_lt hq)]
  have hd : Disjoint (Finset.univ.filter fun i : I=>a i=q) (Finset.univ.filter fun i : I=>a i= -q) := by
    rw [Finset.disjoint_left]
    intro i hi hj
    simp at hi hj
    linarith
  unfold magDiff
  rw [hfilter,Finset.sum_union hd]
  have hp : (∑ i∈Finset.univ.filter (fun i=>a i=q),signedWeight a u i)=
      ∑ i∈Finset.univ.filter (fun i=>a i=q),u i := by
    apply Finset.sum_congr rfl
    intro i hi
    simp [signedWeight,(Finset.mem_filter.mp hi).2,hq.le]
  have hn : (∑ i∈Finset.univ.filter (fun i=>a i= -q),signedWeight a u i)=
      -(∑ i∈Finset.univ.filter (fun i=>a i= -q),u i) := by
    rw [←Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    simp [signedWeight,(Finset.mem_filter.mp hi).2,not_le.mpr hq]
  rw [hp,hn,sub_eq_add_neg]

section Dominant

def grouped (R : Finset ℝ) (c d : ℝ→ℝ) (m : ℕ) : ℝ :=
  ∑ q∈R,q^m*(c q+((m:ℝ)+1)*d q)

def tailC (R : Finset ℝ) (c : ℝ→ℝ) : ℝ := ∑ q∈R,c q
def tailD (R : Finset ℝ) (d : ℝ→ℝ) : ℝ := ∑ q∈R,|d q|
def errorBound (C D rho : ℝ) (m : ℕ) : ℝ := (C+((m:ℝ)+1)*D)*rho^m

theorem grouped_eq_normalized (R : Finset ℝ) (c d : ℝ→ℝ) (Q : ℝ)
    (hQ : 0<Q) (m : ℕ) :
    grouped R c d m / Q^m =
      ∑ q∈R,(q/Q)^m*(c q+((m:ℝ)+1)*d q) := by
  unfold grouped
  rw [Finset.sum_div]
  apply Finset.sum_congr rfl
  intro q hq
  rw [div_pow]
  ring

theorem normalized_split (R : Finset ℝ) (c d : ℝ→ℝ) (Q : ℝ)
    (hQ : 0<Q) (hQR : Q∈R) (m : ℕ) :
    grouped R c d m / Q^m = c Q+((m:ℝ)+1)*d Q +
      ∑ q∈R.erase Q,(q/Q)^m*(c q+((m:ℝ)+1)*d q) := by
  rw [grouped_eq_normalized R c d Q hQ]
  rw [←Finset.sum_erase_add _ _ hQR,div_self hQ.ne',one_pow,one_mul]
  ring

theorem normalized_tail_bound (R : Finset ℝ) (c d : ℝ→ℝ) (Q rho : ℝ) (m : ℕ)
    (hQ : 0<Q) (hrho : 0≤rho) (hq : ∀ q∈R,0≤q ∧ q/Q≤rho)
    (hc : ∀ q∈R,0≤c q) :
    |∑ q∈R,(q/Q)^m*(c q+((m:ℝ)+1)*d q)| ≤
      errorBound (tailC R c) (tailD R d) rho m := by
  have hm : 0≤(m:ℝ)+1 := by positivity
  calc
    _ ≤ ∑ q∈R,|(q/Q)^m*(c q+((m:ℝ)+1)*d q)| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ q∈R,rho^m*(c q+((m:ℝ)+1)*|d q|) := by
      apply Finset.sum_le_sum
      intro q hqr
      have hp : 0≤q/Q := div_nonneg (hq q hqr).1 hQ.le
      rw [abs_mul,abs_of_nonneg (pow_nonneg hp _)]
      have hs : |c q+((m:ℝ)+1)*d q|≤c q+((m:ℝ)+1)*|d q| := by
        calc
          _ ≤ |c q|+|((m:ℝ)+1)*d q| := abs_add_le _ _
          _ = _ := by rw [abs_of_nonneg (hc q hqr),abs_mul,abs_of_nonneg hm]
      exact mul_le_mul (pow_le_pow_left₀ hp (hq q hqr).2 _) hs (abs_nonneg _)
        (pow_nonneg hrho _)
    _ = _ := by
      unfold errorBound tailC tailD
      rw [←Finset.mul_sum,Finset.sum_add_distrib,←Finset.mul_sum]
      ring

theorem errorBound_tendsto (C D rho : ℝ) (hr0 : 0≤rho) (hr1 : rho<1) :
    Tendsto (errorBound C D rho) atTop (nhds 0) := by
  have hp := tendsto_pow_atTop_nhds_zero_of_lt_one hr0 hr1
  have hm := tendsto_self_mul_const_pow_of_lt_one hr0 hr1
  have he : Tendsto (fun m : ℕ=>(C+D)*rho^m+D*((m:ℝ)*rho^m)) atTop (nhds ((C+D)*0+D*0)) :=
    (tendsto_const_nhds.mul hp).add (tendsto_const_nhds.mul hm)
  simp only [mul_zero,add_zero] at he
  convert he using 1
  ext m
  unfold errorBound
  ring

theorem errorBound_next_le (C D rho : ℝ) (m : ℕ)
    (hC : 0≤C) (hD : 0≤D) (hr0 : 0≤rho) (hr1 : rho≤1)
    (hm : rho*((m:ℝ)+2)≤(m:ℝ)+1) :
    errorBound C D rho (m+1)≤errorBound C D rho m := by
  have h1 := mul_le_mul_of_nonneg_right hr1 hC
  have h2 := mul_le_mul_of_nonneg_right hm hD
  have hs : rho*(C+((m:ℝ)+2)*D)≤C+((m:ℝ)+1)*D := by nlinarith
  unfold errorBound
  push_cast
  rw [pow_succ]
  calc
    _ = (rho*(C+((m:ℝ)+2)*D))*rho^m := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_right hs (pow_nonneg hr0 _)

theorem errorBound_nonincreasing (C D rho : ℝ) (M : ℕ)
    (hC : 0≤C) (hD : 0≤D) (hr0 : 0≤rho) (hr1 : rho≤1)
    (hM : rho*((M:ℝ)+2)≤(M:ℝ)+1) :
    ∀ m ≥ M,errorBound C D rho m≤errorBound C D rho M := by
  intro m hm
  obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le hm
  induction j with
  | zero => simp
  | succ j ih =>
    have hj : rho*(((M+j:ℕ):ℝ)+2)≤((M+j:ℕ):ℝ)+1 := by
      push_cast
      have h := mul_le_mul_of_nonneg_right hr1 (Nat.cast_nonneg j : 0≤(j:ℝ))
      nlinarith
    exact (errorBound_next_le C D rho (M+j) hC hD hr0 hr1 hj).trans (ih (by omega))

theorem cutoff_exists (C D rho alpha : ℝ) (hr0 : 0≤rho) (hr1 : rho<1) (ha : 0<alpha) :
    ∃ M : ℕ, rho*((M:ℝ)+2)≤(M:ℝ)+1 ∧ errorBound C D rho M<alpha := by
  obtain ⟨N,hN⟩ := Filter.eventually_atTop.mp ((errorBound_tendsto C D rho hr0 hr1).eventually_lt_const ha)
  have hp : 0<1-rho := by linarith
  obtain ⟨L,hL⟩ := exists_nat_gt (rho/(1-rho))
  let M := max N L
  have hML : (L:ℝ)≤M := by exact_mod_cast (le_max_right N L)
  have hj := (div_lt_iff₀ hp).1 hL
  have hM' := mul_le_mul_of_nonneg_right hML hp.le
  refine ⟨M,?_,hN M (le_max_left N L)⟩
  nlinarith

theorem positive_dominant_certificate (R : Finset ℝ) (c d : ℝ→ℝ) (Q rho : ℝ)
    (hQ : 0<Q) (hQR : Q∈R) (hcQ : 0<c Q) (hdQ : 0≤d Q)
    (hr0 : 0≤rho) (hr1 : rho<1)
    (hq : ∀ q∈R.erase Q,0≤q ∧ q/Q≤rho)
    (hc : ∀ q∈R.erase Q,0≤c q)
    (M : ℕ) (hM : rho*((M:ℝ)+2)≤(M:ℝ)+1)
    (hcut : errorBound (tailC (R.erase Q) c) (tailD (R.erase Q) d) rho M<c Q) :
    ∀ m≥M,0<grouped R c d m := by
  intro m hm
  have hC : 0≤tailC (R.erase Q) c := Finset.sum_nonneg hc
  have hD : 0≤tailD (R.erase Q) d := Finset.sum_nonneg (fun _ _=>abs_nonneg _)
  have ht := normalized_tail_bound (R.erase Q) c d Q rho m hQ hr0 hq hc
  have hmono := errorBound_nonincreasing _ _ rho M hC hD hr0 hr1.le hM m hm
  have hl := neg_le_abs (∑ q∈R.erase Q,(q/Q)^m*(c q+((m:ℝ)+1)*d q))
  have hs := normalized_split R c d Q hQ hQR m
  have hdm : 0≤((m:ℝ)+1)*d Q := mul_nonneg (by positivity) hdQ
  have hp : 0<grouped R c d m/Q^m := by linarith
  exact (div_pos_iff.mp hp).elim And.left (fun h=>False.elim ((not_lt_of_ge (pow_nonneg hQ.le _)) h.2))

theorem negative_dominant_eventual (R : Finset ℝ) (c d : ℝ→ℝ) (Q rho : ℝ)
    (hQ : 0<Q) (hQR : Q∈R) (hdQ : d Q<0)
    (hr0 : 0≤rho) (hr1 : rho<1)
    (hq : ∀ q∈R.erase Q,0≤q ∧ q/Q≤rho)
    (hc : ∀ q∈R.erase Q,0≤c q) :
    ∃ M : ℕ,∀ m≥M,grouped R c d m<0 := by
  obtain ⟨N,hN⟩ := Filter.eventually_atTop.mp
    ((errorBound_tendsto (tailC (R.erase Q) c) (tailD (R.erase Q) d) rho hr0 hr1).eventually_lt_const (by norm_num : (0:ℝ)<1))
  have hd : 0< -d Q := neg_pos.mpr hdQ
  obtain ⟨L,hL⟩ := exists_nat_gt ((c Q+1)/(-d Q))
  refine ⟨max N L,?_⟩
  intro m hm
  have hNL := hN m ((le_max_left _ _).trans hm)
  have hLm : (L:ℝ)≤m := by exact_mod_cast ((le_max_right N L).trans hm)
  have hl := (div_lt_iff₀ hd).1 hL
  have hmul := mul_le_mul_of_nonneg_right hLm hd.le
  have hmain : c Q+((m:ℝ)+1)*d Q< -1 := by nlinarith
  have ht := normalized_tail_bound (R.erase Q) c d Q rho m hQ hr0 hq hc
  have hupper := le_abs_self (∑ q∈R.erase Q,(q/Q)^m*(c q+((m:ℝ)+1)*d q))
  have hs := normalized_split R c d Q hQ hQR m
  have hneg : grouped R c d m/Q^m<0 := by linarith
  exact (div_neg_iff.mp hneg).elim (fun h=>False.elim ((not_lt_of_ge (pow_nonneg hQ.le _)) h.2)) And.left

theorem ratio_exists (R : Finset ℝ) (Q : ℝ) (hQ : 0<Q)
    (hR : ∀ q∈R.erase Q,0≤q ∧ q<Q) :
    ∃ rho : ℝ,0≤rho ∧ rho<1 ∧ ∀ q∈R.erase Q,0≤q ∧ q/Q≤rho := by
  by_cases hne : (R.erase Q).Nonempty
  · obtain ⟨q,hq,hmax⟩ := Finset.exists_max_image (R.erase Q) (fun q=>q/Q) hne
    refine ⟨q/Q,div_nonneg (hR q hq).1 hQ.le,(div_lt_one hQ).2 (hR q hq).2,?_⟩
    intro p hp
    exact ⟨(hR p hp).1,hmax p hp⟩
  · have he : R.erase Q=∅ := Finset.not_nonempty_iff_eq_empty.mp hne
    refine ⟨0,le_rfl,by norm_num,?_⟩
    simp [he]

theorem coeff_grouped_succ (a u : I→ℝ) (m : ℕ) (he : Even (m+1)) :
    coeff a u (m+1)=grouped (magnitudes a) (fun q=>q*(magCount a q:ℝ)) (magDiff a u) m := by
  rw [coeff_grouped a u (m+1) (by omega) he]
  simp [grouped]

theorem magnitude_max (a : I→ℝ) (ha : ∃ i,a i≠0) :
    ∃ Q∈magnitudes a,0<Q ∧ ∀ q∈magnitudes a,q≤Q := by
  obtain ⟨i,hi⟩ := ha
  have hm : |a i|∈magnitudes a := Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩
  obtain ⟨Q,hQ,hmax⟩ := Finset.exists_max_image (magnitudes a) id ⟨_,hm⟩
  exact ⟨Q,hQ,(abs_pos.mpr hi).trans_le (hmax _ hm),hmax⟩

theorem actual_ratio_exists (a : I→ℝ) (Q : ℝ) (hQ : 0<Q)
    (hmax : ∀ q∈magnitudes a,q≤Q) :
    ∃ rho : ℝ,0≤rho ∧ rho<1 ∧
      ∀ q∈(magnitudes a).erase Q,0≤q ∧ q/Q≤rho := by
  apply ratio_exists _ Q hQ
  intro q hq
  obtain ⟨hne,hm⟩ := Finset.mem_erase.mp hq
  exact ⟨magnitude_nonneg a q hm,lt_of_le_of_ne (hmax q hm) hne⟩

theorem actual_negative_dominant (a u : I→ℝ) (Q : ℝ) (hQ : 0<Q)
    (hQR : Q∈magnitudes a) (hmax : ∀ q∈magnitudes a,q≤Q) (hd : magDiff a u Q<0) :
    ∃ M : ℕ,∀ k : ℕ,M<k→Even k→coeff a u k<0 := by
  obtain ⟨rho,hr0,hr1,hq⟩ := actual_ratio_exists a Q hQ hmax
  have hc : ∀ q∈(magnitudes a).erase Q,0≤q*(magCount a q:ℝ) :=
    fun q h=>mul_nonneg (magnitude_nonneg a q (Finset.mem_erase.mp h).2) (Nat.cast_nonneg _)
  obtain ⟨M,hM⟩ := negative_dominant_eventual (magnitudes a) (fun q=>q*(magCount a q:ℝ))
    (magDiff a u) Q rho hQ hQR hd hr0 hr1 hq hc
  refine ⟨M,?_⟩
  intro k hk he
  have hk' : M≤k-1 := by omega
  have hke : k-1+1=k := by omega
  have h := hM (k-1) hk'
  rw [←coeff_grouped_succ a u (k-1) (by simpa [hke] using he),hke] at h
  exact h

theorem actual_negative_fails_even (a u : I→ℝ) (Q : ℝ) (hQ : 0<Q)
    (hQR : Q∈magnitudes a) (hmax : ∀ q∈magnitudes a,q≤Q) (hd : magDiff a u Q<0) :
    ¬(∀ k : ℕ,0<k→Even k→0≤coeff a u k) := by
  obtain ⟨M,hM⟩ := actual_negative_dominant a u Q hQ hQR hmax hd
  intro h
  have hneg := hM (2*M+2) (by omega) ⟨M+1,by omega⟩
  have hnon := h (2*M+2) (by omega) ⟨M+1,by omega⟩
  linarith

def actualC (a : I→ℝ) (Q : ℝ) : ℝ :=
  tailC ((magnitudes a).erase Q) (fun q=>q*(magCount a q:ℝ))

def actualD (a u : I→ℝ) (Q : ℝ) : ℝ :=
  tailD ((magnitudes a).erase Q) (magDiff a u)

theorem actual_positive_finite_certificate (a u : I→ℝ) (Q : ℝ)
    (hQ : 0<Q) (hQR : Q∈magnitudes a) (hmax : ∀ q∈magnitudes a,q≤Q)
    (hd : 0≤magDiff a u Q) :
    ∃ rho : ℝ,0≤rho ∧ rho<1 ∧
      (∀ q∈(magnitudes a).erase Q,0≤q ∧ q/Q≤rho) ∧
      ∃ M : ℕ, rho*((M:ℝ)+2)≤(M:ℝ)+1 ∧
      errorBound (actualC a Q) (actualD a u Q) rho M<Q*(magCount a Q:ℝ) ∧
      (∀ k : ℕ,M<k→Even k→0<coeff a u k) ∧
      ((∀ k : ℕ,0<k→Even k→0≤coeff a u k) ↔
        (∀ k : ℕ,0<k→k≤M→Even k→0≤coeff a u k)) := by
  obtain ⟨rho,hr0,hr1,hq⟩ := actual_ratio_exists a Q hQ hmax
  have hcount : 0<(magCount a Q:ℝ) := by exact_mod_cast magCount_pos a Q hQR
  have hcQ := mul_pos hQ hcount
  obtain ⟨M,hM,hcut⟩ := cutoff_exists (actualC a Q) (actualD a u Q) rho _ hr0 hr1 hcQ
  have hc : ∀ q∈(magnitudes a).erase Q,0≤q*(magCount a q:ℝ) :=
    fun q h=>mul_nonneg (magnitude_nonneg a q (Finset.mem_erase.mp h).2) (Nat.cast_nonneg _)
  have hp := positive_dominant_certificate (magnitudes a) (fun q=>q*(magCount a q:ℝ))
    (magDiff a u) Q rho hQ hQR hcQ hd hr0 hr1 hq hc M hM hcut
  have he : ∀ k : ℕ,M<k→Even k→0<coeff a u k := by
    intro k hk hke
    have hk' : M≤k-1 := by omega
    have heq : k-1+1=k := by omega
    have hh := hp (k-1) hk'
    rw [←coeff_grouped_succ a u (k-1) (by simpa [heq] using hke),heq] at hh
    exact hh
  refine ⟨rho,hr0,hr1,hq,M,hM,hcut,he,?_⟩
  refine ⟨fun h k hk _ hke=>h k hk hke,?_⟩
  intro h k hk hke
  by_cases hkm : k≤M
  · exact h k hk hkm hke
  · exact (he k (lt_of_not_ge hkm) hke).le

theorem zero_spectrum_even (a u : I→ℝ) (ha : ∀ i,a i=0) (k : ℕ)
    (hk : 0<k) (he : Even k) : coeff a u k=0 := by
  have hk' : k-1≠0 := by obtain ⟨j,hj⟩ := he; omega
  simp [coeff,ha,zero_pow (Nat.ne_of_gt hk),zero_pow hk']

-- End-to-end finite sign decision, conditional only on finite spectral pairing.
theorem full_finite_sign_decision (a u : I→ℝ) (e : I ≃ I)
    (hp : ∀ i,-a (e i)≤a i) (hu : ∀ i,0≤u i) :
    (∀ i,a i=0) ∨
      ∃ Q∈magnitudes a,0<Q ∧ (∀ q∈magnitudes a,q≤Q) ∧
        ((magDiff a u Q<0 ∧ ¬(∀ k : ℕ,0<k→0≤coeff a u k)) ∨
         (0≤magDiff a u Q ∧ ∃ M : ℕ,
          ((∀ k : ℕ,0<k→0≤coeff a u k) ↔
            (∀ k : ℕ,0<k→k≤M→Even k→0≤coeff a u k)))) := by
  by_cases ha : ∀ i,a i=0
  · exact Or.inl ha
  · have hne : ∃ i,a i≠0 := not_forall.mp ha
    obtain ⟨Q,hQR,hQ,hmax⟩ := magnitude_max a hne
    refine Or.inr ⟨Q,hQR,hQ,hmax,?_⟩
    by_cases hd : magDiff a u Q<0
    · exact Or.inl ⟨hd,fun h=>actual_negative_fails_even a u Q hQ hQR hmax hd
        ((all_coeff_iff_even a u e hp hu).1 h)⟩
    · have hd' := not_lt.mp hd
      obtain ⟨rho,hr0,hr1,hq,M,hM,hcut,he,hiff⟩ :=
        actual_positive_finite_certificate a u Q hQ hQR hmax hd'
      exact Or.inr ⟨hd',M,(all_coeff_iff_even a u e hp hu).trans hiff⟩

end Dominant
end
end PhotonSign




#print axioms PhotonSign.spectral
#print axioms PhotonSign.displacement
#print axioms PhotonSign.coeff
#print axioms PhotonSign.levyCoeff
#print axioms PhotonSign.spectral_bounds
#print axioms PhotonSign.spectral_mono
#print axioms PhotonSign.spectral_reciprocal
#print axioms PhotonSign.spectral_pair_dominance
#print axioms PhotonSign.displacement_nonneg
#print axioms PhotonSign.odd_covariance_nonnegative
#print axioms PhotonSign.odd_coeff_nonnegative
#print axioms PhotonSign.all_coeff_iff_even
#print axioms PhotonSign.centered_coeff_nonnegative
#print axioms PhotonSign.classical_coeff_nonnegative
#print axioms PhotonSign.pairA
#print axioms PhotonSign.pairU
#print axioms PhotonSign.pair_even_formula
#print axioms PhotonSign.pure_pair_even_iff
#print axioms PhotonSign.pairSwap
#print axioms PhotonSign.pure_pair_all_iff
#print axioms PhotonSign.mixed_pair_even_iff
#print axioms PhotonSign.source_counterexample
#print axioms PhotonSign.no_uniform_even_cutoff
#print axioms PhotonSign.magnitudes
#print axioms PhotonSign.magCount
#print axioms PhotonSign.signedWeight
#print axioms PhotonSign.magDiff
#print axioms PhotonSign.magnitude_nonneg
#print axioms PhotonSign.magCount_pos
#print axioms PhotonSign.magnitude_fiber_formula
#print axioms PhotonSign.coeff_grouped
#print axioms PhotonSign.magDiff_formula
#print axioms PhotonSign.grouped
#print axioms PhotonSign.tailC
#print axioms PhotonSign.tailD
#print axioms PhotonSign.errorBound
#print axioms PhotonSign.grouped_eq_normalized
#print axioms PhotonSign.normalized_split
#print axioms PhotonSign.normalized_tail_bound
#print axioms PhotonSign.errorBound_tendsto
#print axioms PhotonSign.errorBound_next_le
#print axioms PhotonSign.errorBound_nonincreasing
#print axioms PhotonSign.cutoff_exists
#print axioms PhotonSign.positive_dominant_certificate
#print axioms PhotonSign.negative_dominant_eventual
#print axioms PhotonSign.ratio_exists
#print axioms PhotonSign.coeff_grouped_succ
#print axioms PhotonSign.magnitude_max
#print axioms PhotonSign.actual_ratio_exists
#print axioms PhotonSign.actual_negative_dominant
#print axioms PhotonSign.actual_negative_fails_even
#print axioms PhotonSign.actualC
#print axioms PhotonSign.actualD
#print axioms PhotonSign.actual_positive_finite_certificate
#print axioms PhotonSign.zero_spectrum_even
#print axioms PhotonSign.full_finite_sign_decision
