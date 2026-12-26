import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
open scoped BigOperators
namespace EJMFinite
noncomputable section
set_option maxHeartbeats 1000000
set_option maxRecDepth 4096
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {V : Type*} [Fintype V] [DecidableEq V] [AddCommGroup V]

def bit (b : Bool) : ℤ := if b then 1 else 0
def delta (s : V → Bool) (a z : V) : ℤ := bit (s (z+a))-bit (s z)
def crossing (s : V → Bool) (a z : V) : ℤ := bit (s (z+a) != s z)
def supportSum (χ : V → ℤ) (s : V → Bool) : ℤ := ∑ z, χ z*bit (s z)
def crossSum (χ : V → ℤ) (s : V → Bool) (a : V) : ℤ := ∑ z, χ z*crossing s a z

def phase (s : V → Bool) (a z : V) (θ : ℝ) : ℂ :=
  Complex.exp (((delta s a z:ℝ)*θ:ℝ) * Complex.I)
def exceptional (a z : V) : ℂ :=
  if z=0 then -Complex.I else if z=a then Complex.I else 1

def oddTerm (χ : V → ℤ) (s : V → Bool) (a z : V) (θ : ℝ) : ℂ :=
  Complex.I * (χ z:ℂ) * exceptional a z * phase s a z θ
def evenTerm (χ : V → ℤ) (s : V → Bool) (a z : V) (θ : ℝ) : ℂ :=
  (χ z:ℂ) * exceptional a z * phase s a z θ

theorem phase_re (s : V → Bool) (a z : V) (θ : ℝ) :
    (phase s a z θ).re = 1+(Real.cos θ-1)*(crossing s a z:ℝ) := by
  rw [phase,Complex.exp_ofReal_mul_I_re]
  cases h1 : s (z+a) <;> cases h2 : s z <;>
    simp [delta,crossing,bit,h1,h2,Real.cos_neg]

theorem phase_im (s : V → Bool) (a z : V) (θ : ℝ) :
    (phase s a z θ).im = (delta s a z:ℝ)*Real.sin θ := by
  rw [phase,Complex.exp_ofReal_mul_I_im]
  cases h1 : s (z+a) <;> cases h2 : s z <;>
    simp [delta,bit,h1,h2,Real.sin_neg]

theorem char_sum_zero (χ : V → ℤ) (a : V)
    (hc : ∀ x y, χ (x+y)=χ x*χ y) (ha : χ a = -1) :
    ∑ z, χ z=0 := by
  have hh := Equiv.sum_comp (Equiv.addRight a) χ
  change (∑ z, χ (z+a))=∑ z,χ z at hh
  simp_rw [hc,ha,mul_neg_one] at hh
  rw [Finset.sum_neg_distrib] at hh
  linarith

theorem support_translate (χ : V → ℤ) (s : V → Bool) (a : V)
    (hc : ∀ x y, χ (x+y)=χ x*χ y) (haa : a+a=0) :
    (∑ z, χ z*bit (s (z+a))) = χ a*supportSum χ s := by
  have hh := Equiv.sum_comp (Equiv.addRight a) (fun z => χ z*bit (s (z+a)))
  change (∑ z, χ (z+a)*bit (s (z+a+a))) = ∑ z,χ z*bit (s (z+a)) at hh
  simp_rw [add_assoc,haa,add_zero,hc] at hh
  unfold supportSum
  rw [Finset.mul_sum]
  calc
    _ = ∑ z,χ z*χ a*bit (s z) := hh.symm
    _ = _ := Finset.sum_congr rfl (fun z _ => by ring)

theorem char_delta_sum (χ : V → ℤ) (s : V → Bool) (a : V)
    (hc : ∀ x y, χ (x+y)=χ x*χ y) (haa : a+a=0) :
    (∑ z, χ z*delta s a z) = (χ a-1)*supportSum χ s := by
  simp only [delta,mul_sub,Finset.sum_sub_distrib,support_translate χ s a hc haa]
  unfold supportSum
  ring

theorem two_special (a : V) (ha : a≠0) (x : ℝ) :
    (∑ z : V, if z=0 ∨ z=a then x else 0)=2*x := by
  classical
  rw [← Finset.sum_filter]
  have he : (Finset.univ.filter fun z : V => z=0 ∨ z=a) = {0,a} := by
    ext z
    simp
  rw [he,Finset.sum_const]
  have hc : ({0,a}:Finset V).card=2 := by simp [ha.symm]
  rw [hc]
  norm_num

theorem odd_real_pointwise (χ : V → ℤ) (s : V → Bool) (a z : V) (θ : ℝ)
    (ha : a≠0) (haa : a+a=0) (hχ0 : χ 0=1) (hχa : χ a = -1)
    (hs0 : s 0=false) (hsa : s a=true) :
    (oddTerm χ s a z θ).re =
      -(χ z:ℝ)*(delta s a z:ℝ)*Real.sin θ +
        if z=0 ∨ z=a then Real.cos θ+Real.sin θ else 0 := by
  by_cases hz : z=0
  · subst z
    simp [oddTerm,exceptional,Complex.mul_re,Complex.mul_im,hχ0,phase_re,phase_im,
      delta,crossing,bit,hs0,hsa]
  · by_cases hza : z=a
    · subst z
      simp [oddTerm,exceptional,Complex.mul_re,Complex.mul_im,hχa,phase_re,phase_im,
        delta,crossing,bit,hs0,hsa,haa,ha]
    · simp [oddTerm,exceptional,Complex.mul_re,Complex.mul_im,phase_im,hz,hza]
      ring

theorem even_real_pointwise (χ : V → ℤ) (s : V → Bool) (a z : V) (θ : ℝ)
    (ha : a≠0) (haa : a+a=0) (hχ0 : χ 0=1) (hχa : χ a = 1)
    (hs0 : s 0=false) (hsa : s a=false) :
    (evenTerm χ s a z θ).re =
      (χ z:ℝ)*(1+(Real.cos θ-1)*(crossing s a z:ℝ)) -
        if z=0 ∨ z=a then 1 else 0 := by
  by_cases hz : z=0
  · subst z
    simp [evenTerm,exceptional,Complex.mul_re,Complex.mul_im,hχ0,phase_re,phase_im,
      delta,crossing,bit,hs0,hsa]
  · by_cases hza : z=a
    · subst z
      simp [evenTerm,exceptional,Complex.mul_re,Complex.mul_im,hχa,phase_re,phase_im,
        delta,crossing,bit,hs0,hsa,haa,ha]
    · simp [evenTerm,exceptional,Complex.mul_re,Complex.mul_im,phase_re,hz,hza]

