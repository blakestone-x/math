import Mathlib.Data.Real.Sqrt
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Tactic

open Finset
namespace RankTwo
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

noncomputable def pos (x : ℝ) := max x 0
noncomputable def neg (x : ℝ) := max (-x) 0

theorem pos_nonneg (x : ℝ) : 0 ≤ pos x := le_max_right _ _
theorem neg_nonneg (x : ℝ) : 0 ≤ neg x := le_max_right _ _
theorem pos_sub_neg (x : ℝ) : pos x - neg x = x := by
  unfold pos neg
  rcases le_total 0 x with h | h
  · rw [max_eq_left h, max_eq_right (by linarith)]; ring
  · rw [max_eq_right h, max_eq_left (by linarith)]; ring

theorem pos_add_neg (x : ℝ) : pos x + neg x = |x| := by
  unfold pos neg
  rcases le_total 0 x with h | h
  · rw [max_eq_left h, max_eq_right (by linarith), abs_of_nonneg h]; ring
  · rw [max_eq_right h, max_eq_left (by linarith), abs_of_nonpos h]; ring

theorem pos_mul_neg (x : ℝ) : pos x * neg x = 0 := by
  unfold pos neg
  rcases le_total 0 x with h | h
  · rw [max_eq_right (by linarith : -x ≤ 0), mul_zero]
  · rw [max_eq_right h, zero_mul]

