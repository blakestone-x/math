import Mathlib.LinearAlgebra.LinearIndependent.Basic
import Mathlib.LinearAlgebra.AffineSpace.Independent
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.Prime.Pow
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.Pi
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic
namespace AffineCircuit
open scoped BigOperators
open Finset

variable {K M Q ι : Type*} [Field K] [AddCommGroup M] [Module K M]
  [AddCommGroup Q] [Fintype ι]

/-- Index none = origin; some none = negative basis sum; some (some i) = basis i. -/
def circuit (b : ι → M) : Option (Option ι) → M
  | none => 0
  | some none => -∑ i, b i
  | some (some i) => b i

/-- Affine relation, equivalently a linear relation among homogenized columns. -/
def affineRelation {α : Type*} [Fintype α] (v : α → M) (c : α → K) : Prop :=
  (∑ i, c i) = 0 ∧ (∑ i, c i • v i) = 0

theorem circuit_relation_equal (b : ι → M) (indep : LinearIndependent K b)
    (hchar : (Fintype.card ι : K) + 2 = 0)
    (c : Option (Option ι) → K)
    (h : affineRelation (circuit b) c) :
    ∀ i, c i = c (some none) := by
  classical
  have hv := h.2
  simp only [Fintype.sum_option, circuit, smul_zero, zero_add, smul_neg,
    Finset.smul_sum] at hv
  have hs : ∑ i : ι, (c (some (some i)) - c (some none)) • b i = 0 := by
    simp only [sub_smul, Finset.sum_sub_distrib]
    simpa [sub_eq_add_neg, add_comm] using hv
  have heq : ∀ i : ι, c (some (some i)) = c (some none) := by
    intro i
    exact sub_eq_zero.mp (Fintype.linearIndependent_iff.mp indep _ hs i)
  have hc := h.1
  simp only [Fintype.sum_option] at hc
  have hh : ∑ i : ι, c (some (some i)) = (Fintype.card ι : K) * c (some none) := by
    rw [show (fun i : ι => c (some (some i))) = fun _ => c (some none) from funext heq]
    simp [nsmul_eq_mul]
  rw [hh] at hc
  have hz : c none = c (some none) := by
    linear_combination hc - c (some none) * hchar
  intro i
  cases i with
  | none => exact hz
  | some i => cases i with
    | none => rfl
    | some i => exact heq i

/-- The all-one relation is nonzero and affine in the specified characteristic. -/
theorem circuit_relation_one (b : ι → M)
    (hchar : (Fintype.card ι : K) + 2 = 0) :
    affineRelation (circuit b) (fun _ => (1 : K)) := by
  classical
  constructor
  · simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one,
      Fintype.card_option, Nat.cast_add, Nat.cast_one]
    linear_combination hchar
  · simp [Fintype.sum_option,circuit]

/-- A minimal affine dependent labelled family: all nonzero affine relations have
    no zero coordinate, and at least one nonzero affine relation exists. -/
def isAffineCircuit {α : Type*} [Fintype α] (v : α → M) : Prop :=
  (∃ c : α → K, (∃ i, c i ≠ 0) ∧ affineRelation v c) ∧
  ∀ c : α → K, affineRelation v c → (∃ i, c i = 0) → ∀ i, c i = 0

theorem circuit_isAffineCircuit (b : ι → M) (indep : LinearIndependent K b)
    (hchar : (Fintype.card ι : K) + 2 = 0) : isAffineCircuit (K := K) (circuit b) := by
  refine ⟨⟨fun _ => 1, ⟨none,one_ne_zero⟩,circuit_relation_one b hchar⟩,?_⟩
  intro c h ⟨i,hi⟩ j
  have hh := circuit_relation_equal b indep hchar c h
  rw [hh j, ←hh i, hi]

theorem translated_relation {α : Type*} [Fintype α] (v : α → M)
    (x : M) (c : α → K) :
    affineRelation (fun i => x + v i) c ↔ affineRelation v c := by
  unfold affineRelation
  simp only [smul_add, Finset.sum_add_distrib, ← Finset.sum_smul]
  constructor <;> rintro ⟨h₁,h₂⟩ <;> exact ⟨h₁,by simpa [h₁] using h₂⟩

