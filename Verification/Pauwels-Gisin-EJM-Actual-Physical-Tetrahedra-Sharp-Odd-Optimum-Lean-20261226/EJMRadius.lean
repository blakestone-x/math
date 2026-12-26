import EJMPhysical
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Nat.Choose.Sum
open scoped BigOperators
namespace EJMRadius
open EJMFinite EJMPhysical
noncomputable section
set_option maxHeartbeats 1800000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

def mass {n : ℕ} (f : Amp n) (z : Q n) : ℝ :=
  ((starRingEnd ℂ) (f z)*f z).re

theorem mass_eq {n : ℕ} (f : Amp n) (z : Q n) : mass f z=(f z).re^2+(f z).im^2 := by
  simp [mass,Complex.mul_re]
  ring

theorem mass_nonneg {n : ℕ} (f : Amp n) (z : Q n) : 0≤mass f z := by rw [mass_eq]; positivity

def Flat {n : ℕ} (f : Amp n) : Prop := ∀ z, mass f z=1

def PairCondition {n : ℕ} (f : Amp n) : Prop :=
  ∀ z, mass f z+mass f (z+allOnes n)=2 ∧
    ((starRingEnd ℂ) (f z)*f (z+allOnes n)).re=0

theorem alpha_sq : ((Real.sqrt 2)⁻¹)^2=1/2 := by
  rw [inv_pow,Real.sq_sqrt (by norm_num)]
  norm_num

theorem H_pair {n : ℕ} (l : Fin n) (f : Amp n) (z : Q n) (hf : Flat f) :
    mass (H l f) z+mass (H l f) (z+unit l)=2 ∧
      ((starRingEnd ℂ) (H l f z)*H l f (z+unit l)).re=0 := by
  have hshift : z+unit l+unit l=z := by rw [add_assoc,cube_add_self,add_zero]
  have hchar : char (unit l) (z+unit l) = -char (unit l) z := by rw [char_add,char_self_unit,mul_neg_one]
  have hx := hf z
  have hy := hf (z+unit l)
  rw [mass_eq] at hx hy
  rw [mass_eq,mass_eq]
  have hsign : char (unit l) z=1 ∨ char (unit l) z=-1 := by unfold char; split <;> simp
  rcases hsign with hs|hs <;>
    simp only [H,X,Z,hshift,hchar,hs,Int.cast_neg,Int.cast_one,one_mul,neg_mul,neg_neg,
      Complex.mul_re,Complex.mul_im,Complex.conj_re,Complex.conj_im,Complex.add_re,Complex.add_im,
      Complex.neg_re,Complex.neg_im,← Complex.ofReal_inv,Complex.ofReal_re,Complex.ofReal_im,
      zero_mul,mul_zero,add_zero,sub_zero] <;>
    constructor
  · linear_combination 2*(Real.sqrt 2)⁻¹^2*(hx+hy)+4*alpha_sq
  · linear_combination (Real.sqrt 2)⁻¹^2*(hx-hy)
  · linear_combination 2*(Real.sqrt 2)⁻¹^2*(hx+hy)+4*alpha_sq
  · linear_combination -(Real.sqrt 2)⁻¹^2*(hx-hy)

theorem U_pair {n : ℕ} (hn : 2 ≤ n) (f : Amp n) (hf : Flat f) :
    PairCondition (U hn f) := by
  intro z
  have hp := H_pair (lastN n hn) f (tau z) hf
  simpa [mass,U,S,tau_add,tau_allOnes hn] using hp

theorem pair_flat_inverse {n : ℕ} (hn : 2 ≤ n) (g : Amp n) (hg : PairCondition g) :
    Flat (Udag hn g) := by
  intro z
  have hshift : z+unit (lastN n hn)+unit (lastN n hn)=z := by rw [add_assoc,cube_add_self,add_zero]
  have hσ : sigma (unit (lastN n hn))=allOnes n := by
    rw [← tau_allOnes hn,sigma_tau]
  have hp := hg (sigma z)
  rw [mass_eq,mass_eq] at hp
  rw [mass_eq]
  simp only [Udag,H,Sdag,X,Z,sigma_add,hσ,Complex.mul_re,Complex.mul_im,Complex.add_re,Complex.add_im,
      ← Complex.ofReal_inv,Complex.ofReal_re,Complex.ofReal_im,
      zero_mul,mul_zero,add_zero,sub_zero]
  have hsign : char (unit (lastN n hn)) z=1 ∨ char (unit (lastN n hn)) z=-1 := by unfold char; split <;> simp
  have hp2 := hp.2
  simp only [Complex.mul_re,Complex.conj_re,Complex.conj_im] at hp2
  rcases hsign with hs|hs <;> simp only [hs,Int.cast_one,Int.cast_neg,one_mul,Complex.one_re,Complex.one_im,Complex.neg_re,Complex.neg_im,zero_mul,mul_zero,add_zero,sub_zero,neg_mul] 
  · linear_combination (Real.sqrt 2)⁻¹^2*(hp.1+2*hp2)+2*alpha_sq
  · linear_combination (Real.sqrt 2)⁻¹^2*(hp.1-2*hp2)+2*alpha_sq

