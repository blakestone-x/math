module
public import Mathlib.Algebra.BigOperators.Field
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Data.Fintype.Card
public import Mathlib.LinearAlgebra.Matrix.PosDef
public import Mathlib.Tactic

@[expose] public section
namespace CPMarker
open Finset
open scoped BigOperators

abbrev Marker := Fin 2 ⊕ Fin 3
abbrev Edge := Fin 2 × Fin 3
abbrev Row (L R : Type*) := (L ⊕ R) ⊕ ((L ⊕ R) × Marker)

def baseL {L R : Type*} (i : L) : Row L R := Sum.inl (Sum.inl i)
def baseR {L R : Type*} (i : R) : Row L R := Sum.inl (Sum.inr i)
def mark {L R : Type*} (g : L ⊕ R) (i : Marker) : Row L R := Sum.inr (g,i)

/-- Gram entries of a finite dictionary of real row vectors. -/
def gram {X C : Type*} [Fintype C] (F : X → C → ℝ) (x y : X) : ℝ :=
  ∑ k, F x k * F y k

theorem gram_term_le {X C : Type*} [Fintype C] (F : X → C → ℝ)
    (hn : ∀ x k, 0 ≤ F x k) (x y : X) (k : C) :
    F x k * F y k ≤ gram F x y := by
  classical
  exact Finset.single_le_sum (fun j _ => mul_nonneg (hn x j) (hn y j)) (Finset.mem_univ k)

theorem gram_zero_support {X C : Type*} [Fintype C] (F : X → C → ℝ)
    (hn : ∀ x k, 0 ≤ F x k) (x y : X) (k : C) (h : gram F x y = 0) :
    F x k * F y k = 0 :=
  le_antisymm (h ▸ gram_term_le F hn x y k) (mul_nonneg (hn x k) (hn y k))

theorem gram_positive_witness {X C : Type*} [Fintype C] (F : X → C → ℝ)
    (hn : ∀ x k, 0 ≤ F x k) (x y : X) (h : 0 < gram F x y) :
    ∃ k, 0 < F x k ∧ 0 < F y k := by
  classical
  by_contra! hh
  have hzero (k : C) : F x k * F y k = 0 := by
    by_cases hx : 0 < F x k
    · have hy := hh k hx
      rw [le_antisymm hy (hn y k), mul_zero]
    · rw [le_antisymm (le_of_not_gt hx) (hn x k), zero_mul]
  simp [gram,hzero] at h

/-- Source B1 weighted K₂,₃ incidence matrix with edge coordinates in lexicographic order. -/
def B1 (r : Marker) (e : Edge) : ℝ :=
  match r with
  | Sum.inl i => if i = e.1 then (if i = 0 ∧ e.2 = 0 then 2 else 1) else 0
  | Sum.inr j => if j = e.2 then 1 else 0

def w1 (e : Edge) : ℝ :=
  if e.2 = 0 then 0 else if (e.1 = 0 ∧ e.2 = 1) ∨ (e.1 = 1 ∧ e.2 = 2) then 1 else -1

theorem B1_nonnegative (r : Marker) (e : Edge) : 0 ≤ B1 r e := by
  cases r <;> simp only [B1] <;> split <;> first | split <;> norm_num | norm_num

theorem w1_bounds (e : Edge) : -1 ≤ w1 e ∧ w1 e ≤ 1 := by
  simp only [w1]
  split <;> first | split <;> norm_num | norm_num

theorem w1_sum : (∑ e : Edge, w1 e) = 0 := by
  norm_num [w1, Fintype.sum_prod_type, Fin.sum_univ_succ] <;> simp +decide

theorem w1_square_sum : (∑ e : Edge, w1 e * w1 e) = 4 := by
  norm_num [w1, Fintype.sum_prod_type, Fin.sum_univ_succ] <;> simp +decide <;> norm_num

theorem B1_kernel_w1 (r : Marker) : (∑ e : Edge, B1 r e * w1 e) = 0 := by
  cases r with
  | inl i => fin_cases i <;> norm_num [B1,w1,Fintype.sum_prod_type,Fin.sum_univ_succ] <;> simp +decide
  | inr j => fin_cases j <;> norm_num [B1,w1,Fintype.sum_prod_type,Fin.sum_univ_succ] <;> simp +decide

