import CyclicNine
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

namespace CyclicNineFourier
open CyclicNine Complex
noncomputable section
open scoped ComplexConjugate

def phase (t : ℝ) : ℂ := Complex.exp ((t:ℂ)*Complex.I)

theorem phase_add (s t : ℝ) : phase (s+t)=phase s*phase t := by
  unfold phase
  rw [Complex.ofReal_add,add_mul,Complex.exp_add]

theorem phase_normSq (t : ℝ) : Complex.normSq (phase t)=1 := by
  rw [←Complex.sq_norm]
  unfold phase
  rw [Complex.norm_exp_ofReal_mul_I]
  norm_num

theorem phase_re (t : ℝ) : (phase t).re=Real.cos t := by
  unfold phase
  rw [Complex.exp_mul_I,←Complex.ofReal_cos,←Complex.ofReal_sin]
  simp only [Complex.add_re,Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,Complex.I_re,Complex.I_im,mul_zero,zero_mul,sub_zero,add_zero]

theorem phase_im (t : ℝ) : (phase t).im=Real.sin t := by
  unfold phase
  rw [Complex.exp_mul_I,←Complex.ofReal_cos,←Complex.ofReal_sin]
  simp only [Complex.add_im,Complex.mul_im,Complex.ofReal_re,Complex.ofReal_im,Complex.I_re,Complex.I_im,mul_one,zero_mul,add_zero,zero_add]

theorem phase_sub_normSq (s t : ℝ) :
    Complex.normSq (phase s-phase t)=2*(1-Real.cos (s-t)) := by
  rw [Complex.normSq_sub,phase_normSq,phase_normSq,Complex.mul_re]
  simp only [Complex.conj_re,Complex.conj_im,phase_re,phase_im]
  rw [Real.cos_sub]
  ring

def angle (k : ℤ) : ℝ := 2*Real.pi*(k:ℝ)/9

theorem cosine_intCast (k : ℤ) : Real.cos (angle k)=cosine (k:Nine) := by
  have h : ((k:Nine).val:ℤ)=k%9 := ZMod.val_intCast k
  have hk := Int.emod_add_mul_ediv k 9
  have he : k=((k:Nine).val:ℤ)+9*(k/9) := by rw [h]; omega
  have hreal : (k:ℝ)=((k:Nine).val:ℝ)+9*((k/9:ℤ):ℝ) := by exact_mod_cast he
  unfold angle cosine
  rw [hreal,show 2*Real.pi*(((k:Nine).val:ℝ)+9*((k/9:ℤ):ℝ))/9 =
    2*Real.pi*((k:Nine).val:ℝ)/9+((k/9:ℤ):ℝ)*(2*Real.pi) by ring]
  exact Real.cos_add_int_mul_two_pi _ _

def FEntry (x i : Nine) : ℂ := phase (2*Real.pi*(x.val:ℝ)*(i.val:ℝ)/9)/3

theorem rank_one_uniform (x i : Nine) : Complex.normSq (FEntry x i)=1/9 := by
  unfold FEntry
  rw [Complex.normSq_div,phase_normSq]
  norm_num [Complex.normSq_apply]

def fourierMinor (i j x y : Nine) : ℂ :=
  FEntry x i*FEntry y j-FEntry x j*FEntry y i

theorem minor_formula (i j x y : Nine) :
    Complex.normSq (fourierMinor i j x y)=target i j x y := by
  let s : ℝ := 2*Real.pi*(x.val:ℝ)*(i.val:ℝ)/9+2*Real.pi*(y.val:ℝ)*(j.val:ℝ)/9
  let t : ℝ := 2*Real.pi*(x.val:ℝ)*(j.val:ℝ)/9+2*Real.pi*(y.val:ℝ)*(i.val:ℝ)/9
  have he : fourierMinor i j x y=(phase s-phase t)/9 := by
    unfold fourierMinor FEntry s t
    rw [phase_add,phase_add]
    ring
  rw [he,Complex.normSq_div,phase_sub_normSq]
  have hden : Complex.normSq (9:ℂ)=81 := by norm_num [Complex.normSq_apply]
  rw [hden]
  let k : ℤ := ((i.val:ℤ)-j.val)*((x.val:ℤ)-y.val)
  have hk : (k:Nine)=(i-j)*(x-y) := by
    unfold k
    push_cast
    simp
  have ht : s-t=angle k := by unfold s t angle k; push_cast; ring
  rw [ht,cosine_intCast,hk,target]
  ring

def kernelPair (i j x y : Nine) : ℂ :=
  FEntry x i*conj (FEntry y i)+FEntry x j*conj (FEntry y j)

theorem gram_det2 (a b c d : ℂ) :
    ((a*conj a+b*conj b)*(c*conj c+d*conj d)-
      (a*conj c+b*conj d)*(c*conj a+d*conj b)).re =
      Complex.normSq (a*d-b*c) := by
  simp [Complex.normSq_apply,Complex.mul_re,Complex.mul_im,Complex.add_re,Complex.add_im,
    Complex.sub_re,Complex.sub_im,Complex.conj_re,Complex.conj_im]
  ring

theorem kernelPair_det_formula (i j x y : Nine) :
    (kernelPair i j x x*kernelPair i j y y-kernelPair i j x y*kernelPair i j y x).re =
      target i j x y := by
  unfold kernelPair
  rw [gram_det2]
  exact minor_formula i j x y

variable {Ω : Type*} [Fintype Ω]

theorem no_fourier_pair_coupling (P : Ω→Equiv.Perm Nine) (μ : Ω→ℝ)
    (hμ : ∀ p,0≤μ p) (hmass : ∑ p,μ p=1) :
    ¬(∀ i j x y : Nine, i≠j → x≠y →
      pairMass P μ i j x y=
      (kernelPair i j x x*kernelPair i j y y-kernelPair i j x y*kernelPair i j y x).re) := by
  intro h
  apply no_pair_law P μ
  exact ⟨hμ,hmass,fun i j x y hi hx=>(h i j x y hi hx).trans (kernelPair_det_formula i j x y)⟩

end
end CyclicNineFourier

#print axioms CyclicNineFourier.phase_add
#print axioms CyclicNineFourier.phase_normSq
#print axioms CyclicNineFourier.phase_re
#print axioms CyclicNineFourier.phase_im
#print axioms CyclicNineFourier.phase_sub_normSq
#print axioms CyclicNineFourier.cosine_intCast
#print axioms CyclicNineFourier.rank_one_uniform
#print axioms CyclicNineFourier.minor_formula
#print axioms CyclicNineFourier.gram_det2
#print axioms CyclicNineFourier.kernelPair_det_formula
#print axioms CyclicNineFourier.no_fourier_pair_coupling