theorem pair_iff_in_ansatz {n : ℕ} (hn : 2 ≤ n) (g : Amp n) :
    PairCondition g ↔ ∃ f : Amp n, Flat f ∧ U hn f=g := by
  constructor
  · intro h
    exact ⟨Udag hn g,pair_flat_inverse hn g h,U_Udag hn g⟩
  · rintro ⟨f,hf,rfl⟩
    exact U_pair hn f hf

def magnet {n : ℕ} (z : Q n) : ℝ := ∑ j, (char (unit j) z:ℝ)
def signedMagnet {n : ℕ} (c z : Q n) : ℝ :=
  ∑ j, (char (unit j) c:ℝ)*(char (unit j) z:ℝ)

theorem signedMagnet_translate {n : ℕ} (c z : Q n) :
    signedMagnet c z=magnet (z+c) := by
  unfold signedMagnet magnet
  apply Finset.sum_congr rfl
  intro j hj
  rw [char_add,Int.cast_mul,mul_comm]

theorem signedMagnet_complement {n : ℕ} (c z : Q n) :
    signedMagnet c (z+allOnes n)=-signedMagnet c z := by
  unfold signedMagnet
  rw [← Finset.sum_neg_distrib]
  apply Finset.sum_congr rfl
  intro j hj
  have h : char (unit j) (allOnes n)=-1 := by rw [char_unit]; rfl
  rw [char_add,h,Int.cast_mul,Int.cast_neg,Int.cast_one]
  ring

theorem Z_mean {n : ℕ} (f : Amp n) (j : Fin n) :
    (inner f (Z (unit j) f)).re =
      (∑ z,(char (unit j) z:ℝ)*mass f z)/(Fintype.card (Q n):ℝ) := by
  unfold inner
  rw [show (Fintype.card (Q n):ℂ)=((Fintype.card (Q n):ℝ):ℂ) by norm_cast,Complex.div_ofReal_re]
  congr 1
  change Complex.reLm (∑ z,(starRingEnd ℂ) (f z)*Z (unit j) f z)=_
  rw [map_sum]
  apply Finset.sum_congr rfl
  intro z hz
  simp [Z,mass,Complex.mul_re,Complex.mul_im]
  ring

theorem signed_Z_sum {n : ℕ} (f : Amp n) (c : Q n) :
    ∑ j,(char (unit j) c:ℝ)*(inner f (Z (unit j) f)).re =
      (∑ z, mass f z*signedMagnet c z)/(Fintype.card (Q n):ℝ) := by
  simp_rw [Z_mean,div_eq_mul_inv,← mul_assoc]
  rw [← Finset.sum_mul]
  congr 1
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro z hz
  unfold signedMagnet
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j hj
  ring

theorem pair_score_bound {n : ℕ} (f : Amp n) (hf : PairCondition f) (c : Q n) :
    ∑ z,mass f z*signedMagnet c z ≤ ∑ z : Q n,|magnet z| := by
  let g : Q n → ℝ := fun z => mass f z*signedMagnet c z
  have ht := Equiv.sum_comp (Equiv.addRight (allOnes n)) g
  change (∑ z,g (z+allOnes n))=∑ z,g z at ht
  have hp : ∀ z, g z+g (z+allOnes n) ≤ 2*|signedMagnet c z| := by
    intro z
    have h1 := mass_nonneg f z
    have h2 := mass_nonneg f (z+allOnes n)
    have hsum := (hf z).1
    dsimp [g]
    rw [signedMagnet_complement]
    calc
      _ ≤ mass f z*|signedMagnet c z|+mass f (z+allOnes n)*|signedMagnet c z| :=
        add_le_add (mul_le_mul_of_nonneg_left (le_abs_self _) h1)
          (mul_le_mul_of_nonneg_left (neg_le_abs _) h2)
      _ = _ := by rw [← add_mul,hsum]
  have hsum := Finset.sum_le_sum (fun z (_ : z ∈ (Finset.univ : Finset (Q n))) => hp z)
  rw [Finset.sum_add_distrib,ht,← Finset.mul_sum] at hsum
  have he := Equiv.sum_comp (Equiv.addRight c) (fun z : Q n => |magnet z|)
  change (∑ z,|magnet (z+c)|)=∑ z : Q n,|magnet z| at he
  simp_rw [signedMagnet_translate] at hsum
  rw [he] at hsum
  change ∑ z,g z ≤ _
  linarith

