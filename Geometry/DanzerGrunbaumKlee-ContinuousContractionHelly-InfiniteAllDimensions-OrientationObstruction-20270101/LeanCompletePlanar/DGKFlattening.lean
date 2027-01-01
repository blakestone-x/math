import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Topology.Piecewise
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FunProp
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Topology.Homotopy.Basic
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.Complex.Isometry
namespace DGK
open Set Real Classical
open scoped RealInnerProductSpace
noncomputable section
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

def parallel (n v : E) : E := ⟪n,v⟫ • n
def perp (n v : E) : E := v-parallel n v
def reflect (n v : E) : E := perp n v-parallel n v

theorem decompose (n v : E) : perp n v+parallel n v=v := sub_add_cancel _ _

theorem orthogonal (n v : E) (hn : ‖n‖=1) : ⟪perp n v,parallel n v⟫=0 := by
  simp [perp,parallel,inner_sub_left,real_inner_smul_right,real_inner_comm v n,norm_smul,hn,Real.norm_eq_abs,pow_two]

theorem sq_decompose (n v : E) (hn : ‖n‖=1) : ‖perp n v‖^2+‖parallel n v‖^2=‖v‖^2 := by
  have H := norm_add_sq_eq_norm_sq_add_norm_sq_real (orthogonal n v hn)
  rw [decompose] at H
  simpa only [pow_two] using H.symm

theorem parallel_sub (n x y : E) : parallel n (x-y)=parallel n x-parallel n y := by
  simp [parallel,inner_sub_right,sub_smul]

theorem perp_sub (n x y : E) : perp n (x-y)=perp n x-perp n y := by
  simp only [perp,parallel_sub]
  abel

theorem coeff_sq (n v : E) (hn : ‖n‖=1) (a b : ℝ) :
    ‖a•perp n v+b•parallel n v‖^2=a^2*‖perp n v‖^2+b^2*‖parallel n v‖^2 := by
  have h : ⟪a•perp n v,b•parallel n v⟫=0 := by simp [real_inner_smul_left,real_inner_smul_right,orthogonal n v hn]
  have H := norm_add_sq_eq_norm_sq_add_norm_sq_real h
  simp only [← pow_two] at H
  rw [H]
  simp [norm_smul,Real.norm_eq_abs,mul_pow,sq_abs]

def first (n : E) (t : ℝ) (p : E) := perp n p+(1-t)•parallel n p
def second (n : E) (l t : ℝ) (p : E) := √(1-(1-l^2)*t) • perp n p + (-l*√t) • parallel n p

theorem first_sub (n : E) (t : ℝ) (x y : E) : first n t x-first n t y=first n t (x-y) := by
  simp only [first,perp_sub,parallel_sub,smul_sub]
  abel

theorem second_sub (n : E) (l t : ℝ) (x y : E) : second n l t x-second n l t y=second n l t (x-y) := by
  simp only [second,perp_sub,parallel_sub,smul_sub]
  abel

theorem first_squared (n v : E) (hn : ‖n‖=1) (t : ℝ) :
    ‖first n t v‖^2=‖perp n v‖^2+(1-t)^2*‖parallel n v‖^2 := by
  simpa [first] using coeff_sq n v hn 1 (1-t)

theorem second_squared (n v : E) (hn : ‖n‖=1) {l t : ℝ} (hl : 0≤l) (hl' : l≤1) (ht : t∈Icc 0 1) :
    ‖second n l t v‖^2=‖perp n v‖^2+t*(l^2*‖v‖^2-‖perp n v‖^2) := by
  have hL : 0≤1-l^2 := by nlinarith
  have hroot : 0≤1-(1-l^2)*t := by nlinarith [mul_nonneg hL (sub_nonneg.mpr ht.2)]
  rw [second,coeff_sq n v hn,Real.sq_sqrt hroot,mul_pow,Real.sq_sqrt ht.1]
  have h := sq_decompose n v hn
  linear_combination l^2*t*h

theorem first_antitone (n v : E) (hn : ‖n‖=1) : AntitoneOn (fun t : ℝ => ‖first n t v‖) (Icc 0 1) := by
  intro s hs t ht hst
  have hsq : (1-t)^2≤(1-s)^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr hst) (show 0≤2-s-t by linarith [hs.2,ht.2])]
  have H := mul_le_mul_of_nonneg_right hsq (sq_nonneg ‖parallel n v‖)
  have h : ‖first n t v‖^2≤‖first n s v‖^2 := by rw [first_squared n v hn,first_squared n v hn]; linarith
  nlinarith [norm_nonneg (first n t v),norm_nonneg (first n s v)]