theorem translated_circuit {α : Type*} [Fintype α] (v : α → M) (x : M)
    (h : isAffineCircuit (K := K) v) :
    isAffineCircuit (K := K) (fun i => x + v i) := by
  unfold isAffineCircuit at *
  obtain ⟨⟨c,hc,hr⟩,h⟩ := h
  exact ⟨⟨c,hc,(translated_relation v x c).mpr hr⟩,
    fun c hr hz => h c ((translated_relation v x c).mp hr) hz⟩

/-- A labelled transversal of an additive quotient gives genuine disjoint translated tiles. -/
noncomputable def tileEquiv {α : Type*} (π : M →+ Q) (v : α → M)
    (h : Function.Bijective (π ∘ v)) : π.ker × α ≃ M where
  toFun k := k.1 + v k.2
  invFun x := by
    let i := (Equiv.ofBijective (π ∘ v) h).symm (π x)
    exact (⟨x - v i, by
      have hi : π (v i) = π x := (Equiv.ofBijective (π ∘ v) h).apply_symm_apply (π x)
      simp [i,AddMonoidHom.mem_ker,map_sub,hi]⟩, i)
  left_inv := by
    rintro ⟨⟨x,hx⟩,i⟩
    have hq : π (x + v i) = π (v i) := by simp [map_add,AddMonoidHom.mem_ker.mp hx]
    have hi : (Equiv.ofBijective (π ∘ v) h).symm (π (v i)) = i :=
      (Equiv.ofBijective (π ∘ v) h).symm_apply_apply i
    apply Prod.ext
    · apply Subtype.ext
      simp [hq,hi]
    · simp [hq,hi]
  right_inv := by
    intro x
    simp

theorem tileEquiv_apply {α : Type*} (π : M →+ Q) (v : α → M)
    (h : Function.Bijective (π ∘ v)) (k : π.ker × α) :
    tileEquiv π v h k = k.1 + v k.2 := rfl

/-- Unique covering, and every tile is an affine circuit. -/
theorem affineCircuit_partition (b : ι → M) (π : M →+ Q)
    (hchar : (Fintype.card ι : K) + 2 = 0) (indep : LinearIndependent K b)
    (htrans : Function.Bijective (π ∘ circuit b)) :
    (∀ x : M, ∃! k : π.ker × Option (Option ι), (k.1 : M) + circuit b k.2 = x) ∧
    ∀ k : π.ker, isAffineCircuit (K := K) (fun i => (k : M) + circuit b i) := by
  constructor
  · intro x
    refine ⟨(tileEquiv π (circuit b) htrans).symm x, ?_, ?_⟩
    · exact (tileEquiv π (circuit b) htrans).apply_symm_apply x
    · intro y hy
      apply (tileEquiv π (circuit b) htrans).injective
      exact hy.trans ((tileEquiv π (circuit b) htrans).apply_symm_apply x).symm
  · intro k
    exact translated_circuit _ _ (circuit_isAffineCircuit b indep hchar)


section Explicit
variable {R : Type*} [Field R] [Fintype R] [DecidableEq R]
variable {J : Type*} [Fintype J] [DecidableEq J]
variable (zstar : J → R)

