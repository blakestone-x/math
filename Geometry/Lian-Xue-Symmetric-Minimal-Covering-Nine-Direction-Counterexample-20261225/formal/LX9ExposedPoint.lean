module
public import LX9MinimalSymmetricZorn
public import Mathlib.Analysis.LocallyConvex.Separation

@[expose] public section
namespace LX9

open Set

def sqNorm (x : Point) : ℝ := x.1^2+x.2.1^2+x.2.2^2
theorem sqNorm_nonneg (x : Point) : 0≤sqNorm x := by
  unfold sqNorm
  positivity
theorem sqNorm_zero {x : Point} (h : sqNorm x=0) : x=0 := by
  unfold sqNorm at h
  have h1 : x.1=0 := by nlinarith [sq_nonneg x.2.1,sq_nonneg x.2.2]
  have h2 : x.2.1=0 := by nlinarith [sq_nonneg x.1,sq_nonneg x.2.2]
  have h3 : x.2.2=0 := by nlinarith [sq_nonneg x.1,sq_nonneg x.2.1]
  exact Prod.ext h1 (Prod.ext h2 h3)

theorem sqNorm_bound {x : Point} (hx : x∈K) : sqNorm x≤6 := by
  have h1 := hx ⟨-20,0,0,15⟩ (by decide)
  have h2 := hx ⟨20,0,0,15⟩ (by decide)
  have h3 := hx ⟨0,-20,0,15⟩ (by decide)
  have h4 := hx ⟨0,20,0,15⟩ (by decide)
  have h5 := hx ⟨0,0,-20,21⟩ (by decide)
  have h6 := hx ⟨0,0,20,21⟩ (by decide)
  norm_num [Row.holds] at h1 h2 h3 h4 h5 h6
  have a0 : 0≤1-x.1 := by linarith
  have a1 : 0≤1+x.1 := by linarith
  have b0 : 0≤1-x.2.1 := by linarith
  have b1 : 0≤1+x.2.1 := by linarith
  have c0 : 0≤2-x.2.2 := by linarith
  have c1 : 0≤2+x.2.2 := by linarith
  unfold sqNorm
  nlinarith [mul_nonneg a0 a1,mul_nonneg b0 b1,mul_nonneg c0 c1]

def dotCLM (v : Point) : Point→L[ℝ]ℝ where
  toFun x := v.1*x.1+v.2.1*x.2.1+v.2.2*x.2.2
  map_add' x y := by simp; ring
  map_smul' a x := by simp; ring
  cont := by fun_prop

/-- Produce an exposed point of P outside Q without requiring Straszewicz
as an imported theorem: separate Q, perturb the objective by a small
positive Euclidean squared norm, then use its supporting linear part. -/
theorem exposed_outside {P Q : Set Point}
    (hPK : P⊆K) (hpcomp : IsCompact P) (hQsub : Q⊆P)
    (hQc : Convex ℝ Q) (hQcl : IsClosed Q) (hne : Q≠P) :
    ∃ v∈P, v∉Q ∧ ∃ l : Point→L[ℝ]ℝ,
      (∀ x∈P,l x≤l v) ∧ (∀ x∈P,l x=l v → x=v) := by
  have hnsub : ¬ P⊆Q := fun h=>hne (Subset.antisymm hQsub h)
  obtain ⟨p,hp,hpQ⟩:=not_subset.mp hnsub
  obtain ⟨f,u,hf,hpf⟩:=geometric_hahn_banach_closed_point hQc hQcl hpQ
  let eps : ℝ := (f p-u)/12
  have heps : 0<eps := by unfold eps; linarith
  let g : Point→ℝ := fun x=>f x+eps*sqNorm x
  have hg : Continuous g := by unfold g sqNorm; fun_prop
  obtain ⟨v,hv,hmax⟩:=hpcomp.exists_isMaxOn ⟨p,hp⟩ hg.continuousOn
  have hsep : v∉Q := by
    intro h
    have hfv := hf v h
    have hs := sqNorm_bound (hPK hv)
    have hmul := mul_le_mul_of_nonneg_left hs heps.le
    have hnp := mul_nonneg heps.le (sqNorm_nonneg p)
    have hgp := hmax hp
    change f p+eps*sqNorm p≤f v+eps*sqNorm v at hgp
    unfold eps at hmul hnp hgp
    linarith
  let l : Point→L[ℝ]ℝ := f+(2*eps)•dotCLM v
  have hstrong (x : Point) (hx : x∈P) :
      eps*sqNorm (x-v)≤l v-l x := by
    have h := hmax hx
    change f x+eps*sqNorm x≤f v+eps*sqNorm v at h
    have hlx : l x=f x+(2*eps)*(v.1*x.1+v.2.1*x.2.1+v.2.2*x.2.2) := rfl
    have hlv : l v=f v+(2*eps)*(v.1*v.1+v.2.1*v.2.1+v.2.2*v.2.2) := rfl
    rw [hlx,hlv]
    unfold sqNorm at h ⊢
    change eps*((x.1-v.1)^2+(x.2.1-v.2.1)^2+(x.2.2-v.2.2)^2)≤_
    nlinarith
  refine ⟨v,hv,hsep,l,?_,?_⟩
  · intro x hx
    linarith [hstrong x hx,mul_nonneg heps.le (sqNorm_nonneg (x-v))]
  · intro x hx he
    have h := hstrong x hx
    rw [he,sub_self] at h
    have hs : sqNorm (x-v)≤0 := by
      exact nonpos_of_mul_nonpos_right h heps
    exact sub_eq_zero.mp (sqNorm_zero (le_antisymm hs (sqNorm_nonneg _)))

#print axioms exposed_outside

end LX9
