import Nested.Depth
open scoped NNReal Topology
open Filter
namespace Nested
noncomputable section
variable {D : Type*} [Fintype D]
theorem compensated_cross (B alpha delta : ℝ) (ha1 : alpha≤1) (s : Bool)
    (q h : (D→ℝ)→D→ℝ) (x y : D→ℝ) :
    dist (compensated B alpha delta s q x) (compensated B alpha delta s h y)≤
      (1-alpha)*dist (q x) (h y) := by
  apply (dist_pi_le_iff (mul_nonneg (by linarith) dist_nonneg)).2
  intro i
  rw [Real.dist_eq]
  have hi := (dist_pi_le_iff dist_nonneg).1 (show dist (q x) (h y)≤dist (q x) (h y) from le_rfl) i
  rw [Real.dist_eq] at hi
  unfold compensated
  apply posClip_abs _ _ _ _ (mul_nonneg (by linarith) dist_nonneg)
  have he : (1-alpha)*q x i+alpha*sideAnchor s B i+sideSign s*delta-
      ((1-alpha)*h y i+alpha*sideAnchor s B i+sideSign s*delta)=(1-alpha)*(q x i-h y i) := by ring
  rw [he,abs_mul,abs_of_nonneg (by linarith : 0≤1-alpha)]
  exact mul_le_mul_of_nonneg_left hi (by linarith)
theorem compensated_contracting (B alpha delta : ℝ) (ha : 0<alpha) (ha1 : alpha≤1) (s : Bool)
    (q : (D→ℝ)→D→ℝ) (hq : ∀ x y,dist (q x) (q y)≤dist x y) :
    ContractingWith (Real.toNNReal (1-alpha)) (compensated B alpha delta s q) := by
  have hnn : 0≤1-alpha := by linarith
  have he : Real.toNNReal (1-alpha)=(⟨1-alpha,hnn⟩:ℝ≥0) := by apply Subtype.ext; exact Real.coe_toNNReal _ hnn
  rw [he]
  refine ⟨?_,LipschitzWith.of_dist_le_mul ?_⟩
  · change 1-alpha<1; linarith
  · intro x y
    exact (compensated_cross B alpha delta ha1 s q q x y).trans (mul_le_mul_of_nonneg_left (hq x y) hnn)
/-- Picard comparison across distinct parameter maps, using the same starting tuple. -/
theorem cross_fixed_close {G H : (D→ℝ)→D→ℝ} {c c' : ℝ≥0}
    (hG : ContractingWith c G) (hH : ContractingWith c' H)
    {x y : D→ℝ} (hx : G x=x) (hy : H y=y)
    {e : ℝ} (he : 0≤e) (hc : ∀ a b,dist a b≤e→dist (G a) (H b)≤e) :
    dist x y≤e := by
  let a : D→ℝ := fun _=>0
  have hiter : ∀ n : ℕ,dist (G^[n] a) (H^[n] a)≤e := by
    intro n
    induction n with
    | zero => simpa using he
    | succ n ih => rw [Function.iterate_succ_apply',Function.iterate_succ_apply']; exact hc _ _ ih
  have h1 := hG.tendsto_iterate_fixedPoint a
  have h2 := hH.tendsto_iterate_fixedPoint a
  rw [← hG.fixedPoint_unique hx] at h1
  rw [← hH.fixedPoint_unique hy] at h2
  exact le_of_tendsto (h1.dist h2) (Eventually.of_forall hiter)
/-- The simultaneous approximate solution maps are nonexpansive in arbitrary real
outer parameters, proved by descending-depth Picard comparison. -/
theorem approximate_parameter_regular
    (B : ℝ) (f w : ℕ→List (D→ℝ)→D→ℝ) (alpha eps : ℕ→ℝ) (side : ℕ→Bool)
    (hα : ∀ k,0<alpha k ∧ alpha k≤1)
    (hFclose : ∀ k p q e,0≤e→ListClose e p q→dist (f k p) (f k q)≤e)
    (hfixed : ∀ k p,perturbed B f w alpha eps side k p (w k p)=w k p) :
    ∀ n p p' e,0≤e→ListClose e p p'→ListClose e (solve w n p) (solve w n p') := by
  intro n
  induction n with
  | zero => intro p p' e he hc; trivial
  | succ k ih =>
    intro p p' e he hc
    have hraw : ∀ (u v : D→ℝ) (l l' : List (D→ℝ)) (d : ℝ), 0≤d→
        ListClose d l l'→dist u v≤d→dist (raw f w k l u) (raw f w k l' v)≤d := by
      intro u v l l' d hd hcl huv
      have hap : ListClose d (l++[u]) (l'++[v]) := listClose_append hcl ⟨huv,trivial⟩
      unfold raw
      exact hFclose k _ _ d hd (listClose_append hap (ih _ _ d hd hap))
    have hGc (l : List (D→ℝ)) : ContractingWith (Real.toNNReal (1-alpha k)) (perturbed B f w alpha eps side k l) := by
      unfold perturbed
      exact compensated_contracting B (alpha k) (eps k) (hα k).1 (hα k).2 (side k) (raw f w k l)
        (fun u v => hraw u v l l _ dist_nonneg (listClose_refl dist_nonneg l) le_rfl)
    have hhead : dist (w k p) (w k p')≤e := by
      apply cross_fixed_close (hGc p) (hGc p') (hfixed k p) (hfixed k p') he
      intro u v huv
      have hd := compensated_cross B (alpha k) (eps k) (hα k).2 (side k) (raw f w k p) (raw f w k p') u v
      have hh := hraw u v p p' e he hc huv
      exact hd.trans ((mul_le_mul_of_nonneg_left hh (by linarith [(hα k).2])).trans (by
        nlinarith [mul_nonneg (hα k).1.le he]))
    have hap : ListClose e (p++[w k p]) (p'++[w k p']) := listClose_append hc ⟨hhead,trivial⟩
    exact ⟨hhead,ih _ _ e he hap⟩
theorem compensation_budget {B alpha delta eps : ℝ} {K : ℕ}
    (_hB : 0≤B) (_ha : 0≤alpha) (hd : 0≤delta) (he : 0≤eps) (hK : 1≤K)
    (h1 : (K:ℝ)*B*alpha≤eps/8) (h2 : (K:ℝ)*delta≤eps/16) :
    (K:ℝ)*(B*alpha+2*delta)≤eps/4 ∧
      (K:ℝ)*(B*alpha+2*delta)+delta≤eps := by
  have hKd : delta≤(K:ℝ)*delta := by
    have hKr : (1:ℝ)≤K := by exact_mod_cast hK
    nlinarith [mul_nonneg (sub_nonneg.mpr hKr) hd]
  constructor <;> nlinarith
end
end Nested

#print axioms Nested.compensated_cross
#print axioms Nested.compensated_contracting
#print axioms Nested.cross_fixed_close
#print axioms Nested.approximate_parameter_regular
#print axioms Nested.compensation_budget
