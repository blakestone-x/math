import Mathlib.Tactic

namespace ErasureTransportFormal
open Finset

variable {I X Y : Type*} [Fintype I] [Fintype X] [Fintype Y]

def mass (x : I→ℝ) : ℝ := ∑ i,x i
def l1 (x y : I→ℝ) : ℝ := ∑ i,|x i-y i|

theorem cost_ge_mass (x y : I→ℝ) : mass x-mass y≤l1 x y := by
  unfold mass l1
  rw [←sum_sub_distrib]
  exact sum_le_sum fun i _=>le_abs_self _

theorem monotone_cost (x y : I→ℝ) (h : ∀ i,y i≤x i) :
    l1 x y=mass x-mass y := by
  unfold l1 mass
  rw [←sum_sub_distrib]
  exact sum_congr rfl fun i _=>abs_of_nonneg (sub_nonneg.mpr (h i))

def cost (x : X→I→ℝ) (y : Y→I→ℝ) (m : X→Y→ℝ) :=
  ∑ a,∑ b,m a b*l1 (x a) (y b)

def meanGap (x : X→I→ℝ) (y : Y→I→ℝ) (u : X→ℝ) (v : Y→ℝ) :=
  (∑ a,u a*mass (x a))-(∑ b,v b*mass (y b))

def Marginals (m : X→Y→ℝ) (u : X→ℝ) (v : Y→ℝ) : Prop :=
  (∀ a,∑ b,m a b=u a) ∧ (∀ b,∑ a,m a b=v b)

theorem coupling_mass_identity (x : X→I→ℝ) (y : Y→I→ℝ)
    (m : X→Y→ℝ) (u : X→ℝ) (v : Y→ℝ) (hm : Marginals m u v) :
    (∑ a,∑ b,m a b*(mass (x a)-mass (y b)))=meanGap x y u v := by
  unfold meanGap
  simp only [mul_sub,sum_sub_distrib]
  congr 1
  · apply sum_congr rfl
    intro a ha
    rw [←sum_mul,hm.1]
  · rw [sum_comm]
    apply sum_congr rfl
    intro b hb
    rw [←sum_mul,hm.2]

theorem coupling_lower (x : X→I→ℝ) (y : Y→I→ℝ)
    (m : X→Y→ℝ) (u : X→ℝ) (v : Y→ℝ) (hm : Marginals m u v)
    (hpos : ∀ a b,0≤m a b) : meanGap x y u v≤cost x y m := by
  rw [←coupling_mass_identity x y m u v hm]
  unfold cost
  apply sum_le_sum
  intro a ha
  apply sum_le_sum
  intro b hb
  exact mul_le_mul_of_nonneg_left (cost_ge_mass (x a) (y b)) (hpos a b)

theorem monotone_coupling_exact (x : X→I→ℝ) (y : Y→I→ℝ)
    (m : X→Y→ℝ) (u : X→ℝ) (v : Y→ℝ) (hm : Marginals m u v)
    (horder : ∀ a b,m a b≠0→∀ i,y b i≤x a i) :
    cost x y m=meanGap x y u v := by
  rw [←coupling_mass_identity x y m u v hm]
  unfold cost
  apply sum_congr rfl
  intro a ha
  apply sum_congr rfl
  intro b hb
  by_cases h : m a b=0
  · simp [h]
  · rw [monotone_cost (x a) (y b) (horder a b h)]

def CouplingCosts (x : X→I→ℝ) (y : Y→I→ℝ) (u : X→ℝ) (v : Y→ℝ) : Set ℝ :=
  {c | ∃ m : X→Y→ℝ, Marginals m u v ∧ (∀ a b,0≤m a b) ∧ cost x y m=c}