theorem B1_left_zero (i j : Fin 2) (hne : i ≠ j) :
    gram B1 (Sum.inl i) (Sum.inl j) = 0 := by
  unfold gram
  apply Finset.sum_eq_zero
  intro e _
  by_cases hi : i=e.1
  · have hj : j≠e.1 := by intro h; exact hne (hi.trans h.symm)
    simp [B1,hj]
  · simp [B1,hi]

theorem B1_right_zero (i j : Fin 3) (hne : i ≠ j) :
    gram B1 (Sum.inr i) (Sum.inr j) = 0 := by
  unfold gram
  apply Finset.sum_eq_zero
  intro e _
  by_cases hi : i=e.2
  · have hj : j≠e.2 := by intro h; exact hne (hi.trans h.symm)
    simp [B1,hj]
  · simp [B1,hi]

theorem B1_edge_positive (i : Fin 2) (j : Fin 3) :
    0 < gram B1 (Sum.inl i) (Sum.inr j) := by
  have h := gram_term_le B1 B1_nonnegative (Sum.inl i) (Sum.inr j) (i,j)
  have hpos : 0 < B1 (Sum.inl i) (i,j) * B1 (Sum.inr j) (i,j) := by
    simp only [B1, if_true, mul_one]
    split <;> norm_num
  exact hpos.trans_le h

/-- The six weighted marker columns are necessary in every nonnegative factor,
using the exact prescribed Gram entries on marker rows. -/
theorem B1_six_columns {C : Type*} [Fintype C]
    (F : Marker → C → ℝ) (hn : ∀ r k, 0 ≤ F r k)
    (hg : ∀ r s, gram F r s = gram B1 r s) :
    6 ≤ Fintype.card C := by
  classical
  have hw (e : Edge) : ∃ k, 0 < F (Sum.inl e.1) k ∧ 0 < F (Sum.inr e.2) k :=
    gram_positive_witness F hn _ _ (by rw [hg]; apply B1_edge_positive)
  choose f hf using hw
  have hinj : Function.Injective f := by
    intro e e' he
    have hL : e.1=e'.1 := by
      by_contra hne
      have hz := gram_zero_support F hn _ _ (f e) (by rw [hg]; exact B1_left_zero _ _ hne)
      have hp := (hf e).1
      have hq : 0 < F (Sum.inl e'.1) (f e) := by rw [he]; exact (hf e').1
      exact (mul_pos hp hq).ne' hz
    have hR : e.2=e'.2 := by
      by_contra hne
      have hz := gram_zero_support F hn _ _ (f e) (by rw [hg]; exact B1_right_zero _ _ hne)
      have hp := (hf e).2
      have hq : 0 < F (Sum.inr e'.2) (f e) := by rw [he]; exact (hf e').2
      exact (mul_pos hp hq).ne' hz
    exact Prod.ext hL hR
  have h := Fintype.card_le_of_injective f hinj
  simpa using h

/-- Exact source support pattern: all marker Grams are H1, separate markers
have zero interaction, and opposite-side base/marker blocks vanish. -/
def MarkerPattern {L R C : Type*} [Fintype C] (F : Row L R → C → ℝ) : Prop :=
  (∀ g i j, gram F (mark g i) (mark g j) = gram B1 i j) ∧
  (∀ g h, g ≠ h → ∀ i j, gram F (mark g i) (mark h j) = 0) ∧
  (∀ g : L, ∀ i j, gram F (mark (Sum.inl g) i) (baseR j) = 0) ∧
  (∀ g : R, ∀ i j, gram F (mark (Sum.inr g) i) (baseL j) = 0)

