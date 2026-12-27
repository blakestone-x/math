import DirectedConnectivity
import Mathlib.Algebra.MvPolynomial.Equiv
import Mathlib.Algebra.MvPolynomial.Nilpotent
import Mathlib.RingTheory.Polynomial.GaussLemma
import Mathlib.RingTheory.Polynomial.UniqueFactorization
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import Mathlib.FieldTheory.Separable

noncomputable section
namespace DirectedMoving
set_option linter.unusedSectionVars false
set_option linter.unnecessarySimpa false
open Matrix Finset
open scoped BigOperators
open DirectedCycleCoeff DirectedConnectivity

variable {E V K : Type*} [Fintype E] [DecidableEq E] [Fintype V] [DecidableEq V] [Field K]

def flip (E K : Type*) [CommRing K] :
    Polynomial (MvPolynomial E K) ≃+* MvPolynomial E (Polynomial K) :=
  (MvPolynomial.pUnitAlgEquiv (MvPolynomial E K)).toRingEquiv.symm.trans
    ((MvPolynomial.commAlgEquiv K PUnit.{1} E).toRingEquiv.trans
      (MvPolynomial.mapEquiv E (MvPolynomial.pUnitAlgEquiv K).toRingEquiv))

theorem flip_X :
    flip E K Polynomial.X = MvPolynomial.C Polynomial.X := by
  change MvPolynomial.map (MvPolynomial.pUnitAlgEquiv K).toRingHom
    (MvPolynomial.commAlgEquiv K PUnit.{1} E
      ((MvPolynomial.pUnitAlgEquiv (MvPolynomial E K)).symm Polynomial.X)) = _
  simp [MvPolynomial.pUnitAlgEquiv_symm_apply, MvPolynomial.pUnitAlgEquiv_apply]

theorem flip_C (p : MvPolynomial E K) :
    flip E K (Polynomial.C p) = MvPolynomial.map Polynomial.C p := by
  change MvPolynomial.map (MvPolynomial.pUnitAlgEquiv K).toRingHom
    (MvPolynomial.commAlgEquiv K PUnit.{1} E
      ((MvPolynomial.pUnitAlgEquiv (MvPolynomial E K)).symm (Polynomial.C p))) = _
  simp [MvPolynomial.pUnitAlgEquiv_symm_apply, MvPolynomial.map_map]
  ext d
  simp [MvPolynomial.coeff_map, MvPolynomial.pUnitAlgEquiv_apply]

def scaleEquiv {F : Type*} [Field F] (a : F) (ha : a ≠ 0) :
    MvPolynomial E F ≃ₐ[F] MvPolynomial E F :=
  AlgEquiv.ofAlgHom (MvPolynomial.aeval (fun i => MvPolynomial.C a * MvPolynomial.X i))
    (MvPolynomial.aeval (fun i => MvPolynomial.C a⁻¹ * MvPolynomial.X i))
    (by ext i; simp [ha])
    (by ext i; simp [ha])

theorem scale_C {F : Type*} [Field F] (a : F) (ha : a ≠ 0) (c : F) :
    scaleEquiv (E := E) a ha (MvPolynomial.C c) = MvPolynomial.C c := by
  simp [scaleEquiv]

theorem scale_X {F : Type*} [Field F] (a : F) (ha : a ≠ 0) (i : E) :
    scaleEquiv a ha (MvPolynomial.X i) = MvPolynomial.C a * MvPolynomial.X i := by
  simp [scaleEquiv]

abbrev LF (K : Type*) [Field K] := FractionRing (Polynomial K)

def lx (K : Type*) [Field K] : LF K := algebraMap (Polynomial K) (LF K) Polynomial.X

theorem lx_ne_zero : lx K ≠ 0 := by
  intro h
  exact Polynomial.X_ne_zero ((IsFractionRing.injective (Polynomial K) (LF K)) (by simpa [lx] using h))

def liftHom (E K : Type*) [Field K] :
    Polynomial (MvPolynomial E K) →+* MvPolynomial E (LF K) :=
  (scaleEquiv (E := E) (lx K) lx_ne_zero).toRingEquiv.toRingHom.comp
    ((MvPolynomial.map (algebraMap (Polynomial K) (LF K))).comp (flip E K).toRingHom)

theorem lift_X : liftHom E K Polynomial.X = MvPolynomial.C (lx K) := by
  simp [liftHom, flip_X, scale_C, lx]

