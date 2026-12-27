import RankOnePencil
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
import Mathlib.Algebra.MvPolynomial.Variables
import Mathlib.Algebra.MvPolynomial.NoZeroDivisors

noncomputable section
namespace DirectedCycleCoeff
set_option linter.unusedSectionVars false
open Matrix Finset
open scoped BigOperators

variable {V E R : Type*} [Fintype V] [DecidableEq V]
  [Fintype E] [DecidableEq E] [CommRing R]

def indicator (a b : V) : R := if a = b then 1 else 0

def U (t : E → V) : Matrix V E R := fun v e => indicator v (t e)

def B (s t : E → V) : Matrix V E R := fun v e => indicator v (t e) - indicator v (s e)

def G (s t : E → V) : Matrix E E R := fun e f => indicator (t e) (t f) - indicator (s e) (t f)

def L (s t : E → V) (w : E → R) : Matrix V V R := U t * Matrix.diagonal w * (B s t)ᵀ

theorem gram_eq (s t : E → V) :
    (B s t : Matrix V E R)ᵀ * U t = G s t := by
  classical
  ext e f
  simp [B,U,G,Matrix.mul_apply,indicator,eq_comm]

theorem laplacian_entry (s t : E → V) (w : E → R) (v u : V) :
    L s t w v u = ∑ e : E, w e * indicator v (t e) *
      (indicator u (t e) - indicator u (s e)) := by
  simp only [L, Matrix.mul_apply]
  apply Finset.sum_congr rfl
  intro e _
  have h : (∑ j : E, U t v j * Matrix.diagonal w j e) = U t v e * w e := by
    simp [Matrix.diagonal_apply]
  rw [h, Matrix.transpose_apply]
  simp only [U,B]
  ring

theorem normalized_det (s t : E → V) (w : E → R) :
    ((1 : Matrix V V R) - L s t w).det =
      ((1 : Matrix E E R) - Matrix.diagonal w * G s t).det := by
  rw [L, Matrix.det_one_sub_mul_comm, ← Matrix.mul_assoc, gram_eq,
    Matrix.det_one_sub_mul_comm]

def symbolicLap (s t : E → V) : MvPolynomial E R :=
  ((1 : Matrix V V (MvPolynomial E R)) - L s t MvPolynomial.X).det

theorem symbolic_eq (s t : E → V) :
    symbolicLap (R := R) s t = RankOnePencil.symbolicPencil (G s t) 1 := by
  rw [symbolicLap, normalized_det, RankOnePencil.symbolicPencil]
  simp only [map_one, one_smul]
  congr 1
  congr 1
  congr 1
  ext e f
  simp [G,indicator,apply_ite MvPolynomial.C, map_sub]

theorem symbolic_coeff (s t : E → V) (S : Finset E) :
    MvPolynomial.coeff (RankOnePencil.powers S) (symbolicLap (R := R) s t) =
      (-1 : R) ^ S.card * (RankOnePencil.minor (G s t) S).det := by
  rw [symbolic_eq, RankOnePencil.symbolic_coeff]
  simp

theorem minor_eq_restrict (s t : E → V) (S : Finset E) :
    RankOnePencil.minor (G (R := R) s t) S =
      G (fun e : S => s e) (fun e : S => t e) := rfl

theorem duplicate_target_zero (s t : E → V) (i j : E) (hij : i ≠ j)
    (ht : t i = t j) : (G (R := R) s t).det = 0 := by
  apply Matrix.det_zero_of_column_eq hij
  intro k
  simp [G,ht]

theorem balanced_zero [IsDomain R] [Nonempty E] (s t : E → V)
    (π : Equiv.Perm E) (h : ∀ e, s e = t (π e)) :
    (G (R := R) s t).det = 0 := by
  apply Matrix.exists_vecMul_eq_zero_iff.mp
  refine ⟨fun _ => 1, ?_, ?_⟩
  · intro hzero
    let e : E := Classical.choice inferInstance
    have hv := congrArg (fun v : E → R => v e) hzero
    change (1:R) = 0 at hv
    exact one_ne_zero hv
  · ext j
    simp only [Matrix.vecMul, dotProduct, one_mul, Pi.zero_apply, G, h, Finset.sum_sub_distrib]
    rw [Equiv.sum_comp π (fun i => indicator (R := R) (t i) (t j)), sub_self]