theorem exact_W1 (x : X→I→ℝ) (y : Y→I→ℝ)
    (m : X→Y→ℝ) (u : X→ℝ) (v : Y→ℝ) (hm : Marginals m u v)
    (hpos : ∀ a b,0≤m a b)
    (horder : ∀ a b,m a b≠0→∀ i,y b i≤x a i) :
    IsLeast (CouplingCosts x y u v) (meanGap x y u v) := by
  refine ⟨⟨m,hm,hpos,monotone_coupling_exact x y m u v hm horder⟩,?_⟩
  rintro c ⟨n,hn,hnpos,rfl⟩
  exact coupling_lower x y n u v hn hnpos

theorem erasure_cost (x : X→I→ℝ) (y : Y→I→ℝ)
    (m : X→Y→ℝ) (u : X→ℝ) (v : Y→ℝ) (hm : Marginals m u v)
    (hpos : ∀ a b,0≤m a b) (e : X→Y→I→ℝ)
    (hadd : ∀ a b,m a b≠0→∀ i,x a i=y b i+e a b i)
    (he : ∀ a b i,0≤e a b i) :
    IsLeast (CouplingCosts x y u v) (∑ a,∑ b,m a b*mass (e a b)) := by
  have ho : ∀ a b,m a b≠0→∀ i,y b i≤x a i := by
    intro a b h i
    rw [hadd a b h i]
    exact le_add_of_nonneg_right (he a b i)
  have H := exact_W1 x y m u v hm hpos ho
  have H' : meanGap x y u v=∑ a,∑ b,m a b*mass (e a b) := by
    rw [←coupling_mass_identity x y m u v hm]
    apply sum_congr rfl
    intro a ha
    apply sum_congr rfl
    intro b hb
    by_cases h : m a b=0
    · simp [h]
    · congr 1
      unfold mass
      rw [←sum_sub_distrib]
      exact sum_congr rfl fun i _=>by rw [hadd a b h i]; ring
  rwa [←H']

section Branching

def survive (xs : List ℝ) := 1-(xs.map fun x=>1-x).prod
def deficit (xs : List ℝ) := xs.sum-survive xs

theorem survive_cons (x : ℝ) (xs : List ℝ) :
    survive (x::xs)=x+(1-x)*survive xs := by
  simp [survive]; ring

theorem survive_bounds (xs : List ℝ) (h : ∀ x∈xs,0≤x ∧ x≤1) :
    0≤survive xs ∧ survive xs≤1 := by
  induction xs with
  | nil => simp [survive]
  | cons x xs ih =>
    obtain ⟨hx,hx1⟩:=h x (by simp)
    obtain ⟨h0,h1⟩:=ih (fun z hz=>h z (by simp [hz]))
    rw [survive_cons]
    exact ⟨add_nonneg hx (mul_nonneg (sub_nonneg.mpr hx1) h0),by nlinarith [mul_nonneg (sub_nonneg.mpr hx1) (sub_nonneg.mpr h1)]⟩

theorem deficit_cons (x : ℝ) (xs : List ℝ) :
    deficit (x::xs)=deficit xs+x*survive xs := by
  unfold deficit
  rw [survive_cons]
  simp
  ring

theorem deficit_nonneg (xs : List ℝ) (h : ∀ x∈xs,0≤x ∧ x≤1) :
    0≤deficit xs := by
  induction xs with
  | nil => simp [deficit,survive]
  | cons x xs ih =>
    have ht : ∀ z∈xs,0≤z∧z≤1 := fun z hz=>h z (by simp [hz])
    rw [deficit_cons]
    exact add_nonneg (ih ht) (mul_nonneg (h x (by simp)).1 (survive_bounds xs ht).1)

theorem survive_pos (xs : List ℝ) (h : ∀ x∈xs,0≤x ∧ x≤1)
    (hpos : ∃ x∈xs,0<x) : 0<survive xs := by
  induction xs with
  | nil => simp at hpos
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ z∈xs,0≤z∧z≤1 := fun z hz=>h z (by simp [hz])
    rw [survive_cons]
    rcases eq_or_lt_of_le hx.1 with hzero|hplus
    · have H : ∃ z∈xs,0<z := by
        obtain ⟨z,hz,hzpos⟩:=hpos
        rcases List.mem_cons.mp hz with rfl|hz
        · linarith
        · exact ⟨z,hz,hzpos⟩
      rw [←hzero]
      simpa using ih ht H
    · exact add_pos_of_pos_of_nonneg hplus (mul_nonneg (sub_nonneg.mpr hx.2) (survive_bounds xs ht).1)

def pairs : List ℝ → ℝ
  | [] => 0
  | x::xs => x*xs.sum+pairs xs

theorem pairs_identity (xs : List ℝ) :
    2*pairs xs=xs.sum^2-(xs.map fun x=>x^2).sum := by
  induction xs with
  | nil => simp [pairs]
  | cons x xs ih =>
    simp only [pairs,List.sum_cons,List.map_cons]
    linarith [show 2*(x*xs.sum+pairs xs)=2*x*xs.sum+2*pairs xs by ring,
      show (x+xs.sum)^2=x^2+2*x*xs.sum+xs.sum^2 by ring]

theorem deficit_strict (x : ℝ) (xs : List ℝ) (hx : 0<x)
    (h : ∀ z∈xs,0≤z∧z≤1) (hpos : ∃ z∈xs,0<z) :
    0<deficit (x::xs) := by
  rw [deficit_cons]
  exact add_pos_of_nonneg_of_pos (deficit_nonneg xs h) (mul_pos hx (survive_pos xs h hpos))

theorem deficit_quadratic_upper (xs : List ℝ) (h : ∀ x∈xs,0≤x ∧ x≤1) :
    deficit xs≤pairs xs := by
  induction xs with
  | nil => simp [deficit,survive,pairs]
  | cons x xs ih =>
    have ht : ∀ z∈xs,0≤z∧z≤1 := fun z hz=>h z (by simp [hz])
    have hs := deficit_nonneg xs ht
    have hm : survive xs≤xs.sum := by unfold deficit at hs; linarith
    rw [deficit_cons]
    simp only [pairs]
    linarith [ih ht,mul_le_mul_of_nonneg_left hm (h x (by simp)).1]

def triples : List ℝ→ℝ
  | [] => 0
  | x::xs => x*pairs xs+triples xs

theorem cubic_remainder (xs : List ℝ) (h : ∀ x∈xs,0≤x∧x≤1) :
    0≤pairs xs-deficit xs ∧ pairs xs-deficit xs≤triples xs := by
  refine ⟨sub_nonneg.mpr (deficit_quadratic_upper xs h),?_⟩
  induction xs with
  | nil => simp [pairs,triples,deficit,survive]
  | cons x xs ih =>
    have ht : ∀ z∈xs,0≤z∧z≤1 := fun z hz=>h z (by simp [hz])
    have hx := (h x (by simp)).1
    have hq := deficit_quadratic_upper xs ht
    have H : pairs (x::xs)-deficit (x::xs)=pairs xs-deficit xs+x*deficit xs := by
      rw [deficit_cons]
      simp only [pairs]
      unfold deficit
      ring
    rw [H]
    simp only [triples]
    linarith [ih ht,mul_le_mul_of_nonneg_left hq hx]

end Branching
end ErasureTransportFormal
#print axioms ErasureTransportFormal.cost_ge_mass
#print axioms ErasureTransportFormal.monotone_cost
#print axioms ErasureTransportFormal.coupling_mass_identity
#print axioms ErasureTransportFormal.coupling_lower
#print axioms ErasureTransportFormal.monotone_coupling_exact
#print axioms ErasureTransportFormal.exact_W1
#print axioms ErasureTransportFormal.erasure_cost
#print axioms ErasureTransportFormal.survive_cons
#print axioms ErasureTransportFormal.survive_bounds
#print axioms ErasureTransportFormal.deficit_cons
#print axioms ErasureTransportFormal.deficit_nonneg
#print axioms ErasureTransportFormal.survive_pos
#print axioms ErasureTransportFormal.pairs_identity
#print axioms ErasureTransportFormal.deficit_strict
#print axioms ErasureTransportFormal.deficit_quadratic_upper
#print axioms ErasureTransportFormal.cubic_remainder
