import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.Pi
import Mathlib.Data.Finset.Powerset
import Mathlib.Tactic

open scoped BigOperators
namespace Milo
abbrev V (n : ℕ) := Fin n → ℝ

noncomputable def eval {n : ℕ} (a x : V n) : ℝ := ∑ i, a i*x i

def feasible {n m : ℕ} (a : Fin m → V n) (b : Fin m → ℝ) (x : V n) : Prop :=
  ∀ i, eval (a i) x ≤ b i

def vertex {n m : ℕ} (a : Fin m → V n) (b : Fin m → ℝ) (x : V n) : Prop :=
  feasible a b x ∧ ∀ y z : V n, feasible a b y → feasible a b z →
    (∀ i, y i+z i=2*x i) → y=z

def active {n m : ℕ} (a : Fin m → V n) (b : Fin m → ℝ) (x : V n) (i : Fin m) : Prop :=
  eval (a i) x=b i

theorem eval_add_scale {n : ℕ} (a x v : V n) (t : ℝ) :
    eval a (fun i => x i+t*v i)=eval a x+t*eval a v := by
  unfold eval
  rw [Finset.mul_sum,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  ring

theorem eval_sub {n : ℕ} (a x y : V n) : eval a (x-y)=eval a x-eval a y := by
  unfold eval
  rw [←Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro i _
  change a i*(x i-y i)=_
  ring

theorem eval_left_add {n : ℕ} (a b x : V n) : eval (a+b) x=eval a x+eval b x := by
  unfold eval
  rw [←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  change (a i+b i)*x i=_
  ring

theorem eval_left_smul {n : ℕ} (a x : V n) (r : ℝ) : eval (r • a) x=r*eval a x := by
  unfold eval
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  change (r*a i)*x i=_
  ring

theorem eval_zero_left {n : ℕ} (x : V n) : eval 0 x=0 := by simp [eval]

theorem eval_zero_right {n : ℕ} (a : V n) : eval a 0=0 := by simp [eval]

-- A finite halfspace intersection cannot have a vertex with nonzero direction
-- annihilating all its active normals.
theorem active_separates {n m : ℕ} (a : Fin m → V n) (b : Fin m → ℝ)
    (hm : 0<m) (x v : V n) (hx : vertex a b x)
    (hv : ∀ i, active a b x i → eval (a i) v=0) : v=0 := by
  classical
  let margin : Fin m → ℝ := fun i =>
    if active a b x i then 1 else (b i-eval (a i) x)/(1+|eval (a i) v|)
  have hmargin (i : Fin m) : 0<margin i := by
    unfold margin
    split
    · norm_num
    · rename_i hnot
      have hh : eval (a i) x < b i := lt_of_le_of_ne (hx.1 i) hnot
      exact div_pos (sub_pos.mpr hh) (by positivity)
  let s := Finset.univ.image margin
  have hs : s.Nonempty := ⟨margin ⟨0,hm⟩,Finset.mem_image.mpr ⟨_,Finset.mem_univ _,rfl⟩⟩
  let t := s.min' hs
  have ht : 0<t := by
    obtain ⟨i,_,hi⟩ := Finset.mem_image.mp (Finset.min'_mem s hs)
    change 0 < s.min' hs
    rw [←hi]
    exact hmargin i
  have ht' (i : Fin m) : t≤margin i := Finset.min'_le s _ (Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩)
  have hfeas (r : ℝ) (hr : |r|≤t) : feasible a b (fun i=>x i+r*v i) := by
    intro i
    rw [eval_add_scale]
    by_cases ha : active a b x i
    · rw [hv i ha,mul_zero,add_zero]
      exact hx.1 i
    · have h1 := ht' i
      simp only [margin,ha,if_false] at h1
      rw [le_div_iff₀ (by positivity : 0<1+|eval (a i) v|)] at h1
      have h2 : r*eval (a i) v≤t * |eval (a i) v| := calc
        _ ≤ |r * eval (a i) v| := le_abs_self _
        _ = |r| * |eval (a i) v| := abs_mul _ _
        _ ≤ _ := mul_le_mul_of_nonneg_right hr (abs_nonneg _)
      linarith
  have h1 := hfeas t (by rw [abs_of_pos ht])
  have h2 := hfeas (-t) (by rw [abs_neg,abs_of_pos ht])
  have he := hx.2 _ _ h1 h2 (fun i => by ring)
  funext i
  have hi := congrFun he i
  change x i+t*v i=x i+(-t)*v i at hi
  change v i=0
  have hz : t*v i=0 := by linarith
  exact (mul_eq_zero.mp hz).resolve_left (ne_of_gt ht)

-- Active hyperplanes therefore identify a vertex among all real vectors.
theorem active_equal_unique {n m : ℕ} (a : Fin m → V n) (b : Fin m → ℝ)
    (hm : 0<m) (x y : V n) (hx : vertex a b x)
    (hy : ∀ i, active a b x i → eval (a i) y=b i) : y=x := by
  have hv : ∀ i, active a b x i → eval (a i) (y-x)=0 := by
    intro i hi
    rw [eval_sub,hy i hi]
    unfold active at hi
    rw [hi,sub_self]
  exact sub_eq_zero.mp (active_separates a b hm x (y-x) hx hv)

-- Span of any selected basis of active normals suffices.
theorem eval_span_zero {n : ℕ} (s : Set (V n)) (v : V n)
    (hs : ∀ a∈s, eval a v=0) (a : V n) (ha : a∈Submodule.span ℝ s) :
    eval a v=0 := by
  induction ha using Submodule.span_induction with
  | mem x h => exact hs x h
  | zero => exact eval_zero_left v
  | add x y _ _ hx hy => rw [eval_left_add,hx,hy,add_zero]
  | smul r x _ hx => rw [eval_left_smul,hx,mul_zero]

noncomputable def evalMap {n : ℕ} (t : Finset (V n)) : V n →ₗ[ℝ] (t → ℝ) where
  toFun x a := eval a.val x
  map_add' x y := by
    funext a
    change eval a.val (x+y)=eval a.val x+eval a.val y
    have h := eval_add_scale a.val x y 1
    simpa using h
  map_smul' r x := by
    funext a
    change eval a.val (r • x)=r*eval a.val x
    have h := eval_add_scale a.val 0 x r
    simpa [eval_zero_right] using h

theorem choose_active_basis {n m : ℕ} (a : Fin m → V n) (b : Fin m → ℝ)
    (hm : 0<m) (x : V n) (hx : vertex a b x) :
    ∃ t : Finset (Fin m), t.card=n ∧
      (∀ i∈t, active a b x i) ∧ (∀ y : V n, (∀ i∈t, eval (a i) y=b i) → y=x) := by
  classical
  let S : Set (V n) := {w | ∃ i : Fin m, active a b x i ∧ a i=w}
  obtain ⟨T,hTS,hTc,hspan,_⟩ := Submodule.exists_finset_span_eq_linearIndepOn ℝ S
  have hsep (v : V n) (hv : ∀ w∈T, eval w v=0) : v=0 := by
    apply active_separates a b hm x v hx
    intro i hi
    apply eval_span_zero (↑T : Set (V n)) v hv
    rw [hspan]
    exact Submodule.subset_span ⟨i,hi,rfl⟩
  have hinj : Function.Injective (evalMap T) := by
    intro u v huv
    apply sub_eq_zero.mp
    apply hsep
    intro w hw
    have he := congrFun huv ⟨w,hw⟩
    change eval w u=eval w v at he
    rw [eval_sub,he,sub_self]
  have hlow := LinearMap.finrank_le_finrank_of_injective hinj
  rw [Module.finrank_pi,Module.finrank_pi,Fintype.card_fin,Fintype.card_coe] at hlow
  have hhigh := Submodule.finrank_le (Submodule.span ℝ S)
  rw [Module.finrank_pi,Fintype.card_fin,←hTc] at hhigh
  have hcard : T.card=n := by omega
  have hchoose : ∀ w : T, ∃ i : Fin m, active a b x i ∧ a i=w.val := fun w => hTS w.property
  choose f hf hfa using hchoose
  have hf_inj : Function.Injective f := by
    intro u v h
    apply Subtype.ext
    rw [←hfa u,←hfa v,h]
  let t := Finset.univ.image f
  refine ⟨t,?_,?_,?_⟩
  · rw [Finset.card_image_of_injective _ hf_inj,Finset.card_univ,Fintype.card_coe,hcard]
  · intro i hi
    obtain ⟨w,_,hw⟩ := Finset.mem_image.mp hi
    exact hw ▸ hf w
  · intro y hy
    apply sub_eq_zero.mp
    apply hsep
    intro w hw
    let z : T := ⟨w,hw⟩
    have hh := hy (f z) (Finset.mem_image.mpr ⟨z,Finset.mem_univ _,rfl⟩)
    have ha := hf z
    unfold active at ha
    rw [hfa z] at hh ha
    change eval w y=b (f z) at hh
    change eval w x=b (f z) at ha
    rw [eval_sub,hh,ha,sub_self]

noncomputable def vertexBasis {n m : ℕ} (a : Fin m → V n) (b : Fin m → ℝ)
    (hm : 0<m) (x : {x : V n // vertex a b x}) :
    {t : Finset (Fin m) // t ∈ Finset.univ.powersetCard n} :=
  ⟨Classical.choose (choose_active_basis a b hm x.val x.property),
    Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _,(Classical.choose_spec
      (choose_active_basis a b hm x.val x.property)).1⟩⟩

theorem vertexBasis_injective {n m : ℕ} (a : Fin m → V n) (b : Fin m → ℝ)
    (hm : 0<m) : Function.Injective (vertexBasis a b hm) := by
  intro x y h
  have he := congrArg Subtype.val h
  have hx := Classical.choose_spec (choose_active_basis a b hm x.val x.property)
  have hy := Classical.choose_spec (choose_active_basis a b hm y.val y.property)
  apply Subtype.ext
  symm
  apply hx.2.2
  intro i hi
  change i∈(vertexBasis a b hm x).val at hi
  rw [he] at hi
  exact hy.2.1 i hi

@[reducible] noncomputable def vertexFintype {n m : ℕ} (a : Fin m → V n) (b : Fin m → ℝ)
    (hm : 0<m) : Fintype {x : V n // vertex a b x} :=
  Fintype.ofInjective (vertexBasis a b hm) (vertexBasis_injective a b hm)

theorem vertex_count {n m : ℕ} (a : Fin m → V n) (b : Fin m → ℝ)
    (hm : 0<m) :
    letI := vertexFintype a b hm
    Fintype.card {x : V n // vertex a b x} ≤ m.choose n := by
  letI := vertexFintype a b hm
  have h := Fintype.card_le_of_injective (vertexBasis a b hm) (vertexBasis_injective a b hm)
  simpa using h

-- A block product is the intersection of exactly the lifted block
-- inequalities. Finite coordinate index types need not have equal sizes.
section Product
variable {ι : Type*} [Fintype ι] (d m : ι → ℕ)

abbrev Block := (i : ι) → V (d i)
abbrev BlockRow := Σ i : ι, Fin (m i)

def blockFeasible (a : (i : ι) → Fin (m i) → V (d i))
    (b : (i : ι) → Fin (m i) → ℝ) (x : Block d) : Prop :=
  ∀ i, feasible (a i) (b i) (x i)

noncomputable def liftedEval (a : (i : ι) → Fin (m i) → V (d i))
    (r : BlockRow m) (x : Block d) : ℝ := eval (a r.1 r.2) (x r.1)

omit [Fintype ι] in
theorem block_halfspaces_exact (a : (i : ι) → Fin (m i) → V (d i))
    (b : (i : ι) → Fin (m i) → ℝ) (x : Block d) :
    blockFeasible d m a b x ↔ ∀ r : BlockRow m, liftedEval d m a r x ≤ b r.1 r.2 := by
  constructor
  · intro h r
    exact h r.1 r.2
  · intro h i j
    exact h ⟨i,j⟩

theorem block_row_count : Fintype.card (BlockRow m) = ∑ i, m i := by
  rw [Fintype.card_sigma]
  simp

noncomputable def squaredNorm {n : ℕ} (x : V n) : ℝ := ∑ j, (x j)^2

noncomputable def scaledBlock (x : Block d) (r : ι → ℝ) : Block d :=
  fun i j => r i * x i j

theorem squaredNorm_scale {n : ℕ} (x : V n) (r : ℝ) :
    squaredNorm (fun i => r*x i)=r^2*squaredNorm x := by
  unfold squaredNorm
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring

-- Source's optimally scaled orthogonal product lies in the Euclidean unit ball.
theorem block_unit_containment (x : Block d) (N : ℕ) (hN : 0<N)
    (hd : ∑ i, d i=N) (hx : ∀ i, squaredNorm (x i)≤1) :
    (∑ i, squaredNorm (scaledBlock d x (fun i => Real.sqrt ((d i : ℝ)/N)) i)) ≤ 1 := by
  unfold scaledBlock
  simp_rw [squaredNorm_scale,Real.sq_sqrt (by positivity : 0≤((d _ : ℝ)/N))]
  calc
    _ ≤ ∑ i, (d i : ℝ)/N := Finset.sum_le_sum fun i _ => by
      simpa using mul_le_mul_of_nonneg_left (hx i) (by positivity : 0≤((d i : ℝ)/N))
    _ = 1 := by
      rw [←Finset.sum_div, ←Nat.cast_sum,hd]
      exact div_self (by exact_mod_cast Nat.ne_of_gt hN)

theorem eval_right_smul {n : ℕ} (a x : V n) (r : ℝ) :
    eval a (fun i => r*x i)=r*eval a x := by
  have h := eval_add_scale a 0 x r
  simpa [eval_zero_right] using h

-- Full lifted inequality description of the positively scaled product.
omit [Fintype ι] in
theorem scaled_halfspaces_exact (a : (i : ι) → Fin (m i) → V (d i))
    (b : (i : ι) → Fin (m i) → ℝ) (r : ι → ℝ) (hr : ∀ i, 0<r i)
    (x : Block d) :
    (∃ y : Block d, blockFeasible d m a b y ∧ scaledBlock d y r=x) ↔
    ∀ z : BlockRow m, liftedEval d m a z x≤r z.1*b z.1 z.2 := by
  constructor
  · rintro ⟨y,hy,rfl⟩ z
    unfold liftedEval scaledBlock
    rw [eval_right_smul]
    exact mul_le_mul_of_nonneg_left (hy z.1 z.2) (le_of_lt (hr z.1))
  · intro h
    let y : Block d := fun i j => (1/r i)*x i j
    refine ⟨y,?_,?_⟩
    · intro i j
      change eval (a i j) (fun k => (1/r i)*x i k)≤b i j
      rw [eval_right_smul]
      have h' := h ⟨i,j⟩
      change eval (a i j) (x i)≤r i*b i j at h'
      rw [one_div,mul_comm,←div_eq_mul_inv,div_le_iff₀ (hr i)]
      exact h'.trans_eq (mul_comm _ _)
    · funext i j
      change r i*(1/r i*x i j)=x i j
      field_simp [ne_of_gt (hr i)]

end Product

def convexCombination {n N : ℕ} (v : Fin N → V n) (x : V n) : Prop :=
  ∃ w : Fin N → ℝ, (∀ i, 0≤w i) ∧ (∑ i,w i)=1 ∧
    (∀ j, x j=∑ i,w i*v i j)

noncomputable def direction {n : ℕ} (x : V n) : V n :=
  fun j => x j / Real.sqrt (squaredNorm x)

theorem eval_combination {n N : ℕ} (v : Fin N → V n) (x u : V n)
    (w : Fin N → ℝ) (hx : ∀ j, x j=∑ i,w i*v i j) :
    eval u x=∑ i,w i*eval u (v i) := by
  unfold eval
  simp_rw [hx,Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem eval_direction_self {n : ℕ} (x : V n) (hx : 0<squaredNorm x) :
    eval (direction x) x=Real.sqrt (squaredNorm x) := by
  unfold eval direction
  have h : (∑ j,x j / Real.sqrt (squaredNorm x)*x j) =
      squaredNorm x / Real.sqrt (squaredNorm x) := by
    unfold squaredNorm
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intro j _
    ring
  rw [h]
  have hp := Real.sqrt_pos.mpr hx
  apply (div_eq_iff (ne_of_gt hp)).2
  nlinarith [Real.sq_sqrt (le_of_lt hx)]

-- Every annular direction of a finite convex hull belongs to at least one
-- of the vertex caps. No star-shapedness or origin-in-hull assumption.
theorem annular_direction_cap {n N : ℕ} (v : Fin N → V n) (x : V n)
    (r : ℝ) (hr : 0<r) (hx : convexCombination v x)
    (hR : r≤Real.sqrt (squaredNorm x)) :
    ∃ i, r≤eval (direction x) (v i) := by
  have hpos : 0<squaredNorm x := by
    by_contra! hh
    rw [Real.sqrt_eq_zero_of_nonpos hh] at hR
    linarith
  obtain ⟨w,hw,hw1,hx⟩ := hx
  by_contra! h
  have hN : 0<N := by
    by_contra! hn
    have hN0 : N=0 := by omega
    subst N
    simp at hw1
  have hex : ∃ i, 0<w i := by
    by_contra! hh
    have hs : (∑ i,w i)≤0 := Finset.sum_nonpos fun i _ => hh i
    linarith
  obtain ⟨i,hi⟩ := hex
  have hlt : (∑ i,w i*eval (direction x) (v i)) < ∑ i,w i*r := by
    apply Finset.sum_lt_sum
    · intro j _
      exact mul_le_mul_of_nonneg_left (le_of_lt (h j)) (hw j)
    · exact ⟨i,Finset.mem_univ _,mul_lt_mul_of_pos_left (h i) hi⟩
  rw [←Finset.sum_mul,hw1,one_mul,←eval_combination v x (direction x) w hx,
    eval_direction_self x hpos] at hlt
  linarith

end Milo

#print axioms Milo.eval_add_scale
#print axioms Milo.eval_sub
#print axioms Milo.eval_left_add
#print axioms Milo.eval_left_smul
#print axioms Milo.eval_zero_left
#print axioms Milo.eval_zero_right
#print axioms Milo.active_separates
#print axioms Milo.active_equal_unique
#print axioms Milo.eval_span_zero
#print axioms Milo.choose_active_basis
#print axioms Milo.vertexBasis_injective
#print axioms Milo.vertex_count
#print axioms Milo.block_halfspaces_exact
#print axioms Milo.block_row_count
#print axioms Milo.squaredNorm_scale
#print axioms Milo.block_unit_containment
#print axioms Milo.eval_right_smul
#print axioms Milo.scaled_halfspaces_exact
#print axioms Milo.eval_combination
#print axioms Milo.eval_direction_self
#print axioms Milo.annular_direction_cap
