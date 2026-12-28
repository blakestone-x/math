import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.ZMod.Basic
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.Algebra.Group.Prod
import Mathlib.Algebra.Group.Pi.Lemmas
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Tactic

namespace SandpileMoments
open Filter Finset
open scoped Topology
noncomputable section

-- f_{n+1} in the manuscript, with q = p⁻¹.
def coeff (q : ℝ) : ℕ→ℝ
  | 0 => 1
  | n+1 => -(q^(n+1))/(1-q^(n+1))*coeff q n

theorem coeff_zero (q : ℝ) : coeff q 0=1 := rfl

theorem coeff_succ (q : ℝ) (n : ℕ) :
    coeff q (n+1)=-(q^(n+1))/(1-q^(n+1))*coeff q n := rfl

theorem coeff_closed {q : ℝ} (hq0 : 0<q) (hq1 : q<1) (n : ℕ) :
    coeff q n=(-1:ℝ)^n*q^(∑ i∈range n,(i+1))/∏ i∈range n,(1-q^(i+1)) := by
  induction n with
  | zero => simp [coeff]
  | succ n ih =>
    have hqn : q^(n+1)<1 := pow_lt_one₀ hq0.le hq1 (by omega)
    have hd : 1-q^(n+1)≠0 := by linarith
    rw [coeff_succ,ih,Finset.sum_range_succ,Finset.prod_range_succ,pow_succ (-1:ℝ),pow_add]
    field_simp [hd]
    ring

theorem triangular_exponent (n : ℕ) :
    2*(∑ i∈range n,(i+1))=n*(n+1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ]
    nlinarith

def term (q z : ℝ) (n : ℕ) : ℝ := coeff q n*z^n

theorem term_ratio_bound {q z : ℝ} (hq0 : 0<q) (hq1 : q<1) :
    ∀ᶠ n : ℕ in atTop, ‖term q z (n+1)‖ ≤ (1/2:ℝ)*‖term q z n‖ := by
  have hlim : Tendsto (fun n : ℕ => q^n) atTop (𝓝 0) := tendsto_pow_atTop_nhds_zero_of_lt_one hq0.le hq1
  have hlim' : Tendsto (fun n : ℕ => q^(n+1)) atTop (𝓝 0) := hlim.comp (tendsto_add_atTop_nat 1)
  have hsmall : ∀ᶠ n : ℕ in atTop,q^(n+1)<1/(2* |z|+1) :=
    hlim'.eventually_lt_const (by positivity)
  filter_upwards [hsmall] with n hn
  have hqn : 0<q^(n+1) := pow_pos hq0 _
  have hden : 0<1-q^(n+1) := sub_pos.mpr (pow_lt_one₀ hq0.le hq1 (by omega))
  have hr : q^(n+1)/(1-q^(n+1))* |z|≤(1:ℝ)/2 := by
    have hh := (lt_div_iff₀ (show 0<2* |z|+1 by positivity)).1 hn
    rw [div_mul_eq_mul_div]
    apply (div_le_iff₀ hden).2
    nlinarith
  rw [term,coeff_succ,pow_succ z,Real.norm_eq_abs,abs_mul,abs_mul,abs_div,abs_neg,
      abs_of_pos hqn,abs_of_pos hden,abs_mul]
  rw [term,Real.norm_eq_abs,abs_mul]
  calc
    _ = (q^(n+1)/(1-q^(n+1))* |z|)*(|coeff q n| * |z^n|) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_right hr (by positivity)

theorem term_summable {q : ℝ} (hq0 : 0<q) (hq1 : q<1) (z : ℝ) :
    Summable (term q z) :=
  summable_of_ratio_norm_eventually_le (by norm_num : (1/2:ℝ)<1) (term_ratio_bound hq0 hq1)

theorem term_abs_summable {q : ℝ} (hq0 : 0<q) (hq1 : q<1) (z : ℝ) :
    Summable (fun n=>|term q z n|) := by
  have h := summable_of_ratio_norm_eventually_le (by norm_num : (1/2:ℝ)<1)
    (f:=fun n=>|term q z n|) (by
      filter_upwards [term_ratio_bound (z:=z) hq0 hq1] with n hn
      simpa [Real.norm_eq_abs] using hn)
  exact h

def G (q z : ℝ) : ℝ := ∑' n,term q z n

theorem G_zero (q : ℝ) : G q 0=1 := by
  unfold G
  rw [tsum_eq_single 0]
  · simp [term,coeff]
  · intro n hn
    simp [term,zero_pow hn]

