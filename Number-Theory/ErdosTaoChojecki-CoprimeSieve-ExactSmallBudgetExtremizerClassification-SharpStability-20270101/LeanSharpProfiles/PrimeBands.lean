import SharpnessLimit
import GreedySelection
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
open scoped BigOperators Topology
open Finset Filter
namespace Erdos783
noncomputable section
def primeBand (N:ℕ) (l u:ℝ) : Finset ℕ :=
  (sample N).filter (fun (p:ℕ)=>Nat.Prime p ∧ (N:ℝ)^l<(p:ℝ) ∧ (p:ℝ)≤(N:ℝ)^u)
theorem band_prime (N:ℕ) (l u:ℝ) (p:ℕ) (hp:p∈primeBand N l u) :
    Nat.Prime p := (mem_filter.1 hp).2.1
theorem band_small (N:ℕ) (t:ℝ) (p:ℕ) (hp:p∈primeBand N t (1/2)) : p*p≤N := by
  have H := (mem_filter.1 hp).2.2.2
  rw [← Real.sqrt_eq_rpow] at H
  have H' := Real.sq_sqrt (show 0≤(N:ℝ) by positivity)
  have hx : (p:ℝ)^2≤N := by nlinarith [Real.sqrt_nonneg (N:ℝ)]
  exact_mod_cast (show (p:ℝ)*(p:ℝ)≤N by simpa [pow_two] using hx)
theorem band_large (N:ℕ) (t:ℝ) (hN:1<N) (ht:t<1/2) (p:ℕ)
    (hp:p∈primeBand N (1-t) 1) : N<p*p := by
  have H := (mem_filter.1 hp).2.2.1
  have hx : 1<(N:ℝ) := by exact_mod_cast hN
  have h := Real.rpow_lt_rpow_of_exponent_lt hx (show (1:ℝ)/2<1-t by linarith)
  rw [←Real.sqrt_eq_rpow] at h
  have H' := Real.sq_sqrt (show 0≤(N:ℝ) by positivity)
  have H'' : (N:ℝ)<(p:ℝ)^2 := by nlinarith [Real.sqrt_nonneg (N:ℝ)]
  exact_mod_cast (show (N:ℝ)<(p:ℝ)*(p:ℝ) by simpa [pow_two] using H'')
