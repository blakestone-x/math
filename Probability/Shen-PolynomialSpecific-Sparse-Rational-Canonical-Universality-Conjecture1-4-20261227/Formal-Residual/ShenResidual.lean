import Mathlib.LinearAlgebra.Vandermonde
import Mathlib.LinearAlgebra.Matrix.Nondegenerate
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.FieldTheory.Finiteness
import Mathlib.Tactic

noncomputable section
open Finset
open scoped BigOperators Matrix
namespace ShenResidual

variable {K : Type*} [Field K]
variable {n e : ℕ}
abbrev Vec (K : Type*) (n : ℕ) := Fin n→K

def residual (D : Vec K n →ₗ[K] Vec K n) (lam : K) :
    Vec K n →ₗ[K] Vec K n := D-lam • LinearMap.id

theorem residual_apply (D : Vec K n →ₗ[K] Vec K n) (lam : K) (x : Vec K n) :
    residual D lam x=D x-lam •x := rfl

def powerSum (lam : Fin e→K) (x : Fin e→Vec K n) (k : ℕ) : Vec K n :=
    ∑ a,lam a^k • x a

theorem powerSum_recurrence (D : Vec K n→ₗ[K] Vec K n)
    (lam : Fin e→K) (x : Fin e→Vec K n) (k : ℕ) :
    D (powerSum lam x k) = powerSum lam x (k+1)+
      powerSum lam (fun a=>residual D (lam a) (x a)) k := by
  unfold powerSum
  rw [map_sum,←sum_add_distrib]
  apply sum_congr rfl
  intro a _
  change D (lam a^k • x a) = lam a^(k+1) • x a + lam a^k • residual D (lam a) (x a)
  rw [map_smul,residual_apply,smul_sub,smul_smul,pow_succ]
  abel

theorem vandermonde_vector_zero (lam : Fin e→K) (hlam : Function.Injective lam)
    (x : Fin e→Vec K n) (h : ∀ k<e,powerSum lam x k=0) :
    x=0 := by
  ext a i
  let y : Fin e→K := fun a=>x a i
  have hdet : (Matrix.vandermonde lam).det≠0 :=
    Matrix.det_vandermonde_ne_zero_iff.mpr hlam
  have hz : y ᵥ* Matrix.vandermonde lam=0 := by
    ext k
    have hk := congrFun (h k.val k.isLt) i
    simpa [y,Matrix.vecMul,dotProduct,Matrix.vandermonde_apply,powerSum,
      Finset.sum_apply,Pi.smul_apply,smul_eq_mul,mul_comm] using hk
  exact congrFun (Matrix.eq_zero_of_vecMul_eq_zero hdet hz) a

-- The actual residual-code injection, not just the determinant identity.
theorem residual_power_injective (D : Vec K n→ₗ[K] Vec K n)
    (lam : Fin e→K) (hlam : Function.Injective lam) (x : Fin e→Vec K n)
    (h0 : ∑ a,x a=0)
    (hr : ∀ k<e-1,powerSum lam (fun a=>residual D (lam a) (x a)) k=0) :
    x=0 := by
  apply vandermonde_vector_zero lam hlam x
  intro k hk
  induction k with
  | zero => simpa [powerSum] using h0
  | succ k ih =>
    have he := powerSum_recurrence D lam x k
    have h1 := ih (by omega)
    have h2 := hr k (by omega)
    rw [h1,h2,map_zero,add_zero] at he
    exact he.symm

-- Actual restricted residual graph subspace on coordinate supports S,R.
def supportSpace (D : Vec K n→ₗ[K] Vec K n) (lam : K)
    (S R : Finset (Fin n)) : Submodule K (Vec K n) where
  carrier := {x | (∀ i,i∉S→x i=0) ∧
    (∀ i,i∉R → residual D lam x i=0)}
  zero_mem' := by simp
  add_mem' := by
    intro x y hx hy
    exact ⟨fun i hi=>by simp [hx.1 i hi,hy.1 i hi],
      fun i hi=>by simp [map_add,hx.2 i hi,hy.2 i hi]⟩
  smul_mem' := by
    intro c x hx
    exact ⟨fun i hi=>by simp [hx.1 i hi],fun i hi=>by simp [map_smul,hx.2 i hi]⟩

