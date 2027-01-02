import FiniteCoarea
import Mathlib.Data.Real.Sqrt
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

noncomputable section

namespace AldousLi
open Finset
variable {V : Type*} [DecidableEq V] [Fintype V]

theorem weighted_cauchy {I : Type*} (s : Finset I) (w x y : I→ℝ)
    (hw : ∀ i∈s,0≤w i) :
    (∑ i∈s,w i*x i*y i)^2 ≤ (∑ i∈s,w i*(x i)^2)*(∑ i∈s,w i*(y i)^2) := by
  have h := Finset.sum_mul_sq_le_sq_mul_sq s (fun i=>Real.sqrt (w i)*x i) (fun i=>Real.sqrt (w i)*y i)
  have h1 : (∑ i∈s,(Real.sqrt (w i)*x i)*(Real.sqrt (w i)*y i))=∑ i∈s,w i*x i*y i := by
    apply Finset.sum_congr rfl
    intro i hi
    calc
      _ = (Real.sqrt (w i))^2*x i*y i := by ring
      _ = _ := by rw [Real.sq_sqrt (hw i hi)]
  have h2 (z : I→ℝ) : (∑ i∈s,(Real.sqrt (w i)*z i)^2)=∑ i∈s,w i*(z i)^2 := by
    apply Finset.sum_congr rfl
    intro i hi
    rw [mul_pow,Real.sq_sqrt (hw i hi)]
  rw [h1,h2 x,h2 y] at h
  exact h

omit [DecidableEq V] [Fintype V] in
theorem energy_nonneg (w : V→V→ℝ) (hw : ∀ a b,0≤w a b) (U : Finset V) (f : V→ℝ) :
    0≤energy w U f :=
  div_nonneg (cut_nonneg _ (fun a b=>mul_nonneg (hw a b) (sq_nonneg _)) U U) (by norm_num)

omit [DecidableEq V] [Fintype V] in
theorem sum_square_bound (w : V→V→ℝ) (hw : ∀ a b,0≤w a b) (hsym : ∀ a b,w a b=w b a)
    (U : Finset V) (D : ℝ) (hD : ∀ a∈U,degree w U a≤D) (f : V→ℝ) :
    cut (fun a b=>w a b*(f a+f b)^2) U U ≤ 4*D*(∑ a∈U,(f a)^2) := by
  have h1 : cut (fun a b=>w a b*(f a+f b)^2) U U≤
      cut (fun a b=>2*w a b*(f a)^2+2*w a b*(f b)^2) U U := by
    unfold cut
    apply Finset.sum_le_sum
    intro a ha
    apply Finset.sum_le_sum
    intro b hb
    have hh : (f a+f b)^2≤2*(f a)^2+2*(f b)^2 := by nlinarith [sq_nonneg (f a-f b)]
    nlinarith [mul_le_mul_of_nonneg_left hh (hw a b)]
  have h2 : cut (fun a b=>2*w a b*(f a)^2+2*w a b*(f b)^2) U U=
      4*(∑ a∈U,degree w U a*(f a)^2) := by
    unfold cut
    have ha : (∑ a∈U,∑ b∈U,2*w a b*(f a)^2)=2*(∑ a∈U,degree w U a*(f a)^2) := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro a _
      simp [degree,Finset.mul_sum,Finset.sum_mul,mul_assoc]
    have hb : (∑ a∈U,∑ b∈U,2*w a b*(f b)^2)=(∑ a∈U,∑ b∈U,2*w a b*(f a)^2) := by
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro b _
      apply Finset.sum_congr rfl
      intro a _
      rw [hsym a b]
    simp_rw [Finset.sum_add_distrib]
    rw [hb,ha]
    ring
  have h3 : (∑ a∈U,degree w U a*(f a)^2)≤D*(∑ a∈U,(f a)^2) := by
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum (fun a ha=>mul_le_mul_of_nonneg_right (hD a ha) (sq_nonneg _))
  rw [h2] at h1
  nlinarith