/-- The other nonzero quotient labels, excluding the reserved negative-sum label. -/
def Labels := { z : J → R // z ≠ 0 ∧ z ≠ zstar }
noncomputable instance : Fintype (Labels zstar) := by
  classical
  unfold Labels
  infer_instance

noncomputable instance : DecidableEq (Labels zstar) := Classical.decEq _

def labelPoints : Option (Option (Labels zstar)) → J → R
  | none => 0
  | some none => zstar
  | some (some x) => x.1

omit [Fintype R] [DecidableEq J] in
theorem labelPoints_bijective (hz : zstar ≠ 0) :
    Function.Bijective (labelPoints zstar) := by
  classical
  constructor
  · intro x y h
    rcases x with _ | (_ | x) <;> rcases y with _ | (_ | y)
    all_goals simp only [labelPoints] at h
    all_goals first | rfl | exact (hz h).elim | exact (hz h.symm).elim |
      exact (x.2.1 h).elim | exact (y.2.1 h.symm).elim |
      exact (x.2.2 h).elim | exact (y.2.2 h.symm).elim |
      exact congrArg (some ∘ some) (Subtype.ext h)
  · intro x
    by_cases h₀ : x = 0
    · exact ⟨none,h₀.symm⟩
    by_cases hz' : x = zstar
    · exact ⟨some none,hz'.symm⟩
    exact ⟨some (some ⟨x,h₀,hz'⟩),rfl⟩

/-- The standard coordinate quotient labels are among the unreserved labels. -/
def coordLabel (h : ∀ j : J, Pi.single j (1 : R) ≠ zstar) (j : J) : Labels zstar :=
  ⟨Pi.single j 1, by
    intro hh
    have he := congrFun hh j
    simp at he
  , h j⟩

omit [Fintype R] [DecidableEq R] [Fintype J] in
theorem coordLabel_injective (h : ∀ j : J, Pi.single j (1 : R) ≠ zstar) :
    Function.Injective (coordLabel zstar h) := by
  classical
  intro i j h'
  by_contra hh
  have he := congrFun (congrArg Subtype.val h') i
  simp [coordLabel,hh] at he

variable (L : K →+ R) (lift : R → K)
variable (hc : ∀ j : J, Pi.single j (1 : R) ≠ zstar)

noncomputable def proj : (Labels zstar → K) →+ (J → R) where
  toFun x j := L (x (coordLabel zstar hc j))
  map_zero' := by ext j; simp
  map_add' := by intro x y;ext j;simp

/-- Explicit triangular coordinate representatives, including a new unit coordinate
    for each label not in the image of the standard quotient basis. -/
noncomputable def liftBasis (i : Labels zstar) : Labels zstar → K :=
  fun j => if h : ∃ a, coordLabel zstar hc a = j then lift (i.val (Classical.choose h))
    else if j = i then 1 else 0

omit [Fintype R] [DecidableEq R] in
theorem liftBasis_at_coord (i : Labels zstar) (j : J) :
    liftBasis zstar lift hc i (coordLabel zstar hc j) = lift (i.val j) := by
  classical
  unfold liftBasis
  have he : ∃ a, coordLabel zstar hc a = coordLabel zstar hc j := ⟨j,rfl⟩
  rw [dif_pos he]
  rw [coordLabel_injective zstar hc (Classical.choose_spec he)]

theorem liftBasis_independent (h₀ : lift 0 = 0) (h₁ : lift 1 ≠ 0) :
    LinearIndependent K (liftBasis zstar lift hc) := by
  classical
  apply Fintype.linearIndependent_iff.mpr
  intro coeff hsum j
  have hev (j' : Labels zstar) :
      ∑ i : Labels zstar, coeff i * liftBasis zstar lift hc i j' = 0 := by
    have hh := congrFun hsum j'
    simpa [Fintype.sum_apply,Pi.smul_apply,smul_eq_mul] using hh
  have hout (j' : Labels zstar) (hn : ¬ ∃ a, coordLabel zstar hc a = j') :
      coeff j' = 0 := by
    have hh := hev j'
    simp only [liftBasis,dif_neg hn] at hh
    rw [Finset.sum_eq_single j'] at hh
    · simpa using hh
    · intro i hi hij
      simp [Ne.symm hij]
    · simp
  by_cases hh : ∃ a, coordLabel zstar hc a = j
  · obtain ⟨a,rfl⟩ := hh
    have he := hev (coordLabel zstar hc a)
    simp only [liftBasis_at_coord] at he
    rw [Finset.sum_eq_single (coordLabel zstar hc a)] at he
    · have hprod : coeff (coordLabel zstar hc a) * lift 1 = 0 := by
        simpa [coordLabel] using he
      exact (mul_eq_zero.mp hprod).resolve_right h₁
    · intro i hi hia
      by_cases hn : ∃ a', coordLabel zstar hc a' = i
      · obtain ⟨a',rfl⟩ := hn
        have hne : a ≠ a' := by
          intro h'
          exact hia (congrArg (coordLabel zstar hc) h'.symm)
        simp [coordLabel,hne,h₀]
      · rw [hout i hn,zero_mul]
    · simp
  · exact hout j hh

omit [Fintype R] [DecidableEq R] in
theorem proj_liftBasis (hr : ∀ r : R, L (lift r) = r) (i : Labels zstar) :
    proj zstar L hc (liftBasis zstar lift hc i) = i.val := by
  funext j
  change L (liftBasis zstar lift hc i (coordLabel zstar hc j)) = i.val j
  rw [liftBasis_at_coord,hr]

theorem sum_labels_eq_neg (hz : zstar ≠ 0)
    (hs : ∑ z : J → R, z = 0) :
    -(∑ i : Labels zstar, i.val) = zstar := by
  classical
  let e := Equiv.ofBijective (labelPoints zstar) (labelPoints_bijective zstar hz)
  have he : (∑ x : Option (Option (Labels zstar)), labelPoints zstar x) =
      ∑ z : J → R, z := Fintype.sum_equiv e _ _ fun _ => rfl
  rw [hs] at he
  simp only [Fintype.sum_option,labelPoints,zero_add] at he
  exact (eq_neg_of_add_eq_zero_left he).symm

theorem explicit_transversal (hz : zstar ≠ 0) (hs : ∑ z : J → R, z = 0)
    (hr : ∀ r : R, L (lift r) = r) :
    Function.Bijective (proj zstar L hc ∘ circuit (liftBasis zstar lift hc)) := by
  classical
  have heq : proj zstar L hc ∘ circuit (liftBasis zstar lift hc) = labelPoints zstar := by
    funext i
    rcases i with _ | (_ | i)
    · simp [circuit,labelPoints]
    · simp only [Function.comp_def,circuit,labelPoints,map_neg,map_sum]
      simp_rw [proj_liftBasis zstar L lift hc hr]
      exact sum_labels_eq_neg zstar hz hs
    · exact proj_liftBasis zstar L lift hc hr i
  rw [heq]
  exact labelPoints_bijective zstar hz

theorem explicit_affine_partition (hz : zstar ≠ 0) (hs : ∑ z : J → R, z = 0)
    (hr : ∀ r : R, L (lift r) = r) (h₀ : lift 0 = 0) (h₁ : lift 1 ≠ 0)
    (hchar : (Fintype.card (Labels zstar) : K) + 2 = 0) :
    (∀ x : Labels zstar → K, ∃! k : (proj zstar L hc).ker × Option (Option (Labels zstar)),
       (k.1 : Labels zstar → K) + circuit (liftBasis zstar lift hc) k.2 = x) ∧
    ∀ k : (proj zstar L hc).ker,
      isAffineCircuit (K := K) (fun i => (k : Labels zstar → K) + circuit (liftBasis zstar lift hc) i) :=
  affineCircuit_partition _ _ hchar (liftBasis_independent zstar lift hc h₀ h₁)
    (explicit_transversal zstar L lift hc hz hs hr)
end Explicit

section Full
variable (R K : Type*) [Field R] [Fintype R] [DecidableEq R] [Field K] [Algebra R K]

omit [DecidableEq R] in
theorem sum_vectors_zero (s : ℕ) (h : 3 ≤ (Fintype.card R)^(s+1)) :
    ∑ x : Fin (s+1) → R, x = 0 := by
  classical
  funext j
  change (∑ x : Fin (s+1) → R, x) j = 0
  rw [Fintype.sum_apply]
  let e := Fin.insertNthEquiv (fun _ : Fin (s+1) => R) j
  have he : (∑ x : R × (Fin s → R), x.1) =
      ∑ x : Fin (s+1) → R, x j :=
    Fintype.sum_equiv e _ _ (fun x => by
      change x.1 = (Fin.insertNthEquiv (fun _ : Fin (s+1) => R) j) x j
      rw [Fin.insertNthEquiv_apply,Fin.insertNth_apply_same])
  rw [←he, Fintype.sum_prod_type]
  simp only [Finset.sum_const, Finset.card_univ,Fintype.card_fun,Fintype.card_fin,nsmul_eq_mul]
  by_cases h₀ : s = 0
  · subst s
    simp only [zero_add,pow_one] at h
    simp only [pow_zero,Nat.cast_one,one_mul]
    simpa using FiniteField.sum_pow_lt_card_sub_one R 1 (by omega)
  · simp [h₀]

omit [DecidableEq R] in
theorem cardinal_enough (s : ℕ) (h : 3 ≤ (Fintype.card R)^(s+1)) :
    s + 2 < (Fintype.card R)^(s+1) := by
  have hR : 2 ≤ Fintype.card R := Fintype.one_lt_card
  cases s with
  | zero => simpa using h
  | succ s =>
    have hs : ∀ t : ℕ, t+3 < 2^(t+2) := by
      intro t
      induction t with
      | zero => decide
      | succ t ih =>
        rw [show t+1+2 = (t+2)+1 by omega,pow_succ]
        omega
    have hh := Nat.pow_le_pow_left hR (s+2)
    exact (hs s).trans_le hh

theorem exists_reserved (s : ℕ) (h : 3 ≤ (Fintype.card R)^(s+1)) :
    ∃ z : Fin (s+1) → R, z ≠ 0 ∧ ∀ j, Pi.single j (1:R) ≠ z := by
  classical
  let S : Finset (Fin (s+1) → R) := insert 0 (Finset.univ.image (fun j => Pi.single j 1))
  have hS : S.card ≤ s+2 := by
    have h₁ : (Finset.univ.image (fun j : Fin (s+1) => Pi.single j (1:R))).card ≤ s+1 := by
      simpa using (Finset.card_image_le (s := (Finset.univ : Finset (Fin (s+1))))
        (f := fun j => Pi.single j (1:R)))
    exact (Finset.card_insert_le _ _).trans (by omega)
  have hQ : S.card < (Finset.univ : Finset (Fin (s+1) → R)).card := by
    simp only [Finset.card_univ,Fintype.card_fun,Fintype.card_fin]
    exact hS.trans_lt (cardinal_enough R s h)
  obtain ⟨z,_,hz⟩ := Finset.exists_mem_notMem_of_card_lt_card hQ
  refine ⟨z, ?_, ?_⟩
  · intro he; apply hz; simp [S,he]
  · intro j he; apply hz
    simp [S,←he]

theorem card_labels_plus_two (s : ℕ) (z : Fin (s+1) → R) (hz : z ≠ 0) :
    Fintype.card (Labels z) + 2 = (Fintype.card R)^(s+1) := by
  classical
  have he := Fintype.card_congr (Equiv.ofBijective _ (labelPoints_bijective z hz))
  simp only [Fintype.card_option,Fintype.card_fun,Fintype.card_fin] at he
  omega

/-- For each cardinality k=q^a≥3 (q the cardinality of a finite subfield),
    the complete affine space of dimension k−2 over the extension field has a
    partition into affine circuits of size k, via a quotient transversal and
    translations. No finite field computations are assumed. -/
theorem existence_affine_template (s : ℕ) (h : 3 ≤ (Fintype.card R)^(s+1)) :
    ∃ (z : Fin (s+1) → R) (π : (Labels z → K) →+ (Fin (s+1) → R))
      (v : Option (Option (Labels z)) → (Labels z → K)),
      Fintype.card (Labels z) + 2 = (Fintype.card R)^(s+1) ∧
      Function.Bijective (π ∘ v) ∧
      (∀ x : Labels z → K, ∃! k : π.ker × Option (Option (Labels z)),
        (k.1 : Labels z → K) + v k.2 = x) ∧
      ∀ k : π.ker, isAffineCircuit (K := K) (fun i => (k : Labels z → K) + v i) := by
  classical
  obtain ⟨z,hz,hc⟩ := exists_reserved R s h
  obtain ⟨f : K →ₗ[R] R, hf⟩ :=
    Module.Projective.exists_dual_eq_one R (one_ne_zero : (1:K) ≠ 0)
  let L : K →+ R := f.toAddMonoidHom
  let lift : R → K := algebraMap R K
  have hr : ∀ r : R, L (lift r) = r := by
    intro r
    change f (algebraMap R K r) = r
    rw [←mul_one (algebraMap R K r), ←Algebra.smul_def, f.map_smul, hf, smul_eq_mul,mul_one]
  have h₀ : lift 0 = 0 := map_zero _
  have h₁ : lift 1 ≠ 0 := by simp [lift]
  have hcard := card_labels_plus_two R s z hz
  have hchar : (Fintype.card (Labels z) : K)+2 = 0 := by
    have hk : ((Fintype.card R)^ (s+1) : K) = 0 := by
      have hzR := FiniteField.cast_card_eq_zero R
      have hzK : (Fintype.card R : K) = 0 := by
        rw [←map_natCast (algebraMap R K) (Fintype.card R),hzR,map_zero]
      rw [hzK,zero_pow (by omega)]
    exact_mod_cast (show ((Fintype.card (Labels z) + 2 : ℕ) : K)=0 by rw [hcard,Nat.cast_pow];exact hk)
  exact ⟨z, proj z L hc, circuit (liftBasis z lift hc),hcard,
    explicit_transversal z L lift hc hz (sum_vectors_zero R s h) hr,
    explicit_affine_partition z L lift hc hz (sum_vectors_zero R s h) hr h₀ h₁ hchar⟩
end Full

section Transport
variable {M' α β : Type*} [AddCommGroup M'] [Module K M'] [Fintype α] [Fintype β]

theorem affineRelation_map (f : M →ₗ[K] M') (hf : Function.Injective f)
    (v : α → M) (c : α → K) :
    affineRelation (f ∘ v) c ↔ affineRelation v c := by
  unfold affineRelation
  constructor
  · rintro ⟨h₁,h₂⟩
    refine ⟨h₁,hf ?_⟩
    rw [map_sum,map_zero]
    simpa [map_smul] using h₂
  · rintro ⟨h₁,h₂⟩
    refine ⟨h₁,?_⟩
    have he := congrArg f h₂
    rw [map_sum,map_zero] at he
    simpa [map_smul] using he

theorem isAffineCircuit_map (f : M →ₗ[K] M') (hf : Function.Injective f)
    (v : α → M) (h : isAffineCircuit (K := K) v) :
    isAffineCircuit (K := K) (f ∘ v) := by
  obtain ⟨⟨c,hc,hr⟩,h⟩ := h
  exact ⟨⟨c,hc,(affineRelation_map f hf v c).mpr hr⟩,
    fun c hr hz => h c ((affineRelation_map f hf v c).mp hr) hz⟩

theorem affineRelation_reindex (e : β ≃ α) (v : α → M) (c : β → K) :
    affineRelation (v ∘ e) c ↔ affineRelation v (c ∘ e.symm) := by
  unfold affineRelation
  have h₁ : ∑ i : β, c i = ∑ i : α, (c ∘ e.symm) i :=
    Fintype.sum_equiv e _ _ (by intro i; simp)
  have h₂ : ∑ i : β, c i • (v ∘ e) i = ∑ i : α, (c ∘ e.symm) i • v i :=
    Fintype.sum_equiv e _ _ (by intro i; simp)
  rw [h₁,h₂]

theorem isAffineCircuit_reindex (e : β ≃ α) (v : α → M)
    (h : isAffineCircuit (K := K) v) :
    isAffineCircuit (K := K) (v ∘ e) := by
  obtain ⟨⟨c,⟨i,hi⟩,hr⟩,h⟩ := h
  refine ⟨⟨c ∘ e,⟨e.symm i,by simpa using hi⟩,?_⟩,?_⟩
  · apply (affineRelation_reindex e v _).mpr
    simpa [Function.comp_def] using hr
  · rintro c' hr' ⟨j,hj⟩ l
    have he := (affineRelation_reindex e v c').mp hr'
    have hh := h (c' ∘ e.symm) he ⟨e j,by simpa using hj⟩ (e l)
    simpa using hh

end Transport

section General
variable (R K : Type*) [Field R] [Fintype R] [DecidableEq R] [Field K] [Algebra R K]

/-- Actual fixed circuit-size partition in arbitrary ambient dimension.
    Taking R = the prime subfield yields every admissible prime-power k. -/
theorem affine_all_sizes (s n k : ℕ)
    (hk : k = (Fintype.card R)^(s+1)) (hmin : 3 ≤ k) (hmax : k ≤ n+2) :
    ∃ (π : (Fin n → K) →+ (Fin (s+1) → R)) (v : Fin k → Fin n → K),
      Function.Bijective (π ∘ v) ∧ isAffineCircuit (K := K) v ∧
      (∀ x : Fin n → K, ∃! a : π.ker × Fin k, (a.1 : Fin n → K) + v a.2 = x) ∧
      ∀ a : π.ker, isAffineCircuit (K := K) (fun i => (a : Fin n → K) + v i) := by
  classical
  obtain ⟨z,π,v,hcard,hbij,_,htranslated⟩ := existence_affine_template R K s (hk ▸ hmin)
  let C := Labels z
  have hc : Fintype.card C + 2 = k := hcard.trans hk.symm
  let E := Fin (n - Fintype.card C)
  let idx : Fin n ≃ C ⊕ E := Fintype.equivOfCardEq (by
    simp only [Fintype.card_fin,Fintype.card_sum,E]
    omega)
  let e : ((C → K) × (E → K)) ≃ₗ[K] (Fin n → K) :=
    (LinearEquiv.sumPiEquivProdPi K C E (fun _ => K)).symm.trans
      (LinearEquiv.funCongrLeft K K idx)
  let u : Fin k ≃ Option (Option C) := Fintype.equivOfCardEq (by
    simp only [Fintype.card_fin,Fintype.card_option]
    omega)
  let f : (C → K) →ₗ[K] (Fin n → K) := e.toLinearMap.comp (LinearMap.inl K _ _)
  let π' : (Fin n → K) →+ (Fin (s+1) → R) :=
    π.comp ((AddMonoidHom.fst _ _).comp e.symm.toLinearMap.toAddMonoidHom)
  let v' : Fin k → (Fin n → K) := f ∘ v ∘ u
  have hfv : ∀ x : C → K, π' (f x) = π x := by
    intro x
    change π (e.symm (e (x,0))).1 = π x
    simp
  have hb : Function.Bijective (π' ∘ v') := by
    have he : π' ∘ v' = π ∘ v ∘ u := by
      funext i
      exact hfv (v (u i))
    rw [he]
    exact hbij.comp u.bijective
  have hv : isAffineCircuit (K := K) v := by
    simpa using htranslated 0
  have hf : Function.Injective f := by
    intro x y hh
    change e (x,0) = e (y,0) at hh
    exact congrArg Prod.fst (e.injective hh)
  have hv' : isAffineCircuit (K := K) v' :=
    isAffineCircuit_reindex u _ (isAffineCircuit_map f hf v hv)
  refine ⟨π',v',hb,hv',?_,?_⟩
  · intro x
    refine ⟨(tileEquiv π' v' hb).symm x, ?_, ?_⟩
    · exact (tileEquiv π' v' hb).apply_symm_apply x
    · intro y hy
      exact (tileEquiv π' v' hb).injective
        (hy.trans ((tileEquiv π' v' hb).apply_symm_apply x).symm)
  · intro a
    exact translated_circuit _ _ hv'

end General

section ExactCriterion
variable (K : Type*) [Field K] [Fintype K]

/-- A partition of the entire affine geometry into k-point circuits.  The
    equivalence means each point occurs exactly once, not just a cover. -/
def hasAffinePartition (n k : ℕ) : Prop :=
  ∃ (m : ℕ) (e : Fin m × Fin k ≃ (Fin n → K)),
    ∀ a : Fin m, isAffineCircuit (K := K) (fun i => e (a,i))

/-- Complete affine half of the finite geometry classification:
    every admissible circuit size in every finite affine geometry. -/
theorem affine_exact_divisibility (n k : ℕ) (hmin : 3 ≤ k) (hmax : k ≤ n+2) :
    hasAffinePartition K n k ↔ k ∣ (Fintype.card K)^n := by
  classical
  constructor
  · rintro ⟨m,e,_⟩
    have hh := Fintype.card_congr e
    simp only [Fintype.card_prod,Fintype.card_fin,Fintype.card_fun] at hh
    rw [←hh]
    exact Nat.dvd_mul_left _ _
  · intro hd
    obtain ⟨p,hp, f, prime, cardK⟩ := FiniteField.card' K
    letI : CharP K p := hp
    letI : Fact (Nat.Prime p) := ⟨prime⟩
    letI : Algebra (ZMod p) K := ZMod.algebra K p
    have hd' : k ∣ p^(f*n) := by simpa [cardK,Nat.pow_mul] using hd
    obtain ⟨s,_,hs⟩ := (Nat.dvd_prime_pow prime).mp hd'
    have hpos : s ≠ 0 := by
      intro hz
      simp [hz] at hs
      omega
    obtain ⟨s',hs'⟩ := Nat.exists_eq_succ_of_ne_zero hpos
    have hk : k = (Fintype.card (ZMod p))^(s'+1) := by
      simpa [ZMod.card,hs'] using hs
    obtain ⟨π,v,hbij,_,_,htrans⟩ :=
      affine_all_sizes (ZMod p) K s' n k hk hmin hmax
    let e₀ : Fin (Fintype.card π.ker) ≃ π.ker := (Fintype.equivFin _).symm
    let e : Fin (Fintype.card π.ker) × Fin k ≃ (Fin n→K) :=
      (e₀.prodCongr (Equiv.refl _)).trans (tileEquiv π v hbij)
    refine ⟨_,e,?_⟩
    intro a
    exact htrans (e₀ a)

end ExactCriterion

/-- Connect the relation predicate to Mathlib's existing notion of affine
    independence and certify the standard minimal-dependence property. -/
theorem circuit_minimal_dependence {α : Type*} [Fintype α] (v : α → M)
    (h : isAffineCircuit (K := K) v) :
    ¬ AffineIndependent K v ∧
      ∀ s : Finset α, s ≠ Finset.univ →
        ∀ w : α → K, (∑ i ∈ s, w i) = 0 →
          (∑ i ∈ s, w i • v i) = 0 → ∀ i ∈ s, w i = 0 := by
  classical
  obtain ⟨⟨c,⟨j,hj⟩,hr⟩,h⟩ := h
  constructor
  · intro ha
    exact hj ((affineIndependent_iff.mp ha) Finset.univ c hr.1 hr.2 j (Finset.mem_univ _))
  · intro s hs w h₁ h₂ i hi
    let c' : α → K := fun a => if a ∈ s then w a else 0
    have hr' : affineRelation v c' := by
      constructor
      · simpa [c', Fintype.sum_extend_by_zero] using h₁
      · simp only [c',ite_smul,zero_smul,Fintype.sum_extend_by_zero]
        exact h₂
    have hx : ∃ a : α, a ∉ s := by
      by_contra! hh
      exact hs (Finset.eq_univ_of_forall hh)
    obtain ⟨a,ha⟩ := hx
    have hc' := h c' hr' ⟨a,by simp [c',ha]⟩ i
    simpa [c',hi] using hc'

end AffineCircuit

#print axioms AffineCircuit.circuit
#print axioms AffineCircuit.affineRelation
#print axioms AffineCircuit.circuit_relation_equal
#print axioms AffineCircuit.circuit_relation_one
#print axioms AffineCircuit.isAffineCircuit
#print axioms AffineCircuit.circuit_isAffineCircuit
#print axioms AffineCircuit.translated_relation
#print axioms AffineCircuit.translated_circuit
#print axioms AffineCircuit.tileEquiv
#print axioms AffineCircuit.tileEquiv_apply
#print axioms AffineCircuit.affineCircuit_partition
#print axioms AffineCircuit.Labels
#print axioms AffineCircuit.labelPoints
#print axioms AffineCircuit.labelPoints_bijective
#print axioms AffineCircuit.coordLabel
#print axioms AffineCircuit.coordLabel_injective
#print axioms AffineCircuit.proj
#print axioms AffineCircuit.liftBasis
#print axioms AffineCircuit.liftBasis_at_coord
#print axioms AffineCircuit.liftBasis_independent
#print axioms AffineCircuit.proj_liftBasis
#print axioms AffineCircuit.sum_labels_eq_neg
#print axioms AffineCircuit.explicit_transversal
#print axioms AffineCircuit.explicit_affine_partition
#print axioms AffineCircuit.sum_vectors_zero
#print axioms AffineCircuit.cardinal_enough
#print axioms AffineCircuit.exists_reserved
#print axioms AffineCircuit.card_labels_plus_two
#print axioms AffineCircuit.existence_affine_template
#print axioms AffineCircuit.affineRelation_map
#print axioms AffineCircuit.isAffineCircuit_map
#print axioms AffineCircuit.affineRelation_reindex
#print axioms AffineCircuit.isAffineCircuit_reindex
#print axioms AffineCircuit.affine_all_sizes
#print axioms AffineCircuit.hasAffinePartition
#print axioms AffineCircuit.affine_exact_divisibility
#print axioms AffineCircuit.circuit_minimal_dependence
