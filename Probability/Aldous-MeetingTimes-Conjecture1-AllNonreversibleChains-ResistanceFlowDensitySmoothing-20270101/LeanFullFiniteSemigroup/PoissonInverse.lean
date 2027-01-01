import Generator
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
namespace AldousSemigroup
open scoped BigOperators
variable {V : Type*} [Fintype V] [DecidableEq V]

def irreducible (q : V→V→ℝ) : Prop :=
  ∀x y,Relation.ReflTransGen (fun i j=>0<q i j) x y

noncomputable def poissonMap (q : V→V→ℝ) (y : V) : (V→ℝ) →ₗ[ℝ] (V→ℝ) where
  toFun f i := if i=y then f i else -AldousMeeting.gen q f i
  map_add' f g := by
    funext i
    change (if i=y then f i+g i else -AldousMeeting.gen q (f+g) i)=
      (if i=y then f i else -AldousMeeting.gen q f i)+(if i=y then g i else -AldousMeeting.gen q g i)
    split_ifs with h
    · rfl
    · unfold AldousMeeting.gen
      simp only [Pi.add_apply,←neg_add,←Finset.sum_add_distrib]
      congr 1
      apply Finset.sum_congr rfl
      intro j _
      ring
  map_smul' a f := by
    funext i
    change (if i=y then a*f i else -AldousMeeting.gen q (a • f) i)=
      a*(if i=y then f i else -AldousMeeting.gen q f i)
    split_ifs with h
    · rfl
    · unfold AldousMeeting.gen
      simp only [Pi.smul_apply,smul_eq_mul,mul_neg,Finset.mul_sum]
      congr 1
      apply Finset.sum_congr rfl
      intro j _
      ring

theorem poisson_apply (q : V→V→ℝ) (y : V) (f : V→ℝ) (i : V) :
    poissonMap q y f i=if i=y then f i else -AldousMeeting.gen q f i := rfl

omit [DecidableEq V] in
theorem min_propagates (q : V→V→ℝ) (f : V→ℝ) (i j : V)
    (hq : ∀i j,0≤q i j) (hmin : ∀k,f i≤f k) (hg : AldousMeeting.gen q f i≤0)
    (hj : 0<q i j) : f j=f i := by
  have hpoint (k : V) : 0≤q i k*(f k-f i) := mul_nonneg (hq i k) (sub_nonneg.mpr (hmin k))
  have H:=Finset.single_le_sum (fun k _=>hpoint k) (Finset.mem_univ j)
  change q i j*(f j-f i)≤AldousMeeting.gen q f i at H
  have hz : q i j*(f j-f i)=0 := le_antisymm (H.trans hg) (hpoint j)
  exact sub_eq_zero.mp ((mul_eq_zero.mp hz).resolve_left hj.ne')

theorem poisson_positive (q : V→V→ℝ) (y : V) (f : V→ℝ)
    (hq : ∀i j,0≤q i j) (hconn : irreducible q)
    (h : ∀i,0≤poissonMap q y f i) :
    ∀i,0≤f i := by
  classical
  intro x
  by_contra! H
  obtain ⟨a,_,ha⟩:=Finset.exists_min_image (Finset.univ : Finset V) f ⟨x,Finset.mem_univ _⟩
  have hmin (k : V) : f a≤f k := ha k (Finset.mem_univ _)
  have han : f a<0 := (hmin x).trans_lt H
  have hy : 0≤f y := by simpa [poisson_apply] using h y
  have step (i j : V) (hi : f i=f a) (hj : 0<q i j) : f j=f a := by
    have hiy : i≠y := by intro he; subst i; linarith
    have hgen : AldousMeeting.gen q f i≤0 := by
      have H:=h i
      rw [poisson_apply,if_neg hiy] at H
      linarith
    have hfi : ∀k,f i≤f k := by intro k; rw [hi]; exact hmin k
    exact (min_propagates q f i j hq hfi hgen hj).trans hi
  have hpath : ∀z,Relation.ReflTransGen (fun i j=>0<q i j) a z→f z=f a := by
    intro z hz
    induction hz with
    | refl => rfl
    | tail hab hbc ih => exact step _ _ ih hbc
  have H':=hpath y (hconn a y)
  linarith

theorem poisson_injective (q : V→V→ℝ) (y : V)
    (hq : ∀i j,0≤q i j) (hconn : irreducible q) :
    Function.Injective (poissonMap q y) := by
  intro f g h
  have H : ∀i,0≤poissonMap q y (f-g) i := by rw [map_sub,h,sub_self]; simp
  have H' : ∀i,0≤poissonMap q y (g-f) i := by rw [map_sub,h,sub_self]; simp
  have hp:=poisson_positive q y (f-g) hq hconn H
  have hn:=poisson_positive q y (g-f) hq hconn H'
  funext i
  have h1 : 0≤f i-g i := hp i
  have h2 : 0≤g i-f i := hn i
  linarith

noncomputable def poissonEquiv (q : V→V→ℝ) (y : V) (hq : ∀i j,0≤q i j) (hconn : irreducible q) :
    (V→ℝ) ≃ₗ[ℝ] (V→ℝ) :=
  LinearEquiv.ofBijective (poissonMap q y)
    ⟨poisson_injective q y hq hconn,
      LinearMap.injective_iff_surjective.mp (poisson_injective q y hq hconn)⟩

noncomputable def solvePoisson (q : V→V→ℝ) (y : V) (hq : ∀i j,0≤q i j) (hconn : irreducible q) (r : V→ℝ) : V→ℝ :=
  (poissonEquiv q y hq hconn).symm r

theorem solvePoisson_eq (q : V→V→ℝ) (y : V) (hq : ∀i j,0≤q i j) (hconn : irreducible q) (r : V→ℝ) :
    poissonMap q y (solvePoisson q y hq hconn r)=r :=
  (poissonEquiv q y hq hconn).apply_symm_apply r

theorem solvePoisson_nonneg (q : V→V→ℝ) (y : V) (hq : ∀i j,0≤q i j) (hconn : irreducible q)
    (r : V→ℝ) (hr : ∀i,0≤r i) (i : V) :
    0≤solvePoisson q y hq hconn r i := by
  apply poisson_positive q y _ hq hconn
  rw [solvePoisson_eq]
  exact hr

end AldousSemigroup

#print axioms AldousSemigroup.poisson_apply
#print axioms AldousSemigroup.min_propagates
#print axioms AldousSemigroup.poisson_positive
#print axioms AldousSemigroup.poisson_injective
#print axioms AldousSemigroup.solvePoisson_eq
#print axioms AldousSemigroup.solvePoisson_nonneg