theorem band_union_properties (N:ℕ) (t C:ℝ) (hN:1<N) (ht:1/3<t) (ht':t<1/2)
    (V:Finset ℕ) (hV:V⊆primeBand N (1-t) 1)
    (hC:mass (primeBand N t (1/2)∪V)≤C) :
    let U := primeBand N t (1/2)
    let A := U∪V
    Admissible A N C ∧ A\primeTail A N=U ∧
    (∀ S∈A.powersetCard 3,N<∏ a∈S,a) ∧
    (∀ S∈A.powersetCard 2,¬S⊆U→N<∏ a∈S,a) := by
  dsimp only
  let U := primeBand N t (1/2)
  let A := U∪V
  change Admissible A N C ∧ A\primeTail A N=U ∧
    (∀ S∈A.powersetCard 3,N<∏ a∈S,a) ∧
    (∀ S∈A.powersetCard 2,¬S⊆U→N<∏ a∈S,a)
  have hprime : ∀ a∈A,Nat.Prime a := by
    intro a ha
    rcases mem_union.1 ha with H|H
    · exact band_prime N t (1/2) a H
    · exact band_prime N (1-t) 1 a (hV H)
  have hsample : A⊆sample N := by
    intro a ha
    rcases mem_union.1 ha with H|H
    · exact (mem_filter.1 H).1
    · exact (mem_filter.1 (hV H)).1
  have hx : 1<(N:ℝ) := by exact_mod_cast hN
  have hall : ∀ a∈A,(N:ℝ)^t<(a:ℝ) := by
    intro a ha
    rcases mem_union.1 ha with H|H
    · exact (mem_filter.1 H).2.2.1
    · have H' := Real.rpow_lt_rpow_of_exponent_lt hx (show t<1-t by linarith)
      exact H'.trans (mem_filter.1 (hV H)).2.2.1
  refine ⟨⟨fun a ha=>⟨(hprime a ha).two_le,(mem_Ioc.1 (hsample ha)).2⟩,
    fun a ha b hb hne=>(Nat.coprime_primes (hprime a ha) (hprime b hb)).2 hne,hC⟩,?_,?_,?_⟩
  · apply Finset.ext
    intro a
    change (a∈A \ primeTail A N) ↔ a∈U
    constructor
    · intro ha'
      obtain ⟨ha,hn⟩ := Finset.mem_sdiff.1 ha'
      rcases mem_union.1 ha with H|H
      · exact H
      · exact (hn (mem_filter.2 ⟨ha,hprime a ha,band_large N t hN ht' a (hV H)⟩)).elim
    · intro ha
      apply Finset.mem_sdiff.2
      refine ⟨mem_union_left _ ha,?_⟩
      exact fun H=>not_lt_of_ge (band_small N t a ha) (mem_filter.1 H).2.2
  · intro S hS
    obtain ⟨hsub,hcard⟩ := mem_powersetCard.1 hS
    have hS' : S.Nonempty := card_pos.1 (by omega)
    have hp := prod_lt_prod_of_nonempty (s:=S) (f:=fun (_:ℕ)=>(N:ℝ)^t) (g:=fun (a:ℕ)=>(a:ℝ))
      (fun _ _=>Real.rpow_pos_of_pos (by linarith) t)
      (fun a ha=>hall a (hsub ha)) hS'
    rw [prod_const,hcard,←Real.rpow_natCast,←Real.rpow_mul (by linarith : 0≤(N:ℝ))] at hp
    have H := Real.rpow_lt_rpow_of_exponent_lt hx (show (1:ℝ)<t*3 by linarith)
    rw [Real.rpow_one] at H
    have HH : (N:ℝ)<((∏ a∈S,a:ℕ):ℝ) := by push_cast; exact H.trans hp
    exact_mod_cast HH
  · intro S hS hnot
    obtain ⟨hsub,hcard⟩ := mem_powersetCard.1 hS
    obtain ⟨a,ha,haU⟩ := not_subset.1 hnot
    have haV : a∈V := (mem_union.1 (hsub ha)).resolve_left haU
    have haBig := (mem_filter.1 (hV haV)).2.2.1
    have hc : (S.erase a).card=1 := by rw [card_erase_of_mem ha,hcard]
    obtain ⟨b,hb⟩ := card_eq_one.1 hc
    have hbm : b∈S.erase a := by rw [hb]; simp
    have hbsmall := hall b (hsub (mem_erase.1 hbm).2)
    have H := mul_lt_mul'' haBig hbsmall (Real.rpow_nonneg (by positivity) (1-t))
      (Real.rpow_nonneg (by positivity) t)
    rw [← Real.rpow_add (by linarith : 0<(N:ℝ)),show 1-t+t=1 by ring,Real.rpow_one] at H
    rw [← insert_erase ha,hb,prod_insert (by simpa using (mem_erase.1 hbm).1.symm),prod_singleton]
    exact_mod_cast H
theorem band_card_error (t:ℝ) :
    Tendsto (fun N:ℕ=>(((primeBand N t (1/2)).card.choose 2:ℕ):ℝ)/N) atTop (𝓝 0) := by
  let k := Real.log 4+1
  have hk:0<k := by dsimp [k]; have := Real.log_pos (by norm_num : (1:ℝ)<4); linarith
  obtain ⟨R,hR⟩ := eventually_atTop.1 (Chebyshev.eventually_primeCounting_le (ε:=1) (by norm_num))
  have hN0 : ∀ᶠ N:ℕ in atTop, R≤Real.sqrt (N:ℝ) := by
    have H : Tendsto (fun N:ℕ=>Real.sqrt (N:ℝ)) atTop atTop :=
      Real.tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop
    exact H.eventually_ge_atTop R
  have hbound : ∀ᶠ N:ℕ in atTop, (((primeBand N t (1/2)).card.choose 2:ℕ):ℝ)/N
      ≤ 4*k^2 * (logError N)^2 := by
    filter_upwards [hN0,eventually_ge_atTop (2:ℕ)] with N hRN hN
    let T := primeBand N t (1/2)
    let l := Real.log (N:ℝ)
    let y := Real.sqrt (N:ℝ)
    have hl : 0<l := Real.log_pos (by exact_mod_cast (show 1<N by omega))
    have hy : 0<y := Real.sqrt_pos.2 (by exact_mod_cast (show 0<N by omega))
    have hx : 0<(N:ℝ) := by exact_mod_cast (show 0<N by omega)
    have hy2 : y^2=N := Real.sq_sqrt hx.le
    have H := hR y hRN
    rw [show Real.log y=l/2 by exact Real.log_sqrt hx.le] at H
    have hcard : (T.card:ℝ)≤k*y/(l/2) := by
      rw [← show Real.log y=l/2 by exact Real.log_sqrt hx.le]
      apply countBoundReal T y k
      · intro a ha b hb hab
        exact (Nat.coprime_primes (band_prime N t (1/2) a ha) (band_prime N t (1/2) b hb)).2 hab
      · intro a ha
        have H := (mem_filter.1 ha).2.2.2
        rw [←Real.sqrt_eq_rpow] at H
        exact ⟨(band_prime N t (1/2) a ha).two_le,H⟩
      · rw [show Real.log y=l/2 by exact Real.log_sqrt hx.le]
        exact H
    have hn : T.card.choose 2≤T.card*T.card := by
      rw [Nat.choose_two_right]
      calc
        _ ≤ T.card*(T.card-1) := Nat.div_le_self _ _
        _ ≤ T.card*T.card := Nat.mul_le_mul_left _ (Nat.sub_le _ _)
    have H2 : (T.card:ℝ)^2 ≤ (k*y/(l/2))^2 := by gcongr
    have H3 := div_le_div_of_nonneg_right H2 hx.le
    have he : (k*y/(l/2))^2/(N:ℝ)=4*k^2*(logError N)^2 := by
      change _=4*k^2*l⁻¹^2
      field_simp
      nlinarith
    rw [he] at H3
    change ((T.card.choose 2:ℕ):ℝ)/N≤_
    have hchoose : ((T.card.choose 2:ℕ):ℝ)≤(T.card:ℝ)^2 := by
      rw [pow_two]
      exact_mod_cast hn
    exact (div_le_div_of_nonneg_right hchoose hx.le).trans H3
  have hconst : Tendsto (fun _ : ℕ=>4*k^2) atTop (𝓝 (4*k^2)) := tendsto_const_nhds
  have H := hconst.mul (logError_tendsto.pow 2)
  exact squeeze_zero' (Filter.Eventually.of_forall (fun N=>by positivity)) hbound (by simpa using H)
theorem band_square_error (t s:ℝ) (ht:0<t)
    (hm:Tendsto (fun N:ℕ=>mass (primeBand N t (1/2))) atTop (𝓝 s)) :
    Tendsto (fun N:ℕ=>∑ a∈primeBand N t (1/2),((a:ℝ)⁻¹)^2) atTop (𝓝 0) := by
  have hPow : Tendsto (fun N:ℕ=>((N:ℝ)^t)⁻¹) atTop (𝓝 0) :=
    tendsto_inv_atTop_zero.comp ((tendsto_rpow_atTop ht).comp tendsto_natCast_atTop_atTop)
  have hbound : ∀ᶠ N:ℕ in atTop, (∑ a∈primeBand N t (1/2),((a:ℝ)⁻¹)^2)
      ≤ ((N:ℝ)^t)⁻¹*mass (primeBand N t (1/2)) := by
    filter_upwards [eventually_ge_atTop (2:ℕ)] with N hN
    unfold mass
    rw [mul_sum]
    apply sum_le_sum
    intro a ha
    have H := (mem_filter.1 ha).2.2.1
    rw [pow_two]
    exact mul_le_mul_of_nonneg_right (inv_anti₀ (Real.rpow_pos_of_pos (by exact_mod_cast (show 0<N by omega)) t) H.le) (by positivity)
  exact squeeze_zero' (Filter.Eventually.of_forall (fun N=>by positivity)) hbound (by simpa using hPow.mul hm)
theorem sharpness_from_mertens_bands (C s t B:ℝ)
    (hsC:s<C) (ht:1/3<t) (ht':t<1/2) (hB:C-s<B)
    (hSmall:Tendsto (fun N:ℕ=>mass (primeBand N t (1/2))) atTop (𝓝 s))
    (hBig:Tendsto (fun N:ℕ=>mass (primeBand N (1-t) 1)) atTop (𝓝 B)) :
    ∃ A:ℕ→Finset ℕ, (∀ᶠ N in atTop, Admissible (A N) N C ∧ mass (A N)<C) ∧
      Tendsto (fun N=>deficit (A N) N C) atTop (𝓝 (s^2/2)) ∧
      Tendsto (fun N=>mass (A N\primeTail (A N) N)) atTop (𝓝 s) := by
  classical
  let U := fun N:ℕ=>primeBand N t (1/2)
  let W := fun N:ℕ=>primeBand N (1-t) 1
  let e := fun N:ℕ=>((N:ℝ)^(1-t))⁻¹
  have hError : Tendsto e atTop (𝓝 0) := tendsto_inv_atTop_zero.comp
    ((tendsto_rpow_atTop (show 0<1-t by linarith)).comp tendsto_natCast_atTop_atTop)
  have htarget : Tendsto (fun N=>C-mass (U N)) atTop (𝓝 (C-s)) := by
    have H : Tendsto (fun _ : ℕ=>C) atTop (𝓝 C) := tendsto_const_nhds
    exact H.sub hSmall
  have htargetPos : ∀ᶠ N in atTop, 0<C-mass (U N) := htarget.eventually (lt_mem_nhds (by linarith))
  have htargetLe : ∀ᶠ N in atTop,C-mass (U N)≤mass (W N) :=
    (htarget.eventually_lt hBig hB).mono fun _ h=>h.le
  have hg : ∀ᶠ N in atTop, 1<N ∧ 0<C-mass (U N) ∧ C-mass (U N)≤mass (W N) := by
    filter_upwards [eventually_ge_atTop (2:ℕ),htargetPos,htargetLe] with N hN hp hl
    exact ⟨by omega,hp,hl⟩
  obtain ⟨N0,hN0⟩ := eventually_atTop.1 hg
  have Hsel : ∀ N:ℕ, ∃ V:Finset ℕ, N0≤N→ V⊆W N ∧ mass V<C-mass (U N) ∧
      C-mass (U N)-2*e N≤mass V := by
    intro N
    by_cases hN:N0≤N
    · obtain ⟨hn,hp,hl⟩ := hN0 N hN
      have hW : ∀ a∈W N,0<a := fun a ha=>(band_prime N (1-t) 1 a ha).pos
      have hw : ∀ a∈W N,(a:ℝ)⁻¹≤e N := by
        intro a ha
        exact inv_anti₀ (Real.rpow_pos_of_pos (by exact_mod_cast (show 0<N by omega)) _) (mem_filter.1 ha).2.2.1.le
      obtain ⟨V,h1,h2,h3⟩ := strict_mass_selection (W N) (C-mass (U N)) (e N) hp
        (by dsimp[e]; positivity) hW hw
      exact ⟨V,fun _=>⟨h1,h2,by simpa [min_eq_left hl] using h3⟩⟩
    · exact ⟨∅,fun H=>(hN H).elim⟩
  choose V hV using Hsel
  let A := fun N=>U N∪V N
  have hprops : ∀ᶠ N in atTop, Admissible (A N) N C ∧ mass (A N)<C ∧
      A N\primeTail (A N) N=U N ∧
      (∀ S∈(A N).powersetCard 3,N<∏ a∈S,a) ∧
      (∀ S∈(A N).powersetCard 2,¬S⊆U N→N<∏ a∈S,a) ∧
      C-2*e N≤mass (A N) := by
    filter_upwards [eventually_ge_atTop N0] with N hN
    obtain ⟨hn,hpos,hle⟩ := hN0 N hN
    obtain ⟨hsub,hstrict,hclose⟩ := hV N hN
    have hdis : Disjoint (U N) (V N) := by
      apply disjoint_left.2
      intro a ha hb
      exact not_lt_of_ge (band_small N t a ha) (band_large N t hn ht' a (hsub hb))
    have hmass : mass (A N)=mass (U N)+mass (V N) := by unfold mass A; rw [sum_union hdis]
    have hstrict' : mass (A N)<C := by linarith
    have H := band_union_properties N t C hn ht ht' _ hsub hstrict'.le
    exact ⟨H.1,hstrict',H.2.1,H.2.2.1,H.2.2.2,by linarith⟩
  have hAmass : Tendsto (fun N=>mass (A N)) atTop (𝓝 C) := by
    have hc : Tendsto (fun _ : ℕ=>C) atTop (𝓝 C) := tendsto_const_nhds
    have he : Tendsto (fun N=>2*e N) atTop (𝓝 0) := by
      have h2 : Tendsto (fun _ : ℕ=>(2:ℝ)) atTop (𝓝 2) := tendsto_const_nhds
      simpa using h2.mul hError
    have hh : Tendsto (fun N=>C-2*e N) atTop (𝓝 C) := by simpa using hc.sub he
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le' hh hc (hprops.mono fun _ h=>h.2.2.2.2.2) (hprops.mono fun _ h=>h.2.1.le)
  have hTsub : ∀ᶠ N in atTop,U N⊆A N := Filter.Eventually.of_forall fun N=>subset_union_left
  have hD := sharpness_limit_from_bands C s A U (hprops.mono fun _ h=>h.1) hTsub
    (hprops.mono fun _ h=>h.2.2.2.1) (hprops.mono fun _ h=>h.2.2.2.2.1)
    hAmass hSmall (band_square_error t s (by linarith) hSmall) (band_card_error t)
  refine ⟨A,hprops.mono (fun _ h=>⟨h.1,h.2.1⟩),hD,?_⟩
  exact (tendsto_congr' (hprops.mono fun N h=>congrArg mass h.2.2.1)).2 hSmall
/-- Precise Mertens input, only fixed logarithmic prime bands. -/
def FixedPrimeBandMertens : Prop :=
  ∀ l u:ℝ,0<l→l<u→u≤1→
    Tendsto (fun N:ℕ=>mass (primeBand N l u)) atTop (𝓝 (Real.log (u/l)))
theorem sharpness_theorem3_from_mertens (hMer:FixedPrimeBandMertens) (C s:ℝ)
    (hC:C≤Real.log 2) (hs:0<s) (hsC:s<C) (hsmall:s<Real.log (3/2)) :
    ∃ A:ℕ→Finset ℕ, (∀ᶠ N in atTop, Admissible (A N) N C ∧ mass (A N)<C) ∧
      Tendsto (fun N=>deficit (A N) N C) atTop (𝓝 (s^2/2)) ∧
      Tendsto (fun N=>mass (A N\primeTail (A N) N)) atTop (𝓝 s) := by
  let t := (1/2:ℝ)*Real.exp (-s)
  have ht0:0<t := by dsimp[t]; positivity
  have ht':t<1/2 := by
    have H := Real.exp_lt_one_iff.2 (show -s<0 by linarith)
    dsimp [t]; linarith
  have ht:1/3<t := by
    have H := (Real.lt_log_iff_exp_lt (by norm_num : 0<(3:ℝ)/2)).1 hsmall
    have H' := (inv_lt_inv₀ (by norm_num : 0<(3:ℝ)/2) (Real.exp_pos s)).2 H
    rw [←Real.exp_neg] at H'
    dsimp [t]; linarith
  have he : Real.log ((1/2:ℝ)/t)=s := by
    have h : (1/2:ℝ)/t=Real.exp s := by
      dsimp[t]
      rw [Real.exp_neg]
      field_simp
    rw [h,Real.log_exp]
  have hB : C-s<Real.log (1/(1-t)) := by
    have hA : Real.exp (-s)<1 := Real.exp_lt_one_iff.2 (by linarith)
    have h0 : 0<1-t := by linarith
    have h3 : 2*Real.exp (-s)<1/(1-t) := by
      apply (lt_div_iff₀ h0).2
      dsimp[t]
      nlinarith [sq_pos_of_ne_zero (show Real.exp (-s)-1≠0 by linarith)]
    have Hlog := Real.log_lt_log (by positivity : 0<2*Real.exp (-s)) h3
    rw [Real.log_mul (by norm_num) (Real.exp_ne_zero _),Real.log_exp] at Hlog
    linarith
  have Hs := hMer t (1/2) ht0 ht' (by norm_num)
  rw [he] at Hs
  exact sharpness_from_mertens_bands C s t (Real.log (1/(1-t))) hsC ht ht' hB Hs
    (hMer (1-t) 1 (by linarith) (by linarith) le_rfl)
end
end Erdos783

#print axioms Erdos783.primeBand
#print axioms Erdos783.band_prime
#print axioms Erdos783.band_small
#print axioms Erdos783.band_large
#print axioms Erdos783.band_union_properties
#print axioms Erdos783.band_card_error
#print axioms Erdos783.band_square_error
#print axioms Erdos783.sharpness_from_mertens_bands
#print axioms Erdos783.FixedPrimeBandMertens
#print axioms Erdos783.sharpness_theorem3_from_mertens
