module
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.Combinatorics.SimpleGraph.Basic
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.FieldSimp
@[expose] public section
open scoped BigOperators Matrix
namespace HadamardCut
variable {F : Type*} [Field F]

def pure {I J : Type*} (a : I → F) (b : J → F) : I × J → F :=
  fun p => a p.1 * b p.2

def lineEq {I : Type*} (a b : I → F) : Prop :=
  ∃ c : F, c ≠ 0 ∧ b = c • a

theorem lineEq_refl {I : Type*} (a : I → F) : lineEq a a :=
  ⟨1, one_ne_zero, by simp⟩

theorem lineEq_symm {I : Type*} {a b : I → F} (h : lineEq a b) : lineEq b a := by
  obtain ⟨c,hc,rfl⟩ := h
  exact ⟨c⁻¹, inv_ne_zero hc, by rw [smul_smul, inv_mul_cancel₀ hc, one_smul]⟩

theorem lineEq_trans {I : Type*} {a b c : I → F}
    (h : lineEq a b) (g : lineEq b c) : lineEq a c := by
  obtain ⟨r,hr,rfl⟩ := h
  obtain ⟨s,hs,rfl⟩ := g
  exact ⟨s*r, mul_ne_zero hs hr, by rw [smul_smul]⟩

theorem line_of_minors {I : Type*} {a b : I → F}
    (ha : a ≠ 0) (hb : b ≠ 0)
    (hm : ∀ i j, a i * b j = a j * b i) : lineEq a b := by
  classical
  have hex : ∃ i, a i ≠ 0 := by
    by_contra! hn
    apply ha
    funext i
    exact hn i
  obtain ⟨i,hi⟩ := hex
  have hq : b = (b i / a i) • a := by
    funext j
    change b j = b i / a i * a j
    field_simp
    simpa [mul_comm] using hm i j
  refine ⟨b i / a i, ?_, hq⟩
  intro h
  apply hb
  rw [hq, h, zero_smul]

