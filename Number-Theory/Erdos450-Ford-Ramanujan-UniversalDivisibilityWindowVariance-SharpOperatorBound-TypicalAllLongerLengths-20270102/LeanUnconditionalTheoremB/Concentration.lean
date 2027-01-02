import UnconditionalUpper

noncomputable section

namespace DivisorWindow
open BigOperators Finset
variable {P : ℕ} [NeZero P]

def realSum (L : ℕ) (f : ZMod P→ℂ) (x : ZMod P) : ℝ :=
  ∑ j∈Finset.range L,(f (x+(↑(j+1):ZMod P))).re

def realWin (L : ℕ) (f : ZMod P→ℂ) (x : ZMod P) : ℝ := (win L f x).re

def muR (f : ZMod P→ℂ) : ℝ := (mean f).re

omit [NeZero P] in
theorem realWin_sum (L : ℕ) (f : ZMod P→ℂ) (x : ZMod P) :
    realWin L f x=realSum L f x/L := by
  unfold realWin win realSum
  rw [← Complex.ofReal_natCast,← Complex.ofReal_inv,Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero,Complex.re_sum]
  rw [div_eq_mul_inv,mul_comm]

omit [NeZero P] in
theorem realSum_mono (f : ZMod P→ℂ) (hf : ∀ x,0≤(f x).re) (x : ZMod P)
    {a b : ℕ} (h : a≤b) : realSum a f x≤realSum b f x :=
  Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono h) (fun _ _ _=>hf _)