theorem term_functional_recurrence {q : ℝ} (hq0 : 0<q) (hq1 : q<1) (z : ℝ) (n : ℕ) :
    term q z (n+1)=term q (q*z) (n+1)-(q*z)*term q (q*z) n := by
  have hh : 1-q^(n+1)≠0 := (sub_pos.mpr (pow_lt_one₀ hq0.le hq1 (by omega))).ne'
  have hc : (1-q^(n+1))*coeff q (n+1)= -(q^(n+1))*coeff q n := by
    rw [coeff_succ]
    field_simp [hh]
  unfold term
  rw [mul_pow,mul_pow,pow_succ z,pow_succ q]
  have hmul := congrArg (fun a : ℝ=>a*z^(n+1)) hc
  rw [pow_succ q,pow_succ z] at hmul
  linear_combination hmul

theorem G_functional {q : ℝ} (hq0 : 0<q) (hq1 : q<1) (z : ℝ) :
    G q z=(1-q*z)*G q (q*z) := by
  let g:=term q (q*z)
  have hs : Summable g := term_summable hq0 hq1 _
  have hz : Summable (term q z) := term_summable hq0 hq1 _
  have htail : Summable (fun n=>g (n+1)) := summable_nat_add_iff 1 |>.2 hs
  have hmul : Summable (fun n=>(q*z)*g n) := hs.mul_left _
  unfold G
  rw [hz.tsum_eq_zero_add]
  have he : (∑' n,term q z (n+1))=(∑' n,(g (n+1)-(q*z)*g n)) :=
    tsum_congr (fun n=>term_functional_recurrence hq0 hq1 z n)
  rw [he,htail.tsum_sub hmul,tsum_mul_left]
  have hshift := hs.tsum_eq_zero_add
  change (∑' n, g n)=g 0+(∑' n,g (n+1)) at hshift
  change term q z 0+((∑' n,g (n+1))-(q*z)*(∑' n,g n)) = (1-q*z)*(∑' n,g n)
  have h0 : term q z 0=1 := by simp [term,coeff]
  have hg0 : g 0=1 := by simp [g,term,coeff]
  rw [hg0] at hshift
  rw [h0]
  linarith

theorem G_finite_product {q : ℝ} (hq0 : 0<q) (hq1 : q<1) (z : ℝ) (N : ℕ) :
    G q z=(∏ i∈range N,(1-q^(i+1)*z))*G q (q^N*z) := by
  induction N with
  | zero => simp
  | succ n ih =>
    calc
      G q z = (∏ i∈range n,(1-q^(i+1)*z))*G q (q^n*z) := ih
      _ = _ := by
        rw [G_functional hq0 hq1 (q^n*z),Finset.prod_range_succ,pow_succ q]
        rw [show q*(q^n*z)=q^n*q*z by ring]
        ring

theorem G_at_inverse_powers {q : ℝ} (hq0 : 0<q) (hq1 : q<1) (s : ℕ) (hs : 1≤s) :
    G q ((q⁻¹)^s)=0 := by
  rw [G_finite_product hq0 hq1 _ s]
  have hprod : (∏ i∈range s,(1-q^(i+1)*(q⁻¹)^s))=0 := by
    apply Finset.prod_eq_zero (i:=s-1) (mem_range.2 (by omega))
    rw [show s-1+1=s by omega,inv_pow,mul_inv_cancel₀ (pow_ne_zero _ hq0.ne')]
    ring
  rw [hprod,zero_mul]

-- Source f_r moment: n is r−1, hence the extra factor z.
def annTerm (q z : ℝ) (n : ℕ) : ℝ := coeff q n*z^(n+1)

theorem annTerm_eq (q z : ℝ) (n : ℕ) : annTerm q z n=z*term q z n := by
  unfold annTerm term
  rw [pow_succ]
  ring

theorem ann_summable {q : ℝ} (hq0 : 0<q) (hq1 : q<1) (z : ℝ) :
    Summable (annTerm q z) := by
  change Summable (fun n=>annTerm q z n)
  simp_rw [annTerm_eq]
  exact (term_summable hq0 hq1 z).mul_left _

theorem ann_abs_summable {q : ℝ} (hq0 : 0<q) (hq1 : q<1) (z : ℝ) :
    Summable (fun n=>|annTerm q z n|) := by
  simp_rw [annTerm_eq,abs_mul]
  exact (term_abs_summable hq0 hq1 z).mul_left _

theorem ann_tsum_eq (q z : ℝ) : (∑' n,annTerm q z n)=z*G q z := by
  simp_rw [annTerm_eq,tsum_mul_left,G]

theorem exact_scalar_annihilation {p : ℝ} (hp : 1<p) (s : ℕ) (hs : 1≤s) :
    (∑' n,coeff p⁻¹ n*(p^s)^(n+1))=0 := by
  have hq0 : 0<p⁻¹ := by positivity
  have hq1 : p⁻¹<1 := inv_lt_one_of_one_lt₀ hp
  have h := G_at_inverse_powers hq0 hq1 s hs
  rw [inv_inv] at h
  change (∑' n,annTerm p⁻¹ (p^s) n)=0
  rw [ann_tsum_eq,h,mul_zero]

section HomCounts
variable {H A B : Type*} [AddCommGroup H] [AddCommGroup A] [AddCommGroup B]

def torsion (n : ℕ) (H : Type*) [AddCommGroup H] :=
  {x : H // n • x=0}

def torsionIntEquiv (n : ℕ) (H : Type*) [AddCommGroup H] :
    torsion n H ≃ {f : ℤ→+H // f n=0} where
  toFun x := ⟨zmultiplesHom H x.val,by simp [x.property]⟩
  invFun f := ⟨(zmultiplesHom H).symm f.val,by
    have hh := congrArg (fun g : ℤ→+H=>g (n:ℤ)) ((zmultiplesHom H).apply_symm_apply f.val)
    simpa [f.property] using hh⟩
  left_inv x := Subtype.ext ((zmultiplesHom H).symm_apply_apply x.val)
  right_inv f := Subtype.ext ((zmultiplesHom H).apply_symm_apply f.val)

def cyclicHomEquiv (n : ℕ) (H : Type*) [AddCommGroup H] :
    (ZMod n→+H) ≃ torsion n H := (ZMod.lift n).symm.trans (torsionIntEquiv n H).symm

theorem cyclic_hom_count (n : ℕ) (H : Type*) [AddCommGroup H] :
    Nat.card (ZMod n→+H)=Nat.card (torsion n H) := Nat.card_congr (cyclicHomEquiv n H)

def productHomEquiv : (A×B→+H) ≃ (A→+H)×(B→+H) where
  toFun f := (f.comp (AddMonoidHom.inl A B),f.comp (AddMonoidHom.inr A B))
  invFun f := f.1.coprod f.2
  left_inv f := AddMonoidHom.coprod_unique f
  right_inv f := by ext <;> simp

theorem product_hom_count :
    Nat.card (A×B→+H)=Nat.card (A→+H)*Nat.card (B→+H) := by
  rw [Nat.card_congr (productHomEquiv (A:=A) (B:=B) (H:=H)),Nat.card_prod]

def piHomEquiv (I : Type*) [Fintype I] [DecidableEq I] :
    ((I→A)→+H) ≃ (I→(A→+H)) where
  toFun f i := f.comp (AddMonoidHom.single (fun _ : I=>A) i)
  invFun f := {
    toFun x := ∑ i,f i (x i)
    map_zero' := by simp
    map_add' x y := by simp [Finset.sum_add_distrib]
    }
  left_inv f := by
    apply AddMonoidHom.ext
    intro x
    change (∑ i,f (Pi.single i (x i)))=f x
    rw [←map_sum]
    congr 1
    ext i
    simp [Finset.sum_apply,Pi.single_apply]
  right_inv f := by
    funext i
    apply AddMonoidHom.ext
    intro a
    change (∑ j,f j ((Pi.single (M:=fun _ : I=>A) i a) j))=f i a
    rw [Finset.sum_eq_single i]
    · simp
    · intro j hj hne
      simp [Pi.single_eq_of_ne hne]
    · simp

theorem pi_hom_count (I : Type*) [Fintype I] [DecidableEq I] :
    Nat.card ((I→A)→+H)=Nat.card (A→+H)^(Fintype.card I) := by
  rw [Nat.card_congr (piHomEquiv (A:=A) (H:=H) I),Nat.card_fun,Nat.card_eq_fintype_card (α:=I)]

abbrev LongGroup (p n k : ℕ) := (Fin n→ZMod p)×ZMod (p^k)

theorem long_group_hom_count (p n k : ℕ) (H : Type*) [AddCommGroup H] :
    Nat.card (LongGroup p n k→+H) =
      (Nat.card (torsion p H))^n * Nat.card (torsion (p^k) H) := by
  rw [product_hom_count,pi_hom_count,cyclic_hom_count,cyclic_hom_count,Fintype.card_fin]

def homDiff (p k : ℕ) (H : Type*) [AddCommGroup H] (n : ℕ) : ℝ :=
  coeff (p:ℝ)⁻¹ n *
    ((Nat.card (LongGroup p n (k+1)→+H):ℝ)-(Nat.card (LongGroup p n k→+H):ℝ))

theorem homDiff_factor (p k : ℕ) (H : Type*) [AddCommGroup H] (n : ℕ) :
    homDiff p k H n =
      term (p:ℝ)⁻¹ (Nat.card (torsion p H):ℝ) n *
      ((Nat.card (torsion (p^(k+1)) H):ℝ)-(Nat.card (torsion (p^k) H):ℝ)) := by
  unfold homDiff term
  rw [long_group_hom_count,long_group_hom_count]
  push_cast
  ring

theorem actual_hom_difference_summable (p k : ℕ) (hp : 1<p) (H : Type*) [AddCommGroup H] :
    Summable (homDiff p k H) := by
  change Summable (fun n=>homDiff p k H n)
  simp_rw [homDiff_factor]
  have hp' : (1:ℝ)<p := by exact_mod_cast hp
  exact (term_summable (by positivity : 0<(p:ℝ)⁻¹) (inv_lt_one_of_one_lt₀ hp') _).mul_right _

theorem actual_hom_difference_abs_summable (p k : ℕ) (hp : 1<p) (H : Type*) [AddCommGroup H] :
    Summable (fun n=>|homDiff p k H n|) := by
  simp_rw [homDiff_factor,abs_mul]
  have hp' : (1:ℝ)<p := by exact_mod_cast hp
  exact (term_abs_summable (by positivity : 0<(p:ℝ)⁻¹) (inv_lt_one_of_one_lt₀ hp') _).mul_right _

-- Exact cancellation for every target with p-torsion count p^s, s≥1.
-- The multiplicative prefactor is the difference of its actual two torsion counts.
theorem actual_hom_difference_annihilates (p k s : ℕ) (hp : 1<p) (hs : 1≤s)
    (H : Type*) [AddCommGroup H] (hcard : Nat.card (torsion p H)=p^s) :
    (∑' n,homDiff p k H n)=0 := by
  simp_rw [homDiff_factor,hcard,Nat.cast_pow,tsum_mul_right]
  have hp' : (1:ℝ)<p := by exact_mod_cast hp
  have hg := G_at_inverse_powers (by positivity : 0<(p:ℝ)⁻¹)
    (inv_lt_one_of_one_lt₀ hp') s hs
  rw [inv_inv] at hg
  change (G (p:ℝ)⁻¹ ((p:ℝ)^s))*_=0
  rw [hg,zero_mul]

theorem actual_hom_difference_flat (p k : ℕ) (H : Type*) [AddCommGroup H]
    (hflat : Nat.card (torsion (p^(k+1)) H)=Nat.card (torsion (p^k) H)) :
    (∑' n,homDiff p k H n)=0 := by
  simp_rw [homDiff_factor,hflat,sub_self,mul_zero,tsum_zero]

def truncMap (p n ell k : ℕ) (h : ell≤k) : LongGroup p n k→+LongGroup p n ell :=
  (AddMonoidHom.id _).prodMap (ZMod.castHom (pow_dvd_pow p h) (ZMod (p^ell))).toAddMonoidHom

theorem truncMap_surjective (p n ell k : ℕ) (h : ell≤k) :
    Function.Surjective (truncMap p n ell k h) := by
  intro x
  obtain ⟨y,hy⟩ := ZMod.castHom_surjective (pow_dvd_pow p h) x.2
  exact ⟨(x.1,y),Prod.ext rfl hy⟩

theorem cyclic_truncation_kernel {p ell k : ℕ} (hp : 0<p) (h : ell≤k)
    (x : ZMod (p^k)) :
    ZMod.castHom (pow_dvd_pow p h) (ZMod (p^ell)) x=0 ↔ ∃ y:ZMod (p^k),p^ell • y=x := by
  letI : NeZero (p^k) := ⟨pow_ne_zero _ hp.ne'⟩
  constructor
  · intro hx
    obtain ⟨a,rfl⟩ := ZMod.natCast_zmod_surjective x
    rw [map_natCast,ZMod.natCast_eq_zero_iff] at hx
    obtain ⟨b,hb⟩ := hx
    refine ⟨(b:ZMod (p^k)),?_⟩
    rw [nsmul_eq_mul,hb,Nat.cast_mul]
  · rintro ⟨y,rfl⟩
    rw [map_nsmul,nsmul_eq_mul,ZMod.natCast_self,zero_mul]

def scaleHom (d : ℕ) (H : Type*) [AddCommGroup H] : H→+H where
  toFun := (d • ·)
  map_zero' := nsmul_zero _
  map_add' _ _ := nsmul_add _ _ _

theorem short_factor_killed {p ell : ℕ} (hell : 1≤ell) (x : ZMod p) :
    p^ell • x=0 := by
  rw [nsmul_eq_mul]
  have hp : p∣p^ell := by simpa using pow_dvd_pow p hell
  rw [(ZMod.natCast_eq_zero_iff _ _).mpr hp,zero_mul]

theorem truncation_kernel_exact {p n ell k : ℕ} (hp : 0<p) (hell : 1≤ell) (h : ell≤k) :
    (truncMap p n ell k h).ker = (scaleHom (p^ell) (LongGroup p n k)).range := by
  ext x
  rw [AddMonoidHom.mem_ker,AddMonoidHom.mem_range]
  constructor
  · intro hx
    have hx1 : x.1=0 := congrArg Prod.fst hx
    have hx2 : ZMod.castHom (pow_dvd_pow p h) (ZMod (p^ell)) x.2=0 := congrArg Prod.snd hx
    obtain ⟨y,hy⟩ := (cyclic_truncation_kernel hp h x.2).1 hx2
    exact ⟨(0,y),Prod.ext (by simpa [scaleHom] using hx1.symm) hy⟩
  · rintro ⟨y,rfl⟩
    apply Prod.ext
    · funext i
      exact short_factor_killed hell (y.1 i)
    · exact (cyclic_truncation_kernel hp h _).2 ⟨y.2,rfl⟩

abbrev actualTruncatedQuotient (p n ell k : ℕ) :=
  LongGroup p n k ⧸ (scaleHom (p^ell) (LongGroup p n k)).range

noncomputable def truncatedGroupEquiv {p n ell k : ℕ} (hp : 0<p) (hell : 1≤ell) (h : ell≤k) :
    actualTruncatedQuotient p n ell k ≃+ LongGroup p n ell :=
  (QuotientAddGroup.quotientAddEquivOfEq (truncation_kernel_exact hp hell h).symm).trans
    (QuotientAddGroup.quotientKerEquivOfSurjective (truncMap p n ell k h)
      (truncMap_surjective p n ell k h))

noncomputable def successive_truncated_quotients_equiv {p n ell k : ℕ}
    (hp : 0<p) (hell : 1≤ell) (h : ell≤k) :
    actualTruncatedQuotient p n ell (k+1) ≃+ actualTruncatedQuotient p n ell k :=
  (truncatedGroupEquiv hp hell (h.trans (Nat.le_succ k))).trans
    (truncatedGroupEquiv hp hell h).symm

theorem cyclic_p_torsion_count {p : ℕ} (hp : 0<p) (k : ℕ) :
    Nat.card (torsion p (ZMod (p^(k+1))))=p := by
  letI : NeZero (p^(k+1)) := ⟨pow_ne_zero _ hp.ne'⟩
  have hpk : 0<p^k := pow_pos hp _
  let f : Fin p→torsion p (ZMod (p^(k+1))) := fun a=>
    ⟨((p^k*a.val:ℕ):ZMod (p^(k+1))),by
      rw [nsmul_eq_mul,←Nat.cast_mul,ZMod.natCast_eq_zero_iff]
      exact ⟨a.val,by rw [pow_succ']; ring⟩⟩
  have hval (i : Fin p) : ((f i).val).val=p^k*i.val := by
    dsimp [f]
    apply ZMod.val_natCast_of_lt
    rw [pow_succ]
    exact Nat.mul_lt_mul_of_pos_left i.isLt hpk
  have hinj : Function.Injective f := by
    intro a b h
    apply Fin.ext
    have hh := congrArg (fun x:torsion p (ZMod (p^(k+1)))=>x.val.val) h
    change (f a).val.val=(f b).val.val at hh
    rw [hval,hval] at hh
    exact Nat.eq_of_mul_eq_mul_left hpk hh
  have hsurj : Function.Surjective f := by
    intro x
    have hx := x.property
    change p • x.val=0 at hx
    rw [nsmul_eq_mul,←ZMod.natCast_zmod_val x.val,←Nat.cast_mul,ZMod.natCast_eq_zero_iff] at hx
    have hx' : p*p^k ∣ p*x.val.val := by simpa only [←pow_succ'] using hx
    obtain ⟨a,ha⟩ := Nat.dvd_of_mul_dvd_mul_left hp hx'
    have hat : a<p := by
      have h : p^k*a < p^k*p := calc
        _ = x.val.val := ha.symm
        _ < p^(k+1) := x.val.val_lt
        _ = _ := pow_succ _ _
      exact Nat.lt_of_mul_lt_mul_left h
    refine ⟨⟨a,hat⟩,Subtype.ext ?_⟩
    dsimp [f]
    rw [←ha,ZMod.natCast_zmod_val]
  rw [←Nat.card_congr (Equiv.ofBijective f ⟨hinj,hsurj⟩),Nat.card_fin]

def torsionPiEquiv (d : ℕ) {I : Type*} (B : I→Type*) [∀ i,AddCommGroup (B i)] :
    torsion d (∀ i,B i) ≃ (∀ i,torsion d (B i)) where
  toFun x i := ⟨x.val i,congrFun x.property i⟩
  invFun x := ⟨fun i=>(x i).val,funext (fun i=>(x i).property)⟩
  left_inv _x := Subtype.ext rfl
  right_inv _x := funext (fun _i=>Subtype.ext rfl)

theorem target_p_torsion_count {I : Type*} [Fintype I] (p : ℕ) (hp : 0<p) (e : I→ℕ) :
    Nat.card (torsion p (∀ i,ZMod (p^(e i+1))))=p^(Fintype.card I) := by
  rw [Nat.card_congr (torsionPiEquiv p (fun i=>ZMod (p^(e i+1)))),Nat.card_pi]
  simp_rw [cyclic_p_torsion_count hp]
  simp

theorem actual_hom_difference_all_cyclic_targets {I : Type*} [Fintype I] (p k : ℕ) (hp : 1<p)
    (e : I→ℕ) :
    (∑' n,homDiff p k (∀ i,ZMod (p^(e i+1))) n)=0 := by
  by_cases hI : 1≤Fintype.card I
  · exact actual_hom_difference_annihilates p k (Fintype.card I) hp hI _
      (target_p_torsion_count p (by omega) e)
  · have hzero : Fintype.card I=0 := by omega
    letI : IsEmpty I := Fintype.card_eq_zero_iff.mp hzero
    apply actual_hom_difference_flat
    rw [Nat.card_congr (torsionPiEquiv _ (fun i=>ZMod (p^(e i+1)))),
      Nat.card_congr (torsionPiEquiv _ (fun i=>ZMod (p^(e i+1))))]
    simp

end HomCounts

#print axioms coeff_zero
#print axioms coeff_succ
#print axioms coeff_closed
#print axioms triangular_exponent
#print axioms term_ratio_bound
#print axioms term_summable
#print axioms term_abs_summable
#print axioms G_zero
#print axioms term_functional_recurrence
#print axioms G_functional
#print axioms G_finite_product
#print axioms G_at_inverse_powers
#print axioms annTerm_eq
#print axioms ann_summable
#print axioms ann_abs_summable
#print axioms ann_tsum_eq
#print axioms exact_scalar_annihilation
#print axioms cyclic_hom_count
#print axioms product_hom_count
#print axioms pi_hom_count
#print axioms long_group_hom_count
#print axioms homDiff_factor
#print axioms actual_hom_difference_summable
#print axioms actual_hom_difference_abs_summable
#print axioms actual_hom_difference_annihilates
#print axioms actual_hom_difference_flat
#print axioms truncMap_surjective
#print axioms cyclic_truncation_kernel
#print axioms short_factor_killed
#print axioms truncation_kernel_exact
#print axioms cyclic_p_torsion_count
#print axioms target_p_torsion_count
#print axioms actual_hom_difference_all_cyclic_targets
#print axioms truncatedGroupEquiv
#print axioms successive_truncated_quotients_equiv
#print axioms cyclicHomEquiv
#print axioms piHomEquiv
#print axioms productHomEquiv
#print axioms torsionPiEquiv

end
end SandpileMoments

