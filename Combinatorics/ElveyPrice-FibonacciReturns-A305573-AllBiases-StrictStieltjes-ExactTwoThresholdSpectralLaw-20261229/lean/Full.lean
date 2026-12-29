import Mathlib.Tactic
import Mathlib.Data.Real.Sqrt

namespace FibonacciSpectralFormal
open Finset

variable {ι : Type*} [Fintype ι]

noncomputable def top (q r a : ℝ) (w t f : ι→ℝ) :=
  (q+r)*a+∑ i, w i*Real.sqrt (r*t i)*f i
noncomputable def bottom (r a : ℝ) (t f : ι→ℝ) (i : ι) :=
  Real.sqrt (r*t i)*a+t i*f i

theorem block_quadratic (q r a : ℝ) (w t f : ι→ℝ)
    (hr : 0≤r) (ht : ∀ i, 0≤t i) (hw : ∑ i,w i=1) :
    a*top q r a w t f+∑ i,w i*f i*bottom r a t f i =
      q*a^2+∑ i,w i*(Real.sqrt r*a+Real.sqrt (t i)*f i)^2 := by
  unfold top bottom
  rw [mul_add,mul_sum,add_assoc,←Finset.sum_add_distrib]
  have hs : (∑ i,w i*(r*a^2))=r*a^2 := by rw [←Finset.sum_mul,hw,one_mul]
  calc
    a*((q+r)*a)+(∑ i, (a*(w i*Real.sqrt (r*t i)*f i)+w i*f i*(Real.sqrt (r*t i)*a+t i*f i))) =
      q*a^2+((∑ i,w i*(r*a^2))+(∑ i,(a*(w i*Real.sqrt (r*t i)*f i)+w i*f i*(Real.sqrt (r*t i)*a+t i*f i)))) := by rw [hs]; ring
    _ = _ := by
      rw [←Finset.sum_add_distrib]
      congr 1
      apply Finset.sum_congr rfl
      intro i hi
      rw [Real.sqrt_mul hr]
      have h1 := Real.sq_sqrt hr
      have h2 := Real.sq_sqrt (ht i)
      nlinarith [congrArg (fun x : ℝ => w i*a^2*x) h1,congrArg (fun x : ℝ => w i*f i^2*x) h2]

theorem finite_schur (q r z a b : ℝ) (w t f : ι→ℝ)
    (hr : 0≤r) (ht : ∀ i,0≤t i) (hw : ∑ i,w i=1)
    (hz : ∀ i,z-t i≠0)
    (hbot : ∀ i,z*f i-bottom r a t f i=0)
    (htop : z*a-top q r a w t f=b) :
    (z-q-r*(∑ i,w i*z/(z-t i)))*a=b := by
  have hf : ∀ i,f i=Real.sqrt (r*t i)*a/(z-t i) := by
    intro i
    apply (eq_div_iff (hz i)).2
    dsimp [bottom] at hbot
    linarith [hbot i]
  have hterm : ∀ i,w i*Real.sqrt (r*t i)*f i = r*a*(w i*z/(z-t i)-w i) := by
    intro i
    rw [hf i]
    have hs := Real.sq_sqrt (mul_nonneg hr (ht i))
    field_simp [hz i]
    nlinarith [congrArg (fun x : ℝ => w i*a*x) hs]
  unfold top at htop
  simp only [hterm,←Finset.mul_sum,Finset.sum_sub_distrib,hw] at htop
  linarith

theorem threshold (p : ℝ) :
    p*(1-p)<2/9 ↔ p<1/3 ∨ 2/3<p := by
  have H : (p-1/3)*(p-2/3)=2/9-p*(1-p) := by ring
  constructor
  · intro h
    have hp : 0<(p-1/3)*(p-2/3) := by linarith
    rcases mul_pos_iff.mp hp with ⟨h1,h2⟩|⟨h1,h2⟩
    · right; linarith
    · left; linarith
  · intro h
    rcases h with h|h
    · have hp := mul_pos_of_neg_of_neg (show p-1/3<0 by linarith) (show p-2/3<0 by linarith)
      linarith
    · have hp := mul_pos (show 0<p-1/3 by linarith) (show 0<p-2/3 by linarith)
      linarith

theorem pole_factor (p c : ℝ) :
    p*(1-p)*c^2-c+1=(p*c-1)*((1-p)*c-1) := by ring