omit [NeZero P] in
theorem realSum_eq (L : ℕ) (hL : 0<L) (f : ZMod P→ℂ) (x : ZMod P) :
    realSum L f x=(L:ℝ)*realWin L f x := by
  rw [realWin_sum]
  field_simp [Nat.cast_ne_zero.mpr hL.ne']

theorem bracket_good (f : ZMod P→ℂ) (hf : ∀ x,0≤(f x).re) (x : ZMod P)
    (ν : ℝ) (hν : 0<ν) (hν1 : ν≤1) (hμ : 0<muR f)
    (a L b : ℕ) (ha : 0<a) (haL : a≤L) (hLb : L≤b)
    (hab : (b:ℝ)≤(1+ν/4)*a)
    (hgooda : |realWin a f x-muR f|≤ν/4*muR f)
    (hgoodb : |realWin b f x-muR f|≤ν/4*muR f) :
    |realWin L f x-muR f|≤ν*muR f := by
  have hLp : 0<L := ha.trans_le haL
  have hbp : 0<b := hLp.trans_le hLb
  have hla : (a:ℝ)≤L := by exact_mod_cast haL
  have hlb : (L:ℝ)≤b := by exact_mod_cast hLb
  have ha' : 0<(a:ℝ) := by exact_mod_cast ha
  have hL' : 0<(L:ℝ) := by exact_mod_cast hLp
  have hb' : 0<(b:ℝ) := by exact_mod_cast hbp
  have hlo := realSum_mono f hf x haL
  have hhi := realSum_mono f hf x hLb
  rw [realSum_eq a ha,realSum_eq L hLp] at hlo
  rw [realSum_eq L hLp,realSum_eq b hbp] at hhi
  have hlow : (1-ν/4)*muR f≤realWin a f x := by linarith [(abs_le.mp hgooda).1]
  have hhigh : realWin b f x≤(1+ν/4)*muR f := by linarith [(abs_le.mp hgoodb).2]
  have h1 : (a:ℝ)*((1-ν/4)*muR f)≤(L:ℝ)*realWin L f x :=
    (mul_le_mul_of_nonneg_left hlow ha'.le).trans hlo
  have h2 : (L:ℝ)*realWin L f x≤(b:ℝ)*((1+ν/4)*muR f) :=
    hhi.trans (mul_le_mul_of_nonneg_left hhigh hb'.le)
  have hLratio : (L:ℝ)≤(1+ν/4)*a := hlb.trans hab
  have hbratio : (b:ℝ)≤(1+ν/4)*L := hab.trans (mul_le_mul_of_nonneg_left hla (by linarith))
  have hlow2 : (L:ℝ)*((1-ν)*muR f)≤(L:ℝ)*realWin L f x := by
    apply le_trans _ h1
    have hh := mul_le_mul_of_nonneg_right hLratio (mul_nonneg (sub_nonneg.mpr hν1) hμ.le)
    have hq : (1+ν/4)*(1-ν)≤1-ν/4 := by nlinarith
    have hh' := mul_le_mul_of_nonneg_right hq (mul_nonneg ha'.le hμ.le)
    nlinarith
  have hhigh2 : (L:ℝ)*realWin L f x≤(L:ℝ)*((1+ν)*muR f) := by
    apply h2.trans
    have hh := mul_le_mul_of_nonneg_right hbratio (show 0≤(1+ν/4)*muR f by positivity)
    have hq : (1+ν/4)^2≤1+ν := by nlinarith [mul_nonneg hν.le (sub_nonneg.mpr hν1)]
    have hh' := mul_le_mul_of_nonneg_right hq (mul_nonneg hL'.le hμ.le)
    nlinarith
  have hlow3 := le_of_mul_le_mul_left hlow2 hL'
  have hhigh3 := le_of_mul_le_mul_left hhigh2 hL'
  apply abs_le.mpr
  constructor <;> linarith

end DivisorWindow

namespace DivisorWindow
open BigOperators Finset Nat

def dyadicStart (L0 j : ℕ) : ℕ := L0*2^j
def gridStep (s K : ℕ) : ℕ := max 1 (s/K)
def gridLength (L0 K j k : ℕ) : ℕ :=
  dyadicStart L0 j+k*gridStep (dyadicStart L0 j) K

theorem dyadic_cover (L0 L : ℕ) (h0 : 0<L0) (h : L0≤L) :
    ∃ j, dyadicStart L0 j≤L ∧ L<2*dyadicStart L0 j := by
  let j := Nat.log 2 (L/L0)
  have hq : 0<L/L0 := Nat.div_pos h h0
  have hl := Nat.pow_log_le_self 2 hq.ne'
  have hu := Nat.lt_pow_succ_log_self (show 1<2 by decide) (L/L0)
  change 2^j≤L/L0 at hl
  change L/L0<2^(j+1) at hu
  have h1 := Nat.mul_le_mul_left L0 hl
  have h2 := Nat.mul_le_mul_left L0 (show L/L0+1≤2^(j+1) by omega)
  have he := Nat.div_add_mod L L0
  have hr := Nat.mod_lt L h0
  refine ⟨j,?_,?_⟩
  · unfold dyadicStart; omega
  · unfold dyadicStart
    rw [pow_succ] at h2
    nlinarith

theorem grid_bracket (s K L : ℕ) (hK : 0<K) (hsl : s≤L) (hls : L<2*s) :
    ∃ k, k≤2*K ∧ s+k*gridStep s K≤L ∧
      (L=s+k*gridStep s K ∨
       (L≤s+(k+1)*gridStep s K ∧
        ((s+(k+1)*gridStep s K:ℕ):ℝ)≤(1+1/(K:ℝ))*((s+k*gridStep s K:ℕ):ℝ))) := by
  let h := gridStep s K
  have hh : 0<h := by dsimp [h,gridStep]; omega
  let k := (L-s)/h
  have hdiv := Nat.div_add_mod (L-s) h
  change h*k+(L-s)%h=L-s at hdiv
  rw [mul_comm h k] at hdiv
  have hr := Nat.mod_lt (L-s) hh
  have hlow : s+k*h≤L := by omega
  have hhigh : L≤s+(k+1)*h := by rw [Nat.add_mul,one_mul]; omega
  have hsdiv := Nat.div_add_mod s K
  have hsrem := Nat.mod_lt s hK
  have hhs : s/K≤h := le_max_right _ _
  have hsh : s≤2*K*h := by
    have hh' : 1≤h := by omega
    nlinarith [Nat.mul_le_mul_left K hhs,Nat.mul_le_mul_left K hh']
  have hk : k≤2*K := by
    by_contra H
    have hh' : 2*K<k := by omega
    have hm := Nat.mul_lt_mul_of_pos_right hh' hh
    omega
  refine ⟨k,hk,hlow,?_⟩
  by_cases hsmall : s<K
  · have hz : h=1 := by simp [h,gridStep,Nat.div_eq_of_lt hsmall]
    left
    change L=s+k*h
    dsimp [k]
    rw [hz,Nat.div_one,mul_one,Nat.add_sub_of_le hsl]
  · right
    refine ⟨hhigh,?_⟩
    have hsK : K≤s := by omega
    have he : h=s/K := max_eq_right (Nat.div_pos hsK hK)
    have hkpos : 0<(K:ℝ) := by exact_mod_cast hK
    have hmul : (h:ℝ)*(K:ℝ)≤s := by
      have H : h*K≤s := by rw [he]; exact Nat.div_mul_le_self _ _
      exact_mod_cast H
    have hreal : (h:ℝ)≤(s:ℝ)/(K:ℝ) := (le_div_iff₀ hkpos).mpr hmul
    change ((s+(k+1)*h:ℕ):ℝ)≤(1+1/(K:ℝ))*((s+k*h:ℕ):ℝ)
    push_cast
    apply (le_div_iff₀ hkpos).mp at hreal
    field_simp [hkpos.ne']
    nlinarith [mul_nonneg (show 0≤(k:ℝ) by positivity) (show 0≤(h:ℝ) by positivity)]

theorem grid_good_implies_all {P : ℕ} [NeZero P] (f : ZMod P→ℂ)
    (hf : ∀ x,0≤(f x).re) (x : ZMod P)
    (ν : ℝ) (hν : 0<ν) (hν1 : ν≤1) (hμ : 0<muR f)
    (L0 K : ℕ) (h0 : 0<L0) (hK : 0<K) (hKν : (1:ℝ)/(K:ℝ)≤ν/4)
    (hg : ∀ j k, k<2*K+2 → |realWin (gridLength L0 K j k) f x-muR f|≤ν/4*muR f) :
    ∀ L≥L0,|realWin L f x-muR f|≤ν*muR f := by
  intro L hL
  obtain ⟨j,hsL,hLs⟩ := dyadic_cover L0 L h0 hL
  obtain ⟨k,hk,hlow,hbr⟩ := grid_bracket (dyadicStart L0 j) K L hK hsL hLs
  have hg1 := hg j k (by omega)
  have hg2 := hg j (k+1) (by omega)
  rcases hbr with hEq|⟨hhi,hratio⟩
  · have hEq' : L=gridLength L0 K j k := hEq
    rw [hEq']
    exact hg1.trans (by nlinarith)
  · apply bracket_good f hf x ν hν hν1 hμ (gridLength L0 K j k) L (gridLength L0 K j (k+1))
    · unfold gridLength; omega
    · exact hlow
    · exact hhi
    · change ((dyadicStart L0 j+(k+1)*gridStep (dyadicStart L0 j) K:ℕ):ℝ)≤_
      apply hratio.trans
      exact mul_le_mul_of_nonneg_right (by linarith) (by positivity)
    · exact hg1
    · exact hg2

end DivisorWindow

namespace DivisorWindow
open BigOperators Finset
variable {P : ℕ} [NeZero P]

def uniformProb (E : Set (ZMod P)) : ℝ := by
  classical
  exact ((Finset.univ.filter (fun x=>x∈E)).card:ℝ)/(P:ℝ)

def testBad (L : ℕ) (f : ZMod P→ℂ) (η : ℝ) : Set (ZMod P) :=
  {x | η*muR f < |realWin L f x-muR f|}

theorem uniformProb_mono {A B : Set (ZMod P)} (h : A⊆B) :
    uniformProb A≤uniformProb B := by
  classical
  unfold uniformProb
  apply div_le_div_of_nonneg_right _ (by positivity)
  have hh : (Finset.univ.filter (fun x : ZMod P=>x∈A))⊆Finset.univ.filter (fun x : ZMod P=>x∈B) := by
    intro x hx; exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,h (Finset.mem_filter.mp hx).2⟩
  exact_mod_cast Finset.card_le_card hh

theorem uniformProb_nonneg (E : Set (ZMod P)) : 0≤uniformProb E := by
  classical
  unfold uniformProb; positivity

theorem chebyshev_window (L : ℕ) (f : ZMod P→ℂ) (η : ℝ) (hη : 0<η) (hμ : 0<muR f) :
    uniformProb (testBad L f η)≤
      avgNormSq (fun x=>win L f x-mean f)/(η*muR f)^2 := by
  classical
  let S := Finset.univ.filter (fun x : ZMod P=>x∈testBad L f η)
  have hP : 0<(P:ℝ) := by exact_mod_cast NeZero.pos P
  have hT : 0<η*muR f := mul_pos hη hμ
  have hs : ((S.card:ℝ)*(η*muR f)^2)≤∑ x : ZMod P,Complex.normSq (win L f x-mean f) := by
    calc
      _=∑ _x∈S,(η*muR f)^2 := by simp [nsmul_eq_mul]
      _≤∑ x∈S,Complex.normSq (win L f x-mean f) := by
        apply Finset.sum_le_sum
        intro x hx
        have hh : η*muR f < |realWin L f x-muR f| := (Finset.mem_filter.mp hx).2
        have hnorm := Complex.abs_re_le_norm (win L f x-mean f)
        change |(win L f x-mean f).re|≤_ at hnorm
        rw [Complex.sub_re] at hnorm
        have hnorm' : η*muR f≤‖win L f x-mean f‖ := hh.le.trans hnorm
        rw [Complex.normSq_eq_norm_sq]
        exact pow_le_pow_left₀ hT.le hnorm' 2
      _≤_ := Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (fun x _ _=>Complex.normSq_nonneg _)
  unfold uniformProb avgNormSq
  change (S.card:ℝ)/P≤_
  apply (le_div_iff₀ (sq_pos_of_pos hT)).mpr
  rw [div_mul_eq_mul_div,← div_eq_inv_mul]
  exact (div_le_div_iff_of_pos_right hP).mpr hs

theorem uniformProb_finite_union {ι : Type*} (I : Finset ι) (E : ι→Set (ZMod P)) :
    uniformProb {x | ∃ i∈I,x∈E i}≤∑ i∈I,uniformProb (E i) := by
  classical
  unfold uniformProb
  rw [← Finset.sum_div]
  apply div_le_div_of_nonneg_right _ (by positivity)
  have hc : ((I.biUnion (fun i=>Finset.univ.filter (fun x : ZMod P=>x∈E i))).card:ℝ)≤
      ∑ i∈I,((Finset.univ.filter (fun x : ZMod P=>x∈E i)).card:ℝ) := by
    exact_mod_cast Finset.card_biUnion_le (s:=I) (t:=fun i=>Finset.univ.filter (fun x : ZMod P=>x∈E i))
  convert hc using 1
  · congr 1
    congr 1
    ext x
    simp
theorem finite_cover_bound {ι : Type*} (E : ι→Set (ZMod P)) (A : Set (ZMod P))
    (h : ∀ x∈A,∃ i,x∈E i) :
    ∃ I : Finset ι,uniformProb A≤∑ i∈I,uniformProb (E i) := by
  classical
  let S := Finset.univ.filter (fun x : ZMod P=>x∈A)
  let witness (x : S) : ι := Classical.choose (h x.val (Finset.mem_filter.mp x.property).2)
  let I := S.attach.image witness
  have hs : A⊆{x | ∃ i∈I,x∈E i} := by
    intro x hx
    have hxS : x∈S := Finset.mem_filter.mpr ⟨Finset.mem_univ _,hx⟩
    refine ⟨witness ⟨x,hxS⟩,Finset.mem_image.mpr ⟨⟨x,hxS⟩,Finset.mem_attach _ _,rfl⟩,?_⟩
    exact Classical.choose_spec (h x hx)
  exact ⟨I,(uniformProb_mono hs).trans (uniformProb_finite_union I E)⟩

end DivisorWindow

namespace DivisorWindow
open BigOperators Finset

theorem loglog_mul_bound (x r : ℝ) (hx : 1≤x) (hr : 1≤r) :
    loglogScale (x*r)≤loglogScale x+Real.log r := by
  have hxp : 0<x := by linarith
  have hrp : 0<r := by linarith
  have ha : 1<Real.log (3*x) := log3_gt_one x hx
  have hb : 1<Real.log (3*(x*r)) := log3_gt_one _ (by nlinarith)
  have he : Real.log (3*(x*r))=Real.log (3*x)+Real.log r := by
    rw [← mul_assoc,Real.log_mul (by positivity) hrp.ne']
  unfold loglogScale
  have h : Real.log (Real.log (3*(x*r)))-Real.log (Real.log (3*x))≤Real.log r := by
    rw [← Real.log_div (by linarith : Real.log (3*(x*r))≠0) (by linarith : Real.log (3*x)≠0)]
    have hh := Real.log_le_sub_one_of_pos (div_pos (show 0<Real.log (3*(x*r)) by linarith) (show 0<Real.log (3*x) by linarith))
    apply hh.trans
    rw [he,add_div,div_self (by linarith : Real.log (3*x)≠0)]
    have hle : Real.log r/Real.log (3*x)≤Real.log r := by
      apply (div_le_iff₀ (show 0<Real.log (3*x) by linarith)).mpr
      nlinarith [Real.log_nonneg hr]
    linarith
  linarith

theorem dyadic_loglog (L0 j : ℕ) (h0 : 0<L0) :
    loglogScale (dyadicStart L0 j)≤loglogScale L0+j := by
  unfold dyadicStart
  push_cast
  have h := loglog_mul_bound L0 ((2:ℝ)^j) (by exact_mod_cast (show 1≤L0 by omega)) (one_le_pow₀ (by norm_num))
  rw [Real.log_pow] at h
  have hh := mul_le_mul_of_nonneg_left (Real.log_le_sub_one_of_pos (by norm_num : 0<(2:ℝ))) (show 0≤(j:ℝ) by positivity)
  linarith

theorem half_geom_sum (N : ℕ) :
    (∑ j∈Finset.range N,(1/2:ℝ)^j)+2*(1/2:ℝ)^N=2 := by
  induction N with
  | zero => norm_num
  | succ N ih =>
    rw [Finset.sum_range_succ,pow_succ]
    linarith

theorem half_weighted_sum (N : ℕ) :
    (∑ j∈Finset.range N,(j:ℝ)*(1/2:ℝ)^j)+(2*(N:ℝ)+2)*(1/2:ℝ)^N=2 := by
  induction N with
  | zero => norm_num
  | succ N ih =>
    rw [Finset.sum_range_succ,pow_succ]
    push_cast
    nlinarith

theorem dyadic_envelope_sum (L0 N : ℕ) (h0 : 0<L0) :
    (∑ j∈Finset.range N,(loglogScale (dyadicStart L0 j)+1)/(dyadicStart L0 j:ℝ))≤
      (2*loglogScale L0+4)/(L0:ℝ) := by
  have h0' : 0<(L0:ℝ) := by exact_mod_cast h0
  have hG : 0≤loglogScale L0 := (loglogScale_pos L0 (by exact_mod_cast (show 1≤L0 by omega))).le
  calc
    _≤∑ j∈Finset.range N,(loglogScale L0+j+1)/(dyadicStart L0 j:ℝ) := by
      apply Finset.sum_le_sum
      intro j hj
      exact div_le_div_of_nonneg_right (by linarith [dyadic_loglog L0 j h0]) (by positivity)
    _=(1/(L0:ℝ))*(∑ j∈Finset.range N,((loglogScale L0+1)*(1/2:ℝ)^j+ (j:ℝ)*(1/2:ℝ)^j)) := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro j hj
      unfold dyadicStart
      simp only [Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,div_pow,one_pow]
      have hpow : (2:ℝ)^j≠0 := by positivity
      field_simp [h0'.ne',hpow]
      ring
    _≤_ := by
      rw [Finset.sum_add_distrib,← Finset.mul_sum]
      have h1 : (∑ j∈Finset.range N,(1/2:ℝ)^j)≤2 := by linarith [half_geom_sum N,show 0≤(2:ℝ)*(1/2:ℝ)^N by positivity]
      have h2 : (∑ j∈Finset.range N,(j:ℝ)*(1/2:ℝ)^j)≤2 := by linarith [half_weighted_sum N,show 0≤(2*(N:ℝ)+2)*(1/2:ℝ)^N by positivity]
      have hh := mul_le_mul_of_nonneg_left h1 (show 0≤loglogScale L0+1 by linarith)
      have hh' := mul_le_mul_of_nonneg_left (add_le_add hh h2) (show 0≤1/(L0:ℝ) by positivity)
      convert hh' using 1
      ring

end DivisorWindow

namespace DivisorWindow
open BigOperators Finset
variable {P : ℕ} [NeZero P]

def badAll (L0 : ℕ) (f : ZMod P→ℂ) (ν : ℝ) : Set (ZMod P) :=
  {x | ∃ L≥L0,x∈testBad L f ν}

theorem window_variance_nonneg (f : ZMod P→ℂ) : 0≤variance f := by
  unfold variance avgNormSq
  exact mul_nonneg (inv_nonneg.mpr (by positivity)) (Finset.sum_nonneg (fun _ _=>Complex.normSq_nonneg _))

theorem grid_probability_bound (L0 K j k : ℕ) (h0 : 0<L0)
    (ν : ℝ) (hν : 0<ν) (f : ZMod P→ℂ) (hμ : 0<muR f) (C : ℝ) (hC : 0≤C)
    (hvar : ∀ L>0,avgNormSq (fun x=>win L f x-mean f)≤C*loglogScale L/(L:ℝ)*variance f) :
    uniformProb (testBad (gridLength L0 K j k) f (ν/4))≤
      (C*variance f/(ν/4*muR f)^2)*((loglogScale (dyadicStart L0 j)+1)/(dyadicStart L0 j:ℝ)) := by
  let L := gridLength L0 K j k
  let s := dyadicStart L0 j
  have hs : 0<s := by dsimp [s,dyadicStart]; positivity
  have hsl : s≤L := by dsimp [s,L,gridLength]; omega
  have hL : 0<L := hs.trans_le hsl
  have hh := chebyshev_window L f (ν/4) (by linarith) hμ
  have hT : 0<(ν/4*muR f)^2 := by positivity
  have hV : 0≤variance f := window_variance_nonneg f
  have hratio := loglogScale_tail (s:ℝ) L (by exact_mod_cast (show 1≤s by omega)) (by exact_mod_cast hsl)
  have hcoef : 0≤C*variance f/(ν/4*muR f)^2 := by positivity
  apply hh.trans
  apply (div_le_div_of_nonneg_right (hvar L hL) hT.le).trans
  have hp := mul_le_mul_of_nonneg_left hratio hcoef
  convert hp using 1
  ring

theorem probability_all_longer (L0 : ℕ) (h0 : 0<L0) (ν : ℝ) (hν : 0<ν) (hν1 : ν≤1)
    (f : ZMod P→ℂ) (hμ : 0<muR f) (hf : ∀ x,0≤(f x).re)
    (C : ℝ) (hC : 0≤C)
    (hvar : ∀ L>0,avgNormSq (fun x=>win L f x-mean f)≤C*loglogScale L/(L:ℝ)*variance f) :
    uniformProb (badAll L0 f ν)≤
      (320*C*(2+4/loglogScale 1))*variance f*loglogScale L0 /
        ((muR f)^2*(L0:ℝ)*ν^3) := by
  classical
  let K := ⌈8/ν⌉₊
  have hK : 0<K := Nat.ceil_pos.mpr (by positivity)
  have hKp : 0<(K:ℝ) := by exact_mod_cast hK
  have hKlo : 8/ν≤(K:ℝ) := Nat.le_ceil _
  have hKν : 1/(K:ℝ)≤ν/4 := by
    apply (div_le_iff₀ hKp).mpr
    have hh := (div_le_iff₀ hν).mp hKlo
    nlinarith
  have hKhi : (K:ℝ)<8/ν+1 := Nat.ceil_lt_add_one (by positivity)
  have hKcount : (2*K+2:ℝ)≤20/ν := by
    apply (le_div_iff₀ hν).mpr
    have hh := mul_lt_mul_of_pos_right hKhi hν
    rw [add_mul,div_mul_cancel₀ _ hν.ne',one_mul] at hh
    nlinarith
  let E : ℕ×Fin (2*K+2) → Set (ZMod P) := fun z=>testBad (gridLength L0 K z.1 z.2.val) f (ν/4)
  have hcover : ∀ x∈badAll L0 f ν,∃ z,x∈E z := by
    intro x hx
    by_contra H
    push Not at H
    have hg : ∀ j k, k<2*K+2 → |realWin (gridLength L0 K j k) f x-muR f|≤ν/4*muR f := by
      intro j k hk
      exact le_of_not_gt (H (j,⟨k,hk⟩))
    obtain ⟨L,hL,hbad⟩ := hx
    exact (not_lt_of_ge (grid_good_implies_all f hf x ν hν hν1 hμ L0 K h0 hK hKν hg L hL)) hbad
  obtain ⟨I,hI⟩ := finite_cover_bound E (badAll L0 f ν) hcover
  let N := I.sup (fun z=>z.1)+1
  have hsub : I⊆(Finset.range N)×ˢ(Finset.univ : Finset (Fin (2*K+2))) := by
    intro z hz
    apply Finset.mem_product.mpr
    refine ⟨Finset.mem_range.mpr ?_,Finset.mem_univ _⟩
    have hh : z.1≤I.sup (fun z : ℕ×Fin (2*K+2)=>z.1) := Finset.le_sup (f:=fun z : ℕ×Fin (2*K+2)=>z.1) hz
    exact Nat.lt_succ_of_le hh
  let Z := C*variance f/(ν/4*muR f)^2
  have hV : 0≤variance f := window_variance_nonneg f
  have hZ : 0≤Z := by dsimp [Z]; positivity
  have hsum : uniformProb (badAll L0 f ν)≤
      ((2*K+2:ℕ):ℝ)*Z*((2*loglogScale L0+4)/(L0:ℝ)) := by
    apply hI.trans
    apply (Finset.sum_le_sum_of_subset_of_nonneg hsub (fun z _ _=>uniformProb_nonneg (E z))).trans
    rw [Finset.sum_product]
    calc
      _≤∑ j∈Finset.range N,∑ _k : Fin (2*K+2),Z*((loglogScale (dyadicStart L0 j)+1)/(dyadicStart L0 j:ℝ)) := by
        apply Finset.sum_le_sum
        intro j hj
        apply Finset.sum_le_sum
        intro k hk
        exact grid_probability_bound L0 K j k h0 ν hν f hμ C hC hvar
      _=(((2*K+2:ℕ):ℝ)*Z)*(∑ j∈Finset.range N,(loglogScale (dyadicStart L0 j)+1)/(dyadicStart L0 j:ℝ)) := by
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro j hj
        simp [nsmul_eq_mul,mul_assoc]
      _≤_ := mul_le_mul_of_nonneg_left (dyadic_envelope_sum L0 N h0) (by positivity)
  have hG : 0<loglogScale 1 := loglogScale_pos 1 le_rfl
  have hGL : loglogScale 1≤loglogScale L0 := loglogScale_mono 1 L0 le_rfl (by exact_mod_cast (show 1≤L0 by omega))
  have hGLp : 0<loglogScale L0 := hG.trans_le hGL
  have hL0p : 0<(L0:ℝ) := by exact_mod_cast h0
  have hg : 2*loglogScale L0+4≤(2+4/loglogScale 1)*loglogScale L0 := by
    have hh := mul_le_mul_of_nonneg_left hGL (by positivity : 0≤4/loglogScale 1)
    rw [div_mul_cancel₀ _ hG.ne'] at hh
    nlinarith
  apply hsum.trans
  calc
    _≤(20/ν)*Z*(((2+4/loglogScale 1)*loglogScale L0)/(L0:ℝ)) := by
      apply mul_le_mul
      · exact mul_le_mul_of_nonneg_right (by push_cast; exact hKcount) hZ
      · exact div_le_div_of_nonneg_right hg hL0p.le
      · positivity
      · positivity
    _=_ := by dsimp [Z]; field_simp [hν.ne',hμ.ne',hL0p.ne',hG.ne']; ring

theorem unconditional_theorem_B :
    ∃ B : ℝ,0<B ∧ ∀ (P : ℕ) [NeZero P] (L0 : ℕ),2≤L0 →
      ∀ (ν : ℝ),0<ν → ν≤1 → ∀ f : ZMod P→ℂ,GcdEven f →
        0<muR f → (∀ x,0≤(f x).re) →
        uniformProb (badAll L0 f ν)≤B*variance f*loglogScale L0 /
          ((muR f)^2*(L0:ℝ)*ν^3) := by
  obtain ⟨C,hC,hupper⟩ := unconditional_universal_upper
  have hG : 0<loglogScale 1 := loglogScale_pos 1 le_rfl
  refine ⟨320*C*(2+4/loglogScale 1),by positivity,?_⟩
  intro P hP L0 h0 ν hν hν1 f he hμ hf
  exact probability_all_longer L0 (by omega) ν hν hν1 f hμ hf C hC.le (fun L hL=>hupper P L hL f he)

end DivisorWindow

namespace DivisorWindow
variable {P : ℕ} [NeZero P]

theorem testBad_relative (L : ℕ) (f : ZMod P→ℂ) (ν : ℝ) (hμ : 0<muR f) (x : ZMod P) :
    x∈testBad L f ν ↔ ν < |realWin L f x/muR f-1| := by
  change ν*muR f < |realWin L f x-muR f| ↔ _
  rw [show realWin L f x/muR f-1=(realWin L f x-muR f)/muR f by field_simp [hμ.ne']]
  rw [abs_div,abs_of_pos hμ,lt_div_iff₀ hμ]

theorem badAll_relative (L0 : ℕ) (f : ZMod P→ℂ) (ν : ℝ) (hμ : 0<muR f) (x : ZMod P) :
    x∈badAll L0 f ν ↔ ∃ L≥L0,ν < |realWin L f x/muR f-1| := by
  change (∃ L≥L0,x∈testBad L f ν)↔_
  simp_rw [testBad_relative _ f ν hμ x]

end DivisorWindow

#print axioms DivisorWindow.realWin_sum
#print axioms DivisorWindow.realSum_mono
#print axioms DivisorWindow.realSum_eq
#print axioms DivisorWindow.bracket_good
#print axioms DivisorWindow.dyadic_cover
#print axioms DivisorWindow.grid_bracket
#print axioms DivisorWindow.grid_good_implies_all
#print axioms DivisorWindow.uniformProb_mono
#print axioms DivisorWindow.uniformProb_nonneg
#print axioms DivisorWindow.chebyshev_window
#print axioms DivisorWindow.uniformProb_finite_union
#print axioms DivisorWindow.finite_cover_bound
#print axioms DivisorWindow.loglog_mul_bound
#print axioms DivisorWindow.dyadic_loglog
#print axioms DivisorWindow.half_geom_sum
#print axioms DivisorWindow.half_weighted_sum
#print axioms DivisorWindow.dyadic_envelope_sum
#print axioms DivisorWindow.window_variance_nonneg
#print axioms DivisorWindow.grid_probability_bound
#print axioms DivisorWindow.probability_all_longer
#print axioms DivisorWindow.unconditional_theorem_B
#print axioms DivisorWindow.testBad_relative
#print axioms DivisorWindow.badAll_relative