theorem absolute_Z_sum_bound {n : ℕ} (f : Amp n) (hf : PairCondition f) :
    ∑ j,|(inner f (Z (unit j) f)).re| ≤ (∑ z : Q n,|magnet z|)/(Fintype.card (Q n):ℝ) := by
  let c : Q n := fun j => if 0≤(inner f (Z (unit j) f)).re then 0 else 1
  have hc : ∀ j, (char (unit j) c:ℝ)*(inner f (Z (unit j) f)).re =
      |(inner f (Z (unit j) f)).re| := by
    intro j
    rw [char_unit]
    by_cases h : 0≤(inner f (Z (unit j) f)).re
    · simp [c,h,sign2,abs_of_nonneg h]
    · simp [c,h,sign2,abs_of_neg (lt_of_not_ge h)]
  have hh := signed_Z_sum f c
  simp_rw [hc] at hh
  rw [hh]
  exact div_le_div_of_nonneg_right (pair_score_bound f hf c) (by positivity)

theorem physical_upper_bound {n : ℕ} (hn : 2 ≤ n) (f : Amp n) (hf : Flat f)
    (a : ℝ) (ha : ∀ j, |(inner (U hn f) (Z (unit j) (U hn f))).re|=a) :
    (n:ℝ)*a ≤ (∑ z : Q n,|magnet z|)/(2^n:ℝ) := by
  have h := absolute_Z_sum_bound (U hn f) (U_pair hn f hf)
  simp_rw [ha] at h
  simpa [Finset.sum_const,card_cube,nsmul_eq_mul] using h

def ones {n : ℕ} (z : Q n) : Finset (Fin n) := Finset.univ.filter (fun i => z i=1)
def fromSet {n : ℕ} (s : Finset (Fin n)) : Q n := fun i => if i∈s then 1 else 0

theorem ones_fromSet {n : ℕ} (s : Finset (Fin n)) : ones (fromSet s)=s := by
  ext i
  simp [ones,fromSet]

theorem fromSet_ones {n : ℕ} (z : Q n) : fromSet (ones z)=z := by
  funext i
  have h : ∀ x : ZMod 2,x=0 ∨ x=1 := by decide +kernel
  rcases h (z i) with h0|h1
  · simp [fromSet,ones,h0]
  · simp [fromSet,ones,h1]

theorem weight_card {n : ℕ} (z : Q n) : weight z=(ones z).card := by
  unfold weight ones
  rw [Finset.card_filter]
  apply Finset.sum_congr rfl
  intro i hi
  have h : ∀ x : ZMod 2,x=0 ∨ x=1 := by decide +kernel
  rcases h (z i) with h0|h1
  · simp [h0]
  · rw [h1]; decide

theorem magnet_weight {n : ℕ} (z : Q n) : magnet z=(n:ℝ)-2*weight z := by
  unfold magnet weight
  have hh : ∀ i : Fin n, (char (unit i) z:ℝ)=1-2*((z i).val:ℝ) := by
    intro i
    rw [char_unit]
    have h : ∀ x : ZMod 2,x=0 ∨ x=1 := by decide +kernel
    rcases h (z i) with h0|h1
    · simp [h0,sign2]
    · have hv : (1:ZMod 2).val=1 := by decide
      norm_num [h1,sign2,hv]
  simp_rw [hh,Finset.sum_sub_distrib,← Finset.mul_sum]
  simp [Nat.cast_sum]

def setEquiv (n : ℕ) : Q n ≃ Finset (Fin n) where
  toFun := ones
  invFun := fromSet
  left_inv := fromSet_ones
  right_inv := ones_fromSet