theorem acyclic_distinct_target_one (s t : E → V) (ht : Function.Injective t)
    (height : V → ℕ) (hh : ∀ e, height (s e) < height (t e)) :
    (G (R := R) s t).det = 1 := by
  classical
  let b : E → ℕᵒᵈ := fun e => OrderDual.toDual (height (t e))
  have htri : (G (R := R) s t).BlockTriangular b := by
    intro i j hij
    change height (t i) < height (t j) at hij
    have h1 : t i ≠ t j := by intro h; rw [h] at hij; exact (Nat.lt_irrefl _ hij)
    have h2 : s i ≠ t j := by
      intro h
      have h' := hh i
      rw [h] at h'
      exact (Nat.lt_asymm hij h')
    simp [G,indicator,h1,h2]
  rw [htri.det]
  apply Finset.prod_eq_one
  intro k _
  have heq : (G (R := R) s t).toSquareBlock b k = 1 := by
    ext i j
    have he : height (t i.val) = height (t j.val) :=
      congrArg OrderDual.ofDual (i.property.trans j.property.symm)
    have h2 : s i.val ≠ t j.val := by
      intro h
      have hh' := hh i.val
      rw [h,he] at hh'
      exact (Nat.lt_irrefl _ hh')
    have h1 : t i.val = t j.val ↔ i = j := by
      constructor
      · intro h
        exact Subtype.ext (ht h)
      · intro h; simp [h]
    simp [Matrix.toSquareBlock_def,G,indicator,h1,h2,Matrix.one_apply]
  rw [heq, Matrix.det_one]


def prev (n : ℕ) (i : Fin (n+2)) : Fin (n+2) :=
  ⟨if i.val = 0 then n+1 else i.val-1, by split <;> omega⟩

def next (n : ℕ) (i : Fin (n+2)) : Fin (n+2) :=
  ⟨if i.val = n+1 then 0 else i.val+1, by split <;> omega⟩

def prevPerm (n : ℕ) : Equiv.Perm (Fin (n+2)) where
  toFun := prev n
  invFun := next n
  left_inv i := by
    apply Fin.ext
    simp only [prev,next]
    split_ifs <;> omega
  right_inv i := by
    apply Fin.ext
    simp only [prev,next]
    split_ifs <;> first | contradiction | omega

def rotatedHeight (n : ℕ) (a i : Fin (n+2)) : ℕ :=
  if a.val ≤ i.val then i.val - a.val else i.val + n+2 - a.val

theorem rotatedHeight_prev_lt (n : ℕ) (a i : Fin (n+2)) (hne : i ≠ a) :
    rotatedHeight n a (prev n i) < rotatedHeight n a i := by
  have hv : i.val ≠ a.val := fun h => hne (Fin.ext h)
  simp only [rotatedHeight, prev]
  split_ifs <;> omega

theorem full_cycle_zero [IsDomain R] (n : ℕ) :
    (G (R := R) (prev n) id).det = 0 := by
  apply balanced_zero (prev n) id (prevPerm n)
  intro e
  rfl

theorem proper_cycle_minor_one (n : ℕ) (S : Finset (Fin (n+2)))
    (hS : S ≠ Finset.univ) :
    (RankOnePencil.minor (G (R := R) (prev n) id) S).det = 1 := by
  classical
  have h : ∃ a : Fin (n+2), a ∉ S := by
    by_contra! h
    exact hS (Finset.eq_univ_of_forall h)
  obtain ⟨a,ha⟩ := h
  rw [minor_eq_restrict]
  apply acyclic_distinct_target_one _ _ Subtype.val_injective (rotatedHeight n a)
  intro e
  apply rotatedHeight_prev_lt
  intro he
  exact ha (he ▸ e.property)

theorem proper_cycle_coeff (n : ℕ) (S : Finset (Fin (n+2)))
    (hS : S ≠ Finset.univ) :
    MvPolynomial.coeff (RankOnePencil.powers S)
      (symbolicLap (R := R) (prev n) id) = (-1 : R) ^ S.card := by
  rw [symbolic_coeff, proper_cycle_minor_one _ _ hS, mul_one]

theorem full_cycle_coeff_zero [IsDomain R] (n : ℕ) :
    MvPolynomial.coeff (RankOnePencil.powers (Finset.univ : Finset (Fin (n+2))))
      (symbolicLap (R := R) (prev n) id) = 0 := by
  rw [symbolic_coeff]
  have he : (RankOnePencil.minor (G (R := R) (prev n) id)
      (Finset.univ : Finset (Fin (n+2)))).det = (G (R := R) (prev n) id).det := by
    let e : (↥(Finset.univ : Finset (Fin (n+2)))) ≃ Fin (n+2) := { toFun := Subtype.val, invFun := fun i => ⟨i, Finset.mem_univ _⟩, left_inv := fun _ => rfl, right_inv := fun _ => rfl }
    exact Matrix.det_submatrix_equiv_self e _
  rw [he,full_cycle_zero,mul_zero]


open MvPolynomial

theorem coeff_mul_separate (P Q : MvPolynomial E R) (a b : E →₀ ℕ)
    (hdis : Disjoint P.vars Q.vars)
    (ha : a.support ⊆ P.vars) (hb : b.support ⊆ Q.vars) :
    coeff (a+b) (P*Q) = coeff a P * coeff b Q := by
  classical
  rw [MvPolynomial.coeff_mul]
  apply Finset.sum_eq_single (a,b)
  · rintro ⟨x,y⟩ hmem hne
    by_contra hn
    have hx : coeff x P ≠ 0 := fun h => hn (by simp [h])
    have hy : coeff y Q ≠ 0 := fun h => hn (by simp [h])
    have hxy : x+y = a+b := Finset.mem_antidiagonal.mp hmem
    have hxa : x = a := by
      ext i
      have hsum : x i + y i = a i + b i := by
        simpa only [Finsupp.add_apply] using (congrArg (fun f : E →₀ ℕ => f i) hxy)
      by_cases hp : i ∈ P.vars
      · have hq : i ∉ Q.vars := (Finset.disjoint_left.mp hdis) hp
        have hy0 := MvPolynomial.mem_support_notMem_vars_zero (MvPolynomial.mem_support_iff.mpr hy) hq
        have hb0 : b i = 0 := Finsupp.notMem_support_iff.mp (fun h => hq (hb h))
        omega
      · have hx0 := MvPolynomial.mem_support_notMem_vars_zero (MvPolynomial.mem_support_iff.mpr hx) hp
        have ha0 : a i = 0 := Finsupp.notMem_support_iff.mp (fun h => hp (ha h))
        omega
    have hyb : y = b := by
      rw [hxa] at hxy
      exact add_left_cancel hxy
    exact hne (by simp [hxa,hyb])
  · intro h
    exact False.elim (h (Finset.mem_antidiagonal.mpr rfl))

theorem coefficient_support_bound (P Q : MvPolynomial E R) [IsDomain R]
    (hP : P ≠ 0) (hQ : Q ≠ 0)
    (h : ∀ i : E, (P*Q).degreeOf i ≤ 1) :
    Disjoint P.vars Q.vars := by
  classical
  apply Finset.disjoint_left.mpr
  intro i hpi hqi
  have hpos : ∀ F : MvPolynomial E R, i ∈ F.vars → 1 ≤ F.degreeOf i := by
    intro F hv
    obtain ⟨d, hd, hi⟩ := (MvPolynomial.mem_vars i).mp hv
    have hh : d i ≤ F.degreeOf i := by
      rw [MvPolynomial.degreeOf_eq_sup]
      exact Finset.le_sup (f := fun d : E →₀ ℕ => d i) hd
    have hn := Finsupp.mem_support_iff.mp hi
    omega
  have hp := hpos P hpi
  have hq := hpos Q hqi
  have hi := h i
  rw [MvPolynomial.degreeOf_mul_eq hP hQ] at hi
  omega

theorem symbolic_degree_le_one (s t : E → V) (i : E) :
    (symbolicLap (R := R) s t).degreeOf i ≤ 1 := by
  rw [symbolic_eq]
  apply MvPolynomial.degreeOf_le_iff.mpr
  intro a ha
  by_contra! h
  exact (MvPolynomial.mem_support_iff.mp ha)
    (RankOnePencil.symbolic_coeff_nonsquarefree _ _ a i h)


theorem powers_support (S : Finset E) : (RankOnePencil.powers S).support = S := by
  ext i
  simp [Finsupp.mem_support_iff, RankOnePencil.powers_apply]

theorem powers_empty : RankOnePencil.powers (∅ : Finset E) = 0 := by
  ext i
  simp [RankOnePencil.powers_apply]

theorem powers_disjoint_union (S T : Finset E) (h : Disjoint S T) :
    RankOnePencil.powers (S ∪ T) = RankOnePencil.powers S + RankOnePencil.powers T := by
  ext i
  simp only [RankOnePencil.powers_apply, Finsupp.add_apply, Finset.mem_union]
  by_cases hs : i ∈ S
  · have ht := Finset.disjoint_left.mp h hs
    simp [hs,ht]
  · by_cases ht : i ∈ T <;> simp [hs,ht]

theorem cross_coeff_nonzero [IsDomain R] (P Q : MvPolynomial E R)
    (h : Disjoint P.vars Q.vars) (S T : Finset E)
    (hs : S ⊆ P.vars) (ht : T ⊆ Q.vars)
    (hS : coeff (RankOnePencil.powers S) (P*Q) ≠ 0)
    (hT : coeff (RankOnePencil.powers T) (P*Q) ≠ 0) :
    coeff (RankOnePencil.powers (S∪T)) (P*Q) ≠ 0 := by
  have hs' : (RankOnePencil.powers S).support ⊆ P.vars := by rw [powers_support]; exact hs
  have ht' : (RankOnePencil.powers T).support ⊆ Q.vars := by rw [powers_support]; exact ht
  have hd : Disjoint S T := h.mono hs ht
  rw [powers_disjoint_union _ _ hd, coeff_mul_separate _ _ _ _ h hs' ht']
  have heS := coeff_mul_separate P Q (RankOnePencil.powers S) 0 h hs' (by simp)
  have heT := coeff_mul_separate P Q 0 (RankOnePencil.powers T) h (by simp) ht'
  rw [add_zero] at heS
  rw [zero_add] at heT
  rw [heS] at hS
  rw [heT] at hT
  exact mul_ne_zero (left_ne_zero_of_mul hS) (right_ne_zero_of_mul hT)

theorem empty_vars_constant (P : MvPolynomial E R) (h : P.vars = ∅) :
    P = MvPolynomial.C (coeff 0 P) := by
  ext d
  rw [MvPolynomial.coeff_C]
  split_ifs with hd
  · simp [← hd]
  · by_contra hn
    have hmem := MvPolynomial.mem_support_iff.mpr hn
    have hzero : d = 0 := by
      ext i
      exact MvPolynomial.mem_support_notMem_vars_zero hmem (by simp [h])
    exact hd hzero.symm

theorem cycle_vars_all [IsDomain R] (n : ℕ) :
    (symbolicLap (R := R) (prev n) id).vars = Finset.univ := by
  classical
  apply Finset.eq_univ_of_forall
  intro i
  apply (MvPolynomial.mem_vars i).mpr
  refine ⟨RankOnePencil.powers {i}, ?_, ?_⟩
  · apply MvPolynomial.mem_support_iff.mpr
    rw [proper_cycle_coeff n {i} (Finset.singleton_ne_univ i)]
    simp
  · simp [powers_support]

theorem cycle_factor_constant [IsDomain R] (n : ℕ) (P Q : MvPolynomial (Fin (n+2)) R)
    (hPQ : P*Q = symbolicLap (R := R) (prev n) id) :
    P = C (coeff 0 P) ∨ Q = C (coeff 0 Q) := by
  classical
  let M := symbolicLap (R := R) (prev n) id
  have hm0 : coeff 0 M = 1 := by
    rw [← powers_empty, proper_cycle_coeff n ∅ (by
      intro he
      have hm : (0 : Fin (n+2)) ∈ (Finset.univ : Finset (Fin (n+2))) := Finset.mem_univ _
      rw [← he] at hm
      simp at hm)]
    simp
  have hmne : M ≠ 0 := by
    intro h
    simp [h] at hm0
  have hp : P ≠ 0 := by intro h; exact hmne (by simpa [h,M] using hPQ.symm)
  have hq : Q ≠ 0 := by intro h; exact hmne (by simpa [h,M] using hPQ.symm)
  have hd : Disjoint P.vars Q.vars := coefficient_support_bound _ _ hp hq (by
    rw [hPQ]
    exact symbolic_degree_le_one (prev n) id)
  have hu : P.vars ∪ Q.vars = Finset.univ := by
    apply Finset.eq_univ_of_forall
    intro i
    apply MvPolynomial.vars_mul P Q
    rw [hPQ,cycle_vars_all]
    simp
  by_cases hpe : P.vars = ∅
  · exact Or.inl (empty_vars_constant _ hpe)
  by_cases hqe : Q.vars = ∅
  · exact Or.inr (empty_vars_constant _ hqe)
  have hpne : P.vars ≠ Finset.univ := by
    intro h
    apply hqe
    exact Finset.eq_empty_iff_forall_notMem.mpr (fun i hi =>
      (Finset.disjoint_left.mp hd) (by simp [h]) hi)
  have hqne : Q.vars ≠ Finset.univ := by
    intro h
    apply hpe
    exact Finset.eq_empty_iff_forall_notMem.mpr (fun i hi =>
      (Finset.disjoint_left.mp hd) hi (by simp [h]))
  have hS : coeff (RankOnePencil.powers P.vars) (P*Q) ≠ 0 := by
    rw [hPQ,proper_cycle_coeff _ _ hpne]
    simp
  have hT : coeff (RankOnePencil.powers Q.vars) (P*Q) ≠ 0 := by
    rw [hPQ,proper_cycle_coeff _ _ hqne]
    simp
  have h := cross_coeff_nonzero P Q hd P.vars Q.vars (Finset.Subset.rfl) (Finset.Subset.rfl) hS hT
  rw [hu,hPQ,full_cycle_coeff_zero] at h
  exact (h rfl).elim


theorem cycle_constant_coeff (n : ℕ) :
    coeff 0 (symbolicLap (R := R) (prev n) id) = 1 := by
  rw [← powers_empty, proper_cycle_coeff n ∅ (by
    intro he
    have hm : (0 : Fin (n+2)) ∈ (Finset.univ : Finset (Fin (n+2))) := Finset.mem_univ _
    rw [← he] at hm
    simp at hm)]
  simp

theorem normalized_cycle_irreducible [IsDomain R] (n : ℕ) :
    Irreducible (symbolicLap (R := R) (prev n) id) := by
  classical
  let M := symbolicLap (R := R) (prev n) id
  have hm0 : coeff 0 M = 1 := cycle_constant_coeff n
  have hmne : M ≠ 0 := by intro h; simp [h] at hm0
  rw [irreducible_iff]
  constructor
  · intro hU
    obtain ⟨Q,hQ⟩ := isUnit_iff_dvd_one.mp hU
    have hQne : Q ≠ 0 := by intro h; simp [h] at hQ
    have hd : M.degreeOf (0 : Fin (n+2)) ≥ 1 := by
      have hc : RankOnePencil.powers ({0} : Finset (Fin (n+2))) ∈ M.support := by
        apply MvPolynomial.mem_support_iff.mpr
        dsimp [M]
        rw [proper_cycle_coeff n {0} (Finset.singleton_ne_univ _)]
        simp
      have hh : (RankOnePencil.powers ({0} : Finset (Fin (n+2)))) 0 ≤ M.degreeOf 0 := by
        rw [MvPolynomial.degreeOf_eq_sup]
        exact Finset.le_sup (f := fun d : Fin (n+2) →₀ ℕ => d 0) hc
      simpa [RankOnePencil.powers_apply] using hh
    have he : (M*Q).degreeOf (0 : Fin (n+2)) = 0 := by
      rw [← hQ,MvPolynomial.degreeOf_one]
    rw [MvPolynomial.degreeOf_mul_eq hmne hQne] at he
    omega
  · intro P Q h
    have hc : coeff 0 P * coeff 0 Q = 1 := by
      change MvPolynomial.constantCoeff P * MvPolynomial.constantCoeff Q = 1
      rw [← map_mul, ← h]
      exact hm0
    rcases cycle_factor_constant n P Q h.symm with hP|hQ
    · left
      rw [hP]
      exact (IsUnit.of_mul_eq_one _ hc).map (MvPolynomial.C : R →+* MvPolynomial (Fin (n+2)) R)
    · right
      rw [hQ]
      exact (IsUnit.of_mul_eq_one_right _ hc).map (MvPolynomial.C : R →+* MvPolynomial (Fin (n+2)) R)


def mapSubsetEquiv {A D : Type*} [DecidableEq A] [DecidableEq D] (e : A ↪ D)
    (S : Finset A) : S ≃ S.map e :=
  Equiv.ofBijective (fun i : S => ⟨e i, Finset.mem_map.mpr ⟨i,i.property,rfl⟩⟩)
    ⟨fun i j h => Subtype.ext (e.injective (congrArg Subtype.val h)),
      fun j => by
        obtain ⟨i, hi, hij⟩ := Finset.mem_map.mp j.property
        exact ⟨⟨i,hi⟩, Subtype.ext hij⟩⟩

theorem embedded_cycle_minor (s t : E → V) (n : ℕ) (e : Fin (n+2) ↪ E)
    (ht : Function.Injective (t ∘ e)) (hc : ∀ i, s (e i) = t (e (prev n i)))
    (S : Finset (Fin (n+2))) :
    (RankOnePencil.minor (G (R := R) s t) (S.map e)).det =
      (RankOnePencil.minor (G (R := R) (prev n) id) S).det := by
  classical
  rw [← Matrix.det_submatrix_equiv_self (mapSubsetEquiv e S)]
  congr 1
  ext i j
  change (if t (e i.val) = t (e j.val) then (1:R) else 0) -
      (if s (e i.val) = t (e j.val) then (1:R) else 0) =
      (if i.val = j.val then (1:R) else 0) -
      (if prev n i.val = j.val then (1:R) else 0)
  rw [hc]
  have hinj : ∀ a b : Fin (n+2), t (e a) = t (e b) ↔ a = b :=
    fun a b => ⟨fun h => ht h, fun h => congrArg (fun i => t (e i)) h⟩
  simp only [hinj]

theorem embedded_cycle_proper_coeff (s t : E → V) (n : ℕ) (e : Fin (n+2) ↪ E)
    (ht : Function.Injective (t ∘ e)) (hc : ∀ i, s (e i) = t (e (prev n i)))
    (S : Finset (Fin (n+2))) (hS : S ≠ Finset.univ) :
    coeff (RankOnePencil.powers (S.map e)) (symbolicLap (R := R) s t) =
      (-1:R)^S.card := by
  rw [symbolic_coeff,embedded_cycle_minor s t n e ht hc,proper_cycle_minor_one n S hS,
    Finset.card_map,mul_one]

theorem embedded_cycle_full_coeff_zero [IsDomain R] (s t : E → V) (n : ℕ)
    (e : Fin (n+2) ↪ E) (ht : Function.Injective (t ∘ e))
    (hc : ∀ i, s (e i) = t (e (prev n i))) :
    coeff (RankOnePencil.powers (Finset.univ.map e)) (symbolicLap (R := R) s t) = 0 := by
  rw [symbolic_coeff,embedded_cycle_minor s t n e ht hc]
  have he : (RankOnePencil.minor (G (R := R) (prev n) id)
      (Finset.univ : Finset (Fin (n+2)))).det = (G (R := R) (prev n) id).det := by
    let eqv : (↥(Finset.univ : Finset (Fin (n+2)))) ≃ Fin (n+2) :=
      { toFun := Subtype.val, invFun := fun i => ⟨i,Finset.mem_univ _⟩,
        left_inv := fun _ => rfl, right_inv := fun _ => rfl }
    exact Matrix.det_submatrix_equiv_self eqv _
  rw [he,full_cycle_zero,mul_zero]


theorem singleton_coeff (s t : E → V) (i : E) (hne : s i ≠ t i) :
    coeff (RankOnePencil.powers {i}) (symbolicLap (R := R) s t) = -1 := by
  rw [symbolic_coeff, minor_eq_restrict]
  have ht : Function.Injective (fun j : (↑({i} : Finset E)) => t j.val) := by
    intro j k _
    apply Subtype.ext
    have hj : j.val = i := Finset.mem_singleton.mp j.property
    have hk : k.val = i := Finset.mem_singleton.mp k.property
    exact hj.trans hk.symm
  have hh : ∀ j : (↑({i} : Finset E)), (if s j.val = t i then 1 else 0 : ℕ) <
      (if t j.val = t i then 1 else 0 : ℕ) := by
    intro j
    have hj : j.val = i := Finset.mem_singleton.mp j.property
    simp [hj,hne]
  rw [acyclic_distinct_target_one _ _ ht (fun v => if v = t i then 1 else 0) hh]
  simp

theorem duplicate_target_pair_coeff_zero (s t : E → V) (i j : E)
    (hij : i ≠ j) (he : t i = t j) :
    coeff (RankOnePencil.powers {i,j}) (symbolicLap (R := R) s t) = 0 := by
  rw [symbolic_coeff,minor_eq_restrict]
  let i' : (↑({i,j} : Finset E)) := ⟨i, by simp⟩
  let j' : (↑({i,j} : Finset E)) := ⟨j, by simp⟩
  have hne : i' ≠ j' := fun h => hij (congrArg Subtype.val h)
  rw [duplicate_target_zero _ _ i' j' hne he,mul_zero]

theorem symbolic_vars_all [IsDomain R] (s t : E → V) (hloop : ∀ i, s i ≠ t i) :
    (symbolicLap (R := R) s t).vars = Finset.univ := by
  apply Finset.eq_univ_of_forall
  intro i
  apply (MvPolynomial.mem_vars i).mpr
  refine ⟨RankOnePencil.powers {i}, ?_, ?_⟩
  · apply MvPolynomial.mem_support_iff.mpr
    rw [singleton_coeff _ _ i (hloop i)]
    simp
  · simp [powers_support]

theorem normalized_constant_coeff (s t : E → V) :
    coeff 0 (symbolicLap (R := R) s t) = 1 := by
  rw [← powers_empty, symbolic_coeff]
  haveI : IsEmpty (↑(∅ : Finset E)) := ⟨fun i => Finset.notMem_empty i.val i.property⟩
  simp

theorem factor_partition [IsDomain R] (s t : E → V) (hloop : ∀ i, s i ≠ t i)
    (P Q : MvPolynomial E R) (h : P*Q = symbolicLap (R := R) s t) :
    Disjoint P.vars Q.vars ∧ P.vars ∪ Q.vars = Finset.univ := by
  have hM : symbolicLap (R := R) s t ≠ 0 := by
    intro hz
    have hh := normalized_constant_coeff (R := R) s t
    rw [hz,MvPolynomial.coeff_zero] at hh
    exact zero_ne_one hh
  have hp : P ≠ 0 := by intro hz; exact hM (by simpa [hz] using h.symm)
  have hq : Q ≠ 0 := by intro hz; exact hM (by simpa [hz] using h.symm)
  refine ⟨coefficient_support_bound _ _ hp hq (by rw [h]; exact symbolic_degree_le_one s t), ?_⟩
  apply Finset.eq_univ_of_forall
  intro i
  apply MvPolynomial.vars_mul P Q
  rw [h,symbolic_vars_all _ _ hloop]
  simp

theorem factor_same_target [IsDomain R] (s t : E → V) (hloop : ∀ i, s i ≠ t i)
    (P Q : MvPolynomial E R) (h : P*Q = symbolicLap (R := R) s t)
    (i j : E) (he : t i = t j) :
    i ∈ P.vars ↔ j ∈ P.vars := by
  classical
  obtain ⟨hd,hu⟩ := factor_partition s t hloop P Q h
  have hu' : ∀ k : E, k ∈ P.vars ∨ k ∈ Q.vars := by
    intro k
    exact Finset.mem_union.mp (hu.symm ▸ Finset.mem_univ k)
  have hcross : ∀ a b : E, a ∈ P.vars → b ∈ Q.vars → t a = t b → False := by
    intro a b ha hb ht
    have hne : a ≠ b := by
      intro hab
      exact (Finset.disjoint_left.mp hd) ha (hab.symm ▸ hb)
    have hs : coeff (RankOnePencil.powers {a}) (P*Q) ≠ 0 := by rw [h,singleton_coeff _ _ a (hloop a)]; simp
    have ht' : coeff (RankOnePencil.powers {b}) (P*Q) ≠ 0 := by rw [h,singleton_coeff _ _ b (hloop b)]; simp
    have hh := cross_coeff_nonzero P Q hd {a} {b} (by simpa using ha) (by simpa using hb) hs ht'
    rw [show ({a} : Finset E) ∪ {b} = {a,b} by ext k; simp,h,
      duplicate_target_pair_coeff_zero _ _ a b hne ht] at hh
    exact hh rfl
  constructor
  · intro hi
    rcases hu' j with hj|hj
    · exact hj
    · exact (hcross i j hi hj he).elim
  · intro hj
    rcases hu' i with hi|hi
    · exact hi
    · exact (hcross j i hj hi he.symm).elim

theorem factor_embedded_cycle [IsDomain R] (s t : E → V) (hloop : ∀ i,s i ≠ t i)
    (P Q : MvPolynomial E R) (h : P*Q = symbolicLap (R := R) s t)
    (n : ℕ) (e : Fin (n+2) ↪ E) (ht : Function.Injective (t ∘ e))
    (hc : ∀ i,s (e i) = t (e (prev n i))) :
    (∀ i, e i ∈ P.vars) ∨ (∀ i, e i ∈ Q.vars) := by
  classical
  obtain ⟨hd,hu⟩ := factor_partition s t hloop P Q h
  let S : Finset (Fin (n+2)) := Finset.univ.filter (fun i => e i ∈ P.vars)
  let T : Finset (Fin (n+2)) := Finset.univ.filter (fun i => e i ∈ Q.vars)
  by_cases hS : S = Finset.univ
  · left; intro i
    have hm : i ∈ S := hS.symm ▸ Finset.mem_univ i
    simpa [S] using hm
  by_cases hT : T = Finset.univ
  · right; intro i
    have hm : i ∈ T := hT.symm ▸ Finset.mem_univ i
    simpa [T] using hm
  have hs : S.map e ⊆ P.vars := by
    intro i hi
    obtain ⟨j,hj,rfl⟩ := Finset.mem_map.mp hi
    simpa [S] using hj
  have ht' : T.map e ⊆ Q.vars := by
    intro i hi
    obtain ⟨j,hj,rfl⟩ := Finset.mem_map.mp hi
    simpa [T] using hj
  have hcs : coeff (RankOnePencil.powers (S.map e)) (P*Q) ≠ 0 := by
    rw [h,embedded_cycle_proper_coeff _ _ _ _ ht hc S hS]; simp
  have hct : coeff (RankOnePencil.powers (T.map e)) (P*Q) ≠ 0 := by
    rw [h,embedded_cycle_proper_coeff _ _ _ _ ht hc T hT]; simp
  have hcu := cross_coeff_nonzero P Q hd (S.map e) (T.map e) hs ht' hcs hct
  have hST : (S.map e) ∪ (T.map e) = Finset.univ.map e := by
    rw [← Finset.map_union]
    congr 1
    apply Finset.eq_univ_of_forall
    intro i
    have hm : e i ∈ P.vars ∪ Q.vars := hu.symm ▸ Finset.mem_univ _
    simpa [S,T,Finset.mem_union] using hm
  rw [hST,h,embedded_cycle_full_coeff_zero _ _ _ _ ht hc] at hcu
  exact (hcu rfl).elim


def arcLink (s t : E → V) (a b : E) : Prop :=
  t a = t b ∨ ∃ (n : ℕ) (e : Fin (n+2) ↪ E),
    Function.Injective (t ∘ e) ∧ (∀ i, s (e i) = t (e (prev n i))) ∧
      a ∈ Set.range e ∧ b ∈ Set.range e

theorem factor_arcLink [IsDomain R] (s t : E → V) (hloop : ∀ i,s i ≠ t i)
    (P Q : MvPolynomial E R) (h : P*Q = symbolicLap (R := R) s t)
    (a b : E) (hab : arcLink s t a b) :
    a ∈ P.vars ↔ b ∈ P.vars := by
  rcases hab with ht|⟨n,e,he,hc,⟨i,hi⟩,⟨j,hj⟩⟩
  · exact factor_same_target s t hloop P Q h a b ht
  · subst a; subst b
    obtain ⟨hd,_⟩ := factor_partition s t hloop P Q h
    rcases factor_embedded_cycle s t hloop P Q h n e he hc with hp|hq
    · exact iff_of_true (hp i) (hp j)
    · exact iff_of_false (fun h => (Finset.disjoint_left.mp hd) h (hq i))
        (fun h => (Finset.disjoint_left.mp hd) h (hq j))

theorem factor_connected_constant [IsDomain R] [Nonempty E] (s t : E → V)
    (hloop : ∀ i,s i ≠ t i)
    (hconn : ∀ a b, Relation.ReflTransGen (arcLink s t) a b)
    (P Q : MvPolynomial E R) (h : P*Q = symbolicLap (R := R) s t) :
    P = C (coeff 0 P) ∨ Q = C (coeff 0 Q) := by
  classical
  obtain ⟨hd,hu⟩ := factor_partition s t hloop P Q h
  have hinv : ∀ a b : E, a ∈ P.vars ↔ b ∈ P.vars := by
    intro a b
    induction hconn a b with
    | refl => rfl
    | tail _ hab ih => exact ih.trans (factor_arcLink s t hloop P Q h _ _ hab)
  let a : E := Classical.choice inferInstance
  by_cases ha : a ∈ P.vars
  · right
    apply empty_vars_constant
    apply Finset.eq_empty_iff_forall_notMem.mpr
    intro i hi
    exact (Finset.disjoint_left.mp hd) ((hinv a i).mp ha) hi
  · left
    apply empty_vars_constant
    apply Finset.eq_empty_iff_forall_notMem.mpr
    intro i hi
    exact ha ((hinv a i).mpr hi)

theorem normalized_connected_irreducible [IsDomain R] [Nonempty E] (s t : E → V)
    (hloop : ∀ i,s i ≠ t i)
    (hconn : ∀ a b, Relation.ReflTransGen (arcLink s t) a b) :
    Irreducible (symbolicLap (R := R) s t) := by
  classical
  let M := symbolicLap (R := R) s t
  have hm0 : coeff 0 M = 1 := normalized_constant_coeff _ _
  have hmne : M ≠ 0 := by intro hz; simp [hz] at hm0
  rw [irreducible_iff]
  constructor
  · intro hU
    obtain ⟨Q,hQ⟩ := isUnit_iff_dvd_one.mp hU
    have hQne : Q ≠ 0 := by intro hz; simp [hz] at hQ
    let a : E := Classical.choice inferInstance
    have hd : M.degreeOf a ≥ 1 := by
      have hc : RankOnePencil.powers ({a} : Finset E) ∈ M.support := by
        apply MvPolynomial.mem_support_iff.mpr
        dsimp [M]
        rw [singleton_coeff _ _ a (hloop a)]
        simp
      have hh : (RankOnePencil.powers ({a} : Finset E)) a ≤ M.degreeOf a := by
        rw [MvPolynomial.degreeOf_eq_sup]
        exact Finset.le_sup (f := fun d : E →₀ ℕ => d a) hc
      simpa [RankOnePencil.powers_apply] using hh
    have he : (M*Q).degreeOf a = 0 := by rw [← hQ,MvPolynomial.degreeOf_one]
    rw [MvPolynomial.degreeOf_mul_eq hmne hQne] at he
    omega
  · intro P Q h
    have hc : coeff 0 P * coeff 0 Q = 1 := by
      change MvPolynomial.constantCoeff P * MvPolynomial.constantCoeff Q = 1
      rw [← map_mul, ← h]
      exact hm0
    rcases factor_connected_constant s t hloop hconn P Q h.symm with hP|hQ
    · left
      rw [hP]
      exact (IsUnit.of_mul_eq_one _ hc).map (MvPolynomial.C : R →+* MvPolynomial E R)
    · right
      rw [hQ]
      exact (IsUnit.of_mul_eq_one_right _ hc).map (MvPolynomial.C : R →+* MvPolynomial E R)

end DirectedCycleCoeff








#print axioms DirectedCycleCoeff.gram_eq
#print axioms DirectedCycleCoeff.laplacian_entry
#print axioms DirectedCycleCoeff.normalized_det
#print axioms DirectedCycleCoeff.symbolic_eq
#print axioms DirectedCycleCoeff.symbolic_coeff
#print axioms DirectedCycleCoeff.minor_eq_restrict
#print axioms DirectedCycleCoeff.duplicate_target_zero
#print axioms DirectedCycleCoeff.balanced_zero
#print axioms DirectedCycleCoeff.acyclic_distinct_target_one
#print axioms DirectedCycleCoeff.rotatedHeight_prev_lt
#print axioms DirectedCycleCoeff.full_cycle_zero
#print axioms DirectedCycleCoeff.proper_cycle_minor_one
#print axioms DirectedCycleCoeff.proper_cycle_coeff
#print axioms DirectedCycleCoeff.full_cycle_coeff_zero
#print axioms DirectedCycleCoeff.coeff_mul_separate
#print axioms DirectedCycleCoeff.coefficient_support_bound
#print axioms DirectedCycleCoeff.symbolic_degree_le_one
#print axioms DirectedCycleCoeff.powers_support
#print axioms DirectedCycleCoeff.powers_empty
#print axioms DirectedCycleCoeff.powers_disjoint_union
#print axioms DirectedCycleCoeff.cross_coeff_nonzero
#print axioms DirectedCycleCoeff.empty_vars_constant
#print axioms DirectedCycleCoeff.cycle_vars_all
#print axioms DirectedCycleCoeff.cycle_factor_constant
#print axioms DirectedCycleCoeff.cycle_constant_coeff
#print axioms DirectedCycleCoeff.normalized_cycle_irreducible
#print axioms DirectedCycleCoeff.embedded_cycle_minor
#print axioms DirectedCycleCoeff.embedded_cycle_proper_coeff
#print axioms DirectedCycleCoeff.embedded_cycle_full_coeff_zero
#print axioms DirectedCycleCoeff.singleton_coeff
#print axioms DirectedCycleCoeff.duplicate_target_pair_coeff_zero
#print axioms DirectedCycleCoeff.symbolic_vars_all
#print axioms DirectedCycleCoeff.normalized_constant_coeff
#print axioms DirectedCycleCoeff.factor_partition
#print axioms DirectedCycleCoeff.factor_same_target
#print axioms DirectedCycleCoeff.factor_embedded_cycle
#print axioms DirectedCycleCoeff.factor_arcLink
#print axioms DirectedCycleCoeff.factor_connected_constant
#print axioms DirectedCycleCoeff.normalized_connected_irreducible