/-- Every nonnegative Gram factor with the exact weighted marker support
contains an extractable nonnegative left-right factor of the original block,
after removing six distinct columns per marker. This is the actual finite
additive rank lower bound underlying the positive-definite reduction. -/
theorem marker_extract_nonnegative_factor {L R C : Type*}
    [Fintype L] [Fintype R] [Fintype C]
    (F : Row L R → C → ℝ) (hn : ∀ x k, 0 ≤ F x k)
    (hp : MarkerPattern F) :
    ∃ S : Finset C, S.card + 6*(Fintype.card L+Fintype.card R) = Fintype.card C ∧
      ∀ i : L, ∀ j : R, gram F (baseL i) (baseR j) =
        ∑ k ∈ S, F (baseL i) k * F (baseR j) k := by
  classical
  have hw (z : (L ⊕ R) × Edge) : ∃ k,
      0 < F (mark z.1 (Sum.inl z.2.1)) k ∧ 0 < F (mark z.1 (Sum.inr z.2.2)) k :=
    gram_positive_witness F hn _ _ (by rw [hp.1]; exact B1_edge_positive _ _)
  choose f hf using hw
  have hinj : Function.Injective f := by
    intro z z' he
    have hg : z.1=z'.1 := by
      by_contra hne
      have hz : F (mark z.1 (Sum.inl z.2.1)) (f z) *
          F (mark z'.1 (Sum.inl z'.2.1)) (f z) = 0 :=
        gram_zero_support F hn _ _ _ (hp.2.1 _ _ hne _ _)
      have hq : 0 < F (mark z'.1 (Sum.inl z'.2.1)) (f z) := by rw [he]; exact (hf z').1
      exact (mul_pos (hf z).1 hq).ne' hz
    have hL : z.2.1=z'.2.1 := by
      by_contra hne
      have hz : F (mark z.1 (Sum.inl z.2.1)) (f z) *
          F (mark z'.1 (Sum.inl z'.2.1)) (f z) = 0 := by
        apply gram_zero_support F hn
        rw [← hg, hp.1]
        exact B1_left_zero _ _ hne
      have hq : 0 < F (mark z'.1 (Sum.inl z'.2.1)) (f z) := by rw [he]; exact (hf z').1
      exact (mul_pos (hf z).1 hq).ne' hz
    have hR : z.2.2=z'.2.2 := by
      by_contra hne
      have hz : F (mark z.1 (Sum.inr z.2.2)) (f z) *
          F (mark z'.1 (Sum.inr z'.2.2)) (f z) = 0 := by
        apply gram_zero_support F hn
        rw [← hg, hp.1]
        exact B1_right_zero _ _ hne
      have hq : 0 < F (mark z'.1 (Sum.inr z'.2.2)) (f z) := by rw [he]; exact (hf z').2
      exact (mul_pos (hf z).2 hq).ne' hz
    exact Prod.ext hg (Prod.ext hL hR)
  let D : Finset C := Finset.univ.image f
  let S : Finset C := Finset.univ \ D
  have hD : D.card = 6*(Fintype.card L+Fintype.card R) := by
    change (Finset.univ.image f).card = _
    rw [Finset.card_image_of_injective _ hinj]
    simp [Nat.mul_comm]
  refine ⟨S, ?_,?_⟩
  · rw [← hD]
    change (Finset.univ \ D).card + D.card = _
    rw [Finset.card_sdiff, Finset.inter_univ, Finset.card_univ]
    have hh := Finset.card_le_univ D
    omega
  · intro i j
    symm
    apply Finset.sum_subset (Finset.subset_univ S)
    intro k _ hk
    have hkD : k ∈ D := by simpa [S] using hk
    obtain ⟨z,_,rfl⟩ := Finset.mem_image.mp hkD
    have hx := (hf z).1
    cases hside : z.1 with
    | inl g =>
      have hzero := gram_zero_support F hn (mark (Sum.inl g) (Sum.inl z.2.1))
        (baseR j) (f z) (hp.2.2.1 g _ j)
      have hx' : 0 < F (mark (Sum.inl g) (Sum.inl z.2.1)) (f z) := by simpa only [hside] using hx
      have hz : F (baseR j) (f z) = 0 := (mul_eq_zero.mp hzero).resolve_left hx'.ne'
      rw [hz,mul_zero]
    | inr g =>
      have hzero := gram_zero_support F hn (mark (Sum.inr g) (Sum.inl z.2.1))
        (baseL i) (f z) (hp.2.2.2 g _ i)
      have hx' : 0 < F (mark (Sum.inr g) (Sum.inl z.2.1)) (f z) := by simpa only [hside] using hx
      have hz : F (baseL i) (f z) = 0 := (mul_eq_zero.mp hzero).resolve_left hx'.ne'
      rw [hz,zero_mul]

/-- The source marker's entire base-row coefficient vector. -/
def flexibleRow (c t : ℝ) (e : Edge) : ℝ := c + t*w1 e

theorem flexibleRow_nonnegative (c t : ℝ) (h : |t| ≤ c) (e : Edge) :
    0 ≤ flexibleRow c t e := by
  have hw : |w1 e| ≤ 1 := abs_le.mpr (w1_bounds e)
  have hprod : |t*w1 e| ≤ c := by
    rw [abs_mul]
    calc
      |t| * |w1 e| ≤ |t| * 1 := mul_le_mul_of_nonneg_left hw (abs_nonneg _)
      _ ≤ c := by simpa using h
  unfold flexibleRow
  linarith [(abs_le.mp hprod).1]

theorem flexible_marker_cross (c t : ℝ) (r : Marker) :
    (∑ e, B1 r e * flexibleRow c t e) = c * ∑ e, B1 r e := by
  calc
    (∑ e, B1 r e * flexibleRow c t e) =
        ∑ e, (c * B1 r e + t * (B1 r e * w1 e)) := by
      apply Finset.sum_congr rfl
      intro e _
      unfold flexibleRow
      ring
    _ = _ := by
      rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, B1_kernel_w1]
      ring