theorem pole_classification (p c z : ℝ) (hp : 0<p) (hp1 : p<1)
    (_hc : 1<c) (hc1 : c<3/2)
    (hcurve : z*(c-1)=p*(1-p)^2*c^3)
    (hpole : z=1-p+p*(1-p)^2*c^2) :
    (p<1/3 ∧ c=1/(1-p) ∧ z=1) ∨
    (2/3<p ∧ c=1/p ∧ z=(1-p)/p) := by
  have hq : 0<1-p := by linarith
  have he : (1-p)*(p*(1-p)*c^2-c+1)=0 := by rw [hpole] at hcurve; nlinarith
  have hf : p*(1-p)*c^2-c+1=0 := (mul_eq_zero.mp he).resolve_left hq.ne'
  rw [pole_factor] at hf
  rcases mul_eq_zero.mp hf with h|h
  · have hpc : p*c=1 := by linarith
    have hc' : c=1/p := (eq_div_iff hp.ne').2 (by linarith)
    right
    refine ⟨by nlinarith [mul_pos hp (show 0<3/2-c by linarith)],hc',?_⟩
    rw [hpole,hc']
    field_simp
    ring
  · have hqc : (1-p)*c=1 := by linarith
    have hc' : c=1/(1-p) := (eq_div_iff hq.ne').2 (by linarith)
    left
    refine ⟨by nlinarith [mul_pos hq (show 0<3/2-c by linarith)],hc',?_⟩
    rw [hpole,hc']
    field_simp
    ring

theorem residue_formula (c : ℝ) (hc : 1<c) (hc1 : c<3/2) :
    1/(1+2*(c-1)^2/(c*(3-2*c)))=c*(3-2*c)/(2-c) := by
  have hn : 0<c*(3-2*c) := mul_pos (by linarith) (by linarith)
  have hd : 0<2-c := by linarith
  have H : 1+2*(c-1)^2/(c*(3-2*c))=(2-c)/(c*(3-2*c)) := by
    have h1 : c≠0 := by linarith
    have h2 : 3-2*c≠0 := by linarith
    field_simp [h1,h2]
    ring
  rw [H]
  field_simp

theorem residue_bounds (c : ℝ) (hc : 1<c) (hc1 : c<3/2) :
    0<c*(3-2*c)/(2-c) ∧ c*(3-2*c)/(2-c)<1 := by
  have hn : 0<c*(3-2*c) := mul_pos (by linarith) (by linarith)
  have hd : 0<2-c := by linarith
  exact ⟨div_pos hn hd,(div_lt_iff₀ hd).2 (by nlinarith [sq_pos_of_pos (show 0<c-1 by linarith)])⟩

theorem block_positive (q r a : ℝ) (w t f : ι→ℝ)
    (hq : 0≤q) (hr : 0≤r) (ht : ∀ i, 0≤t i)
    (hw : ∑ i,w i=1) (hw0 : ∀ i,0≤w i) :
    0≤a*top q r a w t f+∑ i,w i*f i*bottom r a t f i := by
  rw [block_quadratic q r a w t f hr ht hw]
  exact add_nonneg (mul_nonneg hq (sq_nonneg a)) (Finset.sum_nonneg fun i _=>mul_nonneg (hw0 i) (sq_nonneg _))

theorem left_pole (p : ℝ) (hp : 0<p) (hp1 : p<1/3) :
    let c := 1/(1-p)
    1<c ∧ c<3/2 ∧ 1*(c-1)=p*(1-p)^2*c^3 ∧
      (1:ℝ)=1-p+p*(1-p)^2*c^2 ∧ 27*p*(1-p)^2/4<1 := by
  have hq : 0<1-p := by linarith
  have hq0 : 1-p≠0 := hq.ne'
  dsimp
  refine ⟨(lt_div_iff₀ hq).2 (by linarith),(div_lt_iff₀ hq).2 (by linarith),?_,?_,?_⟩
  · field_simp [hq0]; ring
  · field_simp [hq0]; ring
  · nlinarith [mul_pos (show 0<1/3-p by linarith) (sq_pos_of_pos (show 0<2/3-p by linarith)),sq_nonneg (p-1/3)]

theorem right_pole (p : ℝ) (hp : 2/3<p) (hp1 : p<1) :
    let c := 1/p
    let z := (1-p)/p
    1<c ∧ c<3/2 ∧ z*(c-1)=p*(1-p)^2*c^3 ∧
      z=1-p+p*(1-p)^2*c^2 ∧ 27*p*(1-p)^2/4<z := by
  have hp0 : 0<p := by linarith
  dsimp
  refine ⟨(lt_div_iff₀ hp0).2 (by linarith),(div_lt_iff₀ hp0).2 (by linarith),?_,?_,?_⟩
  · field_simp [hp0.ne']
  · field_simp [hp0.ne']; ring
  · apply (lt_div_iff₀ hp0).2
    nlinarith [mul_pos (show 0<p-2/3 by linarith) (sq_pos_of_pos (show 0<p-1/3 by linarith)),mul_pos (show 0<1-p by linarith) (sq_pos_of_pos (show 0<p-2/3 by linarith))]

end FibonacciSpectralFormal
#print axioms FibonacciSpectralFormal.block_quadratic
#print axioms FibonacciSpectralFormal.finite_schur
#print axioms FibonacciSpectralFormal.threshold
#print axioms FibonacciSpectralFormal.pole_factor
#print axioms FibonacciSpectralFormal.pole_classification
#print axioms FibonacciSpectralFormal.residue_formula
#print axioms FibonacciSpectralFormal.residue_bounds
#print axioms FibonacciSpectralFormal.block_positive
#print axioms FibonacciSpectralFormal.left_pole
#print axioms FibonacciSpectralFormal.right_pole