def packedMap (D : Vec K n→ₗ[K] Vec K n)
    (lam : Fin e→K) (S R : Finset (Fin n)) :
    (∀ a : Fin e,supportSpace D (lam a) S R) →ₗ[K]
      ((S→K) × (Fin (e-1)→R→K)) where
  toFun x := ((fun i=>∑ a,(x a : Vec K n) i),
    fun k i=>∑ a,lam a^k.val * residual D (lam a) (x a : Vec K n) i)
  map_add' x y := by
    apply Prod.ext
    · ext i
      simp [Finset.sum_add_distrib]
    · ext k i
      simp [map_add,mul_add,Finset.sum_add_distrib]
  map_smul' c x := by
    apply Prod.ext
    · ext i
      simp [Finset.mul_sum,smul_eq_mul]
    · ext k i
      simp only [RingHom.id_apply,Pi.smul_apply,Submodule.coe_smul,map_smul,
        smul_eq_mul,Prod.smul_snd]
      rw [Finset.mul_sum]
      apply sum_congr rfl
      intro a _
      ring

theorem packedMap_injective (D : Vec K n→ₗ[K] Vec K n)
    (lam : Fin e→K) (hlam : Function.Injective lam) (S R : Finset (Fin n)) :
    Function.Injective (packedMap D lam S R) := by
  apply LinearMap.ker_eq_bot.mp
  rw [LinearMap.ker_eq_bot']
  intro x hx
  let y : Fin e→Vec K n := fun a=>x a
  have h0 : ∑ a,y a=0 := by
    ext i
    by_cases hi : i∈S
    · have h := congrFun (congrArg Prod.fst hx) ⟨i,hi⟩
      simpa [packedMap,y,Finset.sum_apply] using h
    · simp only [Finset.sum_apply,Pi.zero_apply]
      apply sum_eq_zero
      intro a _
      exact (x a).property.1 i hi
  have hr : ∀ k<e-1,powerSum lam (fun a=>residual D (lam a) (y a)) k=0 := by
    intro k hk
    ext i
    by_cases hi : i∈R
    · have h := congrFun (congrFun (congrArg Prod.snd hx) ⟨k,hk⟩) ⟨i,hi⟩
      simpa [packedMap,y,powerSum,Finset.sum_apply,Pi.smul_apply,smul_eq_mul] using h
    · simp only [powerSum,Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Pi.zero_apply]
      apply sum_eq_zero
      intro a _
      rw [(x a).property.2 i hi,mul_zero]
  have hy := residual_power_injective D lam hlam y h0 hr
  ext a i
  exact congrFun (congrFun hy a) i

theorem restricted_dimension_sum (D : Vec K n→ₗ[K] Vec K n)
    (lam : Fin e→K) (hlam : Function.Injective lam) (S R : Finset (Fin n)) :
    (∑ a,Module.finrank K (supportSpace D (lam a) S R))≤
      S.card+(e-1)*R.card := by
  have h := LinearMap.finrank_le_finrank_of_injective (packedMap_injective D lam hlam S R)
  rw [Module.finrank_pi_fintype,Module.finrank_prod,Module.finrank_pi,
    Module.finrank_pi_fintype] at h
  simpa [Module.finrank_pi,Finset.sum_const,nsmul_eq_mul] using h

theorem restricted_equal_dimension (D : Vec K n→ₗ[K] Vec K n)
    (lam : Fin e→K) (hlam : Function.Injective lam) (S R : Finset (Fin n)) (q : ℕ)
    (h : ∀ a,Module.finrank K (supportSpace D (lam a) S R)=q) :
    e*q≤S.card+(e-1)*R.card := by
  simpa [h] using restricted_dimension_sum D lam hlam S R

-- The actual coordinatewise field automorphism maps the residual support
-- space at lambda onto that at sigma(lambda), for a matrix fixed by sigma.
def conj (sigma : K ≃+* K) (x : Vec K n) : Vec K n := fun i=>sigma (x i)

theorem conjugate_residual (M : Matrix (Fin n) (Fin n) K) (sigma : K ≃+* K)
    (hf : ∀ i j,sigma (M i j)=M i j) (lam : K) (x : Vec K n) (i : Fin n) :
    sigma (residual M.mulVecLin lam x i) =
      residual M.mulVecLin (sigma lam) (conj sigma x) i := by
  simp only [residual_apply,Pi.sub_apply,Pi.smul_apply,smul_eq_mul,map_sub,map_mul,
    Matrix.mulVecLin_apply,Matrix.mulVec,dotProduct,map_sum,conj,hf]

theorem conjugate_support (M : Matrix (Fin n) (Fin n) K) (sigma : K ≃+* K)
    (hf : ∀ i j,sigma (M i j)=M i j) (lam : K) (S R : Finset (Fin n))
    (x : supportSpace M.mulVecLin lam S R) :
    conj sigma (x : Vec K n) ∈ supportSpace M.mulVecLin (sigma lam) S R := by
  constructor
  · intro i hi
    simp [conj,x.property.1 i hi]
  · intro i hi
    rw [←conjugate_residual M sigma hf lam x i,x.property.2 i hi,map_zero]

def conjugateEquiv (M : Matrix (Fin n) (Fin n) K) (sigma : K ≃+* K)
    (hf : ∀ i j,sigma (M i j)=M i j) (lam : K) (S R : Finset (Fin n)) :
    supportSpace M.mulVecLin lam S R ≃ supportSpace M.mulVecLin (sigma lam) S R where
  toFun x := ⟨conj sigma x,conjugate_support M sigma hf lam S R x⟩
  invFun y := ⟨conj sigma.symm y,by
    have hf' (i j : Fin n) : sigma.symm (M i j)=M i j := by
      apply sigma.injective
      rw [sigma.apply_symm_apply,hf]
    have hy := conjugate_support M sigma.symm hf' (sigma lam) S R y
    simpa using hy⟩
  left_inv x := by ext i; simp [conj]
  right_inv y := by ext i; simp [conj]

theorem conjugate_same_dimension [Fintype K] (M : Matrix (Fin n) (Fin n) K)
    (sigma : K ≃+* K) (hf : ∀ i j,sigma (M i j)=M i j)
    (lam : K) (S R : Finset (Fin n)) :
    Module.finrank K (supportSpace M.mulVecLin lam S R)=
      Module.finrank K (supportSpace M.mulVecLin (sigma lam) S R) := by
  classical
  letI : Fintype (supportSpace M.mulVecLin lam S R) := Fintype.ofFinite _
  letI : Fintype (supportSpace M.mulVecLin (sigma lam) S R) := Fintype.ofFinite _
  have h := Fintype.card_congr (conjugateEquiv M sigma hf lam S R)
  rw [Module.card_eq_pow_finrank (K:=K) (V:=supportSpace M.mulVecLin lam S R),
    Module.card_eq_pow_finrank (K:=K) (V:=supportSpace M.mulVecLin (sigma lam) S R)] at h
  exact (Nat.pow_right_injective (Fintype.one_lt_card (α:=K))) h

theorem galois_support_inequality [Fintype K] (M : Matrix (Fin n) (Fin n) K)
    (sigma : Fin e→K ≃+* K) (hf : ∀ a i j,sigma a (M i j)=M i j)
    (lam : K) (hlam : Function.Injective fun a=>sigma a lam) (S R : Finset (Fin n)) :
    e*Module.finrank K (supportSpace M.mulVecLin lam S R)≤S.card+(e-1)*R.card := by
  apply restricted_equal_dimension M.mulVecLin (fun a=>sigma a lam) hlam S R
  intro a
  exact (conjugate_same_dimension M (sigma a) (hf a) lam S R).symm

-- Exact repeated-slot graph code.  Positions remain distinct even when their
-- coordinate functionals are equal or zero, as required by matroid packing.
abbrev Slot (e n : ℕ) := Sum (Fin n) (Fin (e-1)×Fin n)

def slotValue (D : Vec K n→ₗ[K] Vec K n) (lam : K)
    (x : Vec K n) : Slot e n→K
  | Sum.inl i => x i
  | Sum.inr p => residual D lam x p.2

def slotRestriction (D : Vec K n→ₗ[K] Vec K n) (lam : K) (T : Finset (Slot e n)) :
    Vec K n →ₗ[K] (T→K) where
  toFun x := fun t=>slotValue D lam x t.val
  map_add' x y := by
    ext t
    obtain ⟨t,ht⟩ := t
    cases t <;> simp [slotValue,map_add]
  map_smul' c x := by
    ext t
    obtain ⟨t,ht⟩ := t
    cases t <;> simp [slotValue,map_smul,smul_eq_mul]

def primaryOutside (T : Finset (Slot e n)) : Finset (Fin n) :=
  univ.filter (fun i=>Sum.inl i∉T)

def residualOutside (T : Finset (Slot e n)) : Finset (Fin n) :=
  univ.filter (fun i=>∀ k : Fin (e-1),Sum.inr (k,i)∉T)

theorem slot_kernel_exact (D : Vec K n→ₗ[K] Vec K n) (lam : K)
    (T : Finset (Slot e n)) :
    LinearMap.ker (slotRestriction D lam T) =
      supportSpace D lam (primaryOutside T) (residualOutside T) := by
  ext x
  rw [LinearMap.mem_ker]
  change slotRestriction D lam T x=0 ↔
    (∀ i,i∉primaryOutside T→x i=0) ∧
      (∀ i,i∉residualOutside T → residual D lam x i=0)
  constructor
  · intro h
    constructor
    · intro i hi
      have hi' : Sum.inl i∈T := by simpa [primaryOutside] using hi
      have hx := congrFun h ⟨Sum.inl i,hi'⟩
      exact hx
    · intro i hi
      have hi' : ∃ k : Fin (e-1),Sum.inr (k,i)∈T := by
        simpa [residualOutside,not_forall] using hi
      obtain ⟨k,hk⟩ := hi'
      exact congrFun h ⟨Sum.inr (k,i),hk⟩
  · rintro ⟨hS,hR⟩
    ext t
    obtain ⟨t,ht⟩ := t
    cases t with
    | inl i =>
      exact hS i (by simp [primaryOutside,ht])
    | inr p =>
      apply hR p.2
      intro hi
      exact (mem_filter.mp hi).2 p.1 ht

theorem outside_card_bound (T : Finset (Slot e n)) :
    (primaryOutside T).card+(e-1)*(residualOutside T).card≤Tᶜ.card := by
  let P : Finset (Slot e n) := (primaryOutside T).image Sum.inl
  let Q : Finset (Slot e n) := ((univ : Finset (Fin (e-1))).product (residualOutside T)).image Sum.inr
  have hP : P.card=(primaryOutside T).card := card_image_of_injective _ Sum.inl_injective
  have hQ : Q.card=(e-1)*(residualOutside T).card := by
    unfold Q
    rw [card_image_of_injective _ Sum.inr_injective]
    change #((univ : Finset (Fin (e-1))) ×ˢ residualOutside T) = _
    rw [card_product,card_univ,Fintype.card_fin]
  have hdis : Disjoint P Q := by
    apply Finset.disjoint_left.mpr
    intro a ha hb
    obtain ⟨i,_,hi⟩ := mem_image.mp ha
    obtain ⟨p,_,hp⟩ := mem_image.mp hb
    rw [←hi] at hp
    contradiction
  have hs : P∪Q⊆Tᶜ := by
    intro a ha
    rw [mem_compl]
    rcases mem_union.mp ha with ha|ha
    · obtain ⟨i,hi,rfl⟩ := mem_image.mp ha
      exact (mem_filter.mp hi).2
    · obtain ⟨p,hp,rfl⟩ := mem_image.mp ha
      exact (mem_filter.mp (mem_product.mp hp).2).2 p.1
  have hc := card_le_card hs
  rw [card_union_of_disjoint hdis,hP,hQ] at hc
  exact hc

-- This is exactly the rank inequality used by the classical Edmonds
-- disjoint-base packing theorem; no matroid-union theorem is postulated.
theorem actual_galois_matroid_rank_inequality [Fintype K] (M : Matrix (Fin n) (Fin n) K)
    (sigma : Fin e→K ≃+* K) (hf : ∀ a i j,sigma a (M i j)=M i j) (lam : K)
    (hlam : Function.Injective fun a=>sigma a lam) (T : Finset (Slot e n)) :
    e*(n-Module.finrank K (LinearMap.range (slotRestriction M.mulVecLin lam T)))≤
      Tᶜ.card := by
  have hdim := LinearMap.finrank_range_add_finrank_ker (slotRestriction M.mulVecLin lam T)
  rw [Module.finrank_fin_fun] at hdim
  have hk : n-Module.finrank K (LinearMap.range (slotRestriction M.mulVecLin lam T))=
      Module.finrank K (LinearMap.ker (slotRestriction M.mulVecLin lam T)) := by omega
  rw [hk,slot_kernel_exact]
  exact (galois_support_inequality M sigma hf lam hlam (primaryOutside T) (residualOutside T)).trans
    (outside_card_bound T)

-- Actual triangular generalized-eigenvector residual. The nilpotent component
-- at index j only uses preceding coordinates, as in ordered Jordan blocks.
def triangularResidual {m : ℕ} (D : Vec K n→ₗ[K] Vec K n) (lam : K)
    (N : Fin m→Fin m→K) (x : Fin m→Vec K n) (j : Fin m) : Vec K n :=
  residual D lam (x j)-∑ i∈univ.filter (fun i=>i.val<j.val),N j i • x i

def triangularSlot {m : ℕ} (D : Vec K n→ₗ[K] Vec K n) (lam : K)
    (N : Fin m→Fin m→K) (x : Fin m→Vec K n) (j : Fin m) : Slot e n→K
  | Sum.inl i => x j i
  | Sum.inr p => triangularResidual D lam N x j p.2

theorem triangular_information_set_zero {m : ℕ} (D : Vec K n→ₗ[K] Vec K n) (lam : K)
    (T : Finset (Slot e n)) (hT : Function.Injective (slotRestriction D lam T))
    (N : Fin m→Fin m→K) (x : Fin m→Vec K n)
    (hx : ∀ j t,t∈T→triangularSlot D lam N x j t=0) :
    x=0 := by
  have hzero : ∀ k : ℕ, ∀ j : Fin m, j.val=k→x j=0 := by
    intro k
    induction k using Nat.strong_induction_on with
    | h k ih =>
      intro j hj
      have hsum : ∑ i∈univ.filter (fun i : Fin m=>i.val<j.val),N j i • x i=0 := by
        apply sum_eq_zero
        intro i hi
        have hi' := (mem_filter.mp hi).2
        rw [hj] at hi'
        rw [ih i.val hi' i rfl,smul_zero]
      have heq : triangularResidual D lam N x j=residual D lam (x j) := by
        unfold triangularResidual
        rw [hsum,sub_zero]
      apply hT
      rw [map_zero]
      ext t
      have h := hx j t.val t.property
      obtain ⟨t,ht⟩ := t
      cases t with
      | inl i => exact h
      | inr p => simpa [triangularSlot,heq,slotRestriction,slotValue] using h
  ext j i
  exact congrFun (hzero j.val j rfl) i

-- Difference of two profiles proves injectivity on all vector-valued Jordan
-- profiles, not solely semisimple ones.
theorem triangular_information_set_injective {m : ℕ} (D : Vec K n→ₗ[K] Vec K n)
    (lam : K) (T : Finset (Slot e n)) (hT : Function.Injective (slotRestriction D lam T))
    (N : Fin m→Fin m→K) :
    Function.Injective (fun x : Fin m→Vec K n => fun j (t : T)=>
      triangularSlot D lam N x j t.val) := by
  intro x y hxy
  have hz : x-y=0 := by
    apply triangular_information_set_zero D lam T hT N (x-y)
    intro j t ht
    have h := congrFun (congrFun hxy j) ⟨t,ht⟩
    cases t with
    | inl i => exact sub_eq_zero.mpr h
    | inr p =>
      change triangularResidual D lam N (x-y) j p.2=0
      change triangularResidual D lam N x j p.2=triangularResidual D lam N y j p.2 at h
      have he : triangularResidual D lam N (x-y) j =
          triangularResidual D lam N x j-triangularResidual D lam N y j := by
        simp only [triangularResidual,Pi.sub_apply,map_sub,smul_sub,sum_sub_distrib]
        abel
      rw [he,Pi.sub_apply,h,sub_self]
  exact sub_eq_zero.mp hz

#print axioms residual_apply
#print axioms powerSum_recurrence
#print axioms vandermonde_vector_zero
#print axioms residual_power_injective
#print axioms packedMap_injective
#print axioms restricted_dimension_sum
#print axioms restricted_equal_dimension
#print axioms conjugate_residual
#print axioms conjugate_support
#print axioms conjugate_same_dimension
#print axioms galois_support_inequality
#print axioms slot_kernel_exact
#print axioms outside_card_bound
#print axioms actual_galois_matroid_rank_inequality
#print axioms triangular_information_set_zero
#print axioms triangular_information_set_injective

end ShenResidual