theorem flexible_base_gram (c t u : ℝ) :
    (∑ e, flexibleRow c t e * flexibleRow c u e) = 6*c^2 + 4*t*u := by
  calc
    (∑ e, flexibleRow c t e * flexibleRow c u e) =
        ∑ e, (c^2 + (c*t+c*u)*w1 e + (t*u)*(w1 e*w1 e)) := by
      apply Finset.sum_congr rfl
      intro e _
      unfold flexibleRow
      ring
    _ = _ := by
      simp only [Finset.sum_add_distrib]
      rw [← Finset.mul_sum, ← Finset.mul_sum, w1_sum, w1_square_sum]
      simp
      ring

/-- Collective residual Gram contribution for any number of markers and any
base-row vectors. This is the source linear-size flexibility identity. -/
theorem collective_flexible_gram {J X : Type*} [Fintype J]
    (c : ℝ) (T : X → J → ℝ) (x y : X) :
    (∑ k : J × Edge, flexibleRow c (T x k.1) k.2 * flexibleRow c (T y k.1) k.2) =
      6*Fintype.card J*c^2 + 4*∑ j, T x j*T y j := by
  rw [Fintype.sum_prod_type]
  simp_rw [flexible_base_gram]
  rw [Finset.sum_add_distrib]
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  have he : (∑ j, 4*T x j*T y j) = 4*∑ j, T x j*T y j := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _; ring
  rw [he]
  ring

/-- The actual B1 weighted incidence rows are linearly independent: its
transpose has trivial kernel, as needed for the positive-definite marker. -/
theorem B1_transpose_kernel_zero (x : Marker → ℝ)
    (hx : ∀ e : Edge, (∑ r, B1 r e*x r)=0) : ∀ r, x r=0 := by
  have h00 := hx (0,0)
  have h01 := hx (0,1)
  have h02 := hx (0,2)
  have h10 := hx (1,0)
  have h11 := hx (1,1)
  have h12 := hx (1,2)
  norm_num [B1,Fintype.sum_sum_type,Fin.sum_univ_succ] at h00 h01 h02 h10 h11 h12
  all_goals try simp +decide at h00 h01 h02 h10 h11 h12
  intro r
  cases r with
  | inl i =>
    fin_cases i
    · change x (Sum.inl 0)=0; linarith
    · change x (Sum.inl 1)=0; linarith
  | inr j =>
    fin_cases j
    · change x (Sum.inr 0)=0; linarith
    · change x (Sum.inr 1)=0; linarith
    · change x (Sum.inr 2)=0; linarith

theorem B1_quadratic_positive (x : Marker → ℝ) (hx : ∃ r, x r ≠ 0) :
    0 < ∑ e : Edge, (∑ r, B1 r e*x r)^2 := by
  classical
  obtain ⟨e,he⟩ : ∃ e : Edge, (∑ r, B1 r e*x r) ≠ 0 := by
    by_contra! h
    obtain ⟨r,hr⟩ := hx
    exact hr (B1_transpose_kernel_zero x h r)
  have hpos : 0 < (∑ r, B1 r e*x r)^2 := sq_pos_of_ne_zero he
  exact hpos.trans_le (Finset.single_le_sum (f := fun j : Edge => (∑ r, B1 r j*x r)^2) (fun j _ => sq_nonneg _) (Finset.mem_univ e))

def side {L R : Type*} : L ⊕ R → Bool
  | Sum.inl _ => false
  | Sum.inr _ => true

/-- Explicit columns of the source positive definite marker construction:
unmarked factor columns, then six disjoint columns for every base index. -/
def buildFactor {L R K : Type*} [DecidableEq L] [DecidableEq R]
    (c : ℝ) (U : L ⊕ R → K → ℝ) (T : L ⊕ R → L ⊕ R → ℝ) :
    Row L R → K ⊕ ((L ⊕ R) × Edge) → ℝ
  | Sum.inl b, Sum.inl k => U b k
  | Sum.inr _, Sum.inl _ => 0
  | Sum.inl b, Sum.inr (g,e) =>
      if side b = side g then flexibleRow c (T b g) e else 0
  | Sum.inr (g,r), Sum.inr (h,e) => if g=h then B1 r e else 0