theorem coordinate_budget_iff (i j : ι) (hij : i ≠ j) (c : ι → ℝ) (a b : ℝ) :
    (∃ U V : ι → ℝ, (∀ k, (U k)^2 - (V k)^2 = c k) ∧
        ∑ k, (U k)^2 = a ∧ ∑ k, (V k)^2 = b ∧ ∑ k, U k * V k = 0) ↔
    (∑ k, c k = a - b) ∧ (∑ k, pos (c k)) ≤ a ∧ (∑ k, neg (c k)) ≤ b := by
  constructor
  · rintro ⟨U,V,hcoord,hU,hV,hUV⟩
    refine ⟨?_, ?_, ?_⟩
    · rw [← hU, ← hV, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl (fun k _ => (hcoord k).symm)
    · rw [← hU]
      apply Finset.sum_le_sum
      intro k _
      unfold pos
      exact max_le (by linarith [hcoord k, sq_nonneg (V k)]) (sq_nonneg _)
    · rw [← hV]
      apply Finset.sum_le_sum
      intro k _
      unfold neg
      exact max_le (by linarith [hcoord k, sq_nonneg (U k)]) (sq_nonneg _)
  · rintro ⟨htrace,ha,hb⟩
    let T := a - ∑ k, pos (c k)
    have hT : 0 ≤ T := sub_nonneg.mpr ha
    have hT' : T = b - ∑ k, neg (c k) := by
      have h : (∑ k, pos (c k)) - (∑ k, neg (c k)) = ∑ k, c k := by
        rw [← Finset.sum_sub_distrib]
        exact Finset.sum_congr rfl (fun k _ => pos_sub_neg _)
      dsimp [T]; linarith
    let A := |c i|
    let B := |c j|
    have hA : 0 ≤ A := abs_nonneg _
    have hB : 0 ≤ B := abs_nonneg _
    let den := 2*T + A + B
    have hd : 0 ≤ den := by dsimp [den]; linarith
    let t := if den = 0 then 0 else T * (T+B)/den
    have ht : 0 ≤ t := by
      dsimp [t]; split <;> positivity
    have htT : t ≤ T := by
      dsimp [t]; split
      · exact hT
      · have hdpos : 0 < den := lt_of_le_of_ne hd (Ne.symm ‹den ≠ 0›)
        apply (div_le_iff₀ hdpos).mpr
        have hh : T+B ≤ den := by dsimp [den]; linarith
        exact mul_le_mul_of_nonneg_left hh hT
    have hbal : t*(t+A) = (T-t)*(T-t+B) := by
      by_cases hzero : den = 0
      · have htz : t = 0 := by simp [t,hzero]
        have hTz : T = 0 := by dsimp [den] at hzero; linarith
        simp [htz,hTz]
      · have he : t*den = T*(T+B) := by
          rw [show t = T*(T+B)/den by simp [t,hzero], div_mul_cancel₀ _ hzero]
        dsimp [den] at he
        nlinarith
    let s (k : ι) := if k = i then t else if k = j then T-t else 0
    have hs (k : ι) : 0 ≤ s k := by dsimp [s]; split <;> rename_i h; exact ht; split; exact sub_nonneg.mpr htT; rfl
    have hsum : ∑ k, s k = T := by
      have h : (fun k => s k) = fun k => (if k = i then t else 0) + (if k = j then T-t else 0) := by
        funext k
        by_cases hi : k=i
        · subst k; simp [s,hij]
        · by_cases hj : k=j <;> simp [s,hi,hj,Ne.symm hij]
      rw [h, Finset.sum_add_distrib]; simp
    let U (k : ι) := Real.sqrt (pos (c k) + s k)
    let W (k : ι) := Real.sqrt (neg (c k) + s k)
    let V (k : ι) := if k = j then -W k else W k
    have hUsq (k : ι) : (U k)^2 = pos (c k) + s k := Real.sq_sqrt (add_nonneg (pos_nonneg _) (hs _))
    have hWsq (k : ι) : (W k)^2 = neg (c k) + s k := Real.sq_sqrt (add_nonneg (neg_nonneg _) (hs _))
    have hVsq (k : ι) : (V k)^2 = neg (c k) + s k := by
      dsimp [V]; split <;> simp [hWsq]
    refine ⟨U,V, ?_, ?_, ?_, ?_⟩
    · intro k; rw [hUsq,hVsq]; linarith [pos_sub_neg (c k)]
    · simp_rw [hUsq]; rw [Finset.sum_add_distrib,hsum]; dsimp [T]; ring
    · simp_rw [hVsq]; rw [Finset.sum_add_distrib,hsum,hT']; ring
    · have hprod (k : ι) : (U k * W k)^2 = s k * (s k + |c k|) := by
        rw [mul_pow,hUsq,hWsq,← pos_add_neg]
        nlinarith [pos_mul_neg (c k)]
      have hnonneg (k : ι) : 0 ≤ U k * W k := mul_nonneg (Real.sqrt_nonneg _) (Real.sqrt_nonneg _)
      have heq : U i * W i = U j * W j := by
        have h : (U i * W i)^2 = (U j * W j)^2 := by
          rw [hprod,hprod]; simpa [s,hij,Ne.symm hij,A,B] using hbal
        nlinarith [hnonneg i,hnonneg j]
      have hz (k : ι) (hi : k≠i) (hj : k≠j) : U k * W k = 0 := by
        have h := hprod k
        simp [s,hi,hj] at h
        rcases h with h | h <;> simp [h]
      have h : (fun k => U k * V k) = fun k => (if k=i then U i * W i else 0) + (if k=j then -(U j * W j) else 0) := by
        funext k
        by_cases hi : k=i
        · subst k; simp [V,hij]
        · by_cases hj : k=j
          · subst k; simp [V,hi]
          · simp [V,hi,hj,hz k hi hj]
      rw [h,Finset.sum_add_distrib]; simp [heq]


/-- Both designated vectors extend simultaneously to a basis with the prescribed labels. -/
theorem extend_pair {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] (hi : Module.finrank ℝ E = Fintype.card ι)
    (i j : ι) (hij : i ≠ j) (e f : E)
    (he : inner ℝ e e = 1) (hf : inner ℝ f f = 1) (hef : inner ℝ e f = 0) :
    ∃ B : OrthonormalBasis ι ℝ E, B i = e ∧ B j = f := by
  classical
  let v (k : ι) := if k=i then e else f
  let s : Set ι := {i,j}
  have h : Orthonormal ℝ (s.restrict v) := by
    rw [orthonormal_iff_ite]
    rintro ⟨x,hx⟩ ⟨y,hy⟩
    have hx' : x=i ∨ x=j := by simpa [s] using hx
    have hy' : y=i ∨ y=j := by simpa [s] using hy
    rcases hx' with rfl | rfl <;> rcases hy' with rfl | rfl <;>
      simp [v,hij,Ne.symm hij,hef, show inner ℝ f e=0 by rw [real_inner_comm]; exact hef] <;> first | exact Or.inl (by nlinarith [real_inner_self_eq_norm_sq e, norm_nonneg e]) | exact Or.inl (by nlinarith [real_inner_self_eq_norm_sq f, norm_nonneg f])
  obtain ⟨B,hB⟩ := h.exists_orthonormalBasis_extension_of_card_eq hi
  exact ⟨B, by simpa [v,s] using hB i (by simp [s]), by simpa [v,s,hij,Ne.symm hij] using hB j (by simp [s])⟩

/-- Exact rank-two diagonal realization in any finite-dimensional real Hilbert space,
for any fixed pair of orthonormal eigenvectors and positive eigenvalue magnitudes. -/
theorem realize_diagonal {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] (hi : Module.finrank ℝ E = Fintype.card ι)
    (i j : ι) (hij : i≠j) (e f : E)
    (he : inner ℝ e e=1) (hf : inner ℝ f f=1) (hef : inner ℝ e f=0)
    (a b : ℝ) (ha : 0<a) (hb : 0<b) (c : ι → ℝ)
    (hbudget : (∑ k, c k = a-b) ∧ (∑ k,pos (c k))≤a ∧ (∑ k,neg (c k))≤b) :
    ∃ B : OrthonormalBasis ι ℝ E, ∀ k,
      a*(inner ℝ (B k) e)^2-b*(inner ℝ (B k) f)^2=c k := by
  obtain ⟨U,V,hc,hU,hV,hUV⟩ := (coordinate_budget_iff i j hij c a b).mpr hbudget
  have hsa : Real.sqrt a ≠ 0 := ne_of_gt (Real.sqrt_pos.2 ha)
  have hsb : Real.sqrt b ≠ 0 := ne_of_gt (Real.sqrt_pos.2 hb)
  let x : EuclideanSpace ℝ ι := WithLp.toLp 2 (fun k => U k / Real.sqrt a)
  let y : EuclideanSpace ℝ ι := WithLp.toLp 2 (fun k => V k / Real.sqrt b)
  have hx : inner ℝ x x=1 := by
    change (∑ k, (U k/Real.sqrt a)*(U k/Real.sqrt a))=1
    simp_rw [← sq, div_pow, ← Finset.sum_div, hU, Real.sq_sqrt ha.le, div_self ha.ne']
  have hy : inner ℝ y y=1 := by
    change (∑ k, (V k/Real.sqrt b)*(V k/Real.sqrt b))=1
    simp_rw [← sq, div_pow, ← Finset.sum_div, hV, Real.sq_sqrt hb.le, div_self hb.ne']
  have hxy : inner ℝ x y=0 := by
    change (∑ k,(V k/Real.sqrt b)*(U k/Real.sqrt a))=0
    simp_rw [div_mul_div_comm, mul_comm (V _) (U _), ← Finset.sum_div, hUV, zero_div]
  obtain ⟨Q,hQi,hQj⟩ := extend_pair (E:=EuclideanSpace ℝ ι) (by simp) i j hij x y hx hy hxy
  obtain ⟨R,hRi,hRj⟩ := extend_pair hi i j hij e f he hf hef
  let L := Q.repr.trans R.repr.symm
  have hLx : L x=e := by
    rw [← hQi,← hRi]; simp [L]
  have hLy : L y=f := by
    rw [← hQj,← hRj]; simp [L]
  refine ⟨(EuclideanSpace.basisFun ι ℝ).map L, fun k => ?_⟩
  simp only [OrthonormalBasis.map_apply,← hLx,← hLy,L.inner_map_map]
  erw [EuclideanSpace.basisFun_inner ι ℝ x k, EuclideanSpace.basisFun_inner ι ℝ y k]
  change a*(U k / Real.sqrt a)^2-b*(V k / Real.sqrt b)^2=c k
  rw [div_pow,div_pow,Real.sq_sqrt ha.le,Real.sq_sqrt hb.le]
  calc
    a * (U k^2/a) - b*(V k^2/b) = U k^2-V k^2 := by field_simp
    _ = c k := hc k


/-- Rank-two Schur--Horn in the exact Hilbert-basis formulation used by the inverse theorem. -/
theorem realize_diagonal_iff {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] (hi : Module.finrank ℝ E = Fintype.card ι)
    (i j : ι) (hij : i≠j) (e f : E)
    (he : inner ℝ e e=1) (hf : inner ℝ f f=1) (hef : inner ℝ e f=0)
    (a b : ℝ) (ha : 0<a) (hb : 0<b) (c : ι → ℝ) :
    (∃ B : OrthonormalBasis ι ℝ E, ∀ k,
      a*(inner ℝ (B k) e)^2-b*(inner ℝ (B k) f)^2=c k) ↔
    (∑ k,c k=a-b) ∧ (∑ k,pos (c k))≤a ∧ (∑ k,neg (c k))≤b := by
  constructor
  · rintro ⟨B,hB⟩
    let x := B.repr e
    let y := B.repr f
    have hx : (∑ k, (x k)^2)=1 := by
      have h := B.repr.inner_map_map e e
      change (∑ k,x k*x k)=inner ℝ e e at h
      rw [he] at h; simpa only [← sq] using h
    have hy : (∑ k, (y k)^2)=1 := by
      have h := B.repr.inner_map_map f f
      change (∑ k,y k*y k)=inner ℝ f f at h
      rw [hf] at h; simpa only [← sq] using h
    have hxy : (∑ k,x k*y k)=0 := by
      have h := B.repr.inner_map_map e f
      change (∑ k,y k*x k)=inner ℝ e f at h
      simpa [mul_comm,hef] using h
    apply (coordinate_budget_iff i j hij c a b).mp
    refine ⟨fun k => Real.sqrt a * x k, fun k => Real.sqrt b * y k, ?_, ?_, ?_, ?_⟩
    · intro k
      rw [mul_pow,mul_pow,Real.sq_sqrt ha.le,Real.sq_sqrt hb.le]
      simpa [x,y,B.repr_apply_apply] using hB k
    · simp_rw [mul_pow,Real.sq_sqrt ha.le,← Finset.mul_sum,hx,mul_one]
    · simp_rw [mul_pow,Real.sq_sqrt hb.le,← Finset.mul_sum,hy,mul_one]
    · calc
        (∑ k, (Real.sqrt a*x k)*(Real.sqrt b*y k)) =
            ∑ k, (Real.sqrt a*Real.sqrt b)*(x k*y k) := Finset.sum_congr rfl (fun k _ => by ring)
        _ = 0 := by rw [← Finset.mul_sum,hxy,mul_zero]
  · exact realize_diagonal hi i j hij e f he hf hef a b ha hb c

end RankTwo
#print axioms RankTwo.pos
#print axioms RankTwo.neg
#print axioms RankTwo.pos_nonneg
#print axioms RankTwo.neg_nonneg
#print axioms RankTwo.pos_sub_neg
#print axioms RankTwo.pos_add_neg
#print axioms RankTwo.pos_mul_neg
#print axioms RankTwo.coordinate_budget_iff
#print axioms RankTwo.extend_pair
#print axioms RankTwo.realize_diagonal
#print axioms RankTwo.realize_diagonal_iff