theorem lift_C_X (i : E) :
    liftHom E K (Polynomial.C (MvPolynomial.X i)) =
      MvPolynomial.C (lx K) * MvPolynomial.X i := by
  simp [liftHom, flip_C, scale_X]

theorem lift_C_C (k : K) :
    liftHom E K (Polynomial.C (MvPolynomial.C k)) =
      MvPolynomial.C (algebraMap (Polynomial K) (LF K) (Polynomial.C k)) := by
  simp [liftHom, flip_C, scale_C]


theorem flip_mapC (p : Polynomial K) :
    flip E K (p.map (MvPolynomial.C : K →+* MvPolynomial E K)) = MvPolynomial.C p := by
  have h : (flip E K).toRingHom.comp
      (Polynomial.mapRingHom (MvPolynomial.C : K →+* MvPolynomial E K)) =
      (MvPolynomial.C : Polynomial K →+* MvPolynomial E (Polynomial K)) := by
    apply Polynomial.ringHom_ext
    · intro k
      simp [flip_C]
    · simp [flip_X]
  exact DFunLike.congr_fun h p

theorem lift_unit_pure (p : Polynomial (MvPolynomial E K)) (h : IsUnit (liftHom E K p)) :
    ∃ q : Polynomial K, p = q.map (MvPolynomial.C : K →+* MvPolynomial E K) := by
  classical
  let f := (flip E K) p
  let j := algebraMap (Polynomial K) (LF K)
  have hm : IsUnit (MvPolynomial.map j f) := by
    have hh := h.map (scaleEquiv (E := E) (lx K) lx_ne_zero).symm.toRingEquiv
    simpa [liftHom,f,j] using hh
  obtain ⟨r,_,he⟩ := MvPolynomial.isUnit_iff_eq_C_of_isReduced.mp hm
  have hf : f = MvPolynomial.C (MvPolynomial.coeff 0 f) := by
    ext d
    by_cases hd : d = 0
    · subst d
      simp
    · have hz : MvPolynomial.coeff d (MvPolynomial.map j f) = 0 := by simp [he,Ne.symm hd]
      rw [MvPolynomial.coeff_map] at hz
      have hzero : MvPolynomial.coeff d f = 0 := by
        apply IsFractionRing.injective (Polynomial K) (LF K)
        simpa [j] using hz
      simp [hzero,Ne.symm hd]
  refine ⟨MvPolynomial.coeff 0 f, (flip E K).injective ?_⟩
  rw [flip_mapC]
  exact hf

def symL (s t : E → V) : Matrix V V (MvPolynomial E K) :=
  L s t MvPolynomial.X

def full (s t : E → V) : Polynomial (MvPolynomial E K) := (symL (K := K) s t).charpoly

def moving (s t : E → V) : Polynomial (MvPolynomial E K) := (full (K := K) s t).divX

theorem symbolic_rows_zero [Nonempty V] (s t : E → V) :
    (symL (K := K) s t).mulVec (fun _ => 1) = 0 := by
  classical
  funext v
  simp only [symL, Matrix.mulVec, dotProduct, mul_one, Pi.zero_apply, laplacian_entry]
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero
  intro e _
  rw [← Finset.mul_sum]
  have h : ∑ u : V, (indicator (R := MvPolynomial E K) u (t e) - indicator u (s e)) = 0 := by
    simp [indicator,Finset.sum_sub_distrib]
  rw [h,mul_zero]

theorem full_coeff_zero [Nonempty V] (s t : E → V) :
    (full (K := K) s t).coeff 0 = 0 := by
  have hd : (symL (K := K) s t).det = 0 := by
    apply Matrix.exists_mulVec_eq_zero_iff.mp
    refine ⟨fun _ => 1, ?_, symbolic_rows_zero s t⟩
    intro h
    let v : V := Classical.choice inferInstance
    have hh := congrArg (fun f : V → MvPolynomial E K => f v) h
    change (1 : MvPolynomial E K) = 0 at hh
    exact one_ne_zero hh
  rw [Matrix.det_eq_sign_charpoly_coeff] at hd
  rcases mul_eq_zero.mp hd with hh|hh
  · exact (pow_ne_zero _ (neg_ne_zero.mpr one_ne_zero) hh).elim
  · exact hh

theorem full_eq_X_moving [Nonempty V] (s t : E → V) :
    full (K := K) s t = Polynomial.X * moving s t := by
  have h := Polynomial.X_mul_divX_add (full (K := K) s t)
  rw [full_coeff_zero, Polynomial.C_0, add_zero] at h
  exact h.symm