theorem buildFactor_nonnegative {L R K : Type*} [DecidableEq L] [DecidableEq R]
    (c : ℝ) (U : L ⊕ R → K → ℝ) (T : L ⊕ R → L ⊕ R → ℝ)
    (hU : ∀ b j, 0≤U b j) (hT : ∀ b g, |T b g|≤c) :
    ∀ r k, 0≤buildFactor c U T r k := by
  intro r k
  cases r with
  | inl b =>
      cases k with
      | inl j => exact hU b j
      | inr p =>
          rcases p with ⟨g,e⟩
          simp only [buildFactor]
          split
          · exact flexibleRow_nonnegative c (T b g) (hT b g) e
          · norm_num
  | inr p =>
      cases k with
      | inl j => norm_num [buildFactor]
      | inr q =>
          rcases p with ⟨g,r⟩
          rcases q with ⟨h,e⟩
          simp only [buildFactor]
          split
          · exact B1_nonnegative r e
          · norm_num

/-- The exact base block of the source constructed Gram matrix: the
unmarked Gram plus the marker baseline and collective residuals. -/
def baseBlock {L R K : Type*} [Fintype L] [Fintype R] [Fintype K]
    (c : ℝ) (U : L ⊕ R → K → ℝ) (T : L ⊕ R → L ⊕ R → ℝ)
    (b b' : L ⊕ R) : ℝ :=
  gram U b b' + ∑ g, if side b=side g ∧ side b'=side g then
    (6*c^2 + 4*T b g*T b' g) else 0

/-- The target block construction itself, independent of latent columns. -/
def target {L R : Type*} [DecidableEq L] [DecidableEq R]
    (c : ℝ) (G : L ⊕ R → L ⊕ R → ℝ) : Row L R → Row L R → ℝ
  | Sum.inl b, Sum.inl b' => G b b'
  | Sum.inl b, Sum.inr (g,r) => if side b=side g then c*∑ e, B1 r e else 0
  | Sum.inr (g,r), Sum.inl b => if side b=side g then c*∑ e, B1 r e else 0
  | Sum.inr (g,r), Sum.inr (h,s) => if g=h then gram B1 r s else 0

theorem buildFactor_base_gram {L R K : Type*}
    [Fintype L] [Fintype R] [Fintype K] [DecidableEq L] [DecidableEq R]
    (c : ℝ) (U : L ⊕ R → K → ℝ) (T : L ⊕ R → L ⊕ R → ℝ)
    (b b' : L ⊕ R) :
    gram (buildFactor c U T) (Sum.inl b) (Sum.inl b') = baseBlock c U T b b' := by
  unfold gram baseBlock
  rw [Fintype.sum_sum_type]
  simp only [buildFactor, Fintype.sum_prod_type]
  congr 1
  apply Finset.sum_congr rfl
  intro g _
  by_cases hb : side b=side g <;> by_cases hb' : side b'=side g
  · simpa [Fintype.sum_prod_type,hb,hb'] using flexible_base_gram c (T b g) (T b' g)
  · simp [hb,hb']
  · simp [hb,hb']
  · simp [hb,hb']

theorem buildFactor_marker_base_gram {L R K : Type*}
    [Fintype L] [Fintype R] [Fintype K] [DecidableEq L] [DecidableEq R]
    (c : ℝ) (U : L ⊕ R → K → ℝ) (T : L ⊕ R → L ⊕ R → ℝ)
    (g b : L ⊕ R) (r : Marker) :
    gram (buildFactor c U T) (mark g r) (Sum.inl b) =
      if side b=side g then c*∑ e, B1 r e else 0 := by
  unfold gram
  rw [Fintype.sum_sum_type]
  simp only [mark,buildFactor,zero_mul,Finset.sum_const_zero,zero_add,Fintype.sum_prod_type]
  rw [Finset.sum_eq_single g]
  · by_cases h : side b=side g
    · simp only [if_pos rfl,h,if_true]
      simpa [Fintype.sum_prod_type] using flexible_marker_cross c (T b g) r
    · simp [h]
  · intro j _ hj
    simp [Ne.symm hj]
  · simp

theorem buildFactor_marker_gram {L R K : Type*}
    [Fintype L] [Fintype R] [Fintype K] [DecidableEq L] [DecidableEq R]
    (c : ℝ) (U : L ⊕ R → K → ℝ) (T : L ⊕ R → L ⊕ R → ℝ)
    (g h : L ⊕ R) (r s : Marker) :
    gram (buildFactor c U T) (mark g r) (mark h s) =
      if g=h then gram B1 r s else 0 := by
  unfold gram
  rw [Fintype.sum_sum_type]
  simp only [mark,buildFactor,zero_mul,Finset.sum_const_zero,zero_add,Fintype.sum_prod_type]
  rw [Finset.sum_eq_single g]
  · by_cases hh : g=h
    · subst h; simp
    · simp [hh,Ne.symm hh]
  · intro j _ hj
    simp [Ne.symm hj]
  · simp

/-- All blocks of the explicit nonnegative factor give the exact target Gram
matrix; dependence on the residual factor is only through its base block. -/
theorem buildFactor_exact_target {L R K : Type*}
    [Fintype L] [Fintype R] [Fintype K] [DecidableEq L] [DecidableEq R]
    (c : ℝ) (U : L ⊕ R → K → ℝ) (T : L ⊕ R → L ⊕ R → ℝ) :
    ∀ x y, gram (buildFactor c U T) x y = target c (baseBlock c U T) x y := by
  intro x y
  cases x with
  | inl b =>
      cases y with
      | inl b' => exact buildFactor_base_gram c U T b b'
      | inr p =>
          rcases p with ⟨g,r⟩
          have hsym : gram (buildFactor c U T) (Sum.inl b) (mark g r) =
              gram (buildFactor c U T) (mark g r) (Sum.inl b) := by
            unfold gram
            apply Finset.sum_congr rfl
            intro k _; ring
          exact hsym.trans (buildFactor_marker_base_gram c U T g b r)
  | inr p =>
      rcases p with ⟨g,r⟩
      cases y with
      | inl b => exact buildFactor_marker_base_gram c U T g b r
      | inr q =>
          rcases q with ⟨h,s⟩
          exact buildFactor_marker_gram c U T g h r s

/-- Any exact Gram factor of a target with prescribed base block has an
extractable left-right factor of width precisely total width minus 6s. -/
theorem exact_target_extract {L R C : Type*}
    [Fintype L] [Fintype R] [Fintype C] [DecidableEq L] [DecidableEq R]
    (c : ℝ) (G : L ⊕ R → L ⊕ R → ℝ) (F : Row L R → C → ℝ)
    (hn : ∀ x k, 0≤F x k) (hF : ∀ x y, gram F x y = target c G x y) :
    ∃ S : Finset C, S.card+6*(Fintype.card L+Fintype.card R)=Fintype.card C ∧
      ∀ i : L, ∀ j : R, G (Sum.inl i) (Sum.inr j) =
        ∑ k ∈ S, F (baseL i) k * F (baseR j) k := by
  have hp : MarkerPattern F := by
    refine ⟨?_,?_,?_,?_⟩
    · intro g i j; rw [hF]; simp [target,mark]
    · intro g h hh i j; rw [hF]; simp [target,mark,hh]
    · intro g i j; rw [hF]; simp [target,mark,baseR,side]
    · intro g i j; rw [hF]; simp [target,mark,baseL,side]
  obtain ⟨S,hS,h⟩ := marker_extract_nonnegative_factor F hn hp
  refine ⟨S,hS,?_⟩
  intro i j
  rw [← h i j,hF]
  rfl

/-- The precise real target's base block from source equation (11) with one
weighted marker group per base dimension. -/
def sourceBase {L R K₀ : Type*} [Fintype L] [Fintype R] [Fintype K₀]
    [DecidableEq L] [DecidableEq R] (c M : ℝ) (A : L → R → ℝ)
    (U₀ : L → K₀ → ℝ) (V₀ : R → K₀ → ℝ) : L ⊕ R → L ⊕ R → ℝ
  | Sum.inl i, Sum.inl j => 6*Fintype.card L*c^2 + M*(if i=j then 1 else 0) + gram U₀ i j
  | Sum.inr i, Sum.inr j => 6*Fintype.card R*c^2 + M*(if i=j then 1 else 0) + gram V₀ i j
  | Sum.inl i, Sum.inr j => A i j
  | Sum.inr j, Sum.inl i => A i j

def combine {L R K : Type*} (U : L → K → ℝ) (V : R → K → ℝ) : L ⊕ R → K → ℝ :=
  Sum.elim U V

def residual {L R : Type*} (T : L → L → ℝ) (S : R → R → ℝ) :
    L ⊕ R → L ⊕ R → ℝ
  | Sum.inl i, Sum.inl j => T i j
  | Sum.inr i, Sum.inr j => S i j
  | _,_ => 0

theorem baseBlock_source_eq {L R K K₀ : Type*}
    [Fintype L] [Fintype R] [Fintype K] [Fintype K₀] [DecidableEq L] [DecidableEq R]
    (c M : ℝ) (A : L → R → ℝ) (U₀ : L → K₀ → ℝ) (V₀ : R → K₀ → ℝ)
    (U : L → K → ℝ) (V : R → K → ℝ) (T : L → L → ℝ) (S : R → R → ℝ)
    (hA : ∀ i j, (∑ k,U i k * V j k)= A i j)
    (hL : ∀ i j, gram U i j + 4*gram T i j = M*(if i=j then 1 else 0) + gram U₀ i j)
    (hR : ∀ i j, gram V i j + 4*gram S i j = M*(if i=j then 1 else 0) + gram V₀ i j) :
    baseBlock c (combine U V) (residual T S) = sourceBase c M A U₀ V₀ := by
  ext b b'
  cases b with
  | inl i =>
    cases b' with
    | inl j =>
      simp only [baseBlock, combine, residual, gram, Sum.elim_inl, Fintype.sum_sum_type, side,
        Bool.false_eq_true, and_self, and_false, if_false, if_true, Finset.sum_const_zero, add_zero,
        sourceBase, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
      have he : (∑ g, 4*T i g*T j g) = 4*gram T i j := by
        unfold gram
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro g _; ring
      rw [he]
      have h := hL i j
      unfold gram at h
      unfold gram
      linarith
    | inr j =>
      simp [baseBlock,combine,residual,side,sourceBase,gram,hA]
  | inr i =>
    cases b' with
    | inl j =>
      have h : (∑ k,V i k*U j k)=A j i := by simpa [mul_comm] using hA j i
      simp [baseBlock,combine,residual,side,sourceBase,gram,h]
    | inr j =>
      simp only [baseBlock, combine, residual, gram, Sum.elim_inr, Fintype.sum_sum_type, side,
        Bool.true_eq_false, and_self, and_false, if_false, if_true, Finset.sum_const_zero, zero_add,
        sourceBase, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
      have he : (∑ g, 4*S i g*S j g) = 4*gram S i j := by
        unfold gram
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro g _; ring
      rw [he]
      have h := hR i j
      unfold gram at h
      unfold gram
      linarith

/-- Actual source-width upper factor, once Gram residuals have been supplied.
The exact lower extraction is independent of these residual hypotheses. -/
theorem source_target_factor_and_extract {L R K K₀ : Type*}
    [Fintype L] [Fintype R] [Fintype K] [Fintype K₀] [DecidableEq L] [DecidableEq R]
    (c M : ℝ) (A : L → R → ℝ) (U₀ : L → K₀ → ℝ) (V₀ : R → K₀ → ℝ)
    (U : L → K → ℝ) (V : R → K → ℝ) (T : L → L → ℝ) (S : R → R → ℝ)
    (hc : 0≤c) (hU : ∀ i k, 0≤U i k) (hV : ∀ i k, 0≤V i k)
    (hT : ∀ i j, |T i j|≤c) (hS : ∀ i j, |S i j|≤c)
    (hA : ∀ i j, (∑ k,U i k * V j k)= A i j)
    (hL : ∀ i j, gram U i j + 4*gram T i j = M*(if i=j then 1 else 0) + gram U₀ i j)
    (hR : ∀ i j, gram V i j + 4*gram S i j = M*(if i=j then 1 else 0) + gram V₀ i j) :
    (∃ F : Row L R → K ⊕ ((L ⊕ R) × Edge) → ℝ,
      (∀ x k, 0≤F x k) ∧ ∀ x y, gram F x y = target c (sourceBase c M A U₀ V₀) x y) ∧
    (∀ {C : Type*} [Fintype C] (F : Row L R → C → ℝ),
      (∀ x k, 0≤F x k) →
      (∀ x y, gram F x y=target c (sourceBase c M A U₀ V₀) x y) →
      ∃ D : Finset C, D.card+6*(Fintype.card L+Fintype.card R)=Fintype.card C ∧
        ∀ i j, A i j = ∑ k ∈ D, F (baseL i) k * F (baseR j) k) := by
  constructor
  · refine ⟨buildFactor c (combine U V) (residual T S),?_,?_⟩
    · apply buildFactor_nonnegative
      · intro b k; cases b with | inl i => exact hU i k | inr i => exact hV i k
      · intro b g
        cases b <;> cases g <;> first | apply hT | apply hS | simpa [residual] using hc
    · intro x y
      rw [buildFactor_exact_target,baseBlock_source_eq c M A U₀ V₀ U V T S hA hL hR]
  · intro C _ F hn hF
    obtain ⟨D,hD,hA'⟩ := exact_target_extract c (sourceBase c M A U₀ V₀) F hn hF
    exact ⟨D,hD,hA'⟩

/-- Diagonal residual for the known supplied Gram certificate: no residual
factor search or square-root oracle is needed when M=m² is a given square. -/
noncomputable def diagonalResidual {D : Type*} [DecidableEq D] (m : ℝ) (i j : D) : ℝ :=
  if i=j then m/2 else 0

theorem diagonalResidual_gram {D : Type*} [Fintype D] [DecidableEq D]
    (m : ℝ) (i j : D) :
    4*gram (diagonalResidual m) i j = m^2*(if i=j then 1 else 0) := by
  classical
  unfold gram
  rw [Finset.sum_eq_single i]
  · by_cases h : i=j
    · subst j; simp [diagonalResidual]; ring
    · simp [diagonalResidual, h, Ne.symm h]
  · intro k _ hk
    simp [diagonalResidual, Ne.symm hk]
  · simp

theorem diagonalResidual_bound {D : Type*} [DecidableEq D]
    (m c : ℝ) (hc : |m|/2≤c) (i j : D) :
    |diagonalResidual m i j|≤c := by
  by_cases h : i=j
  · simpa [diagonalResidual,h,abs_div] using hc
  · simp [diagonalResidual,h]
    exact (div_nonneg (abs_nonneg m) (by norm_num)).trans hc

/-- Explicit supplied source certificate of the prescribed width, for the
square M=m² and any known nonnegative factor U0,V0 of A. -/
theorem source_supplied_factor {L R K₀ : Type*}
    [Fintype L] [Fintype R] [Fintype K₀] [DecidableEq L] [DecidableEq R]
    (c m : ℝ) (A : L → R → ℝ) (U₀ : L → K₀ → ℝ) (V₀ : R → K₀ → ℝ)
    (hc : |m|/2≤c) (hU : ∀ i k, 0≤U₀ i k) (hV : ∀ i k, 0≤V₀ i k)
    (hA : ∀ i j, (∑ k,U₀ i k * V₀ j k)= A i j) :
    ∃ F : Row L R → K₀ ⊕ ((L ⊕ R) × Edge) → ℝ,
      (∀ x k, 0≤F x k) ∧ ∀ x y, gram F x y = target c (sourceBase c (m^2) A U₀ V₀) x y := by
  have hc' : 0≤c := (div_nonneg (abs_nonneg m) (by norm_num)).trans hc
  have hL (i j : L) : gram U₀ i j + 4*gram (diagonalResidual m) i j =
      m^2*(if i=j then 1 else 0) + gram U₀ i j := by
    rw [diagonalResidual_gram]; ring
  have hR (i j : R) : gram V₀ i j + 4*gram (diagonalResidual m) i j =
      m^2*(if i=j then 1 else 0) + gram V₀ i j := by
    rw [diagonalResidual_gram]; ring
  refine ⟨buildFactor c (combine U₀ V₀) (residual (diagonalResidual m) (diagonalResidual m)),?_,?_⟩
  · apply buildFactor_nonnegative
    · intro b k; cases b with | inl i => exact hU i k | inr i => exact hV i k
    · intro b g
      cases b <;> cases g <;>
        first | apply diagonalResidual_bound m c hc | simpa [residual] using hc'
  · intro x y
    rw [buildFactor_exact_target,baseBlock_source_eq c (m^2) A U₀ V₀ U₀ V₀
      (diagonalResidual m) (diagonalResidual m) hA hL hR]

#print axioms B1_kernel_w1
#print axioms w1_square_sum
#print axioms B1_six_columns
#print axioms marker_extract_nonnegative_factor
#print axioms flexibleRow_nonnegative
#print axioms flexible_marker_cross
#print axioms collective_flexible_gram
#print axioms B1_quadratic_positive
#print axioms buildFactor_nonnegative
#print axioms buildFactor_exact_target
#print axioms exact_target_extract
#print axioms source_target_factor_and_extract
#print axioms source_supplied_factor
end CPMarker
