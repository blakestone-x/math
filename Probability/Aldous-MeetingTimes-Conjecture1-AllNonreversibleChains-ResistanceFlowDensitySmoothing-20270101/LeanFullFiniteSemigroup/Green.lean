import PoissonInverse
namespace AldousSemigroup
open scoped BigOperators
variable {V : Type*} [Fintype V] [DecidableEq V]

noncomputable def basisVec (z : V) (i : V) : ℝ := if i=z then 1 else 0

noncomputable def hittingMean (q : V→V→ℝ) (hq : ∀i j,0≤q i j) (hconn : irreducible q) (x y : V) : ℝ :=
  solvePoisson q y hq hconn (fun i=>if i=y then 0 else 1) x

noncomputable def green (q : V→V→ℝ) (hq : ∀i j,0≤q i j) (hconn : irreducible q) (x y z : V) : ℝ :=
  if z=y then 0 else solvePoisson q y hq hconn (basisVec z) x

theorem hitting_poisson (q : V→V→ℝ) (hq : ∀i j,0≤q i j) (hconn : irreducible q) (y i : V) :
    poissonMap q y (fun x=>hittingMean q hq hconn x y) i=if i=y then 0 else 1 := by
  exact congrFun (solvePoisson_eq q y hq hconn (fun i=>if i=y then 0 else 1)) i

theorem hitting_diag (q : V→V→ℝ) (hq : ∀i j,0≤q i j) (hconn : irreducible q) (y : V) :
    hittingMean q hq hconn y y=0 := by
  have H:=hitting_poisson q hq hconn y y
  simpa [poisson_apply] using H

theorem hitting_offtarget (q : V→V→ℝ) (hq : ∀i j,0≤q i j) (hconn : irreducible q) (x y : V) (hxy : x≠y) :
    AldousMeeting.gen q (fun i=>hittingMean q hq hconn i y) x = -1 := by
  have H:=hitting_poisson q hq hconn y x
  simp only [poisson_apply,hxy,if_false] at H
  linarith

theorem hitting_nonneg (q : V→V→ℝ) (hq : ∀i j,0≤q i j) (hconn : irreducible q) (x y : V) :
    0≤hittingMean q hq hconn x y := by
  apply solvePoisson_nonneg
  intro i
  split_ifs <;> norm_num

theorem hitting_pos (q : V→V→ℝ) (hq : ∀i j,0≤q i j) (hconn : irreducible q)
    (x y : V) (hxy : x≠y) : 0<hittingMean q hq hconn x y := by
  by_contra! H
  have hn : hittingMean q hq hconn x y=0 := le_antisymm H (hitting_nonneg q hq hconn x y)
  have H' := hitting_offtarget q hq hconn x y hxy
  unfold AldousMeeting.gen at H'
  simp only [hn,sub_zero] at H'
  have Hnonneg : 0≤∑ i,q x i*hittingMean q hq hconn i y :=
    Finset.sum_nonneg fun i _=>mul_nonneg (hq x i) (hitting_nonneg q hq hconn i y)
  linarith

theorem green_nonneg (q : V→V→ℝ) (hq : ∀i j,0≤q i j) (hconn : irreducible q) (x y z : V) :
    0≤green q hq hconn x y z := by
  unfold green
  split_ifs
  · norm_num
  · apply solvePoisson_nonneg
    intro i
    unfold basisVec
    split_ifs <;> norm_num

theorem green_target_zero (q : V→V→ℝ) (hq : ∀i j,0≤q i j) (hconn : irreducible q) (x y : V) :
    green q hq hconn x y y=0 := by simp [green]

theorem basis_expansion (f : V→ℝ) : (∑z,f z • basisVec z)=f := by
  funext i
  simp [basisVec,Finset.sum_apply,Pi.smul_apply,smul_eq_mul,mul_ite]

theorem solve_expansion (q : V→V→ℝ) (hq : ∀i j,0≤q i j) (hconn : irreducible q)
    (y : V) (r : V→ℝ) :
    solvePoisson q y hq hconn r=∑ z,r z • solvePoisson q y hq hconn (basisVec z) := by
  unfold solvePoisson
  calc
    _ = (poissonEquiv q y hq hconn).symm (∑ z,r z • basisVec z) := by rw [basis_expansion]
    _ = _ := by simp

theorem green_pairing (q : V→V→ℝ) (hq : ∀i j,0≤q i j) (hconn : irreducible q)
    (x y : V) (f : V→ℝ) (hf : f y=0) :
    ∑z,green q hq hconn x y z*poissonMap q y f z=f x := by
  have H:=congrFun (solve_expansion q hq hconn y (poissonMap q y f)) x
  have H' : solvePoisson q y hq hconn (poissonMap q y f)=f :=
    (poissonEquiv q y hq hconn).symm_apply_apply f
  rw [H'] at H
  simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul] at H
  rw [H]
  apply Finset.sum_congr rfl
  intro z _
  unfold green
  split_ifs with he
  · subst z; simp [poisson_apply,hf]
  · ring

theorem green_divergence (q : V→V→ℝ) (hq : ∀i j,0≤q i j) (hconn : irreducible q) (x y z : V) :
    AldousMeeting.divFlow (AldousMeeting.passage q (green q hq hconn x y)) z=
      AldousMeeting.source x y z := by
  let f:=basisVec z
  let g:=fun i=>f i-f y
  let G:=green q hq hconn x y
  have hg : g y=0 := by unfold g; ring
  have hp:=green_pairing q hq hconn x y g hg
  change ∑ i,G i*poissonMap q y g i=g x at hp
  have H : (∑ i,G i*poissonMap q y g i)= -(∑i,G i*AldousMeeting.gen q f i) := by
    rw [←Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro i _
    rw [poisson_apply]
    by_cases hi : i=y
    · subst i; simp [G,green]
    · simp only [hi,if_false,mul_neg]
      rw [show AldousMeeting.gen q g i=AldousMeeting.gen q f i by
        unfold g AldousMeeting.gen
        apply Finset.sum_congr rfl
        intro j _
        ring]
  rw [H,AldousMeeting.passage_pairing] at hp
  simp only [neg_neg] at hp
  unfold f g at hp
  simp [basisVec,mul_ite,mul_zero,mul_one,eq_comm] at hp
  simpa [G,f,basisVec,AldousMeeting.source,eq_comm] using hp

end AldousSemigroup

#print axioms AldousSemigroup.hitting_poisson
#print axioms AldousSemigroup.hitting_diag
#print axioms AldousSemigroup.hitting_offtarget
#print axioms AldousSemigroup.hitting_nonneg
#print axioms AldousSemigroup.hitting_pos
#print axioms AldousSemigroup.green_nonneg
#print axioms AldousSemigroup.green_target_zero
#print axioms AldousSemigroup.basis_expansion
#print axioms AldousSemigroup.solve_expansion
#print axioms AldousSemigroup.green_pairing
#print axioms AldousSemigroup.green_divergence
