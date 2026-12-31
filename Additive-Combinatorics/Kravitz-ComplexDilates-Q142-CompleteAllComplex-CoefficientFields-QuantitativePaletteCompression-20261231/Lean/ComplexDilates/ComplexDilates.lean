import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Finset.Card
import Mathlib.Tactic
namespace ComplexDilates
open scoped BigOperators
open Finset
variable {R : Type*} [CommRing R]
variable {V : Type*} [Fintype V] [DecidableEq V]

theorem local_role_zero (l mu : V → R) (v : V) (u : R)
    (hu : l v * u = 1) (hm : mu = 0) :
    ∃ q : V → R, ∑ i, l i * q i = 1 ∧ ∑ i, mu i * q i = 0 := by
  refine ⟨fun i => if i = v then u else 0, ?_, ?_⟩
  · simpa [mul_ite] using hu
  · simp [hm]

theorem local_role_minor (l mu : V → R) (v w : V) (u : R)
    (hu : (l v * mu w - l w * mu v) * u = 1) :
    ∃ q : V → R, ∑ i, l i * q i = 1 ∧ ∑ i, mu i * q i = 0 := by
  let q : V → R := fun i => (if i = v then mu w * u else 0) -
    (if i = w then mu v * u else 0)
  refine ⟨q, ?_, ?_⟩
  · simp only [q, mul_sub, sum_sub_distrib, mul_ite, mul_zero, sum_ite_eq', mem_univ, if_true]
    linear_combination hu
  · simp only [q, mul_sub, sum_sub_distrib, mul_ite, mul_zero, sum_ite_eq', mem_univ, if_true]
    ring

theorem local_role_field {K : Type*} [Field K] (l mu : V → K) (v : V)
    (hl : l v ≠ 0) (h : ¬ ∃ c : K, c ≠ 0 ∧ mu = fun i => c * l i) :
    ∃ q : V → K, ∑ i, l i * q i = 1 ∧ ∑ i, mu i * q i = 0 := by
  by_cases hm : mu = 0
  · exact local_role_zero l mu v (l v)⁻¹ (mul_inv_cancel₀ hl) hm
  · have hex : ∃ w, l v * mu w - l w * mu v ≠ 0 := by
      by_contra! hh
      have he (w : V) : mu w = (mu v / l v) * l w := by
        field_simp
        linear_combination hh w
      apply h
      refine ⟨mu v / l v, ?_, funext he⟩
      intro hz
      apply hm
      funext w
      simp [he w, hz]
    obtain ⟨w, hw⟩ := hex
    exact local_role_minor l mu v w _ (mul_inv_cancel₀ hw)
section Stage
variable {S : Type*} [CommRing S]
variable {I X J : Type*} [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq X]
variable {P : Type*} 
variable (l : I → V → R) (phi : I → V → R → R)
variable (l' : P → I → V → S) (q : P → I → R → V → S)

def lift (i : I) (v : V) (x : R × (P → S)) : R × (P → S) :=
  (phi i v x.1, fun p => q p i x.1 v * x.2 p)

omit [DecidableEq V] [Fintype I] [DecidableEq I] in
theorem lift_source (h : ∀ i x, ∑ v, l i v * phi i v x = x)
    (hq : ∀ p i x, ∑ v, l' p i v * q p i x v = 1)
    (i : I) (x : R × (P → S)) :
    (∑ v, (l i v, fun p => l' p i v) * lift phi q i v x) = x := by
  apply Prod.ext
  · simpa [lift, Prod.fst_sum] using h i x.1
  · funext p
    simp only [lift, Prod.snd_sum, Prod.snd_mul, Pi.mul_apply, Finset.sum_apply]
    simp_rw [← mul_assoc]
    rw [← sum_mul, hq]
    simp

variable [Fintype X]
def aggregate (a : J → S) (tag : J → I × X) (slot : J → V) (ix : I × X) (v : V) : S :=
  ∑ j ∈ univ.filter (fun j => tag j = ix ∧ slot j = v), a j

theorem target_zero (a : J → S) (tag : J → I × X) (slot : J → V)
    (qq : I × X → V → S) (y : I × X → S)
    (h : ∀ ix, ∑ v, aggregate a tag slot ix v * qq ix v = 0) :
    ∑ j, a j * (qq (tag j) (slot j) * y (tag j)) = 0 := by
  have hh : ∑ ix, (∑ v, aggregate a tag slot ix v * qq ix v) * y ix = 0 := by
    simp [h]
  rw [← hh]
  simp only [aggregate, sum_filter, sum_mul, ite_mul, zero_mul]
  -- reorder finite sums
  rw [sum_comm]
  simp_rw [sum_comm (s := (univ : Finset (I × X))) (t := (univ : Finset J))]
  rw [sum_comm]
  apply sum_congr rfl
  intro j hj
  simp_rw [mul_assoc]
  simp [ite_and]

theorem success_zero (a : J → S) (tag : J → I × X) (slot : J → V)
    (qq : I × X → V → S) (y : J → S)
    (hy : ∀ j k, tag j = tag k → y j = y k)
    (h : ∀ ix, ∑ v, aggregate a tag slot ix v * qq ix v = 0) :
    ∑ j, a j * (qq (tag j) (slot j) * y j) = 0 := by
  classical
  let yy : I × X → S := fun ix =>
    if h : ∃ j, tag j = ix then y (Classical.choose h) else 0
  have he (j : J) : yy (tag j) = y j := by
    have hj : ∃ k, tag k = tag j := ⟨j, rfl⟩
    simp only [yy, dif_pos hj]
    exact hy _ _ (Classical.choose_spec hj)
  simpa only [he] using target_zero a tag slot qq yy h

theorem simultaneous_success_zero (a : P → J → S) (tag : J → I × X)
    (slot : J → V) (qq : P → I × X → V → S) (y : P → J → S)
    (hy : ∀ p j k, tag j = tag k → y p j = y p k)
    (good : Set P)
    (h : ∀ p ∈ good, ∀ ix, ∑ v, aggregate (a p) tag slot ix v * qq p ix v = 0) :
    ∀ p ∈ good, (∑ j, a p j * (qq p (tag j) (slot j) * y p j)) = 0 :=
  fun p hp => success_zero (a p) tag slot (qq p) (y p) (hy p) (h p hp)

end Stage

section Stagnation
variable {J X : Type*} [Fintype J] [Nonempty J] [DecidableEq X]

def distinctCount (f : J → X) : ℕ := (univ.image f).card

theorem distinctCount_pos (f : J → X) : 0 < distinctCount f := by
  classical
  unfold distinctCount
  exact card_pos.mpr ⟨f (Classical.choice inferInstance), mem_image.mpr
    ⟨Classical.choice inferInstance, mem_univ _, rfl⟩⟩

omit [Nonempty J] in
theorem distinctCount_le (f : J → X) : distinctCount f ≤ Fintype.card J :=
  card_image_le

omit [Nonempty J] in
theorem count_mono_factor (coarse fine : J → X) (p : X → X)
    (h : ∀ j, p (fine j) = coarse j) : distinctCount coarse ≤ distinctCount fine := by
  unfold distinctCount
  have hh : univ.image coarse = (univ.image fine).image p := by
    rw [image_image]
    congr 1
    funext j
    exact (h j).symm
  rw [hh]
  exact card_image_le

omit [Nonempty J] in
theorem fiber_stable (coarse fine : J → X) (p : X → X)
    (h : ∀ j, p (fine j) = coarse j) (he : distinctCount coarse = distinctCount fine) :
    ∀ j k, coarse j = coarse k → fine j = fine k := by
  have hh : univ.image coarse = (univ.image fine).image p := by
    rw [image_image]
    congr 1
    funext j
    exact (h j).symm
  have hc : ((univ.image fine).image p).card = (univ.image fine).card := by
    rw [← hh]
    exact he
  have hi := (card_image_iff.mp hc)
  intro j k hj
  apply hi (mem_image.mpr ⟨j, mem_univ _, rfl⟩) (mem_image.mpr ⟨k, mem_univ _, rfl⟩)
  simpa [h] using hj

theorem stagnation (f : ℕ → J → X) (p : ℕ → X → X)
    (m : ℕ) (hm : Fintype.card J ≤ m)
    (h : ∀ n j, p n (f (n+1) j) = f n j) :
    ∃ n < m, ∀ j k, f n j = f n k → f (n+1) j = f (n+1) k := by
  by_contra! hn
  have hs (n : ℕ) (hnm : n < m) : distinctCount (f n) < distinctCount (f (n+1)) := by
    have hle := count_mono_factor (f n) (f (n+1)) (p n) (h n)
    by_contra! hh
    obtain ⟨j,k,hjk,hne⟩ := hn n hnm
    exact hne (fiber_stable (f n) (f (n+1)) (p n) (h n) (le_antisymm hle hh) j k hjk)
  have hb (n : ℕ) (hnm : n ≤ m) : n+1 ≤ distinctCount (f n) := by
    induction n with
    | zero => exact distinctCount_pos _
    | succ n ih =>
      have h1 := ih (by omega)
      have h2 := hs n (by omega)
      omega
  have h1 := hb m le_rfl
  have h2 := distinctCount_le (f m)
  omega

end Stagnation
section Sumsets
variable {I : Type*} [Fintype I] [DecidableEq I]
def dilate (l : V → R) (A : Set R) : Set R :=
  {z | ∃ x : V → R, (∀ v, x v ∈ A) ∧ ∑ v, l v * x v = z}

def paletteSet (phi : I → V → R → R) : Set R :=
  {z | ∃ i v x, phi i v x = z}

omit [DecidableEq V] [Fintype I] [DecidableEq I] in
theorem source_full (l : I → V → R) (phi : I → V → R → R)
    (h : ∀ i x, ∑ v, l i v * phi i v x = x) (i : I) :
    dilate (l i) (paletteSet phi) = Set.univ := by
  ext z
  simp only [Set.mem_univ, iff_true]
  exact ⟨fun v => phi i v z, fun v => ⟨i,v,z,rfl⟩, h i z⟩

variable {J : Type*} [Fintype J] [DecidableEq J]
def taggedOutput (a : J → R) (phi : I → V → R → R)
    (tag : J → I × V × R) : R :=
  ∑ j, a j * phi (tag j).1 (tag j).2.1 (tag j).2.2

omit [Fintype V] [DecidableEq V] [Fintype I] [DecidableEq I] [DecidableEq J] in
theorem target_representation (a : J → R) (phi : I → V → R → R) :
    dilate a (paletteSet phi) = Set.range (taggedOutput a phi) := by
  classical
  ext z
  constructor
  · rintro ⟨x,hx,he⟩
    choose i v y hy using hx
    refine ⟨fun j => (i j,v j,y j), ?_⟩
    simpa [taggedOutput,hy] using he
  · rintro ⟨tag,htag⟩
    exact ⟨fun j => phi (tag j).1 (tag j).2.1 (tag j).2.2,
      fun j => ⟨_,_,_,rfl⟩, htag⟩
def dominates (l : V → R) (a : J → R) : Prop :=
  ∃ r : R, r ≠ 0 ∧ ∃ f : J → Option V,
    ∀ v, (∑ j ∈ univ.filter (fun j => f j = some v), a j) = r * l v

omit [DecidableEq J] in
theorem dominance_translate {K : Type*} [Field K] (l : V → K) (a : J → K)
    (A : Set K) (x0 : K) (hx0 : x0 ∈ A) (h : dominates l a) :
    ∃ r : K, r ≠ 0 ∧ ∃ b : K, ∀ z ∈ dilate l A, r*z+b ∈ dilate a A := by
  obtain ⟨r,hr,f,hf⟩ := h
  refine ⟨r,hr,(∑ j ∈ univ.filter (fun j => f j = none), a j) * x0, ?_⟩
  rintro z ⟨x,hx,hz⟩
  let y (j : J) := (f j).elim x0 x
  refine ⟨y, ?_, ?_⟩
  · intro j
    cases h : f j with
    | none => simpa [y,h] using hx0
    | some v => simpa [y,h] using hx v
  · rw [← hz, mul_sum]
    simp only [← mul_assoc, ← hf, sum_filter, sum_mul, ite_mul, zero_mul]
    rw [sum_comm, ← sum_add_distrib]
    apply sum_congr rfl
    intro j hj
    cases h : f j with
    | none => simp [y,h]
    | some v => simp [y,h]

omit [DecidableEq J] in
theorem dominance_card {K : Type*} [Field K]
    (l : V → K) (a : J → K) (A : Set K) (x0 : K) (hx0 : x0 ∈ A)
    (h : dominates l a) (hfinite : (dilate a A).Finite) :
    (dilate l A).ncard ≤ (dilate a A).ncard := by
  obtain ⟨r,hr,b,hsub⟩ := dominance_translate l a A x0 hx0 h
  have hi : Function.Injective (fun z : K => r*z+b) := by
    intro x y he
    exact mul_left_cancel₀ hr (add_right_cancel he)
  exact (Set.ncard_image_of_injective (s := dilate l A) hi).symm.le.trans
    (Set.ncard_le_ncard (Set.image_subset_iff.mpr hsub) hfinite)

omit [DecidableEq V] in
theorem dilate_finite (l : V → R) (A : Set R) (hA : A.Finite) :
    (dilate l A).Finite := by
  classical
  letI := hA.fintype
  have he : dilate l A = Set.range (fun x : V → A => ∑ v, l v * (x v).1) := by
    ext z
    constructor
    · rintro ⟨x,hx,hz⟩
      exact ⟨fun v => ⟨x v,hx v⟩,hz⟩
    · rintro ⟨x,hx⟩
      exact ⟨fun v => (x v).1,fun v => (x v).2,hx⟩
  rw [he]
  exact Set.finite_range _

omit [DecidableEq J] in
theorem dominance_finite_card {K : Type*} [Field K]
    (l : V → K) (a : J → K) (A : Set K) (x0 : K) (hx0 : x0 ∈ A)
    (h : dominates l a) (hA : A.Finite) :
    (dilate l A).ncard ≤ (dilate a A).ncard :=
  dominance_card l a A x0 hx0 h (dilate_finite a A hA)

omit [DecidableEq J] in
theorem nondominance_all_roles {K : Type*} [Field K] (l : V → K) (a : J → K)
    (v0 : V) (hl : l v0 ≠ 0) (hn : ¬ dominates l a)
    (f : J → Option V) :
    ∃ q : V → K, ∑ v, l v * q v = 1 ∧
      ∑ v, (∑ j ∈ univ.filter (fun j => f j = some v), a j) * q v = 0 := by
  apply local_role_field _ _ v0 hl
  rintro ⟨c,hc,he⟩
  exact hn ⟨c,hc,f,fun v => congrFun he v⟩

end Sumsets
section Counts
variable {P : Type*} [Fintype P] [DecidableEq P]
variable {S : P → Type*} [∀ p, Fintype (S p)] [∀ p, Zero (S p)]
variable (U : Finset P)
def ZeroCoordinates := {x : (p : P) → S p // ∀ p ∈ U, x p = 0}

noncomputable def zeroCoordinatesEquiv :
    ZeroCoordinates (S := S) U ≃ ((p : {p : P // p ∉ U}) → S p.1) where
  toFun x p := x.1 p.1
  invFun y := ⟨fun p => if h : p ∈ U then 0 else y ⟨p,h⟩, by
    intro p hp
    simp [hp]⟩
  left_inv x := by
    apply Subtype.ext
    funext p
    by_cases h : p ∈ U
    · simpa [h] using (x.2 p h).symm
    · simp [h]
  right_inv y := by
    funext p
    simp [p.2]

noncomputable instance zeroCoordinatesFintype : Fintype (ZeroCoordinates (S := S) U) :=
  Fintype.ofEquiv _ (zeroCoordinatesEquiv (S := S) U).symm

theorem zeroCoordinates_card :
    Fintype.card (ZeroCoordinates (S := S) U) =
      ∏ p : {p : P // p ∉ U}, Fintype.card (S p.1) := by
  rw [Fintype.card_congr (zeroCoordinatesEquiv (S := S) U), Fintype.card_pi]

theorem zeroCoordinates_card_mul :
    Fintype.card (ZeroCoordinates (S := S) U) *
      (∏ p : {p : P // p ∈ U}, Fintype.card (S p.1)) =
      ∏ p : P, Fintype.card (S p) := by
  rw [zeroCoordinates_card]
  rw [← Finset.prod_subtype (univ.filter (fun p => p ∉ U)) (by simp) (fun p => Fintype.card (S p))]
  rw [← Finset.prod_subtype U (by simp) (fun p => Fintype.card (S p))]
  rw [← Finset.prod_union]
  · congr 1
    ext p
    simp
    tauto
  · exact disjoint_left.mpr (by simp)

variable [∀ p, DecidableEq (S p)]
def exceptional (t : ℕ) : Finset ((p : P) → S p) :=
  univ.filter (fun x => t ≤ (univ.filter (fun p => x p = 0)).card)

theorem exceptional_count (t Q : ℕ)
    (hcard : ∀ p, Q ≤ Fintype.card (S p)) :
    (exceptional (S := S) t).card * Q^t ≤
      2^(Fintype.card P) * (∏ p : P, Fintype.card (S p)) := by
  classical
  let T := {U : Finset P // U.card = t}
  let E := {x : (p : P) → S p // x ∈ exceptional (S := S) t}
  let A := ∏ p : P, Fintype.card (S p)
  let f (x : E) : T := by
    have h : t ≤ (univ.filter (fun p => x.1 p = 0)).card := (mem_filter.mp x.2).2
    exact ⟨Classical.choose (exists_subset_card_eq h), (Classical.choose_spec (exists_subset_card_eq h)).2⟩
  have hf (x : E) : ∀ p ∈ (f x).1, x.1 p = 0 := by
    intro p hp
    have h : t ≤ (univ.filter (fun p => x.1 p = 0)).card := (mem_filter.mp x.2).2
    exact (mem_filter.mp ((Classical.choose_spec (exists_subset_card_eq h)).1 hp)).2
  let g (x : E) : (U : T) × ZeroCoordinates (S := S) U.1 :=
    ⟨f x, ⟨x.1, hf x⟩⟩
  have hg : Function.Injective g := by
    intro x y he
    apply Subtype.ext
    exact congrArg (fun a : (U : T) × ZeroCoordinates (S := S) U.1 => a.2.1) he
  have hE := Fintype.card_le_of_injective g hg
  have hU (u : T) : Fintype.card (ZeroCoordinates (S := S) u.1) * Q^t ≤ A := by
    have h1 : Q^t ≤ ∏ p : {p : P // p ∈ u.1}, Fintype.card (S p.1) := by
      have hh := Finset.prod_le_prod (s := (univ : Finset {p : P // p ∈ u.1}))
        (f := fun _ => Q) (g := fun p => Fintype.card (S p.1))
        (fun _ _ => Nat.zero_le _) (fun p _ => hcard p.1)
      simpa [Fintype.card_coe, u.2] using hh
    exact (Nat.mul_le_mul_left _ h1).trans (le_of_eq (zeroCoordinates_card_mul u.1))
  calc
    (exceptional (S := S) t).card * Q^t =
        Fintype.card E * Q^t := by rw [Fintype.card_coe]
    _ ≤ Fintype.card ((U : T) × ZeroCoordinates (S := S) U.1) * Q^t :=
      Nat.mul_le_mul_right _ hE
    _ = ∑ u : T, Fintype.card (ZeroCoordinates (S := S) u.1) * Q^t := by
      rw [Fintype.card_sigma, sum_mul]
    _ ≤ ∑ _u : T, A := sum_le_sum (fun u _ => hU u)
    _ = Fintype.card T * A := by simp
    _ ≤ 2^(Fintype.card P) * A := by
      apply Nat.mul_le_mul_right
      have ht := Fintype.card_le_of_injective (fun u : T => u.1) Subtype.val_injective
      simpa [Fintype.card_finset] using ht

def stageExceptional (W : Finset P) (t : ℕ) : Finset ((p : P) → S p) :=
  univ.filter (fun x => t ≤ (W.filter (fun p => x p = 0)).card)

theorem stageExceptional_count (W : Finset P) (t Q : ℕ)
    (hcard : ∀ p, Q ≤ Fintype.card (S p)) :
    (stageExceptional (S := S) W t).card * Q^t ≤
      2^W.card * (∏ p : P, Fintype.card (S p)) := by
  classical
  let T := {U : Finset P // U.card = t ∧ U ⊆ W}
  let E := {x : (p : P) → S p // x ∈ stageExceptional (S := S) W t}
  let A := ∏ p : P, Fintype.card (S p)
  let f (x : E) : T := by
    have h : t ≤ (W.filter (fun p => x.1 p = 0)).card := (mem_filter.mp x.2).2
    exact ⟨Classical.choose (exists_subset_card_eq h), ⟨(Classical.choose_spec (exists_subset_card_eq h)).2, (Classical.choose_spec (exists_subset_card_eq h)).1.trans (filter_subset _ _)⟩⟩
  have hf (x : E) : ∀ p ∈ (f x).1, x.1 p = 0 := by
    intro p hp
    have h : t ≤ (W.filter (fun p => x.1 p = 0)).card := (mem_filter.mp x.2).2
    exact (mem_filter.mp ((Classical.choose_spec (exists_subset_card_eq h)).1 hp)).2
  let g (x : E) : (U : T) × ZeroCoordinates (S := S) U.1 :=
    ⟨f x, ⟨x.1, hf x⟩⟩
  have hg : Function.Injective g := by
    intro x y he
    apply Subtype.ext
    exact congrArg (fun a : (U : T) × ZeroCoordinates (S := S) U.1 => a.2.1) he
  have hE := Fintype.card_le_of_injective g hg
  have hU (u : T) : Fintype.card (ZeroCoordinates (S := S) u.1) * Q^t ≤ A := by
    have h1 : Q^t ≤ ∏ p : {p : P // p ∈ u.1}, Fintype.card (S p.1) := by
      have hh := Finset.prod_le_prod (s := (univ : Finset {p : P // p ∈ u.1}))
        (f := fun _ => Q) (g := fun p => Fintype.card (S p.1))
        (fun _ _ => Nat.zero_le _) (fun p _ => hcard p.1)
      simpa [Fintype.card_coe, u.2.1] using hh
    exact (Nat.mul_le_mul_left _ h1).trans (le_of_eq (zeroCoordinates_card_mul u.1))
  calc
    (stageExceptional (S := S) W t).card * Q^t =
        Fintype.card E * Q^t := by rw [Fintype.card_coe]
    _ ≤ Fintype.card ((U : T) × ZeroCoordinates (S := S) U.1) * Q^t :=
      Nat.mul_le_mul_right _ hE
    _ = ∑ u : T, Fintype.card (ZeroCoordinates (S := S) u.1) * Q^t := by
      rw [Fintype.card_sigma, sum_mul]
    _ ≤ ∑ _u : T, A := sum_le_sum (fun u _ => hU u)
    _ = Fintype.card T * A := by simp
    _ ≤ 2^W.card * A := by
      apply Nat.mul_le_mul_right
      let F (u : T) : {s : Finset P // s ∈ W.powerset} := ⟨u.1,mem_powerset.mpr u.2.2⟩
      have hi : Function.Injective F := fun _ _ h => Subtype.ext (congrArg (fun z : {s : Finset P // s ∈ W.powerset} => z.1) h)
      have ht := Fintype.card_le_of_injective F hi
      rw [Fintype.card_coe,card_powerset] at ht
      exact ht

end Counts
section ProductStage
variable {P I J : Type*} [Fintype P] [DecidableEq P]
variable [Fintype I] [DecidableEq I] [Fintype J] [Nonempty J]
variable {S : P → Type*} [∀ p, CommRing (S p)]
variable [∀ p, Fintype (S p)] [∀ p, DecidableEq (S p)]
variable (stage : P → ℕ)

def truncateCoords (n : ℕ) (x : (p : P) → S p) : (p : P) → S p :=
  fun p => if stage p < n then x p else 0

omit [Fintype P] [DecidableEq P] [(p : P) → Fintype (S p)] [(p : P) → DecidableEq (S p)] in
theorem prefix_prefix (n k : ℕ) (hn : n ≤ k) (x : (p : P) → S p) :
    truncateCoords stage n (truncateCoords stage k x) = truncateCoords stage n x := by
  funext p
  by_cases h : stage p < n
  · simp [truncateCoords, h, lt_of_lt_of_le h hn]
  · simp [truncateCoords,h]

variable (q : (p : P) → I → ((p : P) → S p) → V → S p)

def productPhi (i : I) (v : V) (x : (p : P) → S p) : (p : P) → S p :=
  fun p => q p i (truncateCoords stage (stage p) x) v * x p

omit [DecidableEq V] [Fintype P] [DecidableEq P] [Fintype I] [DecidableEq I] [(p : P) → Fintype (S p)] [(p : P) → DecidableEq (S p)] in
theorem product_source (l : (p : P) → I → V → S p)
    (hq : ∀ p i x, ∑ v, l p i v * q p i x v = 1) :
    ∀ i, dilate (fun v p => l p i v) (paletteSet (productPhi stage q)) = Set.univ := by
  apply source_full
  intro i x
  funext p
  simp only [sum_apply, Pi.mul_apply, productPhi]
  simp_rw [← mul_assoc]
  rw [← sum_mul, hq, one_mul]

-- Every coarse pattern is assigned at least t successful coordinates
-- in each stage; no independence or probabilistic premise is hidden.
theorem product_target (a : (p : P) → J → S p) (m t : ℕ)
    (hm : Fintype.card J ≤ m)
    (hpalette : ∀ n < m, ∀ (tag : J → I × ((p : P) → S p)) (slot : J → V),
      (∀ j, truncateCoords stage n (tag j).2 = (tag j).2) →
      ∃ good : Finset P, t ≤ good.card ∧ (∀ p ∈ good, stage p = n) ∧
        ∀ p ∈ good, ∀ ix, ∑ v, aggregate (a p) tag slot ix v * q p ix.1 ix.2 v = 0) :
    dilate (fun j p => a p j) (paletteSet (productPhi stage q)) ⊆
      (exceptional (S := S) t : Set ((p : P) → S p)) := by
  classical
  intro z hz
  rw [target_representation] at hz
  obtain ⟨tag, rfl⟩ := hz
  let f (n : ℕ) (j : J) : I × ((p : P) → S p) :=
    (tag j |>.1, truncateCoords stage n (tag j).2.2)
  let pr (n : ℕ) (x : I × ((p : P) → S p)) := (x.1, truncateCoords stage n x.2)
  have hp : ∀ n j, pr n (f (n+1) j) = f n j := by
    intro n j
    simp [pr, f, prefix_prefix]
  obtain ⟨n,hn,hstable⟩ := stagnation f pr m hm hp
  obtain ⟨good,hg,hs,hzero⟩ := hpalette n hn (f n) (fun j => (tag j).2.1) (by intro j; simp [f,prefix_prefix])
  apply mem_coe.mpr
  apply mem_filter.mpr
  refine ⟨mem_univ _, hg.trans (card_le_card ?_)⟩
  intro p hp
  have hpn := hs p hp
  apply mem_filter.mpr
  refine ⟨mem_univ _, ?_⟩
  have hy : ∀ j k, f n j = f n k → (tag j).2.2 p = (tag k).2.2 p := by
    intro j k he
    have hh := congrArg (fun u : I × ((p : P) → S p) => u.2 p) (hstable j k he)
    simpa [f,truncateCoords,hpn] using hh
  have hh := success_zero (a p) (f n) (fun j => (tag j).2.1)
    (fun ix v => q p ix.1 ix.2 v) (fun j => (tag j).2.2 p) hy (hzero p hp)
  simpa [taggedOutput, sum_apply, Pi.mul_apply, productPhi, f, hpn] using hh

theorem product_target_count (a : (p : P) → J → S p) (m t Q : ℕ)
    (hm : Fintype.card J ≤ m) (hcard : ∀ p, Q ≤ Fintype.card (S p))
    (hpalette : ∀ n < m, ∀ (tag : J → I × ((p : P) → S p)) (slot : J → V),
      (∀ j, truncateCoords stage n (tag j).2 = (tag j).2) →
      ∃ good : Finset P, t ≤ good.card ∧ (∀ p ∈ good, stage p = n) ∧
        ∀ p ∈ good, ∀ ix, ∑ v, aggregate (a p) tag slot ix v * q p ix.1 ix.2 v = 0) :
    ∃ B : Finset ((p : P) → S p),
      dilate (fun j p => a p j) (paletteSet (productPhi stage q)) = (B : Set _) ∧
      B.card * Q^t ≤ 2^(Fintype.card P) * ∏ p : P, Fintype.card (S p) := by
  classical
  let B := (dilate (fun j p => a p j) (paletteSet (productPhi stage q))).toFinset
  refine ⟨B, by simp [B], ?_⟩
  have hsub : B ⊆ exceptional (S := S) t := by
    intro x hx
    have h := product_target stage q a m t hm hpalette
    exact h (by simpa [B] using hx)
  exact (Nat.mul_le_mul_right _ (card_le_card hsub)).trans (exceptional_count t Q hcard)
theorem product_target_stagewise (a : (p : P) → J → S p) (m : ℕ) (t : ℕ → ℕ)
    (hm : Fintype.card J ≤ m)
    (hpalette : ∀ n < m, ∀ (tag : J → I × ((p : P) → S p)) (slot : J → V),
      (∀ j, truncateCoords stage n (tag j).2 = (tag j).2) →
      ∃ good : Finset P, t n ≤ good.card ∧ (∀ p ∈ good, stage p = n) ∧
        ∀ p ∈ good, ∀ ix, ∑ v, aggregate (a p) tag slot ix v * q p ix.1 ix.2 v = 0) :
    dilate (fun j p => a p j) (paletteSet (productPhi stage q)) ⊆
      ((range m).biUnion (fun n => stageExceptional (S := S) (univ.filter (fun p => stage p = n)) (t n)) : Set ((p : P) → S p)) := by
  classical
  intro z hz
  rw [target_representation] at hz
  obtain ⟨tag, rfl⟩ := hz
  let f (n : ℕ) (j : J) : I × ((p : P) → S p) :=
    (tag j |>.1, truncateCoords stage n (tag j).2.2)
  let pr (n : ℕ) (x : I × ((p : P) → S p)) := (x.1, truncateCoords stage n x.2)
  have hp : ∀ n j, pr n (f (n+1) j) = f n j := by
    intro n j
    simp [pr, f, prefix_prefix]
  obtain ⟨n,hn,hstable⟩ := stagnation f pr m hm hp
  obtain ⟨good,hg,hs,hzero⟩ := hpalette n hn (f n) (fun j => (tag j).2.1) (by intro j; simp [f,prefix_prefix])
  apply mem_coe.mpr
  apply mem_biUnion.mpr
  refine ⟨n,mem_range.mpr hn, ?_⟩
  apply mem_filter.mpr
  refine ⟨mem_univ _, hg.trans (card_le_card ?_)⟩
  intro p hp
  have hpn := hs p hp
  apply mem_filter.mpr
  refine ⟨mem_filter.mpr ⟨mem_univ _, hpn⟩, ?_⟩
  have hy : ∀ j k, f n j = f n k → (tag j).2.2 p = (tag k).2.2 p := by
    intro j k he
    have hh := congrArg (fun u : I × ((p : P) → S p) => u.2 p) (hstable j k he)
    simpa [f,truncateCoords,hpn] using hh
  have hh := success_zero (a p) (f n) (fun j => (tag j).2.1)
    (fun ix v => q p ix.1 ix.2 v) (fun j => (tag j).2.2 p) hy (hzero p hp)
  simpa [taggedOutput, sum_apply, Pi.mul_apply, productPhi, f, hpn] using hh

theorem product_target_stagewise_count (a : (p : P) → J → S p) (m Q : ℕ)
    (t : ℕ → ℕ) (hQ : 0 < Q)
    (hm : Fintype.card J ≤ m) (hcard : ∀ p, Q ≤ Fintype.card (S p))
    (hpalette : ∀ n < m, ∀ (tag : J → I × ((p : P) → S p)) (slot : J → V),
      (∀ j, truncateCoords stage n (tag j).2 = (tag j).2) →
      ∃ good : Finset P, t n ≤ good.card ∧ (∀ p ∈ good, stage p = n) ∧
        ∀ p ∈ good, ∀ ix, ∑ v, aggregate (a p) tag slot ix v * q p ix.1 ix.2 v = 0) :
    ∃ B : Finset ((p : P) → S p),
      dilate (fun j p => a p j) (paletteSet (productPhi stage q)) = (B : Set _) ∧
      B.card ≤ ∑ n ∈ range m,
        (2^((univ.filter (fun p => stage p = n)).card) * ∏ p : P, Fintype.card (S p)) / Q^(t n) := by
  classical
  let B := (dilate (fun j p => a p j) (paletteSet (productPhi stage q))).toFinset
  refine ⟨B, by simp [B], ?_⟩
  let C (n : ℕ) := stageExceptional (S := S) (univ.filter (fun p => stage p = n)) (t n)
  have hsub : B ⊆ (range m).biUnion C := by
    intro x hx
    have h := product_target_stagewise stage q a m t hm hpalette
    exact h (by simpa [B] using hx)
  calc
    B.card ≤ ((range m).biUnion C).card := card_le_card hsub
    _ ≤ ∑ n ∈ range m, (C n).card := card_biUnion_le
    _ ≤ _ := by
      apply sum_le_sum
      intro n hn
      exact (Nat.le_div_iff_mul_le (pow_pos hQ _)).mpr
        (stageExceptional_count (univ.filter (fun p => stage p = n)) (t n) Q hcard)
end ProductStage
end ComplexDilates

#print axioms ComplexDilates.local_role_zero
#print axioms ComplexDilates.local_role_minor
#print axioms ComplexDilates.local_role_field
#print axioms ComplexDilates.lift_source
#print axioms ComplexDilates.target_zero
#print axioms ComplexDilates.success_zero
#print axioms ComplexDilates.simultaneous_success_zero
#print axioms ComplexDilates.distinctCount_pos
#print axioms ComplexDilates.distinctCount_le
#print axioms ComplexDilates.count_mono_factor
#print axioms ComplexDilates.fiber_stable
#print axioms ComplexDilates.stagnation
#print axioms ComplexDilates.source_full
#print axioms ComplexDilates.target_representation
#print axioms ComplexDilates.dominance_translate
#print axioms ComplexDilates.dominance_card
#print axioms ComplexDilates.dilate_finite
#print axioms ComplexDilates.dominance_finite_card
#print axioms ComplexDilates.nondominance_all_roles
#print axioms ComplexDilates.zeroCoordinates_card
#print axioms ComplexDilates.zeroCoordinates_card_mul
#print axioms ComplexDilates.exceptional_count
#print axioms ComplexDilates.stageExceptional_count
#print axioms ComplexDilates.prefix_prefix
#print axioms ComplexDilates.product_source
#print axioms ComplexDilates.product_target
#print axioms ComplexDilates.product_target_count
#print axioms ComplexDilates.product_target_stagewise
#print axioms ComplexDilates.product_target_stagewise_count