omit [Fintype V] in
theorem nonnegative_cheeger (w : V→V→ℝ) (hw : ∀ a b,0≤w a b) (hsym : ∀ a b,w a b=w b a)
    (U : Finset V) (D h : ℝ) (hD : 0<D) (hdeg : ∀ a∈U,degree w U a≤D)
    (hh : 0≤h) (he : Expands w U h) (f : V→ℝ)
    (hf : ∀ a∈U,0≤f a) (hsmall : 2*(posSupport U f).card≤U.card) :
    (h^2/(2*D))*(∑ a∈U,(f a)^2)≤energy w U f := by
  let p := fun a=> (f a)^2
  have hps : posSupport U p=posSupport U f := by
    ext a
    simp only [posSupport,Finset.mem_filter,p]
    constructor
    · rintro ⟨ha,hp⟩
      refine ⟨ha,?_⟩
      by_contra! hn
      have hzero : f a=0 := le_antisymm hn (hf a ha)
      simp [hzero] at hp
    · rintro ⟨ha,hh⟩
      exact ⟨ha,by positivity⟩
  have hc := coarea_bound w hw hsym U h he p (fun a _=>sq_nonneg _) (by rwa [hps])
  let N := ∑ a∈U,(f a)^2
  have hN : 0≤N := Finset.sum_nonneg (fun _ _=>sq_nonneg _)
  have hE := energy_nonneg w hw U f
  let C := cut (fun a b=>w a b*|p a-p b|) U U
  let S := cut (fun a b=>w a b*(f a+f b)^2) U U
  have hC : 0≤C := cut_nonneg _ (fun a b=>mul_nonneg (hw a b) (abs_nonneg _)) _ _
  have hS := sum_square_bound w hw hsym U D hdeg f
  change S≤4*D*N at hS
  have hCS : C^2 ≤ (2*energy w U f)*S := by
    have h := weighted_cauchy (U×ˢU)
      (fun ab=>w ab.1 ab.2) (fun ab=>|f ab.1-f ab.2|) (fun ab=>f ab.1+f ab.2)
      (fun ab _=>hw ab.1 ab.2)
    simp only [Finset.sum_product, sq_abs] at h
    have hC' : (∑ a∈U,∑ b∈U,w a b*|f a-f b| * (f a+f b))=C := by
      unfold C cut p
      apply Finset.sum_congr rfl
      intro a ha
      apply Finset.sum_congr rfl
      intro b hb
      have hh : f a^2-f b^2=(f a-f b)*(f a+f b) := by ring
      change w a b*|f a-f b| * (f a+f b)=w a b*|f a^2-f b^2|
      rw [hh,abs_mul,abs_of_nonneg (add_nonneg (hf a ha) (hf b hb))]
      ring
    rw [hC'] at h
    change C^2≤cut (fun a b=>w a b*(f a-f b)^2) U U*S at h
    unfold energy
    nlinarith
  change h*N≤C/2 at hc
  by_cases hz : N=0
  · change h^2/(2*D)*N≤energy w U f
    rw [hz,mul_zero]
    exact hE
  · have hpN : 0<N := lt_of_le_of_ne hN (Ne.symm hz)
    have hsq : (2*h*N)^2≤C^2 := pow_le_pow_left₀ (by positivity) (by linarith) 2
    have hs' := mul_le_mul_of_nonneg_left hS (by positivity : 0≤2*energy w U f)
    have hh' : (h^2*N) * N≤(2*D*energy w U f)*N := by nlinarith
    have hc' := (mul_le_mul_iff_left₀ hpN).mp hh'
    change h^2/(2*D)*N≤energy w U f
    rw [div_mul_eq_mul_div,div_le_iff₀ (by positivity : 0<2*D)]
    nlinarith

end AldousLi

#print axioms AldousLi.weighted_cauchy
#print axioms AldousLi.energy_nonneg
#print axioms AldousLi.sum_square_bound
#print axioms AldousLi.nonnegative_cheeger