theorem second_antitone (n v : E) (hn : ‖n‖=1) {l : ℝ} (hl : 0≤l) (hl' : l≤1)
    (hproj : l*‖v‖≤‖perp n v‖) : AntitoneOn (fun t : ℝ => ‖second n l t v‖) (Icc 0 1) := by
  intro s hs t ht hst
  have hSlope : l^2*‖v‖^2-‖perp n v‖^2≤0 := by
    have H : 0≤l*‖v‖ := mul_nonneg hl (norm_nonneg _)
    nlinarith [mul_nonneg (sub_nonneg.mpr hproj) (add_nonneg (norm_nonneg (perp n v)) H)]
  have h : ‖second n l t v‖^2≤‖second n l s v‖^2 := by
    rw [second_squared n v hn hl hl' ht,second_squared n v hn hl hl' hs]
    linarith [mul_le_mul_of_nonpos_right hst hSlope]
  nlinarith [norm_nonneg (second n l t v),norm_nonneg (second n l s v)]

@[simp] theorem first_zero (n v : E) : first n 0 v=v := by simp [first,decompose]
@[simp] theorem first_one (n v : E) : first n 1 v=perp n v := by simp [first]

@[simp] theorem second_zero (n v : E) (l : ℝ) : second n l 0 v=perp n v := by simp [second]

theorem second_one (n v : E) {l : ℝ} (hl : 0≤l) : second n l 1 v=l•reflect n v := by
  rw [second,show 1-(1-l^2)*1=l^2 by ring,Real.sqrt_sq hl]
  simp [reflect,sub_eq_add_neg]

theorem first_cont (n p : E) : Continuous (fun t => first n t p) := by unfold first; fun_prop
theorem second_cont (n p : E) (l : ℝ) : Continuous (fun t => second n l t p) := by unfold second; fun_prop

def rawPath (n : E) (l : ℝ) (p : E) : ℝ→E :=
  (Iic (1:ℝ)).piecewise (fun t => first n t p) (fun t => second n l (t-1) p)

theorem rawPath_cont (n p : E) (l : ℝ) : Continuous (rawPath n l p) := by
  apply Continuous.piecewise
  · intro t ht
    rw [frontier_Iic] at ht
    have ht' : t=1 := ht
    subst t
    simp
  · exact first_cont n p
  · exact (second_cont n p l).comp (continuous_id.sub continuous_const)

theorem rawPath_sub (n : E) (l t : ℝ) (x y : E) : rawPath n l x t-rawPath n l y t=rawPath n l (x-y) t := by
  unfold rawPath
  by_cases h:t∈Iic (1:ℝ)
  · simp [h,first_sub]
  · simp [h,second_sub]

theorem rawPath_antitone (n v : E) (hn : ‖n‖=1) {l : ℝ} (hl : 0≤l) (hl' : l≤1)
    (hproj : l*‖v‖≤‖perp n v‖) : AntitoneOn (fun t : ℝ => ‖rawPath n l v t‖) (Icc 0 2) := by
  intro s hs t ht hst
  have h1 := first_antitone n v hn
  have h2 := second_antitone n v hn hl hl' hproj
  unfold rawPath
  by_cases hsl:s≤1 <;> by_cases htl:t≤1 <;> simp only [mem_Iic,hsl,htl,piecewise,if_true,if_false]
  · exact h1 ⟨hs.1,hsl⟩ ⟨ht.1,htl⟩ hst
  · have HA := h1 ⟨hs.1,hsl⟩ (show (1:ℝ)∈Icc 0 1 by simp) hsl
    have HB := h2 (show (0:ℝ)∈Icc 0 1 by simp) (show t-1∈Icc (0:ℝ) 1 from ⟨by linarith,by linarith [ht.2]⟩) (by linarith)
    simpa using HB.trans (by simpa using HA)
  · exact False.elim (hsl (hst.trans htl))
  · exact h2 ⟨by linarith,by linarith [hs.2]⟩ ⟨by linarith,by linarith [ht.2]⟩ (by linarith)

def Contract {ι : Type*} (P Q : ι→E) : Prop :=
  ∃ path : ι→ℝ→E, (∀ i,ContinuousOn (path i) (Icc 0 1)) ∧ (∀ i,path i 0=P i) ∧
    (∀ i,path i 1=Q i) ∧ ∀ i j,AntitoneOn (fun t => ‖path i t-path j t‖) (Icc 0 1)

theorem reflection_contract {ι : Type*} (P : ι→E) (n : E) (hn : ‖n‖=1) {l : ℝ} (hl : 0≤l) (hl' : l≤1)
    (hproj : ∀ i j,l*‖P i-P j‖≤‖perp n (P i-P j)‖) :
    Contract P (fun i => l•reflect n (P i)) := by
  refine ⟨fun i t => rawPath n l (P i) (2*t),fun i => ((rawPath_cont n (P i) l).comp (continuous_const.mul continuous_id)).continuousOn,?_,?_,?_⟩
  · intro i
    simp [rawPath,piecewise]
  · intro i
    norm_num [rawPath,piecewise,second_one n (P i) hl]
  · intro i j s hs t ht hst
    change ‖rawPath n l (P i) (2*t)-rawPath n l (P j) (2*t)‖≤‖rawPath n l (P i) (2*s)-rawPath n l (P j) (2*s)‖
    rw [rawPath_sub,rawPath_sub]
    exact rawPath_antitone n (P i-P j) hn hl hl' (hproj i j) ⟨by linarith [hs.1],by linarith [hs.2]⟩
      ⟨by linarith [ht.1],by linarith [ht.2]⟩ (by linarith)
end
end DGK

#print axioms DGK.parallel
#print axioms DGK.perp
#print axioms DGK.reflect
#print axioms DGK.decompose
#print axioms DGK.orthogonal
#print axioms DGK.sq_decompose
#print axioms DGK.parallel_sub
#print axioms DGK.perp_sub
#print axioms DGK.coeff_sq
#print axioms DGK.first
#print axioms DGK.second
#print axioms DGK.first_sub
#print axioms DGK.second_sub
#print axioms DGK.first_squared
#print axioms DGK.second_squared
#print axioms DGK.first_antitone
#print axioms DGK.second_antitone
#print axioms DGK.first_zero
#print axioms DGK.first_one
#print axioms DGK.second_zero
#print axioms DGK.second_one
#print axioms DGK.first_cont
#print axioms DGK.second_cont
#print axioms DGK.rawPath
#print axioms DGK.rawPath_cont
#print axioms DGK.rawPath_sub
#print axioms DGK.rawPath_antitone
#print axioms DGK.Contract
#print axioms DGK.reflection_contract