theorem pure_sum_line {I J : Type*}
    {a a' : I → F} {b b' : J → F}
    (ha : a ≠ 0) (ha' : a' ≠ 0) (hb : b ≠ 0) (hb' : b' ≠ 0)
    (h : ∃ (c : I → F) (d : J → F), pure a b + pure a' b' = pure c d) :
    lineEq a a' ∨ lineEq b b' := by
  classical
  obtain ⟨c,d,hcd⟩ := h
  by_cases hAA : ∀ i i', a i * a' i' = a i' * a' i
  · exact Or.inl (line_of_minors ha ha' hAA)
  · push Not at hAA
    obtain ⟨i,i',hi⟩ := hAA
    right
    apply line_of_minors hb hb'
    intro j j'
    have H (x : I) (y : J) :
        a x * b y + a' x * b' y = c x * d y := congrFun hcd (x,y)
    have hh :
      (a i * a' i' - a i' * a' i) * (b j * b' j' - b j' * b' j) = 0 := by
      calc
        _ = (a i * b j + a' i * b' j) * (a i' * b j' + a' i' * b' j') -
              (a i * b j' + a' i * b' j') * (a i' * b j + a' i' * b' j) := by ring
        _ = 0 := by rw [H,H,H,H]; ring
    exact sub_eq_zero.mp ((mul_eq_zero.mp hh).resolve_left (sub_ne_zero.mpr hi))

theorem pure_ne_zero_left {I J : Type*} {a : I → F} {b : J → F}
    (h : pure a b ≠ 0) : a ≠ 0 := by
  intro ha
  apply h
  funext p
  simp [pure, ha]

theorem pure_ne_zero_right {I J : Type*} {a : I → F} {b : J → F}
    (h : pure a b ≠ 0) : b ≠ 0 := by
  intro hb
  apply h
  funext p
  simp [pure, hb]

def leftMap {I J : Type*} (a : I → F) : (J → F) →ₗ[F] (I × J → F) where
  toFun := pure a
  map_add' x y := by ext p; simp [pure, mul_add]
  map_smul' r x := by ext p; simp [pure]; ring

def rightMap {I J : Type*} (b : J → F) : (I → F) →ₗ[F] (I × J → F) where
  toFun := fun a => pure a b
  map_add' x y := by ext p; simp [pure, add_mul]
  map_smul' r x := by ext p; simp [pure]; ring

-- If an independent family of pure tensors has the same first line,
-- its cardinality cannot exceed the dimension of the second factor.
theorem first_line_card {V I J : Type*} [Fintype V] [Fintype J]
    (a : V → I → F) (b : V → J → F) (a₀ : I → F)
    (hli : LinearIndependent F (fun v => pure (a v) (b v)))
    (hline : ∀ v, lineEq a₀ (a v)) :
    Fintype.card V ≤ Fintype.card J := by
  classical
  choose c hc heq using hline
  have hli' : LinearIndependent F (fun v => c v • b v) := by
    rw [Fintype.linearIndependent_iff] at hli ⊢
    intro g hg
    apply hli g
    have hm := congrArg (leftMap a₀) hg
    simp only [map_sum, map_smul, map_zero] at hm
    convert hm using 1
    apply Finset.sum_congr rfl
    intro v _
    rw [heq v]
    funext p
    change g v * ((c v * a₀ p.1) * b v p.2) = g v * (c v * (a₀ p.1 * b v p.2))
    ring
  simpa [Module.finrank_fintype_fun_eq_card] using hli'.fintype_card_le_finrank

theorem second_line_card {V I J : Type*} [Fintype V] [Fintype I]
    (a : V → I → F) (b : V → J → F) (b₀ : J → F)
    (hli : LinearIndependent F (fun v => pure (a v) (b v)))
    (hline : ∀ v, lineEq b₀ (b v)) :
    Fintype.card V ≤ Fintype.card I := by
  classical
  choose c hc heq using hline
  have hli' : LinearIndependent F (fun v => c v • a v) := by
    rw [Fintype.linearIndependent_iff] at hli ⊢
    intro g hg
    apply hli g
    have hm := congrArg (rightMap b₀) hg
    simp only [map_sum, map_smul, map_zero] at hm
    convert hm using 1
    apply Finset.sum_congr rfl
    intro v _
    rw [heq v]
    funext p
    change g v * (a v p.1 * (c v * b₀ p.2)) = g v * (c v * (a v p.1 * b₀ p.2))
    ring
  simpa [Module.finrank_fintype_fun_eq_card] using hli'.fintype_card_le_finrank

def MatchingCut {V : Type*} (G : SimpleGraph V) : Prop :=
  ∃ S : Set V, S.Nonempty ∧ Sᶜ.Nonempty ∧
    ∀ i j l, G.Adj i j → G.Adj i l →
      (i ∈ S ↔ j ∉ S) → (i ∈ S ↔ l ∉ S) → j = l

theorem independent_pure_matchingCut {V J : Type*} [Fintype V] [Nonempty V]
    [Fintype J] (G : SimpleGraph V)
    (a : V → Fin 2 → F) (b : V → J → F)
    (hcard : Fintype.card J < Fintype.card V)
    (hli : LinearIndependent F (fun v => pure (a v) (b v)))
    (hedge : ∀ i j, G.Adj i j → ∃ (c : Fin 2 → F) (d : J → F),
      pure (a i) (b i) + pure (a j) (b j) = pure c d) :
    MatchingCut G := by
  classical
  let v₀ : V := Classical.choice inferInstance
  let S : Set V := {v | lineEq (a v₀) (a v)}
  have hS : S.Nonempty := ⟨v₀, lineEq_refl _⟩
  have hSc : Sᶜ.Nonempty := by
    by_contra! hnone
    have hall : ∀ v, lineEq (a v₀) (a v) := by
      intro v
      by_contra hn
      have hv : v ∈ Sᶜ := hn
      rw [hnone] at hv
      exact hv
    exact (not_le_of_gt hcard) (first_line_card a b (a v₀) hli hall)
  refine ⟨S,hS,hSc,?_⟩
  intro i j l hij hil hcj hcl
  have hneq {v w : V} (hc : v ∈ S ↔ w ∉ S) : ¬lineEq (a v) (a w) := by
    intro h
    by_cases hv : v ∈ S
    · exact (hc.mp hv) (lineEq_trans hv h)
    · have hw : w ∈ S := by
        by_contra hn; exact hv (hc.mpr hn)
      exact hv (lineEq_trans hw (lineEq_symm h))
  have hbj : lineEq (b i) (b j) :=
    (pure_sum_line (pure_ne_zero_left (hli.ne_zero i))
      (pure_ne_zero_left (hli.ne_zero j)) (pure_ne_zero_right (hli.ne_zero i))
      (pure_ne_zero_right (hli.ne_zero j)) (hedge i j hij)).resolve_left (hneq hcj)
  have hbl : lineEq (b i) (b l) :=
    (pure_sum_line (pure_ne_zero_left (hli.ne_zero i))
      (pure_ne_zero_left (hli.ne_zero l)) (pure_ne_zero_right (hli.ne_zero i))
      (pure_ne_zero_right (hli.ne_zero l)) (hedge i l hil)).resolve_left (hneq hcl)
  by_contra hjl
  let T : Finset V := Finset.univ.filter (fun v => lineEq (b i) (b v))
  have htli : LinearIndependent F (fun v : T => pure (a v) (b v)) :=
    hli.comp Subtype.val Subtype.val_injective
  have htcard : Fintype.card T ≤ 2 := by
    have hh := second_line_card (fun v : T => a v) (fun v : T => b v)
      (b i) htli (by intro v; exact (Finset.mem_filter.mp v.property).2)
    simpa using hh
  have htcard' : T.card ≤ 2 := by simpa using htcard
  have hsub : ({i,j,l} : Finset V) ⊆ T := by
    intro v hv
    simp only [Finset.mem_insert, Finset.mem_singleton] at hv
    simp only [T, Finset.mem_filter, Finset.mem_univ, true_and]
    rcases hv with rfl | rfl | rfl
    · exact lineEq_refl _
    · exact hbj
    · exact hbl
  have hcard3 : ({i,j,l} : Finset V).card = 3 := by
    have hijne := G.ne_of_adj hij
    have hilne := G.ne_of_adj hil
    simp [hijne,hilne,hjl]
  have hle := Finset.card_le_card hsub
  omega

/-- A rank-bounded matrix admits padded ordinary bilinear feature factors. -/
theorem rank_factor {M N : Type*} [Fintype M] [Fintype N]
    (A : Matrix M N F) (k : ℕ) (hk : A.rank ≤ k) :
    ∃ (x : M → Fin k → F) (y : N → Fin k → F), ∀ i j,
      A i j = ∑ q, x i q * y j q := by
  classical
  let C := Submodule.span F (Set.range A.col)
  have hdim : Module.finrank F C = A.rank := A.rank_eq_finrank_span_cols.symm
  let B := Module.finBasisOfFinrankEq F C hdim
  let col (j : N) : C := ⟨A.col j, Submodule.subset_span ⟨j,rfl⟩⟩
  have hc (i : M) (j : N) :
      A i j = ∑ q : Fin A.rank, ((B q : C) : M → F) i * B.repr (col j) q := by
    have hh := B.sum_repr (col j)
    apply_fun (fun c : C => (c : M → F) i) at hh
    simpa only [Submodule.coe_sum, Submodule.coe_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, col, Matrix.col_apply, mul_comm] using hh.symm
  obtain ⟨d,hd⟩ : ∃ d, k = A.rank+d := ⟨k-A.rank, by omega⟩
  subst k
  refine ⟨fun i => Fin.addCases (fun q => ((B q : C) : M → F) i) (fun _ => 0),
    fun j => Fin.addCases (fun q => B.repr (col j) q) (fun _ => 0), ?_⟩
  intro i j
  simpa [Fin.sum_univ_add] using hc i j

/-- Pairing products equal the coordinate tensor-feature pairing. -/
theorem pure_pairing {I J : Type*} [Fintype I] [Fintype J]
    (a c : I → F) (b d : J → F) :
    (∑ i, a i*c i)*(∑ j, b j*d j) =
      ∑ p : I × J, pure a b p * pure c d p := by
  rw [Finset.sum_mul, Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  simp only [pure]
  ring

theorem dual_identity_features {P : Type*} [Fintype P] [DecidableEq P]
    (z w : P → P → F)
    (h : ∀ i j, ∑ p, z i p * w j p = if i=j then 1 else 0) :
    LinearIndependent F z ∧ Function.Injective (fun x : P → F => fun j => ∑ p, x p * w j p) := by
  classical
  let Z : Matrix P P F := fun i p => z i p
  let W : Matrix P P F := fun p j => w j p
  have hZW : Z*W = 1 := by
    ext i j
    simpa [Z,W, Matrix.mul_apply, Matrix.one_apply] using h i j
  have hWZ : W*Z = 1 := mul_eq_one_comm.mp hZW
  have hz : Function.Injective Z.vecMul := by
    intro x y he
    have hh := congrArg (fun a => a ᵥ* W) he
    simpa [Matrix.vecMul_vecMul,hZW] using hh
  have hw : Function.Injective W.vecMul := by
    intro x y he
    have hh := congrArg (fun a => a ᵥ* Z) he
    simpa [Matrix.vecMul_vecMul,hWZ] using hh
  exact ⟨(Matrix.vecMul_injective_iff.mp hz), hw⟩

/-- Canonical rectangular target, with graph vertices injected into the 2k identity
coordinates and one row for every supplied edge. -/
def target {V E P : Type*} [DecidableEq P] (v : V ↪ P)
    (u t : E → V) : Matrix (P ⊕ E) P F :=
  fun row col => Sum.elim (fun i => if i=col then 1 else 0)
    (fun e => (if v (u e)=col then 1 else 0)+(if v (t e)=col then 1 else 0)) row

theorem target_rank_two_sound {V E : Type*} [Fintype V] [Nonempty V] [Fintype E]
    (G : SimpleGraph V) (k : ℕ) (v : V ↪ (Fin 2 × Fin k))
    (u t : E → V)
    (hcard : k < Fintype.card V)
    (hedge : ∀ i j, G.Adj i j → ∃ e, u e=i ∧ t e=j ∨ u e=j ∧ t e=i)
    (D A : Matrix ((Fin 2 × Fin k) ⊕ E) (Fin 2 × Fin k) F)
    (hD : D.rank ≤ 2) (hA : A.rank ≤ k)
    (hprod : ∀ i j, D i j * A i j = target v u t i j) :
    MatchingCut G := by
  classical
  obtain ⟨x,y,hx⟩ := rank_factor D 2 hD
  obtain ⟨a,b,ha⟩ := rank_factor A k hA
  let z (i : (Fin 2 × Fin k) ⊕ E) := pure (x i) (a i)
  let w (j : Fin 2 × Fin k) := pure (y j) (b j)
  have hpair (i : (Fin 2 × Fin k) ⊕ E) (j : Fin 2 × Fin k) :
      ∑ p, z i p * w j p = target v u t i j := by
    rw [← hprod i j,hx i j,ha i j]
    exact (pure_pairing (x i) (y j) (a i) (b j)).symm
  obtain ⟨hli,hinj⟩ := dual_identity_features (fun i => z (Sum.inl i)) w
    (by intro i j; exact hpair (Sum.inl i) j)
  have hsum (e : E) : z (Sum.inr e) = z (Sum.inl (v (u e))) + z (Sum.inl (v (t e))) := by
    apply hinj
    funext j
    change (∑ p, z (Sum.inr e) p * w j p) = ∑ p, (z (Sum.inl (v (u e))) + z (Sum.inl (v (t e)))) p * w j p
    rw [hpair]
    simp only [Pi.add_apply, add_mul, Finset.sum_add_distrib]
    rw [hpair,hpair]
    rfl
  apply independent_pure_matchingCut G (fun i => x (Sum.inl (v i)))
    (fun i => a (Sum.inl (v i)))
  · simpa using hcard
  · exact hli.comp v v.injective
  · intro i j hij
    obtain ⟨e,he⟩ := hedge i j hij
    refine ⟨x (Sum.inr e), a (Sum.inr e), ?_⟩
    rcases he with ⟨hu,ht⟩ | ⟨hu,ht⟩
    · simpa [z,hu,ht] using (hsum e).symm
    · simpa [z,hu,ht,add_comm] using (hsum e).symm

/-- Label both sides injectively into k labels and align each crossing pair
using a permutation of these labels. -/
theorem cut_product_embedding {V : Type*} [Fintype V]
    (G : SimpleGraph V) (k : ℕ) (hcard : Fintype.card V = k+1)
    (hcut : MatchingCut G) :
    ∃ pos : V ↪ (Fin 2 × Fin k), ∀ i j, G.Adj i j →
      (pos i).1 = (pos j).1 ∨ (pos i).2 = (pos j).2 := by
  classical
  obtain ⟨S,hS,hSc,hmatch⟩ := hcut
  let L := {i : V // i ∈ S}
  let R := {i : V // i ∉ S}
  obtain ⟨i₀,hi₀⟩ := hS
  obtain ⟨j₀,hj₀⟩ := hSc
  have hl : Fintype.card L ≤ k := by
    have h := Fintype.card_subtype_lt (x := j₀) hj₀
    change Fintype.card L < Fintype.card V at h
    omega
  have hr : Fintype.card R ≤ k := by
    have h := Fintype.card_subtype_lt (p := fun i : V => i ∉ S) (x := i₀) (not_not_intro hi₀)
    change Fintype.card R < Fintype.card V at h
    omega
  obtain ⟨f⟩ : Nonempty (L ↪ Fin k) := Function.Embedding.nonempty_of_card_le (by simpa using hl)
  obtain ⟨g⟩ : Nonempty (R ↪ Fin k) := Function.Embedding.nonempty_of_card_le (by simpa using hr)
  let C := {p : L × R // G.Adj p.1.val p.2.val}
  let fC : C → Fin k := fun p => f p.val.1
  let gC : C → Fin k := fun p => g p.val.2
  have hf : Function.Injective fC := by
    intro p q he
    have he' : p.val.1 = q.val.1 := f.injective he
    have hr' : p.val.2 = q.val.2 := by
      apply Subtype.ext
      apply hmatch p.val.1.val p.val.2.val q.val.2.val p.property
      · simpa [← he'] using q.property
      · simp [p.val.1.property, p.val.2.property]
      · simp [p.val.1.property, q.val.2.property]
    exact Subtype.ext (Prod.ext he' hr')
  have hg : Function.Injective gC := by
    intro p q he
    have he' : p.val.2 = q.val.2 := g.injective he
    have hl' : p.val.1 = q.val.1 := by
      apply Subtype.ext
      apply hmatch p.val.2.val p.val.1.val q.val.1.val p.property.symm
      · simpa [← he'] using q.property.symm
      · simp [p.val.2.property, p.val.1.property]
      · simp [p.val.2.property, q.val.1.property]
    exact Subtype.ext (Prod.ext hl' he')
  obtain ⟨σ,hσ⟩ := Equiv.Perm.exists_extending_pair gC fC hg hf
  let pos : V → Fin 2 × Fin k := fun i =>
    if hi : i ∈ S then (0,f ⟨i,hi⟩) else (1,σ (g ⟨i,hi⟩))
  have hposinj : Function.Injective pos := by
    intro i j he
    by_cases hi : i ∈ S <;> by_cases hj : j ∈ S
    · simp [pos,hi,hj] at he
      exact congrArg Subtype.val he
    · have h := congrArg Prod.fst he
      simp [pos,hi,hj] at h
    · have h := congrArg Prod.fst he
      simp [pos,hi,hj] at h
    · simp [pos,hi,hj] at he
      exact congrArg Subtype.val he
  refine ⟨⟨pos,hposinj⟩,?_⟩
  intro i j hij
  change (pos i).1 = (pos j).1 ∨ (pos i).2 = (pos j).2
  by_cases hi : i ∈ S <;> by_cases hj : j ∈ S
  · left; simp [pos,hi,hj]
  · right
    have h := hσ (⟨(⟨i,hi⟩,⟨j,hj⟩),hij⟩ : C)
    simpa [pos,hi,hj,gC,fC] using h.symm
  · right
    have h := hσ (⟨(⟨j,hj⟩,⟨i,hi⟩),hij.symm⟩ : C)
    simpa [pos,hi,hj,gC,fC] using h
  · left; simp [pos,hi,hj]

def unitVec {I : Type*} [DecidableEq I] (i : I) : I → F :=
  fun j => if i=j then 1 else 0

theorem pure_unit {I J : Type*} [DecidableEq I] [DecidableEq J]
    (p : I × J) :
    pure (unitVec p.1 : I → F) (unitVec p.2 : J → F) = unitVec p := by
  funext q
  by_cases h₁ : p.1=q.1 <;> by_cases h₂ : p.2=q.2 <;>
    simp [pure,unitVec,h₁,h₂,Prod.ext_iff]

def IsBinary {I : Type*} (x : I → F) : Prop := ∀ i, x i = 0 ∨ x i = 1

theorem unit_binary {I : Type*} [DecidableEq I] (i : I) :
    IsBinary (unitVec i : I → F) := by
  intro j
  by_cases h : i=j <;> simp [unitVec,h]

theorem sum_unit_binary {I : Type*} [DecidableEq I] {i j : I} (h : i≠j) :
    IsBinary ((unitVec i : I → F)+unitVec j) := by
  intro p
  by_cases hi : i=p <;> by_cases hj : j=p
  · exact False.elim (h (hi.trans hj.symm))
  · simp [unitVec,hi,hj]
  · simp [unitVec,hi,hj]
  · simp [unitVec,hi,hj]

theorem unit_sum_pure {I J : Type*} [DecidableEq I] [DecidableEq J]
    (p q : I × J) (hpq : p ≠ q) (h : p.1=q.1 ∨ p.2=q.2) :
    ∃ (a : I → F) (b : J → F), IsBinary a ∧ IsBinary b ∧
      pure a b = unitVec p + unitVec q := by
  rcases h with h | h
  · have h' : p.2 ≠ q.2 := fun hh => hpq (Prod.ext h hh)
    refine ⟨unitVec p.1, unitVec p.2 + unitVec q.2, unit_binary _, sum_unit_binary h', ?_⟩
    rw [← pure_unit p, ← pure_unit q]
    funext r
    simp only [pure, Pi.add_apply, ← h]
    ring
  · have h' : p.1 ≠ q.1 := fun hh => hpq (Prod.ext hh h)
    refine ⟨unitVec p.1 + unitVec q.1, unitVec p.2, sum_unit_binary h', unit_binary _, ?_⟩
    rw [← pure_unit p, ← pure_unit q]
    funext r
    simp only [pure, Pi.add_apply, ← h]
    ring

/-- Exact binary pure features of all rows, with a common permutation of
the full product basis on the identity block. -/
theorem cut_binary_features {V E : Type*} [Fintype V]
    (G : SimpleGraph V) (k : ℕ) (v : V ↪ (Fin 2 × Fin k))
    (u t : E → V) (hcard : Fintype.card V = k+1)
    (hedge : ∀ e, G.Adj (u e) (t e)) (hc : MatchingCut G) :
    ∃ (τ : Equiv.Perm (Fin 2 × Fin k))
      (x : ((Fin 2 × Fin k) ⊕ E) → Fin 2 → F)
      (a : ((Fin 2 × Fin k) ⊕ E) → Fin k → F),
      (∀ i, IsBinary (x i) ∧ IsBinary (a i)) ∧
      (∀ i, x (Sum.inl i) = unitVec (τ i).1 ∧ a (Sum.inl i) = unitVec (τ i).2) ∧
      (∀ e, pure (x (Sum.inr e)) (a (Sum.inr e)) =
        unitVec (τ (v (u e))) + unitVec (τ (v (t e)))) := by
  classical
  obtain ⟨pos,hpos⟩ := cut_product_embedding G k hcard hc
  obtain ⟨τ,hτ⟩ := Equiv.Perm.exists_extending_pair v pos v.injective pos.injective
  have hp (e : E) : τ (v (u e)) ≠ τ (v (t e)) :=
    fun h => (G.ne_of_adj (hedge e)) (v.injective (τ.injective h))
  have hshare (e : E) : (τ (v (u e))).1=(τ (v (t e))).1 ∨
      (τ (v (u e))).2=(τ (v (t e))).2 := by
    simpa only [hτ] using hpos (u e) (t e) (hedge e)
  choose xe ae hxb hab heq using fun e => unit_sum_pure (F := F) (τ (v (u e))) (τ (v (t e))) (hp e) (hshare e)
  refine ⟨τ, Sum.elim (fun i => unitVec (τ i).1) xe,
    Sum.elim (fun i => unitVec (τ i).2) ae, ?_, ?_, ?_⟩
  · intro i
    cases i with
    | inl i => exact ⟨unit_binary _,unit_binary _⟩
    | inr e => exact ⟨hxb e, hab e⟩
  · intro i; exact ⟨rfl,rfl⟩
  · intro e; exact heq e

theorem pair_unit {I : Type*} [Fintype I] [DecidableEq I]
    (x : I → F) (j : I) : ∑ i, x i * unitVec j i = x j := by
  classical
  simp [unitVec, mul_ite]

theorem row_feature_target {V E : Type*} (k : ℕ) (v : V ↪ (Fin 2 × Fin k))
    (u t : E → V) (τ : Equiv.Perm (Fin 2 × Fin k))
    (x : ((Fin 2 × Fin k) ⊕ E) → Fin 2 → F)
    (a : ((Fin 2 × Fin k) ⊕ E) → Fin k → F)
    (hbase : ∀ i, x (Sum.inl i) = unitVec (τ i).1 ∧ a (Sum.inl i) = unitVec (τ i).2)
    (hedge : ∀ e, pure (x (Sum.inr e)) (a (Sum.inr e)) =
      unitVec (τ (v (u e))) + unitVec (τ (v (t e)))) :
    ∀ i j, pure (x i) (a i) (τ j) = target v u t i j := by
  intro i j
  cases i with
  | inl i =>
    rw [(hbase i).1,(hbase i).2, pure_unit (τ i)]
    simp [target,unitVec]
  | inr e =>
    rw [hedge e]
    simp [target,unitVec]

/-- Actual rank-two rectangular factorization equivalence for the displayed
canonical matrix; here the rank bounds are the source's upper-bound convention. -/
theorem target_rank_two_iff {V E : Type*} [Fintype V] [Nonempty V] [Fintype E]
    (G : SimpleGraph V) (k : ℕ) (v : V ↪ (Fin 2 × Fin k))
    (u t : E → V) (hcard : Fintype.card V = k+1)
    (hedge : ∀ i j, G.Adj i j → ∃ e, u e=i ∧ t e=j ∨ u e=j ∧ t e=i)
    (hedge' : ∀ e, G.Adj (u e) (t e)) :
    MatchingCut G ↔
    ∃ (D A : Matrix ((Fin 2 × Fin k) ⊕ E) (Fin 2 × Fin k) F),
      D.rank ≤ 2 ∧ A.rank ≤ k ∧ ∀ i j, D i j * A i j = target v u t i j := by
  classical
  constructor
  · intro hc
    obtain ⟨τ,x,a,hbin,hbase,hee⟩ := cut_binary_features (F := F) G k v u t hcard hedge' hc
    let X : Matrix ((Fin 2 × Fin k) ⊕ E) (Fin 2) F := x
    let A : Matrix ((Fin 2 × Fin k) ⊕ E) (Fin k) F := a
    let Y : Matrix (Fin 2 × Fin k) (Fin 2) F := fun j => unitVec (τ j).1
    let B : Matrix (Fin 2 × Fin k) (Fin k) F := fun j => unitVec (τ j).2
    refine ⟨X*Yᵀ,A*Bᵀ,?_,?_,?_⟩
    · exact (Matrix.rank_mul_le_left _ _).trans (by simpa using Matrix.rank_le_card_width X)
    · exact (Matrix.rank_mul_le_left _ _).trans (by simpa using Matrix.rank_le_card_width A)
    · intro i j
      change (∑ q, x i q * unitVec (τ j).1 q) * (∑ q, a i q * unitVec (τ j).2 q) =
        target v u t i j
      rw [pair_unit,pair_unit]
      exact row_feature_target k v u t τ x a hbase hee i j
  · rintro ⟨D,A,hD,hA,hp⟩
    exact target_rank_two_sound G k v u t (by omega) hedge D A hD hA hp

theorem hadamard_rank_le {M N : Type*} [Fintype M] [Fintype N]
    (D A : Matrix M N F) :
    Matrix.rank (fun i j => D i j*A i j) ≤ D.rank*A.rank := by
  classical
  obtain ⟨x,y,hx⟩ := rank_factor D D.rank le_rfl
  obtain ⟨a,b,ha⟩ := rank_factor A A.rank le_rfl
  let Z : Matrix M (Fin D.rank × Fin A.rank) F := fun i => pure (x i) (a i)
  let W : Matrix N (Fin D.rank × Fin A.rank) F := fun j => pure (y j) (b j)
  have h : ((fun i j => D i j*A i j) : Matrix M N F) = Z*Wᵀ := by
    ext i j
    rw [hx,ha]
    exact pure_pairing (x i) (y j) (a i) (b j)
  rw [h]
  exact (Matrix.rank_mul_le_left _ _).trans (by simpa using Matrix.rank_le_card_width Z)

theorem target_rank_exact {V E : Type*} [Fintype E] (k : ℕ)
    (v : V ↪ (Fin 2 × Fin k)) (u t : E → V) :
    (target (F:=F) v u t).rank = 2*k := by
  classical
  let H : Matrix ((Fin 2 × Fin k) ⊕ E) (Fin 2 × Fin k) F := target v u t
  have hup : H.rank ≤ 2*k := by simpa using Matrix.rank_le_card_width H
  have hsub : H.submatrix Sum.inl id = 1 := by
    ext i j
    simp [H,target,Matrix.one_apply]
  have hlo := Matrix.rank_submatrix_le H Sum.inl id
  rw [hsub,Matrix.rank_one] at hlo
  have hlo' : 2*k ≤ H.rank := by simpa using hlo
  exact le_antisymm hup hlo'

theorem saturated_ranks {M N : Type*} [Fintype M] [Fintype N]
    (D A : Matrix M N F) (k : ℕ) (hk : 0<k)
    (hD : D.rank ≤ 2) (hA : A.rank ≤ k)
    (hprod : Matrix.rank (fun i j => D i j*A i j) = 2*k) :
    D.rank=2 ∧ A.rank=k := by
  have h := hadamard_rank_le D A
  rw [hprod] at h
  constructor
  · by_contra hd
    have hd' : D.rank ≤ 1 := by omega
    have h' := Nat.mul_le_mul hd' hA
    omega
  · by_contra ha
    have ha' : A.rank < k := by omega
    have h' := Nat.mul_le_mul_right 2 ha'.le
    have hm := Nat.mul_le_mul_right A.rank hD
    omega

theorem target_exact_ranks_iff {V E : Type*} [Fintype V] [Nonempty V] [Fintype E]
    (G : SimpleGraph V) (k : ℕ) (hk : 0<k) (v : V ↪ (Fin 2 × Fin k))
    (u t : E → V) (hcard : Fintype.card V = k+1)
    (hedge : ∀ i j, G.Adj i j → ∃ e, u e=i ∧ t e=j ∨ u e=j ∧ t e=i)
    (hedge' : ∀ e, G.Adj (u e) (t e)) :
    MatchingCut G ↔
    ∃ (D A : Matrix ((Fin 2 × Fin k) ⊕ E) (Fin 2 × Fin k) F),
      D.rank = 2 ∧ A.rank = k ∧ ∀ i j, D i j * A i j = target v u t i j := by
  classical
  rw [target_rank_two_iff (F:=F) G k v u t hcard hedge hedge']
  constructor
  · rintro ⟨D,A,hD,hA,hp⟩
    have hmat : ((fun i j => D i j*A i j) :
        Matrix ((Fin 2 × Fin k) ⊕ E) (Fin 2 × Fin k) F) = target v u t := by ext i j; exact hp i j
    have h := saturated_ranks D A k hk hD hA (by rw [hmat,target_rank_exact])
    exact ⟨D,A,h.1,h.2,hp⟩
  · rintro ⟨D,A,hD,hA,hp⟩
    exact ⟨D,A,hD.le,hA.le,hp⟩

/-- Square Gram target used for the completely positive input promise. -/
def gramTarget {V E P : Type*} [DecidableEq P] [Fintype P] (v : V ↪ P)
    (u t : E → V) : Matrix (P ⊕ E) (P ⊕ E) F := target v u t * (target v u t)ᵀ

theorem gram_restrict {V E P : Type*} [DecidableEq P] [Fintype P]
    (v : V ↪ P) (u t : E → V) :
    (gramTarget (F:=F) v u t).submatrix id Sum.inl = target v u t := by
  ext i j
  change (∑ q, target v u t i q * unitVec j q) = target v u t i j
  exact pair_unit _ _

theorem gram_rank_exact {V E : Type*} [Fintype E] (k : ℕ)
    (v : V ↪ (Fin 2 × Fin k)) (u t : E → V) :
    (gramTarget (F:=F) v u t).rank = 2*k := by
  classical
  have hlo := Matrix.rank_submatrix_le (gramTarget (F:=F) v u t) id Sum.inl
  rw [gram_restrict,target_rank_exact] at hlo
  have hup := Matrix.rank_mul_le_left (target (F:=F) v u t) (target v u t)ᵀ
  rw [target_rank_exact] at hup
  exact le_antisymm hup hlo

theorem gram_rank_two_sound {V E : Type*} [Fintype V] [Nonempty V] [Fintype E]
    (G : SimpleGraph V) (k : ℕ) (v : V ↪ (Fin 2 × Fin k))
    (u t : E → V) (hcard : k < Fintype.card V)
    (hedge : ∀ i j, G.Adj i j → ∃ e, u e=i ∧ t e=j ∨ u e=j ∧ t e=i)
    (D A : Matrix ((Fin 2 × Fin k) ⊕ E) ((Fin 2 × Fin k) ⊕ E) F)
    (hD : D.rank ≤ 2) (hA : A.rank ≤ k)
    (hprod : ∀ i j, D i j * A i j = gramTarget v u t i j) :
    MatchingCut G := by
  classical
  apply target_rank_two_sound G k v u t hcard hedge
    (D.submatrix id Sum.inl) (A.submatrix id Sum.inl)
    ((Matrix.rank_submatrix_le D id Sum.inl).trans hD)
    ((Matrix.rank_submatrix_le A id Sum.inl).trans hA)
  intro i j
  change D i (Sum.inl j) * A i (Sum.inl j) = target v u t i j
  rw [hprod]
  exact congrFun (congrFun (gram_restrict v u t) i) j

theorem cut_binary_gram {V E : Type*} [Fintype V] [Fintype E]
    (G : SimpleGraph V) (k : ℕ) (hk : 0<k) (v : V ↪ (Fin 2 × Fin k))
    (u t : E → V) (hcard : Fintype.card V = k+1)
    (hedge : ∀ e, G.Adj (u e) (t e)) (hc : MatchingCut G) :
    ∃ (X : Matrix ((Fin 2 × Fin k) ⊕ E) (Fin 2) F)
      (U : Matrix ((Fin 2 × Fin k) ⊕ E) (Fin k) F),
      (∀ i, IsBinary (X i) ∧ IsBinary (U i)) ∧
      (X*Xᵀ).rank=2 ∧ (U*Uᵀ).rank=k ∧
      ∀ i j, (X*Xᵀ) i j * (U*Uᵀ) i j = gramTarget v u t i j := by
  classical
  obtain ⟨τ,x,a,hbin,hbase,hee⟩ := cut_binary_features (F:=F) G k v u t hcard hedge hc
  let X : Matrix ((Fin 2 × Fin k) ⊕ E) (Fin 2) F := x
  let U : Matrix ((Fin 2 × Fin k) ⊕ E) (Fin k) F := a
  have hprod (i j : (Fin 2 × Fin k) ⊕ E) :
      (X*Xᵀ) i j * (U*Uᵀ) i j = gramTarget v u t i j := by
    change (∑ q, x i q*x j q)*(∑ q, a i q*a j q) = ∑ q, target v u t i q * target v u t j q
    rw [pure_pairing]
    rw [← Equiv.sum_comp τ (fun q => pure (x i) (a i) q * pure (x j) (a j) q)]
    simp only [row_feature_target k v u t τ x a hbase hee]
  have hD : (X*Xᵀ).rank ≤ 2 :=
    (Matrix.rank_mul_le_left _ _).trans (by simpa using Matrix.rank_le_card_width X)
  have hA : (U*Uᵀ).rank ≤ k :=
    (Matrix.rank_mul_le_left _ _).trans (by simpa using Matrix.rank_le_card_width U)
  have hmat : ((fun i j => (X*Xᵀ) i j*(U*Uᵀ) i j) :
      Matrix ((Fin 2 × Fin k) ⊕ E) ((Fin 2 × Fin k) ⊕ E) F) = gramTarget v u t := by
    ext i j
    exact hprod i j
  have hs := saturated_ranks (X*Xᵀ) (U*Uᵀ) k hk hD hA (by rw [hmat,gram_rank_exact])
  exact ⟨X,U,hbin,hs.1,hs.2,hprod⟩

theorem gram_binary_iff {V E : Type*} [Fintype V] [Nonempty V] [Fintype E]
    (G : SimpleGraph V) (k : ℕ) (hk : 0<k) (v : V ↪ (Fin 2 × Fin k))
    (u t : E → V) (hcard : Fintype.card V = k+1)
    (hedge : ∀ i j, G.Adj i j → ∃ e, u e=i ∧ t e=j ∨ u e=j ∧ t e=i)
    (hedge' : ∀ e, G.Adj (u e) (t e)) :
    (∃ (D A : Matrix ((Fin 2 × Fin k) ⊕ E) ((Fin 2 × Fin k) ⊕ E) F),
      D.rank ≤ 2 ∧ A.rank ≤ k ∧ ∀ i j, D i j * A i j = gramTarget v u t i j) ↔
    (∃ (X : Matrix ((Fin 2 × Fin k) ⊕ E) (Fin 2) F)
      (U : Matrix ((Fin 2 × Fin k) ⊕ E) (Fin k) F),
      (∀ i, IsBinary (X i) ∧ IsBinary (U i)) ∧
      (X*Xᵀ).rank=2 ∧ (U*Uᵀ).rank=k ∧
      ∀ i j, (X*Xᵀ) i j * (U*Uᵀ) i j = gramTarget v u t i j) := by
  constructor
  · rintro ⟨D,A,hD,hA,hp⟩
    exact cut_binary_gram G k hk v u t hcard hedge'
      (gram_rank_two_sound G k v u t (by omega) hedge D A hD hA hp)
  · rintro ⟨X,U,_,hX,hU,hp⟩
    exact ⟨X*Xᵀ,U*Uᵀ,hX.le,hU.le,hp⟩

theorem target_isBinary {V E P : Type*} [DecidableEq P] (v : V ↪ P)
    (u t : E → V) (h : ∀ e, u e ≠ t e) :
    ∀ i, IsBinary (target (F:=F) v u t i) := by
  intro i
  cases i with
  | inl i => exact unit_binary i
  | inr e => exact sum_unit_binary (v.injective.ne (h e))

theorem gram_small_entries {V E P : Type*} [DecidableEq P] [Fintype P]
    (v : V ↪ P) (u t : E → V) (h : ∀ e, u e ≠ t e) :
    ∀ i j, gramTarget (F:=F) v u t i j = 0 ∨ gramTarget (F:=F) v u t i j = 1 ∨
      gramTarget (F:=F) v u t i j = 2 := by
  intro i j
  cases j with
  | inl j =>
    have he := congrFun (congrFun (gram_restrict (F:=F) v u t) i) j
    change gramTarget v u t i (Sum.inl j) = target v u t i j at he
    rw [he]
    rcases target_isBinary (F:=F) v u t h i j with h0 | h1
    · simp [h0]
    · simp [h1]
  | inr e =>
    have he : gramTarget (F:=F) v u t i (Sum.inr e) =
        target v u t i (v (u e)) + target v u t i (v (t e)) := by
      change (∑ q, target v u t i q * target v u t (Sum.inr e) q) = _
      have hrow (q : P) : target (F:=F) v u t (Sum.inr e) q = unitVec (v (u e)) q + unitVec (v (t e)) q := rfl
      simp only [hrow, mul_add, Finset.sum_add_distrib, pair_unit]
    rw [he]
    rcases target_isBinary (F:=F) v u t h i (v (u e)) with hu|hu <;>
      rcases target_isBinary (F:=F) v u t h i (v (t e)) with ht|ht <;> simp [hu,ht,one_add_one_eq_two]

theorem cut_binary_rect {V E : Type*} [Fintype V] [Fintype E]
    (G : SimpleGraph V) (k : ℕ) (hk : 0<k) (v : V ↪ (Fin 2 × Fin k))
    (u t : E → V) (hcard : Fintype.card V = k+1)
    (hedge : ∀ e, G.Adj (u e) (t e)) (hc : MatchingCut G) :
    ∃ (D A : Matrix ((Fin 2 × Fin k) ⊕ E) (Fin 2 × Fin k) F),
      (∀ i, IsBinary (D i) ∧ IsBinary (A i)) ∧ D.rank = 2 ∧ A.rank = k ∧
      ∀ i j, D i j * A i j = target v u t i j := by
  classical
  obtain ⟨τ,x,a,hbin,hbase,hee⟩ := cut_binary_features (F:=F) G k v u t hcard hedge hc
  let X : Matrix ((Fin 2 × Fin k) ⊕ E) (Fin 2) F := x
  let U : Matrix ((Fin 2 × Fin k) ⊕ E) (Fin k) F := a
  let Y : Matrix (Fin 2 × Fin k) (Fin 2) F := fun j => unitVec (τ j).1
  let B : Matrix (Fin 2 × Fin k) (Fin k) F := fun j => unitVec (τ j).2
  let D := X*Yᵀ
  let A := U*Bᵀ
  have hDentry (i j) : D i j = x i (τ j).1 := by
    change (∑ q, x i q * unitVec (τ j).1 q) = x i (τ j).1
    exact pair_unit _ _
  have hAentry (i j) : A i j = a i (τ j).2 := by
    change (∑ q, a i q * unitVec (τ j).2 q) = a i (τ j).2
    exact pair_unit _ _
  have hD : D.rank ≤ 2 :=
    (Matrix.rank_mul_le_left _ _).trans (by simpa using Matrix.rank_le_card_width X)
  have hA : A.rank ≤ k :=
    (Matrix.rank_mul_le_left _ _).trans (by simpa using Matrix.rank_le_card_width U)
  have hp (i j) : D i j * A i j = target v u t i j := by
    rw [hDentry,hAentry]
    exact row_feature_target k v u t τ x a hbase hee i j
  have hmat : ((fun i j => D i j*A i j) :
      Matrix ((Fin 2 × Fin k) ⊕ E) (Fin 2 × Fin k) F) = target v u t := by
    ext i j
    exact hp i j
  have hs := saturated_ranks D A k hk hD hA (by rw [hmat,target_rank_exact])
  refine ⟨D,A,?_,hs.1,hs.2,hp⟩
  intro i
  constructor <;> intro j
  · rw [hDentry]
    exact (hbin i).1 _
  · rw [hAentry]
    exact (hbin i).2 _

end HadamardCut

#print axioms HadamardCut.pure_sum_line
#print axioms HadamardCut.first_line_card
#print axioms HadamardCut.second_line_card
#print axioms HadamardCut.independent_pure_matchingCut
#print axioms HadamardCut.rank_factor
#print axioms HadamardCut.dual_identity_features
#print axioms HadamardCut.target_rank_two_sound
#print axioms HadamardCut.cut_product_embedding
#print axioms HadamardCut.cut_binary_features
#print axioms HadamardCut.target_rank_two_iff
#print axioms HadamardCut.hadamard_rank_le
#print axioms HadamardCut.target_rank_exact
#print axioms HadamardCut.saturated_ranks
#print axioms HadamardCut.target_exact_ranks_iff
#print axioms HadamardCut.gram_rank_exact
#print axioms HadamardCut.gram_rank_two_sound
#print axioms HadamardCut.cut_binary_gram
#print axioms HadamardCut.gram_binary_iff
#print axioms HadamardCut.target_isBinary
#print axioms HadamardCut.gram_small_entries
#print axioms HadamardCut.cut_binary_rect