theorem moving_monic [Nonempty V] (s t : E → V) :
    (moving (K := K) s t).Monic := by
  have h := (Matrix.charpoly_monic (symL (K := K) s t))
  change (full (K := K) s t).leadingCoeff = 1 at h
  rw [full_eq_X_moving,Polynomial.leadingCoeff_mul,Polynomial.leadingCoeff_X,one_mul] at h
  exact h

theorem lift_L_entry (s t : E → V) (u v : V) :
    liftHom E K (Polynomial.C (symL (K := K) s t u v)) =
      MvPolynomial.C (lx K) * L s t MvPolynomial.X u v := by
  classical
  simp only [symL,laplacian_entry,map_sum,map_mul,map_sub,lift_C_X,
    Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro e _
  by_cases h₁ : u = t e <;> by_cases h₂ : v = t e <;> by_cases h₃ : v = s e <;>
    simp [indicator,h₁,h₂,h₃,mul_assoc]

theorem lift_full (s t : E → V) :
    liftHom E K (full (K := K) s t) =
      (MvPolynomial.C (lx K)) ^ Fintype.card V * symbolicLap s t := by
  classical
  unfold full Matrix.charpoly
  rw [RingHom.map_det]
  have h : (liftHom E K).mapMatrix (symL (K := K) s t).charmatrix =
      (MvPolynomial.C (lx K) : MvPolynomial E (LF K)) • ((1 : Matrix V V (MvPolynomial E (LF K))) - L s t MvPolynomial.X) := by
    apply Matrix.ext
    intro i j
    change liftHom E K ((symL (K := K) s t).charmatrix i j) = _
    by_cases hij : i=j
    · subst j
      rw [Matrix.charmatrix_apply_eq,map_sub,lift_X,lift_L_entry]
      simp [mul_sub]
    · rw [Matrix.charmatrix_apply_ne _ _ _ hij,map_neg,lift_L_entry]
      simp [hij]
      ring
  rw [h,Matrix.det_smul]
  rfl

theorem lift_moving [Nonempty V] (s t : E → V) :
    liftHom E K (moving (K := K) s t) =
      (MvPolynomial.C (lx K)) ^ (Fintype.card V-1) * symbolicLap s t := by
  have h := lift_full (K := K) s t
  rw [full_eq_X_moving,map_mul,lift_X] at h
  have hm : Fintype.card V = (Fintype.card V-1)+1 := by
    have := Fintype.card_pos (α:=V)
    omega
  have hh : (MvPolynomial.C (lx K) : MvPolynomial E (LF K)) ≠ 0 := by
    simp [lx_ne_zero]
  apply mul_left_cancel₀ hh
  rw [h]
  nth_rw 1 [hm]
  rw [pow_succ]
  ring


theorem eval_symbolic_L (s t : E → V) (w : E → K) :
    (symL (K := K) s t).map (MvPolynomial.eval w) = L s t w := by
  classical
  apply Matrix.ext
  intro i j
  change MvPolynomial.eval w (symL (K := K) s t i j) = _
  simp only [symL,laplacian_entry,map_sum,map_mul,map_sub,MvPolynomial.eval_X]
  apply Finset.sum_congr rfl
  intro e _
  by_cases h₁ : i = t e <;> by_cases h₂ : j = t e <;> by_cases h₃ : j = s e <;>
    simp [indicator,h₁,h₂,h₃]

theorem eval_full (s t : E → V) (w : E → K) :
    (full (K := K) s t).map (MvPolynomial.eval w) = (L s t w).charpoly := by
  rw [full, ← Matrix.charpoly_map,eval_symbolic_L]

theorem eval_zero_full (s t : E → V) :
    (full (K := K) s t).map (MvPolynomial.eval (fun _ => 0)) =
      Polynomial.X ^ Fintype.card V := by
  rw [eval_full]
  have h : L s t (fun _ => (0:K)) = 0 := by
    ext i j
    simp [laplacian_entry]
  rw [h,Matrix.charpoly_zero]

theorem eval_zero_moving [Nonempty V] (s t : E → V) :
    (moving (K := K) s t).map (MvPolynomial.eval (fun _ => 0)) =
      Polynomial.X ^ (Fintype.card V-1) := by
  have h := eval_zero_full (K := K) s t
  rw [full_eq_X_moving,Polynomial.map_mul,Polynomial.map_X] at h
  have hh : Fintype.card V = (Fintype.card V-1)+1 := by
    have := Fintype.card_pos (α:=V)
    omega
  apply mul_left_cancel₀ Polynomial.X_ne_zero
  rw [h,← pow_succ',← hh]

theorem map_C_eval_zero (p : Polynomial K) :
    (p.map (MvPolynomial.C : K →+* MvPolynomial E K)).map
      (MvPolynomial.eval (fun _ => 0)) = p := by
  rw [Polynomial.map_map]
  have h : (MvPolynomial.eval (fun _ : E => (0:K))).comp
      (MvPolynomial.C : K →+* MvPolynomial E K) = RingHom.id K := by
    ext k
    simp
  rw [h, Polynomial.map_id]

theorem factor_X_pow_unit (a b : Polynomial K) (ha : a.coeff 0 ≠ 0)
    (m : ℕ) (h : a*b = Polynomial.X ^ m) : IsUnit a := by
  induction m generalizing b with
  | zero => exact IsUnit.of_mul_eq_one b (by simpa using h)
  | succ m ih =>
    have hd : Polynomial.X ∣ a*b := by
      rw [h,pow_succ']
      exact dvd_mul_right _ _
    rcases (Polynomial.prime_X (R:=K)).dvd_mul.mp hd with hda|hdb
    · exact (ha (Polynomial.X_dvd_iff.mp hda)).elim
    · obtain ⟨b',hb'⟩ := hdb
      apply ih b'
      have hh : Polynomial.X * (a*b') = Polynomial.X * Polynomial.X ^ m := by
        rw [← pow_succ',← h, hb']
        ring
      exact mul_left_cancel₀ Polynomial.X_ne_zero hh

theorem lift_moving_irreducible [Nonempty V] [Nonempty E] (s t : E → V)
    (hloop : ∀ e,s e≠t e) (hconn : strong s t) :
    Irreducible (liftHom E K (moving (K := K) s t)) := by
  rw [lift_moving]
  have hu : IsUnit ((MvPolynomial.C (lx K) : MvPolynomial E (LF K)) ^ (Fintype.card V-1)) :=
    ((isUnit_iff_ne_zero.mpr (lx_ne_zero (K:=K))).map
      (MvPolynomial.C : LF K →+* MvPolynomial E (LF K))).pow _
  exact (associated_unit_mul_left _ _ hu).symm.irreducible
    (normalized_strong_irreducible s t hloop hconn)

theorem pure_factor_of_moving_unit [Nonempty V] (s t : E → V)
    (hconst : (moving (K := K) s t).coeff 0 ≠ 0)
    (P Q : Polynomial (MvPolynomial E K)) (h : moving s t = P*Q)
    (hp : IsUnit (liftHom E K P)) : IsUnit P := by
  obtain ⟨p,hp'⟩ := lift_unit_pure P hp
  have hp0 : p.coeff 0 ≠ 0 := by
    intro hz
    apply hconst
    rw [h,hp',Polynomial.coeff_zero_eq_eval_zero,Polynomial.eval_mul,
      ← Polynomial.coeff_zero_eq_eval_zero,Polynomial.coeff_map]
    simp [hz]
  have he := eval_zero_moving (K:=K) s t
  rw [h,Polynomial.map_mul,hp',map_C_eval_zero] at he
  rw [hp']
  exact (factor_X_pow_unit p _ hp0 _ he).map
    (Polynomial.mapRingHom (MvPolynomial.C : K →+* MvPolynomial E K))

theorem moving_irreducible_of_const [Nonempty V] [Nonempty E] (s t : E → V)
    (hloop : ∀ e,s e≠t e) (hconn : strong s t)
    (hconst : (moving (K := K) s t).coeff 0 ≠ 0) :
    Irreducible (moving (K := K) s t) := by
  have hi := lift_moving_irreducible (K := K) s t hloop hconn
  rw [irreducible_iff]
  constructor
  · intro h
    exact hi.not_isUnit (h.map (liftHom E K))
  · intro P Q h
    have hm := congrArg (liftHom E K) h
    rw [map_mul] at hm
    rcases hi.isUnit_or_isUnit hm with hp|hq
    · exact Or.inl (pure_factor_of_moving_unit s t hconst P Q h hp)
    · rw [mul_comm] at h
      exact Or.inr (pure_factor_of_moving_unit s t hconst Q P h hq)

theorem moving_fraction_irreducible_of_const [Nonempty V] [Nonempty E] (s t : E → V)
    (hloop : ∀ e,s e≠t e) (hconn : strong s t)
    (hconst : (moving (K := K) s t).coeff 0 ≠ 0) :
    Irreducible ((moving (K := K) s t).map
      (algebraMap (MvPolynomial E K) (FractionRing (MvPolynomial E K)))) :=
  (Polynomial.Monic.irreducible_iff_irreducible_map_fraction_map (moving_monic s t)).mp
    (moving_irreducible_of_const s t hloop hconn hconst)


def PathLength (s t : E → V) (root v : V) (n : ℕ) : Prop :=
  ∃ l : List V, l.IsChain (step s t) ∧ l.head? = some root ∧ l.getLast? = some v ∧ l.length = n

theorem pathLength_exists (s t : E → V) (hconn : strong s t) (root v : V) :
    ∃ n, PathLength s t root v n := by
  obtain ⟨l,_,hc,hh,hl⟩ := simple_list_of_reach (hconn root v)
  exact ⟨l.length,l,hc,hh,hl,rfl⟩

def height (s t : E → V) (hconn : strong s t) (root v : V) : ℕ := by
  classical
  exact Nat.find (pathLength_exists s t hconn root v)

theorem height_spec (s t : E → V) (hconn : strong s t) (root v : V) :
    PathLength s t root v (height s t hconn root v) := by
  classical
  exact Nat.find_spec (pathLength_exists s t hconn root v)

theorem height_min (s t : E → V) (hconn : strong s t) (root v : V)
    (n : ℕ) (h : PathLength s t root v n) : height s t hconn root v ≤ n := by
  classical
  exact Nat.find_min' (pathLength_exists s t hconn root v) h

theorem parent_exists (s t : E → V) (hconn : strong s t) (root v : V)
    (hv : v ≠ root) : ∃ e : E,t e = v ∧
      height s t hconn root (s e) < height s t hconn root v := by
  classical
  obtain ⟨l,hchain,hhead,hlast,hlen⟩ := height_spec s t hconn root v
  have hl : 2 ≤ l.length := by
    cases l with
    | nil => simp at hhead
    | cons a as =>
      cases as with
      | nil =>
        simp at hhead hlast
        exact (hv (hlast.symm.trans hhead)).elim
      | cons b bs => simp
  let u := l[l.length-2]'(by omega)
  have hprev : PathLength s t root u (l.length-1) := by
    refine ⟨l.dropLast,hchain.dropLast,?_,?_,List.length_dropLast⟩
    · rw [List.head?_dropLast,if_pos (by omega),hhead]
    · rw [List.getLast?_dropLast,if_neg (by omega), List.getElem?_eq_getElem (by omega)]
  have hmin := height_min s t hconn root u _ hprev
  rw [List.getLast?_eq_getElem?, List.getElem?_eq_getElem (by omega)] at hlast
  have hvlast := Option.some.inj hlast
  have hstep := (List.isChain_iff_getElem.mp hchain) (l.length-2) (by omega)
  have hh : l.length-2+1 = l.length-1 := by omega
  have hstep' : step s t u v := by
    dsimp [u]
    simp only [hh,hvlast] at hstep
    exact hstep
  obtain ⟨e,hs,ht⟩ := hstep'
  refine ⟨e,ht,?_⟩
  rw [hs,← hlen]
  omega

def parent (s t : E → V) (hconn : strong s t) (root : V) (v : {v : V // v ≠ root}) : E :=
  Classical.choose (parent_exists s t hconn root v.val v.property)

theorem parent_target (s t : E → V) (hconn : strong s t) (root : V)
    (v : {v : V // v ≠ root}) : t (parent s t hconn root v) = v.val :=
  (Classical.choose_spec (parent_exists s t hconn root v.val v.property)).1

theorem parent_height (s t : E → V) (hconn : strong s t) (root : V)
    (v : {v : V // v ≠ root}) :
    height s t hconn root (s (parent s t hconn root v)) < height s t hconn root v.val :=
  (Classical.choose_spec (parent_exists s t hconn root v.val v.property)).2

def treeW (s t : E → V) (hconn : strong s t) (root : V) (e : E) : K := by
  classical
  exact if e ∈ Set.range (parent s t hconn root) then 1 else 0

theorem tree_row_root (s t : E → V) (hconn : strong s t) (root j : V) :
    L s t (treeW (K:=K) s t hconn root) root j = 0 := by
  classical
  rw [laplacian_entry]
  apply Finset.sum_eq_zero
  intro e _
  by_cases he : e ∈ Set.range (parent s t hconn root)
  · obtain ⟨v,hv⟩ := he
    have ht : t e = v.val := hv ▸ parent_target s t hconn root v
    have hn : root ≠ t e := by rw [ht]; exact Ne.symm v.property
    simp [indicator,hn]
  · simp [treeW,he]

theorem tree_row_parent (s t : E → V) (hconn : strong s t) (root : V)
    (i : {v : V // v ≠ root}) (j : V) :
    L s t (treeW (K:=K) s t hconn root) i.val j =
      indicator j i.val - indicator j (s (parent s t hconn root i)) := by
  classical
  rw [laplacian_entry]
  rw [Finset.sum_eq_single (parent s t hconn root i)]
  · simp [treeW,parent_target,indicator]
  · intro e _ hne
    by_cases he : e ∈ Set.range (parent s t hconn root)
    · obtain ⟨v,hv⟩ := he
      have ht : t e = v.val := hv ▸ parent_target s t hconn root v
      have hn : i.val ≠ t e := by
        intro h
        have heq : i = v := Subtype.ext (h.trans ht)
        exact hne (hv.symm.trans (congrArg (parent s t hconn root) heq.symm))
      simp [indicator,hn]
    · simp [treeW,he]
  · simp


theorem tree_charpoly (s t : E → V) (hconn : strong s t) (root : V) :
    (L s t (treeW (K:=K) s t hconn root)).charpoly =
      Polynomial.X * (Polynomial.X - 1) ^ (Fintype.card V-1) := by
  classical
  let A := L s t (treeW (K:=K) s t hconn root)
  let b : V → ℕᵒᵈ := fun i => OrderDual.toDual (height s t hconn root i)
  let f : V → Polynomial K := fun i => if i = root then Polynomial.X else Polynomial.X - 1
  have htri : A.BlockTriangular b := by
    intro i j hij
    change height s t hconn root i < height s t hconn root j at hij
    by_cases hir : i = root
    · subst i
      exact tree_row_root s t hconn root j
    · have hne : j ≠ i := by
        intro h; rw [h] at hij; exact Nat.lt_irrefl _ hij
      let i' : {v : V // v ≠ root} := ⟨i,hir⟩
      have hp := parent_height s t hconn root i'
      have hne' : j ≠ s (parent s t hconn root i') := by
        intro h
        rw [← h] at hp
        exact (Nat.lt_asymm hij hp)
      change L s t (treeW (K:=K) s t hconn root) i'.val j = 0
      rw [tree_row_parent]
      simp [indicator,i',hne,hne']
  have hblocks : ∀ k : ℕᵒᵈ, A.charmatrix.toSquareBlock b k = Matrix.diagonal (fun i => f i.val) := by
    intro k
    apply Matrix.ext
    intro i j
    have hb : height s t hconn root i.val = height s t hconn root j.val :=
      congrArg OrderDual.ofDual (i.property.trans j.property.symm)
    have hne : i.val = j.val ↔ i = j := ⟨Subtype.ext,fun h => congrArg Subtype.val h⟩
    have ha : A i.val j.val = if i.val = root then 0 else indicator j.val i.val := by
      by_cases hir : i.val = root
      · simp [hir,A,tree_row_root]
      · let i' : {v : V // v ≠ root} := ⟨i.val,hir⟩
        have hp := parent_height s t hconn root i'
        have hne' : j.val ≠ s (parent s t hconn root i') := by
          intro he
          rw [← he,← hb] at hp
          exact Nat.lt_irrefl _ hp
        change L s t (treeW (K:=K) s t hconn root) i'.val j.val = _
        rw [tree_row_parent]
        simp [indicator,i',hir,hne']
    change A.charmatrix i.val j.val = _
    rw [Matrix.charmatrix_apply,ha]
    by_cases hij : i = j
    · subst j
      by_cases hir : i.val = root <;> simp [f,hir,indicator]
    · have hij' := fun h : i.val = j.val => hij (Subtype.ext h)
      simp [Matrix.diagonal_apply,hij,indicator,Ne.symm hij']
      exact hij'
  change A.charmatrix.det = _
  rw [htri.charmatrix.det]
  simp_rw [hblocks,Matrix.det_diagonal]
  have heq : (∏ k ∈ Finset.univ.image b, ∏ i : {i // b i=k}, f i.val) = ∏ i : V, f i := by
    have he : ∀ k : ℕᵒᵈ, (∏ i : {i // b i=k}, f i.val) =
        ∏ i ∈ Finset.univ.filter (fun x => b x = k), f i := by
      intro k
      exact (Finset.prod_subtype _ (by intro i; simp) f).symm
    simp_rw [he]
    exact Finset.prod_fiberwise_of_maps_to (fun i _ => Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩) f
  rw [heq]
  have hprod := (Finset.prod_erase_mul (Finset.univ : Finset V) f (Finset.mem_univ root)).symm
  rw [hprod]
  have hconst : (∏ i ∈ (Finset.univ : Finset V).erase root, f i) =
      (Polynomial.X - 1) ^ (Fintype.card V-1) := by
    calc
      (∏ i ∈ (Finset.univ : Finset V).erase root, f i) =
          ∏ _i ∈ (Finset.univ : Finset V).erase root, (Polynomial.X - 1) := by
        apply Finset.prod_congr rfl
        intro i hi
        simp [f,(Finset.mem_erase.mp hi).1]
      _ = _ := by simp [Finset.card_erase_of_mem (Finset.mem_univ root)]
  rw [hconst]
  simp [f,mul_comm]

theorem moving_tree_specialization [Nonempty V] (s t : E → V)
    (hconn : strong s t) (root : V) :
    (moving (K:=K) s t).map (MvPolynomial.eval (treeW s t hconn root)) =
      (Polynomial.X - 1) ^ (Fintype.card V-1) := by
  have h := eval_full (K:=K) s t (treeW s t hconn root)
  rw [full_eq_X_moving,Polynomial.map_mul,Polynomial.map_X,tree_charpoly] at h
  exact mul_left_cancel₀ Polynomial.X_ne_zero h

theorem moving_constant_ne_zero [Nonempty V] (s t : E → V) (hconn : strong s t) :
    (moving (K:=K) s t).coeff 0 ≠ 0 := by
  classical
  let root : V := Classical.choice inferInstance
  intro hz
  have h := congrArg (fun p : Polynomial K => p.coeff 0) (moving_tree_specialization (K:=K) s t hconn root)
  change ((moving (K:=K) s t).map (MvPolynomial.eval (treeW s t hconn root))).coeff 0 =
    ((Polynomial.X - 1 : Polynomial K) ^ (Fintype.card V-1)).coeff 0 at h
  rw [Polynomial.coeff_map,hz,map_zero,Polynomial.coeff_zero_eq_eval_zero,Polynomial.eval_pow] at h
  simp at h
  exact pow_ne_zero _ (neg_ne_zero.mpr one_ne_zero) h.symm

theorem moving_strong_irreducible [Nonempty V] [Nonempty E] (s t : E → V)
    (hloop : ∀ e,s e≠t e) (hconn : strong s t) :
    Irreducible (moving (K:=K) s t) :=
  moving_irreducible_of_const s t hloop hconn (moving_constant_ne_zero s t hconn)

theorem moving_strong_fraction_irreducible [Nonempty V] [Nonempty E] (s t : E → V)
    (hloop : ∀ e,s e≠t e) (hconn : strong s t) :
    Irreducible ((moving (K := K) s t).map
      (algebraMap (MvPolynomial E K) (FractionRing (MvPolynomial E K)))) :=
  moving_fraction_irreducible_of_const s t hloop hconn (moving_constant_ne_zero s t hconn)


theorem moving_degree (s t : E → V) :
    (moving (K:=K) s t).natDegree = Fintype.card V-1 := by
  simp [moving,Polynomial.natDegree_divX_eq_natDegree_tsub_one,full]

theorem moving_fraction_degree (s t : E → V) :
    ((moving (K:=K) s t).map
      (algebraMap (MvPolynomial E K) (FractionRing (MvPolynomial E K)))).natDegree =
        Fintype.card V-1 := by
  rw [Polynomial.natDegree_map_eq_of_injective
    (IsFractionRing.injective (MvPolynomial E K) (FractionRing (MvPolynomial E K))), moving_degree]

theorem X_coprime_of_const_ne {F : Type*} [Field F] (p : Polynomial F) (h : p.coeff 0 ≠ 0) :
    IsCoprime Polynomial.X p := by
  refine ⟨-(Polynomial.C (p.coeff 0)⁻¹ * p.divX), Polynomial.C (p.coeff 0)⁻¹, ?_⟩
  calc
    -(Polynomial.C (p.coeff 0)⁻¹ * p.divX) * Polynomial.X +
        Polynomial.C (p.coeff 0)⁻¹ * p =
      Polynomial.C (p.coeff 0)⁻¹ * (p - Polynomial.X * p.divX) := by ring
    _ = Polynomial.C (p.coeff 0)⁻¹ * Polynomial.C (p.coeff 0) := by
      have he := Polynomial.X_mul_divX_add p
      have hs : p - Polynomial.X * p.divX = Polynomial.C (p.coeff 0) := by
        linear_combination -he
      rw [hs]
    _ = 1 := by rw [← Polynomial.C_mul,inv_mul_cancel₀ h, Polynomial.C_1]

theorem moving_fraction_separable [CharZero K] [Nonempty V] [Nonempty E]
    (s t : E → V) (hloop : ∀ e,s e≠t e) (hconn : strong s t) :
    ((moving (K := K) s t).map
      (algebraMap (MvPolynomial E K) (FractionRing (MvPolynomial E K)))).Separable :=
  (moving_strong_fraction_irreducible s t hloop hconn).separable

theorem full_fraction_separable [CharZero K] [Nonempty V] [Nonempty E]
    (s t : E → V) (hloop : ∀ e,s e≠t e) (hconn : strong s t) :
    ((full (K := K) s t).map
      (algebraMap (MvPolynomial E K) (FractionRing (MvPolynomial E K)))).Separable := by
  rw [full_eq_X_moving, Polynomial.map_mul,Polynomial.map_X]
  apply Polynomial.separable_X.mul (moving_fraction_separable s t hloop hconn)
  apply X_coprime_of_const_ne
  rw [Polynomial.coeff_map]
  exact fun h => moving_constant_ne_zero s t hconn
    ((IsFractionRing.injective (MvPolynomial E K) (FractionRing (MvPolynomial E K))) (by simpa using h))

end DirectedMoving






#print axioms DirectedMoving.flip_X
#print axioms DirectedMoving.flip_C
#print axioms DirectedMoving.scale_C
#print axioms DirectedMoving.scale_X
#print axioms DirectedMoving.lx_ne_zero
#print axioms DirectedMoving.lift_X
#print axioms DirectedMoving.lift_C_X
#print axioms DirectedMoving.lift_C_C
#print axioms DirectedMoving.flip_mapC
#print axioms DirectedMoving.lift_unit_pure
#print axioms DirectedMoving.symbolic_rows_zero
#print axioms DirectedMoving.full_coeff_zero
#print axioms DirectedMoving.full_eq_X_moving
#print axioms DirectedMoving.moving_monic
#print axioms DirectedMoving.lift_L_entry
#print axioms DirectedMoving.lift_full
#print axioms DirectedMoving.lift_moving
#print axioms DirectedMoving.eval_symbolic_L
#print axioms DirectedMoving.eval_full
#print axioms DirectedMoving.eval_zero_full
#print axioms DirectedMoving.eval_zero_moving
#print axioms DirectedMoving.map_C_eval_zero
#print axioms DirectedMoving.factor_X_pow_unit
#print axioms DirectedMoving.lift_moving_irreducible
#print axioms DirectedMoving.pure_factor_of_moving_unit
#print axioms DirectedMoving.moving_irreducible_of_const
#print axioms DirectedMoving.moving_fraction_irreducible_of_const
#print axioms DirectedMoving.pathLength_exists
#print axioms DirectedMoving.height_spec
#print axioms DirectedMoving.height_min
#print axioms DirectedMoving.parent_exists
#print axioms DirectedMoving.parent_target
#print axioms DirectedMoving.parent_height
#print axioms DirectedMoving.tree_row_root
#print axioms DirectedMoving.tree_row_parent
#print axioms DirectedMoving.tree_charpoly
#print axioms DirectedMoving.moving_tree_specialization
#print axioms DirectedMoving.moving_constant_ne_zero
#print axioms DirectedMoving.moving_strong_irreducible
#print axioms DirectedMoving.moving_strong_fraction_irreducible
#print axioms DirectedMoving.moving_degree
#print axioms DirectedMoving.moving_fraction_degree
#print axioms DirectedMoving.X_coprime_of_const_ne
#print axioms DirectedMoving.moving_fraction_separable
#print axioms DirectedMoving.full_fraction_separable