theorem odd_cosine_criterion (χ : V → ℤ) (s : V → Bool) (a : V) (θ : ℝ)
    (ha : a≠0) (haa : a+a=0) (hχ0 : χ 0=1) (hχa : χ a = -1)
    (hc : ∀ x y, χ (x+y)=χ x*χ y)
    (hs0 : s 0=false) (hsa : s a=true) (hS : supportSum χ s = -1) :
    (∑ z, oddTerm χ s a z θ).re=2*Real.cos θ := by
  change Complex.reLm (∑ z,oddTerm χ s a z θ)=_
  rw [map_sum]
  change (∑ z,(oddTerm χ s a z θ).re)=_
  simp_rw [odd_real_pointwise χ s a _ θ ha haa hχ0 hχa hs0 hsa]
  rw [Finset.sum_add_distrib,two_special a ha]
  have hd := char_delta_sum χ s a hc haa
  rw [hχa,hS] at hd
  norm_num at hd
  have hd' : (∑ z, (χ z:ℝ)*(delta s a z:ℝ)) = 2 := by exact_mod_cast hd
  have hbulk : (∑ z, -(χ z:ℝ)*(delta s a z:ℝ)*Real.sin θ) =
      -(∑ z,(χ z:ℝ)*(delta s a z:ℝ))*Real.sin θ := by
    rw [← Finset.sum_neg_distrib,Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro z hz
    ring
  rw [hbulk,hd']
  ring

theorem even_cosine_criterion (χ : V → ℤ) (s : V → Bool) (a : V) (θ : ℝ)
    (ha : a≠0) (haa : a+a=0) (hχ0 : χ 0=1) (hχa : χ a = 1)
    (hχsum : ∑ z,χ z=0)
    (hs0 : s 0=false) (hsa : s a=false) (hS : crossSum χ s a = -2) :
    (∑ z, evenTerm χ s a z θ).re= -2*Real.cos θ := by
  change Complex.reLm (∑ z,evenTerm χ s a z θ)=_
  rw [map_sum]
  change (∑ z,(evenTerm χ s a z θ).re)=_
  simp_rw [even_real_pointwise χ s a _ θ ha haa hχ0 hχa hs0 hsa]
  rw [Finset.sum_sub_distrib,two_special a ha]
  have hs : (∑ z, (χ z:ℝ))=0 := by exact_mod_cast hχsum
  have hc : (∑ z, (χ z:ℝ)*(crossing s a z:ℝ))= -2 := by exact_mod_cast hS
  simp_rw [mul_add,mul_one,Finset.sum_add_distrib]
  have hh : (∑ z, (χ z:ℝ)*((Real.cos θ-1)*(crossing s a z:ℝ))) =
      (Real.cos θ-1)*(∑ z,(χ z:ℝ)*(crossing s a z:ℝ)) := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl (fun z _ => by ring)
  rw [hs,hh,hc]
  ring

theorem delta_shift (s : V → Bool) (a z : V) (haa : a+a=0) :
    delta s a (z+a)= -delta s a z := by
  simp [delta,add_assoc,haa]

theorem phase_shift (s : V → Bool) (a z : V) (θ : ℝ) (haa : a+a=0) :
    phase s a (z+a) θ = (starRingEnd ℂ) (phase s a z θ) := by
  apply Complex.ext
  · rw [Complex.conj_re,phase_re,phase_re]
    cases h1 : s (z+a) <;> cases h2 : s z <;> simp [crossing,bit,add_assoc,haa,h1,h2]
  · rw [Complex.conj_im,phase_im,phase_im,delta_shift s a z haa]
    push_cast
    ring

theorem exceptional_shift (a z : V) (ha : a≠0) (haa : a+a=0) :
    exceptional a (z+a) = (starRingEnd ℂ) (exceptional a z) := by
  by_cases hz : z=0
  · subst z
    simp [exceptional,ha]
  · by_cases hza : z=a
    · subst z
      simp [exceptional,haa,ha]
    · have hn0 : z+a≠0 := by
        intro h
        have hh := congrArg (fun t => t+a) h
        exact hza (by simpa [add_assoc,haa] using hh)
      have hna : z+a≠a := by simpa using hz
      simp [exceptional,hz,hza,hn0,hna]

theorem oddTerm_conj_shift (χ : V → ℤ) (s : V → Bool) (a z : V) (θ : ℝ)
    (ha : a≠0) (haa : a+a=0) (hχa : χ a=-1)
    (hc : ∀ x y,χ (x+y)=χ x*χ y) :
    oddTerm χ s a (z+a) θ=(starRingEnd ℂ) (oddTerm χ s a z θ) := by
  unfold oddTerm
  rw [hc,hχa,exceptional_shift a z ha haa,phase_shift s a z θ haa]
  push_cast
  simp

theorem evenTerm_conj_shift (χ : V → ℤ) (s : V → Bool) (a z : V) (θ : ℝ)
    (ha : a≠0) (haa : a+a=0) (hχa : χ a=1)
    (hc : ∀ x y,χ (x+y)=χ x*χ y) :
    evenTerm χ s a (z+a) θ=(starRingEnd ℂ) (evenTerm χ s a z θ) := by
  unfold evenTerm
  rw [hc,hχa,exceptional_shift a z ha haa,phase_shift s a z θ haa]
  simp

theorem shift_conj_sum_real (a : V) (f : V → ℂ) (h : ∀ z,f (z+a)=(starRingEnd ℂ) (f z)) :
    (∑ z,f z).im=0 := by
  have hh := Equiv.sum_comp (Equiv.addRight a) f
  change (∑ z,f (z+a))=∑ z,f z at hh
  simp_rw [h] at hh
  rw [← map_sum] at hh
  exact Complex.conj_eq_iff_im.mp hh

theorem odd_cosine_complex (χ : V → ℤ) (s : V → Bool) (a : V) (θ : ℝ)
    (ha : a≠0) (haa : a+a=0) (hχ0 : χ 0=1) (hχa : χ a=-1)
    (hc : ∀ x y,χ (x+y)=χ x*χ y)
    (hs0 : s 0=false) (hsa : s a=true) (hS : supportSum χ s=-1) :
    (∑ z, oddTerm χ s a z θ) = ((2*Real.cos θ:ℝ):ℂ) := by
  apply Complex.ext
  · simpa using odd_cosine_criterion χ s a θ ha haa hχ0 hχa hc hs0 hsa hS
  · simpa using shift_conj_sum_real a _ (fun z => oddTerm_conj_shift χ s a z θ ha haa hχa hc)

theorem even_cosine_complex (χ : V → ℤ) (s : V → Bool) (a : V) (θ : ℝ)
    (ha : a≠0) (haa : a+a=0) (hχ0 : χ 0=1) (hχa : χ a=1)
    (hc : ∀ x y,χ (x+y)=χ x*χ y) (hχsum : ∑ z,χ z=0)
    (hs0 : s 0=false) (hsa : s a=false) (hS : crossSum χ s a=-2) :
    (∑ z, evenTerm χ s a z θ) = ((-2*Real.cos θ:ℝ):ℂ) := by
  apply Complex.ext
  · simpa using even_cosine_criterion χ s a θ ha haa hχ0 hχa hχsum hs0 hsa hS
  · simpa using shift_conj_sum_real a _ (fun z => evenTerm_conj_shift χ s a z θ ha haa hχa hc)

def codeMask (L : AddSubgroup V) [DecidablePred (·∈L)] (z : V) : Bool := decide (z∈L)
def puncture (L : AddSubgroup V) [DecidablePred (·∈L)] (z : V) : Bool := decide (z∈L ∧ z≠0)

theorem puncture_zero (L : AddSubgroup V) [DecidablePred (·∈L)] : puncture L 0=false := by simp [puncture]
theorem puncture_member (L : AddSubgroup V) [DecidablePred (·∈L)] (a : V) (h : a∈L) (ha : a≠0) :
    puncture L a=true := by simp [puncture,h,ha]
theorem puncture_not_member (L : AddSubgroup V) [DecidablePred (·∈L)] (a : V) (h : a∉L) :
    puncture L a=false := by simp [puncture,h]

theorem codeMask_shift (L : AddSubgroup V) [DecidablePred (·∈L)] (y z : V) (hy : y∈L) :
    codeMask L (z+y)=codeMask L z := by
  simp only [codeMask]
  congr 1
  apply propext
  constructor
  · intro h
    have hh := L.sub_mem h hy
    simpa using hh
  · intro h
    exact L.add_mem h hy

theorem puncture_character_sum (L : AddSubgroup V) [DecidablePred (·∈L)] (χ : V → ℤ)
    (hc : ∀ x y,χ (x+y)=χ x*χ y) (h0 : χ 0=1)
    (hchar : ∃ y∈L, χ y = -1 ∧ y+y=0) :
    supportSum χ (puncture L) = -1 := by
  obtain ⟨y,hy,hχy,hyy⟩ := hchar
  have ht := support_translate χ (codeMask L) y hc hyy
  simp_rw [codeMask_shift L y _ hy] at ht
  change supportSum χ (codeMask L) = χ y*supportSum χ (codeMask L) at ht
  rw [hχy] at ht
  have hs : supportSum χ (codeMask L)=0 := by linarith
  have hb : ∀ z, bit (puncture L z) = bit (codeMask L z) - if z=0 then 1 else 0 := by
    intro z
    by_cases hz : z=0
    · subst z; simp [puncture,codeMask,bit,L.zero_mem]
    · simp [puncture,codeMask,bit,hz]
  unfold supportSum at hs ⊢
  simp_rw [hb,mul_sub,Finset.sum_sub_distrib]
  rw [hs]
  have hh : (∑ z : V, χ z * if z=0 then 1 else 0) = 1 := by
    simp [mul_ite,h0]
  rw [hh]
  norm_num

theorem puncture_disjoint_cross (L : AddSubgroup V) [DecidablePred (·∈L)] (a z : V)
    (ha : a∉L) (hzz : z+z=0) :
    crossing (puncture L) a z = bit (puncture L (z+a))+bit (puncture L z) := by
  have hn : ¬ (puncture L z=true ∧ puncture L (z+a)=true) := by
    rintro ⟨h1,h2⟩
    simp only [puncture,decide_eq_true_eq] at h1 h2
    have hh := L.add_mem h1.1 h2.1
    rw [← add_assoc,hzz,zero_add] at hh
    exact ha hh
  cases h1 : puncture L z <;> cases h2 : puncture L (z+a) <;> simp_all [crossing,bit]

theorem puncture_cross_sum (L : AddSubgroup V) [DecidablePred (·∈L)] (χ : V → ℤ) (a : V)
    (hc : ∀ x y,χ (x+y)=χ x*χ y) (ha : a∉L) (hχa : χ a=1)
    (hexp : ∀ z : V, z+z=0) :
    crossSum χ (puncture L) a = 2*supportSum χ (puncture L) := by
  unfold crossSum
  simp_rw [puncture_disjoint_cross L a _ ha (hexp _),mul_add,Finset.sum_add_distrib]
  rw [support_translate χ (puncture L) a hc (hexp a),hχa,one_mul]
  unfold supportSum
  ring

abbrev Q (n : ℕ) := Fin n → ZMod 2

def dot {n : ℕ} (x y : Q n) : ZMod 2 := ∑ i, x i*y i
def char {n : ℕ} (c z : Q n) : ℤ := if dot c z=0 then 1 else -1

theorem f2_add_self (x : ZMod 2) : x+x=0 := by
  have hh : ∀ y : ZMod 2, y+y=0 := by decide +kernel
  exact hh x

theorem cube_add_self {n : ℕ} (z : Q n) : z+z=0 := by
  funext i
  exact f2_add_self (z i)

theorem dot_add_right {n : ℕ} (c x y : Q n) : dot c (x+y)=dot c x+dot c y := by
  simp only [dot,Pi.add_apply,mul_add,Finset.sum_add_distrib]
theorem dot_add_left {n : ℕ} (c x y : Q n) : dot (x+y) c=dot x c+dot y c := by
  simp only [dot,Pi.add_apply,add_mul,Finset.sum_add_distrib]
theorem dot_zero_right {n : ℕ} (c : Q n) : dot c 0=0 := by simp [dot]
theorem char_zero {n : ℕ} (c : Q n) : char c 0=1 := by simp [char,dot_zero_right]
theorem char_add {n : ℕ} (c x y : Q n) : char c (x+y)=char c x*char c y := by
  unfold char
  rw [dot_add_right]
  have hh : ∀ a b : ZMod 2, (if a+b=0 then (1:ℤ) else -1) =
      (if a=0 then 1 else -1)*(if b=0 then 1 else -1) := by decide +kernel
  exact hh _ _

def unit {n : ℕ} (j : Fin n) : Q n := fun i => if i=j then 1 else 0
theorem unit_self {n : ℕ} (j : Fin n) : unit j j=1 := by simp [unit]
theorem unit_other {n : ℕ} {i j : Fin n} (h : i≠j) : unit j i=0 := by simp [unit,h]
theorem dot_unit {n : ℕ} (c : Q n) (j : Fin n) : dot c (unit j)=c j := by
  unfold dot unit
  simp [mul_ite]
theorem unit_nonzero {n : ℕ} (j : Fin n) : unit j≠0 := by
  intro h
  have hh := congrFun h j
  simp [unit] at hh

theorem character_nontrivial {n : ℕ} (c : Q n) (i : Fin n) (hi : c i=1) :
    char c (unit i)= -1 := by
  simp [char,dot_unit,hi]

theorem cube_char_sum_zero {n : ℕ} (c : Q n) (i : Fin n) (hi : c i=1) :
    ∑ z, char c z=0 :=
  char_sum_zero (char c) (unit i) (char_add c) (character_nontrivial c i hi)

def internal {n : ℕ} (i : Fin n) : Prop := 1 ≤ i.val ∧ i.val+2<n
instance {n : ℕ} : DecidablePred (@internal n) := fun i => inferInstanceAs (Decidable (1 ≤ i.val ∧ i.val+2<n))

def E (n : ℕ) : Q n := fun i => if internal i ∧ i.val%2=1 then 1 else 0
def O (n : ℕ) : Q n := fun i => if internal i ∧ i.val%2=0 then 1 else 0

def code (n : ℕ) : AddSubgroup (Q n) where
  carrier := {z | dot (E n) z=0 ∧ dot (O n) z=0}
  zero_mem' := by simp [dot_zero_right]
  add_mem' := by
    intro a b ha hb
    change dot (E n) a=0 ∧ dot (O n) a=0 at ha
    change dot (E n) b=0 ∧ dot (O n) b=0 at hb
    change dot (E n) (a+b)=0 ∧ dot (O n) (a+b)=0
    simp [dot_add_right,ha,hb]
  neg_mem' := by
    intro a ha
    have h : -a=a := by
      apply neg_eq_of_add_eq_zero_left
      exact cube_add_self a
    simpa only [h] using ha

instance codeDec (n : ℕ) : DecidablePred (·∈code n) := fun z =>
  inferInstanceAs (Decidable (dot (E n) z=0 ∧ dot (O n) z=0))

theorem mem_code {n : ℕ} (z : Q n) : z∈code n ↔ dot (E n) z=0 ∧ dot (O n) z=0 := Iff.rfl

def paritySupport (n : ℕ) : Q n → Bool := puncture (code n)

theorem free_unit_mem {n : ℕ} (i : Fin n) (hi : ¬internal i) : unit i∈code n := by
  rw [mem_code,dot_unit,dot_unit]
  simp [E,O,hi]

theorem same_parity_pair_mem {n : ℕ} (i j : Fin n) (hi : internal i) (hj : internal j)
    (hp : i.val%2=j.val%2) : unit i+unit j∈code n := by
  rw [mem_code,dot_add_right,dot_add_right,dot_unit,dot_unit,dot_unit,dot_unit]
  simp only [E,O,hi,hj,true_and,hp,f2_add_self,and_self]

theorem adjacent_pair_not_mem {n : ℕ} (i j : Fin n) (hj : j.val=i.val+1)
    (hinside : internal i ∨ internal j) : unit i+unit j∉code n := by
  rw [mem_code,dot_add_right,dot_add_right,dot_unit,dot_unit,dot_unit,dot_unit]
  by_cases hi : internal i <;> by_cases hj' : internal j
  · have hpar : i.val%2≠j.val%2 := by omega
    have hpi : i.val%2=0 ∨ i.val%2=1 := by omega
    have hpj : j.val%2=0 ∨ j.val%2=1 := by omega
    rcases hpi with p|p <;> rcases hpj with q|q <;> simp_all [E,O]
  · have hpi : i.val%2=0 ∨ i.val%2=1 := by omega
    rcases hpi with p|p <;> simp_all [E,O]
  · have hpj : j.val%2=0 ∨ j.val%2=1 := by omega
    rcases hpj with q|q <;> simp_all [E,O]
  · exact False.elim (hinside.elim hi hj')

theorem free_character_witness {n : ℕ} (c : Q n) (i : Fin n) (hi : ¬internal i) (hc : c i=1) :
    ∃ y∈code n, char c y=-1 ∧ y+y=0 :=
  ⟨unit i,free_unit_mem i hi,character_nontrivial c i hc,cube_add_self _⟩

theorem adjacent_character_witness {n : ℕ} (hn : 6 ≤ n) (i j : Fin n) (hij : j.val=i.val+1)
    (hi : internal i) (hj : internal j) :
    ∃ y∈code n, char (unit i+unit j) y=-1 ∧ y+y=0 := by
  have hine : i≠j := by intro h; have hh := congrArg Fin.val h; omega
  have hjne : j≠i := hine.symm
  have hival : 1 ≤ i.val := hi.1
  have hjval : j.val+2<n := hj.2
  by_cases h : 2 ≤ i.val
  · let k : Fin n := ⟨i.val-1,by omega⟩
    have hk : internal k := by change 1 ≤ i.val-1 ∧ i.val-1+2<n; omega
    have hpar : j.val%2=k.val%2 := by change j.val%2=(i.val-1)%2; omega
    have hki : k≠i := by intro hh; have he := congrArg Fin.val hh; change i.val-1=i.val at he; omega
    have hkj : k≠j := by intro hh; have he := congrArg Fin.val hh; change i.val-1=j.val at he; omega
    refine ⟨unit j+unit k,same_parity_pair_mem j k hj hk hpar,?_,cube_add_self _⟩
    unfold char
    rw [dot_add_right,dot_unit,dot_unit]
    simp [unit,hjne,hkj,hki]
  · let k : Fin n := ⟨i.val+2,by omega⟩
    have hk : internal k := by change 1 ≤ i.val+2 ∧ i.val+2+2<n; omega
    have hpar : i.val%2=k.val%2 := by change i.val%2=(i.val+2)%2; omega
    have hki : k≠i := by intro hh; have he := congrArg Fin.val hh; change i.val+2=i.val at he; omega
    have hkj : k≠j := by intro hh; have he := congrArg Fin.val hh; change i.val+2=j.val at he; omega
    refine ⟨unit i+unit k,same_parity_pair_mem i k hi hk hpar,?_,cube_add_self _⟩
    unfold char
    rw [dot_add_right,dot_unit,dot_unit]
    simp [unit,hine,hki,hkj]

def RowGood {n : ℕ} (s : Q n → Bool) (a c : Q n) : Prop :=
  a≠0 ∧
  ((char c a=-1 ∧ s a=true ∧ supportSum (char c) s=-1) ∨
   (char c a=1 ∧ s a=false ∧ crossSum (char c) s a=-2 ∧ ∑ z, char c z=0))

theorem parity_good_odd {n : ℕ} (a c : Q n) (ha : a∈code n)
    (hsign : char c a=-1)
    (hw : ∃ y∈code n, char c y=-1 ∧ y+y=0) :
    RowGood (paritySupport n) a c := by
  have hne : a≠0 := by intro h; rw [h,char_zero] at hsign; norm_num at hsign
  exact ⟨hne,Or.inl ⟨hsign,puncture_member (code n) a ha hne,
    puncture_character_sum (code n) (char c) (char_add c) (char_zero c) hw⟩⟩

theorem parity_good_even {n : ℕ} (a c : Q n) (ha : a∉code n)
    (hsign : char c a=1) (hw : ∃ y∈code n, char c y=-1 ∧ y+y=0) :
    RowGood (paritySupport n) a c := by
  have hne : a≠0 := by intro h; exact ha (h ▸ (code n).zero_mem)
  have hS := puncture_character_sum (code n) (char c) (char_add c) (char_zero c) hw
  have hcross := puncture_cross_sum (code n) (char c) a (char_add c) ha hsign cube_add_self
  rw [hS] at hcross
  obtain ⟨y,hy,hsg,hy2⟩ := hw
  exact ⟨hne,Or.inr ⟨hsign,puncture_not_member (code n) a ha,by norm_num at hcross ⊢; exact hcross,
    char_sum_zero (char c) y (char_add c) hsg⟩⟩

theorem rowGood_cosine {n : ℕ} (s : Q n → Bool) (a c : Q n) (θ : ℝ)
    (hzero : s 0=false) (hgood : RowGood s a c) :
    (if char c a=-1 then ∑ z,oddTerm (char c) s a z θ else ∑ z,evenTerm (char c) s a z θ) =
      (((if char c a=-1 then 2 else -2)*Real.cos θ:ℝ):ℂ) := by
  obtain ⟨ha,ho|he⟩ := hgood
  · obtain ⟨hs,hm,hS⟩ := ho
    rw [if_pos hs,if_pos hs]
    exact odd_cosine_complex (char c) s a θ ha (cube_add_self a) (char_zero c) hs (char_add c) hzero hm hS
  · obtain ⟨hs,hm,hS,hzeroSum⟩ := he
    have hn : ¬char c a=-1 := by rw [hs]; norm_num
    rw [if_neg hn,if_neg hn]
    exact even_cosine_complex (char c) s a θ ha (cube_add_self a) (char_zero c) hs (char_add c) hzeroSum hzero hm hS

def first (n : ℕ) (hn : 6 ≤ n) : Fin n := ⟨0,by omega⟩
def penult (n : ℕ) (hn : 6 ≤ n) : Fin n := ⟨n-2,by omega⟩
def last (n : ℕ) (hn : 6 ≤ n) : Fin n := ⟨n-1,by omega⟩

theorem first_free (n : ℕ) (hn : 6 ≤ n) : ¬internal (first n hn) := by simp [internal,first]
theorem penult_free (n : ℕ) (hn : 6 ≤ n) : ¬internal (penult n hn) := by unfold internal penult; simp; omega
theorem last_free (n : ℕ) (hn : 6 ≤ n) : ¬internal (last n hn) := by unfold internal last; simp; omega

theorem first_ne_last (n : ℕ) (hn : 6 ≤ n) : first n hn≠last n hn := by
  intro h; have hh := congrArg Fin.val h; change 0=n-1 at hh; omega
theorem penult_ne_last (n : ℕ) (hn : 6 ≤ n) : penult n hn≠last n hn := by
  intro h; have hh := congrArg Fin.val h; change n-2=n-1 at hh; omega

def suffix {n : ℕ} (j : Fin n) : Q n := fun i => if j.val ≤ i.val then 1 else 0

def w {n : ℕ} (j : Fin n) : Q n := fun i => if j.val ≤ i.val ∧ i.val+1<n then 1 else 0

theorem w_last_zero (n : ℕ) (hn : 6 ≤ n) (j : Fin n) : w j (last n hn)=0 := by
  have hh : ¬(last n hn).val+1<n := by change ¬n-1+1<n; omega
  simp [w,hh]

theorem suffix_last_one (n : ℕ) (hn : 6 ≤ n) (j : Fin n) : suffix j (last n hn)=1 := by
  have hh : j.val ≤ (last n hn).val := by have h := j.isLt; change j.val ≤ n-1; omega
  simp [suffix,hh]

theorem parity_Z (n : ℕ) (hn : 6 ≤ n) (j : Fin n) :
    RowGood (paritySupport n) (unit (last n hn)) (unit (last n hn)+w j) := by
  apply parity_good_odd
  · exact free_unit_mem _ (last_free n hn)
  · unfold char
    rw [dot_unit]
    simp [Pi.add_apply,unit_self,w_last_zero]
  · apply free_character_witness _ (last n hn) (last_free n hn)
    simp [Pi.add_apply,unit_self,w_last_zero]

theorem parity_X_first (n : ℕ) (hn : 6 ≤ n) :
    RowGood (paritySupport n) (unit (first n hn)) (unit (first n hn)) := by
  apply parity_good_odd
  · exact free_unit_mem _ (first_free n hn)
  · simp [char,dot_unit,unit_self]
  · exact free_character_witness _ _ (first_free n hn) (unit_self _)

theorem parity_X_last (n : ℕ) (hn : 6 ≤ n) :
    RowGood (paritySupport n) (unit (penult n hn)) (unit (penult n hn)+unit (last n hn)) := by
  have hp := penult_ne_last n hn
  apply parity_good_odd
  · exact free_unit_mem _ (penult_free n hn)
  · rw [char,dot_unit]
    simp [Pi.add_apply,unit,hp]
  · apply free_character_witness _ (penult n hn) (penult_free n hn)
    simp [Pi.add_apply,unit,hp]

theorem parity_Y_first (n : ℕ) (hn : 6 ≤ n) :
    RowGood (paritySupport n) (unit (first n hn)+unit (last n hn))
      (unit (first n hn)+unit (last n hn)+w (first n hn)) := by
  have hl := first_ne_last n hn
  have hw0 : w (first n hn) (first n hn)=1 := by
    have hh : (first n hn).val+1<n := by change 0+1<n; omega
    simp [w,hh]
  apply parity_good_odd
  · exact (code n).add_mem (free_unit_mem _ (first_free n hn)) (free_unit_mem _ (last_free n hn))
  · rw [char,dot_add_right,dot_unit,dot_unit]
    simp [Pi.add_apply,unit,hl,hl.symm,hw0,w_last_zero,f2_add_self]
  · apply free_character_witness _ (last n hn) (last_free n hn)
    simp [Pi.add_apply,unit,hl.symm,w_last_zero]

theorem parity_Y_last (n : ℕ) (hn : 6 ≤ n) :
    RowGood (paritySupport n) (unit (penult n hn)+unit (last n hn)) (unit (penult n hn)) := by
  have hp := penult_ne_last n hn
  apply parity_good_odd
  · exact (code n).add_mem (free_unit_mem _ (penult_free n hn)) (free_unit_mem _ (last_free n hn))
  · rw [char,dot_add_right,dot_unit,dot_unit]
    simp [unit,hp.symm]
  · exact free_character_witness _ _ (penult_free n hn) (unit_self _)

theorem interior_adjacent (n : ℕ) (hn : 6 ≤ n) (i j : Fin n) (hij : j.val=i.val+1)
    (hj : j.val+1<n) : internal i ∨ internal j := by
  unfold internal
  omega

theorem parity_X_interior (n : ℕ) (hn : 6 ≤ n) (i j : Fin n)
    (hij : j.val=i.val+1) (hj : j.val+1<n) :
    RowGood (paritySupport n) (unit i+unit j) (unit i+unit j) := by
  have hne : i≠j := by intro h; have hh := congrArg Fin.val h; omega
  have hinside := interior_adjacent n hn i j hij hj
  apply parity_good_even
  · exact adjacent_pair_not_mem i j hij hinside
  · rw [char,dot_add_right,dot_unit,dot_unit]
    simp [Pi.add_apply,unit,hne,hne.symm,f2_add_self]
  · by_cases hi : internal i
    · by_cases hj' : internal j
      · exact adjacent_character_witness hn i j hij hi hj'
      · apply free_character_witness _ j hj'
        simp [Pi.add_apply,unit,hne.symm]
    · apply free_character_witness _ i hi
      simp [Pi.add_apply,unit,hne]

theorem parity_Y_interior (n : ℕ) (hn : 6 ≤ n) (i j : Fin n)
    (hij : j.val=i.val+1) (hj : j.val+1<n) :
    RowGood (paritySupport n) (unit i+unit j+unit (last n hn))
      (unit i+unit j+unit (last n hn)+w j) := by
  have hne : i≠j := by intro h; have hh := congrArg Fin.val h; omega
  have hil : i≠last n hn := by intro h; have hh := congrArg Fin.val h; change i.val=n-1 at hh; omega
  have hjl : j≠last n hn := by intro h; have hh := congrArg Fin.val h; change j.val=n-1 at hh; omega
  have hwi : w j i=0 := by
    have hh : ¬ j.val ≤ i.val := by omega
    simp [w,hh]
  have hwj : w j j=1 := by simp [w,hj]
  have hinside := interior_adjacent n hn i j hij hj
  have ha : unit i+unit j∉code n := adjacent_pair_not_mem i j hij hinside
  apply parity_good_even
  · intro h
    exact ha (by simpa using (code n).sub_mem h (free_unit_mem _ (last_free n hn)))
  · rw [char,dot_add_right,dot_add_right,dot_unit,dot_unit,dot_unit]
    simp [Pi.add_apply,unit,hne,hne.symm,hil,hil.symm,hjl,hjl.symm,hwi,hwj,w_last_zero,f2_add_self]
  · apply free_character_witness _ (last n hn) (last_free n hn)
    simp [Pi.add_apply,unit,hil.symm,hjl.symm,w_last_zero]

inductive Axis where | X | Z | Y deriving DecidableEq, Fintype

structure Row (n : ℕ) where
  a : Q n
  b : Q n
  k : ℤ

def Row.c {n : ℕ} (r : Row n) : Q n := r.a+r.b

def lastN (n : ℕ) (hn : 2 ≤ n) : Fin n := ⟨n-1,by omega⟩
def penultN (n : ℕ) (hn : 2 ≤ n) : Fin n := ⟨n-2,by omega⟩

def v (n : ℕ) (hn : 2 ≤ n) (j : Fin n) : Q n :=
  if j.val=0 then unit j else
  if j.val+1=n then unit (penultN n hn) else
  unit (⟨j.val-1,by have hh := j.isLt; omega⟩ : Fin n)+unit j

def row (n : ℕ) (hn : 2 ≤ n) (j : Fin n) (axis : Axis) : Row n :=
  match axis with
  | Axis.X => ⟨v n hn j,if j.val+1=n then unit (lastN n hn) else 0,0⟩
  | Axis.Z => ⟨unit (lastN n hn),w j,0⟩
  | Axis.Y => ⟨v n hn j+unit (lastN n hn),
      if j.val+1=n then unit (lastN n hn) else w j,
      if j.val+1=n then -1 else 1⟩

theorem parity_all_rows (n : ℕ) (hn : 6 ≤ n) (j : Fin n) (axis : Axis) :
    RowGood (paritySupport n) (row n (by omega) j axis).a (row n (by omega) j axis).c := by
  have hj := j.isLt
  cases axis
  · by_cases h0 : j.val=0
    · have he : j=first n hn := Fin.ext h0
      have hl : j.val+1≠n := by omega
      have h0n : ¬0+1=n := by omega
      simp only [row,Row.c,v,h0,if_pos,h0n,if_false,add_zero]
      rw [he]
      exact parity_X_first n hn
    · by_cases hl : j.val+1=n
      · simp only [row,Row.c,v,h0,if_false,hl,if_pos]
        exact parity_X_last n hn
      · simp only [row,Row.c,v,h0,hl,if_false,add_zero]
        exact parity_X_interior n hn _ j (by change j.val = j.val-1+1; omega) (by omega)
  · exact parity_Z n hn j
  · by_cases h0 : j.val=0
    · have he : j=first n hn := Fin.ext h0
      have hl : j.val+1≠n := by omega
      have h0n : ¬0+1=n := by omega
      simp only [row,Row.c,v,h0,if_pos,h0n,if_false]
      rw [he]
      exact parity_Y_first n hn
    · by_cases hl : j.val+1=n
      · simp only [row,Row.c,v,h0,if_false,hl,if_pos]
        have he : unit (penultN n (by omega))+unit (lastN n (by omega))+unit (lastN n (by omega)) =
            unit (penultN n (by omega)) := by rw [add_assoc,cube_add_self,add_zero]
        rw [he]
        exact parity_Y_last n hn
      · simp only [row,Row.c,v,h0,hl,if_false]
        exact parity_Y_interior n hn _ j (by change j.val = j.val-1+1; omega) (by omega)

def support5 (z : Q 5) : Bool :=
  decide ((if z 3=0 then z 1=0 else z 2=0) ∧ z≠0)

theorem support5_zero : support5 0=false := by decide +kernel

theorem support5_all_rows (j : Fin 5) (axis : Axis) :
    RowGood support5 (row 5 (by decide) j axis).a (row 5 (by decide) j axis).c := by
  fin_cases j <;> cases axis <;> unfold RowGood <;> decide +kernel

theorem all_n_support_exists (n : ℕ) (hn : 5 ≤ n) :
    ∃ s : Q n → Bool, s 0=false ∧
      ∀ j axis, RowGood s (row n (by omega) j axis).a (row n (by omega) j axis).c := by
  by_cases h5 : n=5
  · subst n
    exact ⟨support5,support5_zero,support5_all_rows⟩
  · have h6 : 6 ≤ n := by omega
    exact ⟨paritySupport n,puncture_zero (code n),parity_all_rows n h6⟩

/-- Signed complex sum for every row of the manuscript's finite pulled-back
    Pauli table. The operator conjugation identification is separate. -/
theorem all_n_signed_cosine (n : ℕ) (hn : 5 ≤ n) :
    ∃ s : Q n → Bool, s 0=false ∧ ∀ (j : Fin n) (axis : Axis) (θ : ℝ),
      let r := row n (by omega) j axis
      (if char r.c r.a=-1 then ∑ z,oddTerm (char r.c) s r.a z θ
       else ∑ z,evenTerm (char r.c) s r.a z θ) =
        (((if char r.c r.a=-1 then 2 else -2)*Real.cos θ:ℝ):ℂ) := by
  obtain ⟨s,h0,hall⟩ := all_n_support_exists n hn
  refine ⟨s,h0,?_⟩
  intro j axis θ
  exact rowGood_cosine s _ _ θ h0 (hall j axis)

def sign2 (z : ZMod 2) : ℤ := if z=0 then 1 else -1
theorem sign2_add (x y : ZMod 2) : sign2 (x+y)=sign2 x*sign2 y := by
  have hh : ∀ a b : ZMod 2, sign2 (a+b)=sign2 a*sign2 b := by decide +kernel
  exact hh x y
theorem sign2_sum {ι : Type*} (S : Finset ι) (f : ι → ZMod 2) :
    sign2 (∑ i ∈ S,f i)=∏ i ∈ S,sign2 (f i) := by
  classical
  induction S using Finset.induction_on with
  | empty => simp [sign2]
  | insert a S ha ih => rw [Finset.sum_insert ha,Finset.prod_insert ha,sign2_add,ih]

theorem char_product {n : ℕ} (c z : Q n) :
    char c z=∏ i,sign2 (c i*z i) := sign2_sum _ _

theorem char_add_left {n : ℕ} (c d z : Q n) : char (c+d) z=char c z*char d z := by
  unfold char
  rw [dot_add_left]
  exact sign2_add _ _

def weight {n : ℕ} (z : Q n) : ℕ := ∑ i,(z i).val
def baseAmp {n : ℕ} (z : Q n) : ℂ := ∏ i,Complex.I^(z i).val
def uZero {n : ℕ} (z : Q n) : ℂ := (if z=0 then Complex.I else 1)*baseAmp z

theorem baseAmp_eq {n : ℕ} (z : Q n) : baseAmp z=Complex.I^(weight z) := by
  unfold baseAmp weight
  rw [← Finset.prod_pow_eq_pow_sum]

theorem sign2_cast_square (a : ZMod 2) : (sign2 (a*a):ℂ)=(-1:ℂ)^a.val := by
  have ha : ∀ t : ZMod 2, t=0 ∨ t=1 := by decide +kernel
  rcases ha a with h|h <;> subst a <;> norm_num [sign2,show (1:ZMod 2).val=1 from by decide]

theorem char_self_weight {n : ℕ} (a : Q n) : (char a a:ℂ)=(-1:ℂ)^weight a := by
  rw [char_product]
  push_cast
  simp_rw [sign2_cast_square]
  unfold weight
  rw [← Finset.prod_pow_eq_pow_sum]

theorem local_amp_identity (z a : ZMod 2) :
    (starRingEnd ℂ) (Complex.I^z.val) * Complex.I^(z+a).val =
      Complex.I^a.val * (sign2 (a*z):ℂ) := by
  have ha : ∀ t : ZMod 2, t=0 ∨ t=1 := by decide +kernel
  rcases ha z with hz|hz <;> rcases ha a with ha|ha <;> subst z <;> subst a <;>
    norm_num [sign2,Complex.I_mul_I,show (1:ZMod 2).val=1 from by decide,show (2:ZMod 2).val=0 from by decide]

theorem baseAmp_shift_identity {n : ℕ} (z a : Q n) :
    (starRingEnd ℂ) (baseAmp z) * baseAmp (z+a) =
      Complex.I^(weight a)*(char a z:ℂ) := by
  unfold baseAmp
  rw [map_prod,← Finset.prod_mul_distrib]
  simp_rw [Pi.add_apply,local_amp_identity]
  rw [Finset.prod_mul_distrib,char_product]
  push_cast
  unfold weight
  rw [← Finset.prod_pow_eq_pow_sum]

theorem exceptional_factor {n : ℕ} (a z : Q n) (ha : a≠0) :
    (starRingEnd ℂ) (if z=0 then Complex.I else 1) *
      (if z+a=0 then Complex.I else 1) = exceptional a z := by
  by_cases hz : z=0
  · subst z
    simp [ha,exceptional]
  · by_cases hza : z=a
    · subst z
      simp [exceptional,ha,cube_add_self]
    · have hn : z+a≠0 := by
        intro h
        have hh := congrArg (fun t => t+a) h
        exact hza (by simpa [add_assoc,cube_add_self] using hh)
      simp [exceptional,hz,hza,hn]

theorem uZero_shift_identity {n : ℕ} (z a : Q n) (ha : a≠0) :
    (starRingEnd ℂ) (uZero z)*uZero (z+a) =
      exceptional a z * (Complex.I^(weight a)*(char a z:ℂ)) := by
  unfold uZero
  rw [map_mul]
  calc
    _ = ((starRingEnd ℂ) (if z=0 then Complex.I else 1)*(if z+a=0 then Complex.I else 1))*
        ((starRingEnd ℂ) (baseAmp z)*baseAmp (z+a)) := by ring
    _ = _ := by rw [exceptional_factor a z ha,baseAmp_shift_identity]

def gamma {n : ℕ} (r : Row n) : ℂ :=
  Complex.I^r.k * Complex.I^(weight r.a) * (char r.b r.a:ℂ)

def rawTerm {n : ℕ} (r : Row n) (s : Q n → Bool) (θ : ℝ) (z : Q n) : ℂ :=
  (starRingEnd ℂ) (uZero z) * Complex.I^r.k * (char r.b (z+r.a):ℂ) *
    uZero (z+r.a) * phase s r.a z θ

theorem rawTerm_factor {n : ℕ} (r : Row n) (s : Q n → Bool) (θ : ℝ) (z : Q n) (ha : r.a≠0) :
    rawTerm r s θ z = gamma r*(char r.c z:ℂ)*exceptional r.a z*phase s r.a z θ := by
  unfold rawTerm gamma Row.c
  rw [char_add r.b z r.a,char_add_left]
  push_cast
  calc
    _ = ((starRingEnd ℂ) (uZero z)*uZero (z+r.a))*
        (Complex.I^r.k*((char r.b z:ℂ)*(char r.b r.a:ℂ)))*phase s r.a z θ := by ring
    _ = _ := by rw [uZero_shift_identity z r.a ha]; ring

def RowHermitianParity {n : ℕ} (r : Row n) : Prop :=
  (r.k=0 ∧ char r.b r.a=1) ∨ ((r.k=1 ∨ r.k=-1) ∧ char r.b r.a=-1)

theorem row_hermitian_parity (n : ℕ) (hn : 6 ≤ n) (j : Fin n) (axis : Axis) :
    RowHermitianParity (row n (by omega) j axis) := by
  have hj := j.isLt
  cases axis
  · left
    constructor
    · rfl
    · by_cases hl : j.val+1=n
      · have h0 : j.val≠0 := by omega
        simp only [row,v,h0,if_false,hl,if_pos]
        have hne := penult_ne_last n hn
        change char (unit (last n hn)) (unit (penult n hn))=1
        simp [char,dot_unit,unit,hne]
      · simp [row,hl,char,dot]
  · left
    constructor
    · rfl
    · change char (w j) (unit (last n hn))=1
      simp [char,dot_unit,w_last_zero]
  · right
    by_cases hl : j.val+1=n
    · have h0 : j.val≠0 := by omega
      simp only [row,v,h0,if_false,hl,if_pos]
      constructor
      · exact Or.inr True.intro
      · have hne := penult_ne_last n hn
        change char (unit (last n hn)) (unit (penult n hn)+unit (last n hn))=-1
        simp [char,dot_add_right,dot_unit,unit,hne]
    · simp only [row,hl,if_false]
      constructor
      · exact Or.inl True.intro
      · by_cases h0 : j.val=0
        · simp only [v,h0,if_pos]
          have hwj : w j j=1 := by simp [w,show j.val+1<n by omega]
          rw [char,dot_add_right,dot_unit,dot_unit,hwj]
          change (if 1+w j (last n hn)=0 then (1:ℤ) else -1)=-1
          simp [w_last_zero]
        · simp only [v,h0,hl,if_false]
          have hwj : w j j=1 := by simp [w,show j.val+1<n by omega]
          have hwi : w j (⟨j.val-1,by omega⟩:Fin n)=0 := by
            have hh : ¬ j.val ≤ (⟨j.val-1,by omega⟩:Fin n).val := by change ¬j.val ≤ j.val-1; omega
            simp [w,hh]
          rw [char,dot_add_right,dot_add_right,dot_unit,dot_unit,dot_unit,hwi,hwj]
          change (if 0+1+w j (last n hn)=0 then (1:ℤ) else -1)=-1
          simp [w_last_zero]

theorem row5_hermitian_parity (j : Fin 5) (axis : Axis) :
    RowHermitianParity (row 5 (by decide) j axis) := by
  fin_cases j <;> cases axis <;> unfold RowHermitianParity <;> decide +kernel

theorem all_n_row_hermitian_parity (n : ℕ) (hn : 5 ≤ n) (j : Fin n) (axis : Axis) :
    RowHermitianParity (row n (by omega) j axis) := by
  by_cases h5 : n=5
  · subst n; exact row5_hermitian_parity j axis
  · exact row_hermitian_parity n (by omega) j axis

theorem gamma_sq {n : ℕ} (r : Row n) (h : RowHermitianParity r) :
    (gamma r)^2=(char r.c r.a:ℂ) := by
  have hpow : (Complex.I^(weight r.a))^2=(char r.a r.a:ℂ) := by
    rw [char_self_weight]
    calc
      _ = (Complex.I^2)^weight r.a := by rw [← pow_mul,← pow_mul,Nat.mul_comm]
      _ = _ := by rw [pow_two,Complex.I_mul_I]
  have hk : (Complex.I^r.k)^2=(char r.b r.a:ℂ) := by
    rcases h with ⟨hk,hc⟩|⟨hk,hc⟩
    · rw [hk,hc]; norm_num
    · rcases hk with hk|hk
      · rw [hk,hc]; norm_num [Complex.I_mul_I]
      · rw [hk,hc]; norm_num [Complex.inv_I,Complex.I_mul_I]
  have hb : (char r.b r.a:ℂ)^2=1 := by
    rcases h with ⟨_,hc⟩|⟨_,hc⟩ <;> rw [hc] <;> norm_num
  unfold gamma Row.c
  rw [mul_pow,mul_pow,hpow,hk,hb,char_add_left]
  push_cast
  ring

theorem gamma_odd_sign {n : ℕ} (r : Row n) (h : RowHermitianParity r) (ho : char r.c r.a=-1) :
    gamma r=Complex.I ∨ gamma r=-Complex.I := by
  have hh := gamma_sq r h
  rw [ho] at hh
  have hm : (gamma r-Complex.I)*(gamma r+Complex.I)=0 := by
    calc
      _ = (gamma r)^2-Complex.I^2 := by ring
      _ = 0 := by rw [hh,pow_two,Complex.I_mul_I]; norm_num
  rcases mul_eq_zero.mp hm with hh|hh
  · exact Or.inl (sub_eq_zero.mp hh)
  · right
    linear_combination hh

theorem gamma_even_sign {n : ℕ} (r : Row n) (h : RowHermitianParity r) (he : char r.c r.a=1) :
    gamma r=1 ∨ gamma r=-1 := by
  have hh := gamma_sq r h
  rw [he] at hh
  have hm : (gamma r-1)*(gamma r+1)=0 := by
    calc
      _ = (gamma r)^2-1 := by ring
      _ = 0 := by rw [hh]; norm_num
  rcases mul_eq_zero.mp hm with hh|hh
  · exact Or.inl (sub_eq_zero.mp hh)
  · right
    linear_combination hh

theorem raw_sum_cosine {n : ℕ} (r : Row n) (s : Q n → Bool) (θ : ℝ)
    (h0 : s 0=false) (hrow : RowGood s r.a r.c) (hHerm : RowHermitianParity r) :
    (∑ z, rawTerm r s θ z) = ((Real.cos θ:ℝ):ℂ)*(∑ z,rawTerm r s 0 z) := by
  obtain ⟨ha,ho|he⟩ := hrow
  · obtain ⟨hs,hm,hS⟩ := ho
    have hθ := odd_cosine_complex (char r.c) s r.a θ ha (cube_add_self r.a)
      (char_zero _) hs (char_add _) h0 hm hS
    have hzero := odd_cosine_complex (char r.c) s r.a 0 ha (cube_add_self r.a)
      (char_zero _) hs (char_add _) h0 hm hS
    rcases gamma_odd_sign r hHerm hs with hγ|hγ
    · have hh : ∀ t z, rawTerm r s t z = oddTerm (char r.c) s r.a z t := by
        intro t z
        rw [rawTerm_factor r s t z ha,hγ]
        rfl
      simp_rw [hh]
      rw [hθ,hzero]
      norm_num [Real.cos_zero]
      ring
    · have hh : ∀ t z, rawTerm r s t z = -oddTerm (char r.c) s r.a z t := by
        intro t z
        rw [rawTerm_factor r s t z ha,hγ]
        unfold oddTerm
        ring
      simp_rw [hh,Finset.sum_neg_distrib,hθ,hzero]
      norm_num [Real.cos_zero]
      ring
  · obtain ⟨hs,hm,hS,hχsum⟩ := he
    have hθ := even_cosine_complex (char r.c) s r.a θ ha (cube_add_self r.a)
      (char_zero _) hs (char_add _) hχsum h0 hm hS
    have hzero := even_cosine_complex (char r.c) s r.a 0 ha (cube_add_self r.a)
      (char_zero _) hs (char_add _) hχsum h0 hm hS
    rcases gamma_even_sign r hHerm hs with hγ|hγ
    · have hh : ∀ t z, rawTerm r s t z = evenTerm (char r.c) s r.a z t := by
        intro t z
        rw [rawTerm_factor r s t z ha,hγ,one_mul]
        rfl
      simp_rw [hh]
      rw [hθ,hzero]
      norm_num [Real.cos_zero]
      ring
    · have hh : ∀ t z, rawTerm r s t z = -evenTerm (char r.c) s r.a z t := by
        intro t z
        rw [rawTerm_factor r s t z ha,hγ]
        unfold evenTerm
        ring
      simp_rw [hh,Finset.sum_neg_distrib,hθ,hzero]
      norm_num [Real.cos_zero]
      ring

/-- All n≥5: exact raw computational-phase expectation of every row scales
    by the same cosine, with actual fixed Booleans, no assumed row test. -/
theorem all_n_raw_signed_cosine (n : ℕ) (hn : 5 ≤ n) :
    ∃ s : Q n → Bool, s 0=false ∧ ∀ (j : Fin n) (axis : Axis) (θ : ℝ),
      let r := row n (by omega) j axis
      (∑ z,rawTerm r s θ z) = ((Real.cos θ:ℝ):ℂ)*(∑ z,rawTerm r s 0 z) := by
  obtain ⟨s,h0,hall⟩ := all_n_support_exists n hn
  refine ⟨s,h0,?_⟩
  intro j axis θ
  exact raw_sum_cosine _ s θ h0 (hall j axis) (all_n_row_hermitian_parity n hn j axis)

theorem raw_signed_value {n : ℕ} (r : Row n) (s : Q n → Bool)
    (h0 : s 0=false) (hrow : RowGood s r.a r.c) (hHerm : RowHermitianParity r) :
    ∃ η : ℝ, (η=1 ∨ η=-1) ∧ ∀ θ : ℝ,
      (∑ z,rawTerm r s θ z)=((2*η*Real.cos θ:ℝ):ℂ) := by
  obtain ⟨ha,ho|he⟩ := hrow
  · obtain ⟨hs,hm,hS⟩ := ho
    rcases gamma_odd_sign r hHerm hs with hγ|hγ
    · refine ⟨1,Or.inl rfl,?_⟩
      intro θ
      have hh : ∀ z,rawTerm r s θ z=oddTerm (char r.c) s r.a z θ := by
        intro z
        rw [rawTerm_factor r s θ z ha,hγ]; rfl
      simp_rw [hh]
      rw [odd_cosine_complex (char r.c) s r.a θ ha (cube_add_self _) (char_zero _) hs (char_add _) h0 hm hS]
      ring
    · refine ⟨-1,Or.inr rfl,?_⟩
      intro θ
      have hh : ∀ z,rawTerm r s θ z= -oddTerm (char r.c) s r.a z θ := by
        intro z
        rw [rawTerm_factor r s θ z ha,hγ]
        unfold oddTerm
        ring
      simp_rw [hh,Finset.sum_neg_distrib]
      rw [odd_cosine_complex (char r.c) s r.a θ ha (cube_add_self _) (char_zero _) hs (char_add _) h0 hm hS]
      push_cast
      ring
  · obtain ⟨hs,hm,hS,hχsum⟩ := he
    rcases gamma_even_sign r hHerm hs with hγ|hγ
    · refine ⟨-1,Or.inr rfl,?_⟩
      intro θ
      have hh : ∀ z,rawTerm r s θ z=evenTerm (char r.c) s r.a z θ := by
        intro z
        rw [rawTerm_factor r s θ z ha,hγ,one_mul]; rfl
      simp_rw [hh]
      rw [even_cosine_complex (char r.c) s r.a θ ha (cube_add_self _) (char_zero _) hs (char_add _) hχsum h0 hm hS]
      ring
    · refine ⟨1,Or.inl rfl,?_⟩
      intro θ
      have hh : ∀ z,rawTerm r s θ z= -evenTerm (char r.c) s r.a z θ := by
        intro z
        rw [rawTerm_factor r s θ z ha,hγ]
        unfold evenTerm
        ring
      simp_rw [hh,Finset.sum_neg_distrib]
      rw [even_cosine_complex (char r.c) s r.a θ ha (cube_add_self _) (char_zero _) hs (char_add _) hχsum h0 hm hS]
      push_cast
      ring

theorem card_cube (n : ℕ) : Fintype.card (Q n)=2^n := by simp [Q,Fintype.card_pi]

def rawExpectation {n : ℕ} (r : Row n) (s : Q n → Bool) (θ : ℝ) : ℂ :=
  (∑ z,rawTerm r s θ z)/(Fintype.card (Q n):ℂ)

theorem all_n_normalized_signed_cosine (n : ℕ) (hn : 5 ≤ n) :
    ∃ s : Q n → Bool, s 0=false ∧ ∀ (j : Fin n) (axis : Axis),
      ∃ η : ℝ, (η=1 ∨ η=-1) ∧ ∀ θ : ℝ,
      rawExpectation (row n (by omega) j axis) s θ =
        (((2*η*Real.cos θ)/(2^n):ℝ):ℂ) := by
  obtain ⟨s,h0,hall⟩ := all_n_support_exists n hn
  refine ⟨s,h0,?_⟩
  intro j axis
  obtain ⟨η,hη,hval⟩ := raw_signed_value (row n (by omega) j axis) s h0 (hall j axis)
    (all_n_row_hermitian_parity n hn j axis)
  refine ⟨η,hη,?_⟩
  intro θ
  rw [rawExpectation,hval θ,card_cube]
  push_cast
  rfl

theorem char_zero_left {n : ℕ} (z : Q n) : char 0 z=1 := by simp [char,dot]

theorem baseAmp_norm {n : ℕ} (z : Q n) :
    (starRingEnd ℂ) (baseAmp z)*baseAmp z=1 := by
  have h := baseAmp_shift_identity z 0
  have hweight : weight (0:Q n)=0 := by simp [weight]
  simpa [hweight,char_zero_left] using h

theorem uZero_norm {n : ℕ} (z : Q n) : (starRingEnd ℂ) (uZero z)*uZero z=1 := by
  unfold uZero
  rw [map_mul]
  calc
    _ = ((starRingEnd ℂ) (if z=0 then Complex.I else 1)*(if z=0 then Complex.I else 1))*
        ((starRingEnd ℂ) (baseAmp z)*baseAmp z) := by ring
    _ = _ := by rw [baseAmp_norm]; by_cases hz : z=0 <;> simp [hz,Complex.I_mul_I]

def perturbedAmp {n : ℕ} (s : Q n → Bool) (θ : ℝ) (z : Q n) : ℂ :=
  uZero z * Complex.exp (((bit (s z):ℝ)*θ:ℝ)*Complex.I)

theorem exp_phase_norm (t : ℝ) : (starRingEnd ℂ) (Complex.exp ((t:ℂ)*Complex.I)) *
    Complex.exp ((t:ℂ)*Complex.I)=1 := by
  rw [← Complex.exp_conj,← Complex.exp_add]
  simp [Complex.conj_I]

theorem perturbedAmp_norm {n : ℕ} (s : Q n → Bool) (θ : ℝ) (z : Q n) :
    (starRingEnd ℂ) (perturbedAmp s θ z)*perturbedAmp s θ z=1 := by
  unfold perturbedAmp
  rw [map_mul]
  calc
    _ = ((starRingEnd ℂ) (uZero z)*uZero z)*
      ((starRingEnd ℂ) (Complex.exp (((bit (s z):ℝ)*θ:ℝ)*Complex.I)) *
        Complex.exp (((bit (s z):ℝ)*θ:ℝ)*Complex.I)) := by ring
    _ = _ := by rw [uZero_norm,exp_phase_norm,mul_one]

def orbitAmp {n : ℕ} (s : Q n → Bool) (θ : ℝ) (c z : Q n) : ℂ :=
    (char c z:ℂ)*perturbedAmp s θ z

theorem orbit_pair_pointwise {n : ℕ} (s : Q n → Bool) (θ : ℝ) (c d z : Q n) :
    (starRingEnd ℂ) (orbitAmp s θ c z)*orbitAmp s θ d z=(char (c+d) z:ℂ) := by
  unfold orbitAmp
  rw [map_mul,char_add_left]
  push_cast
  simp only [map_intCast]
  calc
    _ = (char c z:ℂ)*(char d z:ℂ)*
      ((starRingEnd ℂ) (perturbedAmp s θ z)*perturbedAmp s θ z) := by ring
    _ = _ := by rw [perturbedAmp_norm,mul_one]

theorem char_sum_of_ne_zero {n : ℕ} (c : Q n) (hc : c≠0) : ∑ z, char c z=0 := by
  have hi : ∃ i,c i≠0 := by
    by_contra! h
    exact hc (funext h)
  obtain ⟨i,hi⟩ := hi
  have hh : ∀ t : ZMod 2, t=0 ∨ t=1 := by decide +kernel
  exact cube_char_sum_zero c i ((hh (c i)).resolve_left hi)

theorem orbit_pair_sum {n : ℕ} (s : Q n → Bool) (θ : ℝ) (c d : Q n) :
    (∑ z,(starRingEnd ℂ) (orbitAmp s θ c z)*orbitAmp s θ d z) =
      if c=d then (Fintype.card (Q n):ℂ) else 0 := by
  simp_rw [orbit_pair_pointwise]
  by_cases h : c=d
  · subst d
    simp [cube_add_self,char_zero_left]
  · rw [if_neg h]
    have hn : c+d≠0 := by
      intro he
      have hh := congrArg (fun t => t+d) he
      exact h (by simpa [add_assoc,cube_add_self] using hh)
    have hs := char_sum_of_ne_zero (c+d) hn
    exact_mod_cast hs

theorem normalized_phase_orbit_orthogonal {n : ℕ} (s : Q n → Bool) (θ : ℝ) (c d : Q n) :
    (∑ z,(starRingEnd ℂ) (orbitAmp s θ c z)*orbitAmp s θ d z) /
      (Fintype.card (Q n):ℂ) = if c=d then 1 else 0 := by
  rw [orbit_pair_sum]
  rw [card_cube]
  push_cast
  by_cases h : c=d
  · simp [h,show (2:ℂ)^n≠0 from pow_ne_zero _ (by norm_num)]
  · simp [h]

def bit4 (x : ZMod 2) : ZMod 4 := if x=0 then 0 else 1

def listLinear (xs : List (ZMod 2)) : ZMod 4 := (xs.map bit4).sum
def listPairs : List (ZMod 2) → ZMod 4
  | [] => 0
  | x::xs => bit4 x*listLinear xs+listPairs xs

def even4 (xs : List (ZMod 2)) : ZMod 4 := if xs.sum=0 then 1 else 0

theorem even4_cons (x : ZMod 2) (xs : List (ZMod 2)) :
    even4 (x::xs)=if x=0 then even4 xs else 1-even4 xs := by
  have h : ∀ a b : ZMod 2,
    (if a+b=0 then (1:ZMod 4) else 0) =
      if a=0 then (if b=0 then 1 else 0) else 1-(if b=0 then 1 else 0) := by decide +kernel
  exact h x xs.sum

theorem even4_polynomial (xs : List (ZMod 2)) :
    even4 xs=1-listLinear xs+2*listPairs xs := by
  induction xs with
  | nil => simp [even4,listLinear,listPairs]
  | cons x xs ih =>
    rw [even4_cons,ih]
    have h : listLinear (x::xs)=bit4 x+listLinear xs := rfl
    rw [h,show listPairs (x::xs) = bit4 x*listLinear xs+listPairs xs from rfl]
    by_cases hx : x=0
    · simp [hx,bit4]
    · rw [if_neg hx]
      simp only [bit4,if_neg hx,one_mul]
      have h4 : (4:ZMod 4)=0 := by decide
      calc
        _ = 1-(1+listLinear xs)+2*(listLinear xs+listPairs xs) - 4*listPairs xs := by ring
        _ = _ := by rw [h4,zero_mul,sub_zero]

theorem parity_product_polynomial (xs ys : List (ZMod 2)) :
    even4 xs * even4 ys =
      1-listLinear xs-listLinear ys+listLinear xs*listLinear ys+
        2*listPairs xs+2*listPairs ys-2*(listLinear xs*listPairs ys+listLinear ys*listPairs xs) := by
  rw [even4_polynomial,even4_polynomial]
  have h4 : (4:ZMod 4)=0 := by decide
  calc
    _ = 1-listLinear xs-listLinear ys+listLinear xs*listLinear ys+
        2*listPairs xs+2*listPairs ys-2*(listLinear xs*listPairs ys+listLinear ys*listPairs xs)+
          4*(listPairs xs*listPairs ys) := by ring
    _ = _ := by rw [h4,zero_mul,add_zero]

def endpointPhase {n : ℕ} (s : Q n → Bool) (z : Q n) : ℤ :=
  (weight z:ℤ)-1+(if z=0 then 1 else 0)+bit (s z)

theorem endpoint5_polynomial (z : Q 5) :
    endpointPhase support5 z =
      (z 0).val+(z 2).val+(z 3).val+(z 4).val+
      ((z 1).val:ℤ)*((z 3).val:ℤ)-((z 2).val:ℤ)*((z 3).val:ℤ) := by
  have h : ∀ x : Q 5, endpointPhase support5 x =
      ((x 0).val:ℤ)+(x 2).val+(x 3).val+(x 4).val+
      ((x 1).val:ℤ)*((x 3).val:ℤ)-((x 2).val:ℤ)*((x 3).val:ℤ) := by decide +kernel
  exact h z

def Eindices (n : ℕ) : Finset (Fin n) := Finset.univ.filter fun i => internal i ∧ i.val%2=1
def Oindices (n : ℕ) : Finset (Fin n) := Finset.univ.filter fun i => internal i ∧ i.val%2=0
def Ebits {n : ℕ} (z : Q n) : List (ZMod 2) := (Eindices n).toList.map z
def Obits {n : ℕ} (z : Q n) : List (ZMod 2) := (Oindices n).toList.map z

theorem Ebits_sum {n : ℕ} (z : Q n) : (Ebits z).sum = dot (E n) z := by
  unfold Ebits
  rw [← List.sum_toFinset z (Eindices n).nodup_toList]
  simp [Eindices,dot,E,Finset.sum_filter,ite_mul]

theorem Obits_sum {n : ℕ} (z : Q n) : (Obits z).sum = dot (O n) z := by
  unfold Obits
  rw [← List.sum_toFinset z (Oindices n).nodup_toList]
  simp [Oindices,dot,O,Finset.sum_filter,ite_mul]

theorem even4_code {n : ℕ} (z : Q n) :
    even4 (Ebits z)*even4 (Obits z)=(if z∈code n then (1:ZMod 4) else 0) := by
  unfold even4
  rw [Ebits_sum,Obits_sum]
  change ((if dot (E n) z=0 then (1:ZMod 4) else 0)*(if dot (O n) z=0 then 1 else 0)) =
    if dot (E n) z=0 ∧ dot (O n) z=0 then 1 else 0
  by_cases he : dot (E n) z=0 <;> by_cases ho : dot (O n) z=0 <;> simp [he,ho]

theorem parity_endpoint_code {n : ℕ} (z : Q n) :
    (endpointPhase (paritySupport n) z:ZMod 4) =
      (weight z:ZMod 4)-1+even4 (Ebits z)*even4 (Obits z) := by
  rw [even4_code]
  unfold endpointPhase paritySupport
  by_cases hz : z=0
  · subst z
    simp [puncture,bit,(code n).zero_mem]
  · by_cases hc : z∈code n
    · simp [puncture,hz,hc,bit]
    · simp [puncture,hz,hc,bit]

theorem parity_endpoint_expanded {n : ℕ} (z : Q n) :
    (endpointPhase (paritySupport n) z:ZMod 4) =
      (weight z:ZMod 4)-1+
        (1-listLinear (Ebits z)-listLinear (Obits z)+listLinear (Ebits z)*listLinear (Obits z)+
        2*listPairs (Ebits z)+2*listPairs (Obits z)-
          2*(listLinear (Ebits z)*listPairs (Obits z)+listLinear (Obits z)*listPairs (Ebits z))) := by
  rw [parity_endpoint_code,parity_product_polynomial]

end
end EJMFinite

#print axioms EJMFinite.phase_re
#print axioms EJMFinite.phase_im
#print axioms EJMFinite.char_sum_zero
#print axioms EJMFinite.support_translate
#print axioms EJMFinite.char_delta_sum
#print axioms EJMFinite.two_special
#print axioms EJMFinite.odd_real_pointwise
#print axioms EJMFinite.even_real_pointwise
#print axioms EJMFinite.odd_cosine_criterion
#print axioms EJMFinite.even_cosine_criterion
#print axioms EJMFinite.delta_shift
#print axioms EJMFinite.phase_shift
#print axioms EJMFinite.exceptional_shift
#print axioms EJMFinite.oddTerm_conj_shift
#print axioms EJMFinite.evenTerm_conj_shift
#print axioms EJMFinite.shift_conj_sum_real
#print axioms EJMFinite.odd_cosine_complex
#print axioms EJMFinite.even_cosine_complex
#print axioms EJMFinite.puncture_zero
#print axioms EJMFinite.puncture_member
#print axioms EJMFinite.puncture_not_member
#print axioms EJMFinite.codeMask_shift
#print axioms EJMFinite.puncture_character_sum
#print axioms EJMFinite.puncture_disjoint_cross
#print axioms EJMFinite.puncture_cross_sum
#print axioms EJMFinite.f2_add_self
#print axioms EJMFinite.cube_add_self
#print axioms EJMFinite.dot_add_right
#print axioms EJMFinite.dot_add_left
#print axioms EJMFinite.dot_zero_right
#print axioms EJMFinite.char_zero
#print axioms EJMFinite.char_add
#print axioms EJMFinite.unit_self
#print axioms EJMFinite.unit_other
#print axioms EJMFinite.dot_unit
#print axioms EJMFinite.unit_nonzero
#print axioms EJMFinite.character_nontrivial
#print axioms EJMFinite.cube_char_sum_zero
#print axioms EJMFinite.mem_code
#print axioms EJMFinite.free_unit_mem
#print axioms EJMFinite.same_parity_pair_mem
#print axioms EJMFinite.adjacent_pair_not_mem
#print axioms EJMFinite.free_character_witness
#print axioms EJMFinite.adjacent_character_witness
#print axioms EJMFinite.parity_good_odd
#print axioms EJMFinite.parity_good_even
#print axioms EJMFinite.rowGood_cosine
#print axioms EJMFinite.first_free
#print axioms EJMFinite.penult_free
#print axioms EJMFinite.last_free
#print axioms EJMFinite.first_ne_last
#print axioms EJMFinite.penult_ne_last
#print axioms EJMFinite.w_last_zero
#print axioms EJMFinite.suffix_last_one
#print axioms EJMFinite.parity_Z
#print axioms EJMFinite.parity_X_first
#print axioms EJMFinite.parity_X_last
#print axioms EJMFinite.parity_Y_first
#print axioms EJMFinite.parity_Y_last
#print axioms EJMFinite.interior_adjacent
#print axioms EJMFinite.parity_X_interior
#print axioms EJMFinite.parity_Y_interior
#print axioms EJMFinite.parity_all_rows
#print axioms EJMFinite.support5_zero
#print axioms EJMFinite.support5_all_rows
#print axioms EJMFinite.all_n_support_exists
#print axioms EJMFinite.all_n_signed_cosine
#print axioms EJMFinite.sign2_add
#print axioms EJMFinite.sign2_sum
#print axioms EJMFinite.char_product
#print axioms EJMFinite.char_add_left
#print axioms EJMFinite.baseAmp_eq
#print axioms EJMFinite.sign2_cast_square
#print axioms EJMFinite.char_self_weight
#print axioms EJMFinite.local_amp_identity
#print axioms EJMFinite.baseAmp_shift_identity
#print axioms EJMFinite.exceptional_factor
#print axioms EJMFinite.uZero_shift_identity
#print axioms EJMFinite.rawTerm_factor
#print axioms EJMFinite.row_hermitian_parity
#print axioms EJMFinite.row5_hermitian_parity
#print axioms EJMFinite.all_n_row_hermitian_parity
#print axioms EJMFinite.gamma_sq
#print axioms EJMFinite.gamma_odd_sign
#print axioms EJMFinite.gamma_even_sign
#print axioms EJMFinite.raw_sum_cosine
#print axioms EJMFinite.all_n_raw_signed_cosine
#print axioms EJMFinite.raw_signed_value
#print axioms EJMFinite.card_cube
#print axioms EJMFinite.all_n_normalized_signed_cosine
#print axioms EJMFinite.char_zero_left
#print axioms EJMFinite.baseAmp_norm
#print axioms EJMFinite.uZero_norm
#print axioms EJMFinite.exp_phase_norm
#print axioms EJMFinite.perturbedAmp_norm
#print axioms EJMFinite.orbit_pair_pointwise
#print axioms EJMFinite.char_sum_of_ne_zero
#print axioms EJMFinite.orbit_pair_sum
#print axioms EJMFinite.normalized_phase_orbit_orthogonal
#print axioms EJMFinite.even4_cons
#print axioms EJMFinite.even4_polynomial
#print axioms EJMFinite.parity_product_polynomial
#print axioms EJMFinite.endpoint5_polynomial
#print axioms EJMFinite.Ebits_sum
#print axioms EJMFinite.Obits_sum
#print axioms EJMFinite.even4_code
#print axioms EJMFinite.parity_endpoint_code
#print axioms EJMFinite.parity_endpoint_expanded