theorem card_weight_fiber {n : ℕ} (k : ℕ) :
    (Finset.univ.filter (fun z : Q n => weight z=k)).card=Nat.choose n k := by
  classical
  let T : Finset (Finset (Fin n)) := Finset.powersetCard k Finset.univ
  have he : (Finset.univ.filter (fun z : Q n => weight z=k)).map (setEquiv n).toEmbedding=T := by
    ext t
    simp only [Finset.mem_map,Finset.mem_filter,Finset.mem_univ,true_and,T,Finset.mem_powersetCard,
      Finset.subset_univ,true_and]
    constructor
    · rintro ⟨z,hz,rfl⟩
      simpa [setEquiv,← weight_card] using hz
    · intro ht
      refine ⟨fromSet t,?_,?_⟩
      · rw [weight_card,ones_fromSet,ht]
      · exact ones_fromSet t
  rw [← Finset.card_map (f := (setEquiv n).toEmbedding),he,Finset.card_powersetCard]
  simp

theorem magnet_complement {n : ℕ} (z : Q n) : magnet (z+allOnes n)=-magnet z := by
  have h := signedMagnet_complement (0:Q n) z
  simpa [signedMagnet,magnet,char_zero] using h

theorem sum_abs_eq_twice_pos {n : ℕ} :
    ∑ z : Q n,|magnet z| = 2*(∑ z : Q n, if 0<magnet z then magnet z else 0) := by
  let p : Q n → ℝ := fun z => if 0<magnet z then magnet z else 0
  have ht := Equiv.sum_comp (Equiv.addRight (allOnes n)) p
  change (∑ z,p (z+allOnes n))=∑ z,p z at ht
  have he : ∀ z, |magnet z|=p z+p (z+allOnes n) := by
    intro z
    dsimp [p]
    rw [magnet_complement]
    by_cases h : 0<magnet z
    · simp [h,abs_of_pos h,show ¬0 < -magnet z by linarith]
    · have hle := le_of_not_gt h
      by_cases h0 : magnet z=0
      · simp [h0]
      · have hn : magnet z<0 := lt_of_le_of_ne hle h0
        simp [h,abs_of_neg hn,show 0 < -magnet z by linarith]
  simp_rw [he]
  rw [Finset.sum_add_distrib,ht]
  ring

theorem positive_weight_sum {n k : ℕ} (hk : ∀ z : Q n, 0<magnet z ↔ weight z<k) :
    (∑ z : Q n, if 0<magnet z then magnet z else 0) =
      ∑ w ∈ Finset.range k, ((n:ℝ)-2*w)*Nat.choose n w := by
  simp_rw [hk]
  rw [← Finset.sum_filter]
  have hf := Finset.sum_fiberwise_eq_sum_filter (Finset.univ : Finset (Q n)) (Finset.range k) weight magnet
  simp only [Finset.mem_range] at hf
  rw [← hf]
  apply Finset.sum_congr rfl
  intro w hw
  have he : (∑ z ∈ Finset.univ.filter (fun z : Q n => weight z=w), magnet z) =
      ∑ z ∈ Finset.univ.filter (fun z : Q n => weight z=w), ((n:ℝ)-2*w) := by
    apply Finset.sum_congr rfl
    intro z hz
    rw [magnet_weight,(Finset.mem_filter.mp hz).2]
  rw [he,Finset.sum_const,card_weight_fiber,nsmul_eq_mul,mul_comm]

theorem choose_telescope (m k : ℕ) (hk : k≤m) :
    (∑ w ∈ Finset.range (k+1), (((m+1:ℕ):ℝ)-2*w)*Nat.choose (m+1) w) =
      ((m+1:ℕ):ℝ)*Nat.choose m k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Finset.sum_range_succ,ih (by omega)]
    have h1 := Nat.add_one_mul_choose_eq m k
    have h2 := Nat.choose_mul_succ_eq m (k+1)
    have h1' : ((m+1:ℕ):ℝ)*(Nat.choose m k:ℝ) =
        (Nat.choose (m+1) (k+1):ℝ)*((k+1:ℕ):ℝ) := by exact_mod_cast h1
    have h2' : (Nat.choose m (k+1):ℝ)*((m+1:ℕ):ℝ) =
        (Nat.choose (m+1) (k+1):ℝ)*((m+1-(k+1):ℕ):ℝ) := by exact_mod_cast h2
    rw [Nat.cast_sub (by omega : k+1≤m+1)] at h2'
    push_cast at h1' h2' ⊢
    linear_combination h1'-h2'

theorem odd_abs_magnet (h : ℕ) :
    ∑ z : Q (2*h+1),|magnet z| =
      2*((2*h+1:ℕ):ℝ)*Nat.choose (2*h) h := by
  have hk : ∀ z : Q (2*h+1), 0<magnet z ↔ weight z<h+1 := by
    intro z
    rw [magnet_weight]
    constructor
    · intro hh
      by_contra! hn
      have hh' : (h+1:ℝ)≤weight z := by exact_mod_cast hn
      push_cast at hh
      linarith
    · intro hh
      have hh' : (weight z:ℝ)≤h := by exact_mod_cast (show weight z≤h by omega)
      push_cast
      linarith
  rw [sum_abs_eq_twice_pos,positive_weight_sum hk,choose_telescope (2*h) h (by omega)]
  ring

theorem even_abs_magnet (h : ℕ) (hh : 1≤h) :
    ∑ z : Q (2*h),|magnet z| =
      ((2*h:ℕ):ℝ)*Nat.choose (2*h) h := by
  have hk : ∀ z : Q (2*h), 0<magnet z ↔ weight z<h := by
    intro z
    rw [magnet_weight]
    push_cast
    constructor
    · intro hp
      by_contra! hn
      have hp' : (h:ℝ)≤weight z := by exact_mod_cast hn
      linarith
    · intro hp
      have hp' : (weight z:ℝ)<h := by exact_mod_cast hp
      linarith
  rw [sum_abs_eq_twice_pos,positive_weight_sum hk]
  have hn : 2*h-1+1=2*h := by omega
  have hh' : h-1+1=h := by omega
  have ht := choose_telescope (2*h-1) (h-1) (by omega)
  rw [hn,hh'] at ht
  rw [ht]
  have hsym : Nat.choose (2*h-1) (h-1)=Nat.choose (2*h-1) h := by
    have hs := Nat.choose_symm (n:=2*h-1) (k:=h-1) (by omega)
    rw [show 2*h-1-(h-1)=h by omega] at hs
    exact hs.symm
  have hp := Nat.choose_succ_succ (2*h-1) (h-1)
  change Nat.choose (2*h-1+1) (h-1+1)=Nat.choose (2*h-1) (h-1)+Nat.choose (2*h-1) (h-1+1) at hp
  rw [hn,hh',← hsym] at hp
  rw [hp]
  push_cast
  ring

theorem sharp_odd_upper (h : ℕ) (hh : 2≤h) (f : Amp (2*h+1)) (hf : Flat f)
    (a : ℝ) (ha : ∀ j, |(inner (U (by omega) f) (Z (unit j) (U (by omega) f))).re|=a) :
    a ≤ (Nat.choose (2*h) h:ℝ)/(2^(2*h):ℝ) := by
  have hb := physical_upper_bound (by omega : 2≤2*h+1) f hf a ha
  rw [odd_abs_magnet] at hb
  rw [pow_succ] at hb
  have hn : (0:ℝ)<((2*h+1:ℕ):ℝ) := by positivity
  apply (mul_le_mul_iff_right₀ hn).mp
  calc
    _ ≤ _ := hb
    _ = _ := by ring

theorem sharp_even_upper (h : ℕ) (hh : 2≤h) (f : Amp (2*h)) (hf : Flat f)
    (a : ℝ) (ha : ∀ j, |(inner (U (by omega) f) (Z (unit j) (U (by omega) f))).re|=a) :
    a ≤ (Nat.choose (2*h) h:ℝ)/(2^(2*h):ℝ) := by
  have hb := physical_upper_bound (by omega : 2≤2*h) f hf a ha
  rw [even_abs_magnet h (by omega)] at hb
  have hn : (0:ℝ)<((2*h:ℕ):ℝ) := by positivity
  apply (mul_le_mul_iff_right₀ hn).mp
  calc
    _ ≤ _ := hb
    _ = _ := by ring

theorem weight_complement {n : ℕ} (z : Q n) :
    weight (z+allOnes n)+weight z=n := by
  have hh := magnet_complement z
  simp only [magnet_weight] at hh
  have he : ((weight (z+allOnes n)+weight z:ℕ):ℝ)=n := by push_cast; linarith
  exact_mod_cast he

def majorityState (h : ℕ) (u : ℕ→ℂ) : Amp (2*h+1) := fun z =>
  if weight z≤h then ((Real.sqrt 2:ℝ):ℂ)*u (weight z) else 0

def unitPhases (u : ℕ→ℂ) : Prop := ∀ k, (starRingEnd ℂ) (u k)*u k=1

theorem majority_mass (h : ℕ) (u : ℕ→ℂ) (hu : unitPhases u) (z : Q (2*h+1)) :
    mass (majorityState h u) z = if weight z≤h then 2 else 0 := by
  unfold mass majorityState
  by_cases hz : weight z≤h
  · rw [if_pos hz,if_pos hz,map_mul]
    have hs : (((Real.sqrt 2:ℝ):ℂ))^2=2 := by norm_cast; exact Real.sq_sqrt (by norm_num)
    simp only [Complex.conj_ofReal]
    calc
      _ = ((((Real.sqrt 2:ℝ):ℂ))^2*((starRingEnd ℂ) (u (weight z))*u (weight z))).re := by congr 1; ring
      _ = _ := by rw [hu,hs,mul_one]; norm_num
  · simp [hz]

theorem majority_pair (h : ℕ) (u : ℕ→ℂ) (hu : unitPhases u) :
    PairCondition (majorityState h u) := by
  intro z
  have hw := weight_complement z
  by_cases hz : weight z≤h
  · have hc : ¬weight (z+allOnes (2*h+1))≤h := by omega
    simp [majority_mass h u hu,hz,hc,majorityState]
  · have hc : weight (z+allOnes (2*h+1))≤h := by omega
    simp [majority_mass h u hu,hz,hc,majorityState]

theorem majority_in_ansatz (h : ℕ) (hh : 1≤h) (u : ℕ→ℂ) (hu : unitPhases u) :
    ∃ f : Amp (2*h+1), Flat f ∧ U (by omega) f=majorityState h u :=
  (pair_iff_in_ansatz (by omega) _).mp (majority_pair h u hu)

theorem weight_perm {n : ℕ} (e : Equiv.Perm (Fin n)) (z : Q n) :
    weight (fun i => z (e i))=weight z := by
  unfold weight
  exact Equiv.sum_comp e (fun i => (z i).val)

theorem Z_majority_symmetric (h : ℕ) (u : ℕ→ℂ) (hu : unitPhases u) (i j : Fin (2*h+1)) :
    (inner (majorityState h u) (Z (unit i) (majorityState h u))).re =
      (inner (majorityState h u) (Z (unit j) (majorityState h u))).re := by
  rw [Z_mean,Z_mean]
  congr 1
  let e : Equiv.Perm (Fin (2*h+1)) := Equiv.swap i j
  let ee : Q (2*h+1) ≃ Q (2*h+1) := {
    toFun := fun z k => z (e k)
    invFun := fun z k => z (e.symm k)
    left_inv := by intro z; funext k; simp
    right_inv := by intro z; funext k; simp }
  have hs := Equiv.sum_comp ee (fun z => (char (unit i) z:ℝ)*mass (majorityState h u) z)
  change (∑ z : Q (2*h+1),(char (unit i) (fun k => z (e k)):ℝ)*mass (majorityState h u) (fun k => z (e k))) = _ at hs
  simp_rw [char_unit,majority_mass h u hu]
  simp_rw [char_unit,majority_mass h u hu,weight_perm] at hs
  have he : e i=j := Equiv.swap_apply_left i j
  rw [he] at hs
  exact hs.symm

theorem majority_saturates_score (h : ℕ) (u : ℕ→ℂ) (hu : unitPhases u) :
    ∑ z : Q (2*h+1),mass (majorityState h u) z*magnet z =
      ∑ z : Q (2*h+1),|magnet z| := by
  rw [sum_abs_eq_twice_pos,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro z hz
  rw [majority_mass h u hu]
  have he : 0<magnet z ↔ weight z≤h := by
    rw [magnet_weight]
    constructor
    · intro hh
      by_contra! hn
      have hh' : (h+1:ℝ)≤weight z := by exact_mod_cast hn
      push_cast at hh
      linarith
    · intro hh
      have hh' : (weight z:ℝ)≤h := by exact_mod_cast hh
      push_cast
      linarith
  simp only [he]
  by_cases hw : weight z≤h <;> simp [hw]

theorem Z_majority_exact (h : ℕ) (u : ℕ→ℂ) (hu : unitPhases u) (j : Fin (2*h+1)) :
    (inner (majorityState h u) (Z (unit j) (majorityState h u))).re =
      (Nat.choose (2*h) h:ℝ)/(2^(2*h):ℝ) := by
  let f := majorityState h u
  have hh := signed_Z_sum f (0:Q (2*h+1))
  simp only [char_zero,Int.cast_one,one_mul] at hh
  have he : ∀ z : Q (2*h+1), signedMagnet 0 z=magnet z := by simp [signedMagnet,magnet,char_zero]
  simp_rw [he] at hh
  rw [majority_saturates_score h u hu,odd_abs_magnet] at hh
  have hsame : ∀ i : Fin (2*h+1), (inner f (Z (unit i) f)).re=(inner f (Z (unit j) f)).re :=
    fun i => Z_majority_symmetric h u hu i j
  simp_rw [hsame] at hh
  rw [Finset.sum_const,nsmul_eq_mul,Finset.card_univ,Fintype.card_fin,card_cube] at hh
  push_cast at hh
  rw [pow_succ] at hh
  have hn : (0:ℝ)<((2*h+1:ℕ):ℝ) := by positivity
  apply (mul_left_cancel₀ (ne_of_gt hn))
  change ((2*h+1:ℕ):ℝ)*(inner f (Z (unit j) f)).re = _
  push_cast
  calc
    _ = _ := hh
    _ = _ := by ring

theorem weight_flip_other {n : ℕ} (z : Q n) (j : Fin n) (hz : z j=0) :
    weight (z+unit j)=weight z+1 := by
  unfold weight
  rw [← Finset.sum_erase_add _ _ (Finset.mem_univ j),← Finset.sum_erase_add _ _ (Finset.mem_univ j)]
  have he : (∑ i ∈ Finset.univ.erase j, ((z+unit j) i).val) =
      ∑ i ∈ Finset.univ.erase j, (z i).val := by
    apply Finset.sum_congr rfl
    intro i hi
    simp [unit_other (Finset.ne_of_mem_erase hi)]
  rw [he]
  simp [hz,unit_self,show (1:ZMod 2).val=1 by decide]

theorem card_zero_weight {n : ℕ} (j : Fin n) (k : ℕ) :
    (Finset.univ.filter (fun z : Q n => z j=0 ∧ weight z=k)).card=Nat.choose (n-1) k := by
  classical
  let T : Finset (Finset (Fin n)) := Finset.powersetCard k (Finset.univ.erase j)
  have he : (Finset.univ.filter (fun z : Q n => z j=0 ∧ weight z=k)).map (setEquiv n).toEmbedding=T := by
    ext t
    simp only [Finset.mem_map,Finset.mem_filter,Finset.mem_univ,true_and,T,Finset.mem_powersetCard]
    constructor
    · rintro ⟨z,⟨hz,hk⟩,rfl⟩
      constructor
      · intro i hi
        rw [Finset.mem_erase]
        refine ⟨?_,Finset.mem_univ _⟩
        intro he
        subst i
        have hh : z j=1 := (Finset.mem_filter.mp hi).2
        rw [hz] at hh
        exact zero_ne_one hh
      · simpa [setEquiv,← weight_card] using hk
    · rintro ⟨ht,hk⟩
      refine ⟨fromSet t,⟨?_,?_⟩,?_⟩
      · have hne : j∉t := by intro hj; have hbad := ht hj; exact (Finset.ne_of_mem_erase hbad) rfl
        simp [fromSet,hne]
      · rw [weight_card,ones_fromSet,hk]
      · exact ones_fromSet t
  rw [← Finset.card_map (f := (setEquiv n).toEmbedding),he,Finset.card_powersetCard,Finset.card_erase_of_mem (Finset.mem_univ j)]
  simp

theorem XY_sum {n : ℕ} (f : Amp n) (j : Fin n) :
    inner f (physical j Axis.X f)+Complex.I*inner f (physical j Axis.Y f) =
      (∑ z : Q n, if z j=0 then 2*(starRingEnd ℂ) (f z)*f (z+unit j) else 0) /
        (Fintype.card (Q n):ℂ) := by
  unfold inner physical
  rw [← mul_div_assoc,Finset.mul_sum,← add_div,← Finset.sum_add_distrib]
  congr 1
  apply Finset.sum_congr rfl
  intro z hz
  have hchar : char (unit j) (z+unit j)= -char (unit j) z := by rw [char_add,char_self_unit,mul_neg_one]
  simp only [X,Z,scalar,hchar,char_unit,Int.cast_neg]
  have hI := Complex.I_mul_I
  by_cases h : z j=0
  · simp only [h,if_pos,sign2,Int.cast_one]
    linear_combination -((starRingEnd ℂ) (f z)*f (z+unit j))*hI
  · simp only [h,if_false,sign2,Int.cast_neg,Int.cast_one]
    linear_combination ((starRingEnd ℂ) (f z)*f (z+unit j))*hI

theorem majority_XY_exact (h : ℕ) (u : ℕ→ℂ) (j : Fin (2*h+1)) :
    inner (majorityState h u) (physical j Axis.X (majorityState h u))+
      Complex.I*inner (majorityState h u) (physical j Axis.Y (majorityState h u)) =
    (4*(∑ w ∈ Finset.range h,(Nat.choose (2*h) w:ℂ)*(starRingEnd ℂ) (u w)*u (w+1))) / (2^(2*h+1):ℂ) := by
  rw [XY_sum,card_cube]
  push_cast
  congr 1
  have hs : ∀ z : Q (2*h+1),
      (if z j=0 then 2*(starRingEnd ℂ) (majorityState h u z)*majorityState h u (z+unit j) else 0) =
      if z j=0 ∧ weight z<h then 4*((starRingEnd ℂ) (u (weight z))*u (weight z+1)) else 0 := by
    intro z
    by_cases hz : z j=0
    · rw [if_pos hz]
      by_cases hw : weight z<h
      · have hw1 : weight z≤h := by omega
        have hw2 : weight z+1≤h := by omega
        simp only [hz,true_and,hw,if_pos,majorityState,hw1,weight_flip_other z j hz,hw2,map_mul,
          Complex.conj_ofReal]
        have hs : (((Real.sqrt 2:ℝ):ℂ))^2=2 := by norm_cast; exact Real.sq_sqrt (by norm_num)
        linear_combination 2*((starRingEnd ℂ) (u (weight z))*u (weight z+1))*hs
      · have hw2 : ¬weight z+1≤h := by omega
        simp [hz,hw,majorityState,weight_flip_other z j hz,hw2]
    · simp [hz]
  simp_rw [hs]
  rw [← Finset.sum_filter,← Finset.mul_sum]
  congr 1
  have hf := Finset.sum_fiberwise_eq_sum_filter
    (Finset.univ.filter (fun z : Q (2*h+1) => z j=0)) (Finset.range h) weight
    (fun z => (starRingEnd ℂ) (u (weight z))*u (weight z+1))
  simp only [Finset.mem_range,Finset.filter_filter] at hf
  rw [← hf]
  apply Finset.sum_congr rfl
  intro w hw
  have he : (∑ z ∈ Finset.univ.filter (fun z : Q (2*h+1) => z j=0 ∧ weight z=w),
      (starRingEnd ℂ) (u (weight z))*u (weight z+1)) =
      ∑ z ∈ Finset.univ.filter (fun z : Q (2*h+1) => z j=0 ∧ weight z=w),
        (starRingEnd ℂ) (u w)*u (w+1) := by
    apply Finset.sum_congr rfl
    intro z hz
    rw [(Finset.mem_filter.mp hz).2.2]
  rw [he,Finset.sum_const,card_zero_weight,nsmul_eq_mul]
  simp
  ring

end
end EJMRadius

#print axioms EJMRadius.mass_eq
#print axioms EJMRadius.mass_nonneg
#print axioms EJMRadius.alpha_sq
#print axioms EJMRadius.H_pair
#print axioms EJMRadius.U_pair
#print axioms EJMRadius.pair_flat_inverse
#print axioms EJMRadius.pair_iff_in_ansatz
#print axioms EJMRadius.signedMagnet_translate
#print axioms EJMRadius.signedMagnet_complement
#print axioms EJMRadius.Z_mean
#print axioms EJMRadius.signed_Z_sum
#print axioms EJMRadius.pair_score_bound
#print axioms EJMRadius.absolute_Z_sum_bound
#print axioms EJMRadius.physical_upper_bound
#print axioms EJMRadius.ones_fromSet
#print axioms EJMRadius.fromSet_ones
#print axioms EJMRadius.weight_card
#print axioms EJMRadius.magnet_weight
#print axioms EJMRadius.card_weight_fiber
#print axioms EJMRadius.magnet_complement
#print axioms EJMRadius.sum_abs_eq_twice_pos
#print axioms EJMRadius.positive_weight_sum
#print axioms EJMRadius.choose_telescope
#print axioms EJMRadius.odd_abs_magnet
#print axioms EJMRadius.even_abs_magnet
#print axioms EJMRadius.sharp_odd_upper
#print axioms EJMRadius.sharp_even_upper
#print axioms EJMRadius.weight_complement
#print axioms EJMRadius.majority_mass
#print axioms EJMRadius.majority_pair
#print axioms EJMRadius.majority_in_ansatz
#print axioms EJMRadius.weight_perm
#print axioms EJMRadius.Z_majority_symmetric
#print axioms EJMRadius.majority_saturates_score
#print axioms EJMRadius.Z_majority_exact
#print axioms EJMRadius.weight_flip_other
#print axioms EJMRadius.card_zero_weight
#print axioms EJMRadius.XY_sum
#print axioms EJMRadius.majority_XY_exact
