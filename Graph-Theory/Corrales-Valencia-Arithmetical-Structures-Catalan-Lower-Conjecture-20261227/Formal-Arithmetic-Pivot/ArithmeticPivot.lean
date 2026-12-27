import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Tactic

open scoped BigOperators

namespace ArithmeticPivot

set_option linter.unusedSectionVars false

variable {I : Type} [Fintype I] [DecidableEq I]

def Symmetric {V : Type} (A : V → V → Nat) : Prop := ∀ i j, A i j = A j i
def Loopless {V : Type} (A : V → V → Nat) : Prop := ∀ i, A i i = 0
def Equations {V : Type} [Fintype V] (A : V → V → Nat) (d x : V → Nat) : Prop :=
  ∀ i, d i * x i = ∑ j, A i j * x j

def Positive {V : Type} (x : V → Nat) : Prop := ∀ i, 0 < x i
def Primitive {V : Type} [Fintype V] (x : V → Nat) : Prop := Finset.univ.gcd x = 1

def fill (A : Option I → Option I → Nat) (i j : I) : Nat :=
  if i = j then 0 else A (some i) (some j) + A (some i) none * A none (some j)

def liftX (A : Option I → Option I → Nat) (x : I → Nat) : Option I → Nat
  | none => ∑ i, A none (some i) * x i
  | some i => x i

def liftD (A : Option I → Option I → Nat) (d : I → Nat) : Option I → Nat
  | none => 1
  | some i => d i + A (some i) none ^ 2

theorem fill_symmetric (A : Option I → Option I → Nat) (h : Symmetric A) :
    Symmetric (fill A) := by
  intro i j
  by_cases he : i=j
  · subst j; rfl
  · simp [fill, he, Ne.symm he, h (some i) (some j), h (some i) none, h (some j) none, mul_comm]

theorem fill_loopless (A : Option I → Option I → Nat) : Loopless (fill A) := by
  intro i; simp [fill]

theorem fill_sum (A : Option I → Option I → Nat)
    (hs : Symmetric A) (hl : Loopless A) (x : I → Nat) (i : I) :
    (∑ j, fill A i j * x j) + A (some i) none ^ 2 * x i =
      (∑ j, A (some i) (some j) * x j) + A (some i) none * (∑ j, A none (some j)*x j) := by
  rw [Finset.mul_sum, ← Finset.sum_add_distrib]
  have h : ∀ j : I, A (some i) (some j)*x j+A (some i) none*(A none (some j)*x j) =
      fill A i j*x j + (if j=i then A (some i) none^2*x i else 0) := by
    intro j
    by_cases he : j=i
    · subst j
      simp [fill, hl (some i), ← hs (some i) none]
      ring
    · simp [fill, Ne.symm he, he]
      ring
  simp_rw [h, Finset.sum_add_distrib]
  simp

theorem inverse_equations (A : Option I → Option I → Nat)
    (hs : Symmetric A) (hl : Loopless A) (d x : I → Nat) (h : Equations (fill A) d x) :
    Equations A (liftD A d) (liftX A x) := by
  intro i
  cases i with
  | none => simp [liftD, liftX, Fintype.sum_option, hl none]
  | some i =>
    simp only [liftD, liftX, Fintype.sum_option]
    rw [Nat.add_mul, h i, fill_sum A hs hl]
    omega

theorem lift_positiveX (A : Option I → Option I → Nat) (x : I → Nat)
    (hx : Positive x) (hn : ∃ i : I, 0<A none (some i)) : Positive (liftX A x) := by
  intro i
  cases i with
  | none =>
    obtain ⟨j,hj⟩ := hn
    have hh := Finset.single_le_sum (f := fun j : I => A none (some j)*x j)
      (fun j _ => Nat.zero_le _) (Finset.mem_univ j)
    exact (Nat.mul_pos hj (hx j)).trans_le hh
  | some j => exact hx j

theorem equations_positiveD {V : Type} [Fintype V] (A : V → V → Nat)
    (d x : V → Nat) (h : Equations A d x) (hx : Positive x)
    (hn : ∀ i, ∃ j, 0 < A i j) : Positive d := by
  intro i
  obtain ⟨j,hj⟩ := hn i
  have hh := Finset.single_le_sum (f := fun j : V => A i j*x j)
      (fun j _ => Nat.zero_le _) (Finset.mem_univ j)
  rw [← h i] at hh
  exact Nat.pos_of_mul_pos_right ((Nat.mul_pos hj (hx j)).trans_le hh)

theorem primitive_of_one {V : Type} [Fintype V] (x : V → Nat) (r : V)
    (hr : x r=1) : Primitive x := by
  unfold Primitive
  have hh : Finset.univ.gcd x ∣ x r := Finset.gcd_dvd (Finset.mem_univ r)
  rw [hr] at hh
  exact Nat.dvd_one.mp hh

theorem actual_lift (A : Option I → Option I → Nat)
    (hs : Symmetric A) (hl : Loopless A) (d x : I → Nat)
    (h : Equations (fill A) d x) (hx : Positive x)
    (hn : ∀ i : Option I, ∃ j, 0<A i j)
    (r : I) (hr : x r=1) :
    Equations A (liftD A d) (liftX A x) ∧ Positive (liftD A d) ∧
    Positive (liftX A x) ∧ Primitive (liftX A x) ∧ liftX A x (some r)=1 ∧ liftD A d none=1 := by
  have he := inverse_equations A hs hl d x h
  have hnone : ∃ i : I, 0<A none (some i) := by
    obtain ⟨i,hi⟩ := hn none
    cases i with
    | none => rw [hl none] at hi; omega
    | some i => exact ⟨i,hi⟩
  have hp := lift_positiveX A x hx hnone
  exact ⟨he, equations_positiveD A _ _ he hp hn, hp, primitive_of_one _ (some r) hr, hr, rfl⟩

def restrictX (x : Option I → Nat) : I → Nat := fun i => x (some i)
def reduceD (A : Option I → Option I → Nat) (d : Option I → Nat) : I → Nat :=
  fun i => d (some i) - A (some i) none^2

theorem pivot_coordinate (A : Option I → Option I → Nat) (d x : Option I → Nat)
    (hl : Loopless A) (h : Equations A d x) (hd : d none=1) :
    x none = ∑ j, A none (some j)*x (some j) := by
  have hh := h none
  rw [hd, Nat.one_mul, Fintype.sum_option, hl none, Nat.zero_mul, Nat.zero_add] at hh
  exact hh

theorem pivot_diagonal_bound (A : Option I → Option I → Nat) (d x : Option I → Nat)
    (hs : Symmetric A) (hl : Loopless A) (h : Equations A d x)
    (hd : d none=1) (hx : Positive x) (i : I) :
    A (some i) none^2 ≤ d (some i) := by
  have hh := h (some i)
  rw [Fintype.sum_option, pivot_coordinate A d x hl h hd] at hh
  have hf := fill_sum A hs hl (restrictX x) i
  unfold restrictX at hf
  have he : d (some i)*x (some i) =
      (∑ j, fill A i j*x (some j)) + A (some i) none^2*x (some i) := by omega
  have hmul : A (some i) none^2*x (some i) ≤ d (some i)*x (some i) := by omega
  exact Nat.le_of_mul_le_mul_right hmul (hx _)

theorem reduce_equations (A : Option I → Option I → Nat) (d x : Option I → Nat)
    (hs : Symmetric A) (hl : Loopless A) (h : Equations A d x)
    (hd : d none=1) (hx : Positive x) :
    Equations (fill A) (reduceD A d) (restrictX x) := by
  intro i
  have hh := h (some i)
  rw [Fintype.sum_option, pivot_coordinate A d x hl h hd] at hh
  have hf := fill_sum A hs hl (restrictX x) i
  unfold restrictX at hf
  have hb := pivot_diagonal_bound A d x hs hl h hd hx i
  unfold reduceD restrictX
  rw [Nat.sub_mul]
  omega

theorem reduce_lift_inverse (A : Option I → Option I → Nat)
    (d x : Option I → Nat) (hs : Symmetric A) (hl : Loopless A)
    (h : Equations A d x) (hd : d none=1) (hx : Positive x) :
    liftX A (restrictX x)=x ∧ liftD A (reduceD A d)=d := by
  constructor
  · funext i
    cases i with
    | none => exact (pivot_coordinate A d x hl h hd).symm
    | some i => rfl
  · funext i
    cases i with
    | none => exact hd.symm
    | some i =>
      simp [liftD, reduceD, Nat.sub_add_cancel (pivot_diagonal_bound A d x hs hl h hd hx i)]

theorem lift_reduce_inverse (A : Option I → Option I → Nat) (d x : I → Nat) :
    restrictX (liftX A x)=x ∧ reduceD A (liftD A d)=d := by
  constructor
  · rfl
  · funext i; simp [reduceD,liftD]


/-- A unit diagonal has its coordinate expressed by all neighbor weights. -/
theorem unit_vertex {V : Type} [Fintype V] (A : V → V → Nat) (d x : V → Nat)
    (h : Equations A d x) (u : V) (hu : d u=1) :
    x u = ∑ j, A u j*x j := by simpa [hu] using h u

theorem neighbor_bound {V : Type} [Fintype V] (A : V → V → Nat) (d x : V → Nat)
    (h : Equations A d x) (u v : V) (hu : d u=1) :
    A u v*x v ≤ x u := by
  have hh := Finset.single_le_sum (f := fun j : V => A u j*x j)
    (fun j _ => Nat.zero_le _) (Finset.mem_univ v)
  rwa [← unit_vertex A d x h u hu] at hh

theorem no_other_neighbor {V : Type} [Fintype V] [DecidableEq V]
    (A : V → V → Nat) (d x : V → Nat)
    (h : Equations A d x) (hx : Positive x)
    (u v w : V) (hu : d u=1) (hw : w≠v) (heq : A u v*x v=x u) :
    A u w=0 := by
  have hh := unit_vertex A d x h u hu
  have hm : v ∈ (Finset.univ : Finset V) := Finset.mem_univ v
  have hsplit := Finset.sum_erase_add (s := (Finset.univ : Finset V))
    (f := fun j : V => A u j*x j) hm
  have hwmem : w ∈ (Finset.univ : Finset V).erase v := by simp [hw]
  have hterm := Finset.single_le_sum (f := fun j : V => A u j*x j)
    (fun j _ => Nat.zero_le _) hwmem
  change (∑ j ∈ (Finset.univ : Finset V).erase v, A u j*x j) + A u v*x v = (∑ j, A u j*x j) at hsplit
  change A u w*x w ≤ (∑ j ∈ (Finset.univ : Finset V).erase v, A u j*x j) at hterm
  have hzero : A u w*x w=0 := by omega
  exact (Nat.mul_eq_zero.mp hzero).resolve_right (Nat.ne_of_gt (hx w))

/-- If two distinct vertices of a positive arithmetic kernel have
unit diagonals and a positive connecting weight, they constitute an
isolated two-vertex component. -/
theorem adjacent_units_isolated {V : Type} [Fintype V] [DecidableEq V]
    (A : V → V → Nat) (d x : V → Nat) (hs : Symmetric A)
    (h : Equations A d x) (hx : Positive x)
    (u v : V) (hu : d u=1) (hv : d v=1) (ha : 0<A u v) :
    A u v=1 ∧ x u=x v ∧
    (∀ w, w≠v → A u w=0) ∧ (∀ w, w≠u → A v w=0) := by
  have h₁ := neighbor_bound A d x h u v hu
  have h₂ := neighbor_bound A d x h v u hv
  rw [hs v u] at h₂
  have hA : 1≤A u v := ha
  have hx₁ := Nat.mul_le_mul_right (x v) hA
  have hx₂ := Nat.mul_le_mul_right (x u) hA
  simp only [Nat.one_mul] at hx₁ hx₂
  have hEq : x u=x v := Nat.le_antisymm (hx₂.trans h₂) (hx₁.trans h₁)
  have heq₁ : A u v*x v=x u := Nat.le_antisymm h₁ (by omega)
  have heq₂ : A v u*x u=x v := by rw [hs v u,hEq]; omega
  have hw1 : A u v=1 := by
    apply Nat.le_antisymm _ hA
    have hm : A u v*x v ≤ 1*x v := by omega
    exact Nat.le_of_mul_le_mul_right hm (hx v)
  exact ⟨hw1,hEq,fun w hw=>no_other_neighbor A d x h hx u v w hu hw heq₁,
    fun w hw=>no_other_neighbor A d x h hx v u w hv hw heq₂⟩

theorem unit_nonadjacent {V : Type} [Fintype V] [DecidableEq V]
    (A : V → V → Nat) (d x : V → Nat) (hs : Symmetric A)
    (h : Equations A d x) (hx : Positive x)
    (u v : V) (hu : d u=1) (hv : d v=1)
    (hout : ∃ w, w≠u ∧ w≠v ∧ (0<A u w ∨ 0<A v w)) :
    A u v=0 := by
  by_contra hn
  have hp : 0<A u v := Nat.pos_of_ne_zero hn
  obtain ⟨_,_,hu',hv'⟩ := adjacent_units_isolated A d x hs h hx u v hu hv hp
  obtain ⟨w,hwu,hwv,hp⟩ := hout
  have hwu' := hu' w hwv
  have hwv' := hv' w hwu
  omega


def pivotSwap : Option (Option I) → Option (Option I)
  | none => some none
  | some none => none
  | some (some i) => some (some i)

def swapMatrix (A : Option (Option I) → Option (Option I) → Nat) :
    Option (Option I) → Option (Option I) → Nat :=
  fun u v => A (pivotSwap u) (pivotSwap v)

theorem commute_fill (A : Option (Option I) → Option (Option I) → Nat)
    (hab : A none (some none)=0) (hba : A (some none) none=0) :
    fill (fill A) = fill (fill (swapMatrix A)) := by
  funext i j
  by_cases h : i=j
  · subst j; simp [fill]
  · simp [fill, h, swapMatrix, pivotSwap, hab,hba]
    ring

theorem commute_diagonal (A : Option (Option I) → Option (Option I) → Nat)
    (hab : A none (some none)=0) (hba : A (some none) none=0) (d : I → Nat) :
    liftD A (liftD (fill A) d) =
      fun i => liftD (swapMatrix A) (liftD (fill (swapMatrix A)) d) (pivotSwap i) := by
  funext i
  rcases i with _ | (_ | i)
  · simp [liftD,swapMatrix,pivotSwap,hab]
  · simp [liftD,pivotSwap,hba]
  · simp [liftD,fill,swapMatrix,pivotSwap,hab,hba]
    ring

theorem commute_coordinates (A : Option (Option I) → Option (Option I) → Nat)
    (hab : A none (some none)=0) (hba : A (some none) none=0) (x : I → Nat) :
    liftX A (liftX (fill A) x) =
      fun i => liftX (swapMatrix A) (liftX (fill (swapMatrix A)) x) (pivotSwap i) := by
  funext i
  rcases i with _ | (_ | i)
  · simp [liftX,fill,swapMatrix,pivotSwap,hab,hba,Fintype.sum_option]
  · simp [liftX,fill,swapMatrix,pivotSwap,hab,hba,Fintype.sum_option]
  · rfl

theorem nonadjacent_commutes (A : Option (Option I) → Option (Option I) → Nat)
    (hs : Symmetric A) (hab : A none (some none)=0) (d x : I → Nat) :
    fill (fill A) = fill (fill (swapMatrix A)) ∧
    (liftD A (liftD (fill A) d) =
      fun i => liftD (swapMatrix A) (liftD (fill (swapMatrix A)) d) (pivotSwap i)) ∧
    (liftX A (liftX (fill A) x) =
      fun i => liftX (swapMatrix A) (liftX (fill (swapMatrix A)) x) (pivotSwap i)) := by
  have hba : A (some none) none=0 := (hs _ _).trans hab
  exact ⟨commute_fill A hab hba, commute_diagonal A hab hba d,
    commute_coordinates A hab hba x⟩


/-- Connectivity in the exact cut formulation: every nontrivial two-color
partition has a positive edge directed from its true side to its false side. -/
def CutConnected {V : Type} (A : V → V → Nat) : Prop :=
  ∀ color : V → Bool, (∃ u,color u=true) → (∃ v,color v=false) →
    ∃ u v,color u=true ∧ color v=false ∧ 0<A u v

theorem connected_noisolated {V : Type} [DecidableEq V] (A : V → V → Nat)
    (hc : CutConnected A) (hn : ∀ i : V, ∃ j,j≠i) : ∀ i, ∃ j, 0<A i j := by
  intro i
  obtain ⟨j,hj⟩ := hn i
  let color (v : V) : Bool := decide (v=i)
  obtain ⟨a,b,ha,hb,hab⟩ := hc color ⟨i,by simp [color]⟩ ⟨j,by simp [color,hj]⟩
  have heq : a=i := by simpa [color] using ha
  subst a
  exact ⟨b,hab⟩

theorem connected_units_nonadjacent {V : Type} [Fintype V] [DecidableEq V]
    (A : V → V → Nat) (d x : V → Nat) (hs : Symmetric A)
    (hc : CutConnected A) (h : Equations A d x) (hx : Positive x)
    (u v r : V) (hu : d u=1) (hv : d v=1) (hru : r≠u) (hrv : r≠v) :
    A u v=0 := by
  apply unit_nonadjacent A d x hs h hx u v hu hv
  let color (a : V) : Bool := decide (a=u ∨ a=v)
  obtain ⟨a,b,ha,hb,hab⟩ := hc color ⟨u,by simp [color]⟩ ⟨r,by simp [color,hru,hrv]⟩
  have ha' : a=u ∨ a=v := by simpa [color] using ha
  have hb' : b≠u ∧ b≠v := by simpa [color] using hb
  refine ⟨b,hb'.1,hb'.2,?_⟩
  rcases ha' with rfl | rfl
  · exact Or.inl hab
  · exact Or.inr hab

theorem fill_connected (A : Option I → Option I → Nat) (_hs : Symmetric A)
    (hc : CutConnected A) : CutConnected (fill A) := by
  intro color htrue hfalse
  by_contra hbad
  push Not at hbad
  have hab : ∀ i j : I, color i=true → color j=false → A (some i) (some j)=0 := by
    intro i j hi hj
    have hij : i≠j := by intro h; subst j; simp [hi] at hj
    have h₁ := hbad i j hi hj
    simp [fill,hij] at h₁
    omega
  have hprod : ∀ i j : I, color i=true → color j=false →
      A (some i) none * A none (some j)=0 := by
    intro i j hi hj
    have hij : i≠j := by intro h; subst j; simp [hi] at hj
    have h₁ := hbad i j hi hj
    simp [fill,hij] at h₁ ⊢
    tauto
  by_cases ht : ∃ i : I, color i=true ∧ 0<A (some i) none
  · obtain ⟨i,hi,hiv⟩ := ht
    have hzero : ∀ j : I, color j=false → A none (some j)=0 := by
      intro j hj
      exact (Nat.mul_eq_zero.mp (hprod i j hi hj)).resolve_left (Nat.ne_of_gt hiv)
    let c : Option I → Bool := fun v => v.elim true color
    obtain ⟨u,v,hu,hv,huv⟩ := hc c ⟨none,rfl⟩
      (by obtain ⟨j,hj⟩ := hfalse; exact ⟨some j,hj⟩)
    cases v with
    | none => simp [c] at hv
    | some v =>
      cases u with
      | none => have hz := hzero v hv; omega
      | some u => have hz := hab u v hu hv; omega
  · push Not at ht
    let c : Option I → Bool := fun v => v.elim false color
    obtain ⟨u,v,hu,hv,huv⟩ := hc c
      (by obtain ⟨i,hi⟩ := htrue; exact ⟨some i,hi⟩) ⟨none,rfl⟩
    cases u with
    | none => simp [c] at hu
    | some u =>
      cases v with
      | none => have hz := ht u hu; omega
      | some v => have hz := hab u v hu hv; omega

/-- A nested option tower encodes all vertices in the specified
elimination order, with the singleton root at the innermost place. -/
def Tower : Nat → Type
  | 0 => Unit
  | n+1 => Option (Tower n)

instance towerFintype (n : Nat) : Fintype (Tower n) := by
  induction n with
  | zero => exact inferInstanceAs (Fintype Unit)
  | succ n ih => exact inferInstanceAs (Fintype (Option (Tower n)))

instance towerDecidableEq (n : Nat) : DecidableEq (Tower n) := by
  induction n with
  | zero => exact inferInstanceAs (DecidableEq Unit)
  | succ n ih => exact inferInstanceAs (DecidableEq (Option (Tower n)))

def root : (n : Nat) → Tower n
  | 0 => ()
  | n+1 => some (root n)

theorem tower_no_singleton (n : Nat) : ∀ i : Tower (n+1), ∃ j : Tower (n+1), j≠i := by
  change ∀ i : Option (Tower n), ∃ j : Option (Tower n), j≠i
  intro i
  cases i with
  | none => exact ⟨some (root n), by simp⟩
  | some i => exact ⟨none,by simp⟩

def buildX : (n : Nat) → (Tower n → Tower n → Nat) → Tower n → Nat
  | 0, _ => fun _ => 1
  | n+1,A => liftX A (buildX n (fill A))

def buildD : (n : Nat) → (Tower n → Tower n → Nat) → Tower n → Nat
  | 0, _ => fun _ => 0
  | n+1,A => liftD A (buildD n (fill A))

theorem build_arithmetic (n : Nat) (A : Tower n → Tower n → Nat)
    (hs : Symmetric A) (hl : Loopless A) (hc : CutConnected A) :
    Equations A (buildD n A) (buildX n A) ∧ Positive (buildX n A) ∧
    (0<n → Positive (buildD n A)) ∧ Primitive (buildX n A) ∧ buildX n A (root n)=1 := by
  induction n with
  | zero =>
    have he : Equations A (buildD 0 A) (buildX 0 A) := by
      intro i
      change (0:Nat)*1 = ∑ j : Unit, A i j*1
      cases i
      simp [hl ()]
    exact ⟨he,fun i => by simp [buildX], fun h => by omega,
      primitive_of_one _ (root 0) rfl,rfl⟩
  | succ n ih =>
    change _ at A
    have hI := ih (fill A) (fill_symmetric A hs) (fill_loopless A)
      (fill_connected A hs hc)
    have hN := connected_noisolated A hc (tower_no_singleton n)
    have hL := actual_lift A hs hl (buildD n (fill A)) (buildX n (fill A))
      hI.1 hI.2.1 hN (root n) hI.2.2.2.2
    exact ⟨hL.1,hL.2.2.1,fun _ => hL.2.1,hL.2.2.2.1,hL.2.2.2.2.1⟩


theorem tower_card (n : Nat) : Fintype.card (Tower n) = n+1 := by
  induction n with
  | zero => simp [Tower]
  | succ n ih =>
    change Fintype.card (Option (Tower n))=n+1+1
    rw [Fintype.card_option, ih]

def reindex {V : Type} {n : Nat} (e : V ≃ Tower n) (A : V → V → Nat) :
    Tower n → Tower n → Nat :=
  fun i j => A (e.symm i) (e.symm j)

def orderX {V : Type} {n : Nat} (e : V ≃ Tower n) (A : V → V → Nat) : V → Nat :=
  fun i => buildX n (reindex e A) (e i)

def orderD {V : Type} {n : Nat} (e : V ≃ Tower n) (A : V → V → Nat) : V → Nat :=
  fun i => buildD n (reindex e A) (e i)

theorem reindex_connected {V : Type} {n : Nat} (e : V ≃ Tower n)
    (A : V → V → Nat) (hc : CutConnected A) : CutConnected (reindex e A) := by
  intro color htrue hfalse
  let c : V → Bool := fun i => color (e i)
  obtain ⟨a,ha⟩ := htrue
  obtain ⟨b,hb⟩ := hfalse
  obtain ⟨u,v,hu,hv,huv⟩ := hc c ⟨e.symm a,by simp [c,ha]⟩ ⟨e.symm b,by simp [c,hb]⟩
  exact ⟨e u,e v,hu,hv,by simpa [reindex] using huv⟩

/-- For any chosen order of the vertices, encoded by an equivalence with
the nested option tower, the explicit pivot algorithm produces an
arithmetical structure, with coordinate one at the last vertex. -/
theorem ordered_arithmetic {V : Type} [Fintype V] {n : Nat}
    (e : V ≃ Tower n) (A : V → V → Nat) (hs : Symmetric A) (hl : Loopless A)
    (hc : CutConnected A) (hn : 0<n) :
    Equations A (orderD e A) (orderX e A) ∧ Positive (orderD e A) ∧
    Positive (orderX e A) ∧ Primitive (orderX e A) ∧ orderX e A (e.symm (root n))=1 := by
  have hB := build_arithmetic n (reindex e A)
    (fun i j => hs (e.symm i) (e.symm j)) (fun i => hl (e.symm i))
    (reindex_connected e A hc)
  have hEq : Equations A (orderD e A) (orderX e A) := by
    intro i
    have h := hB.1 (e i)
    unfold orderD orderX
    rw [h]
    exact Fintype.sum_equiv e.symm _ _ (fun j => by simp [reindex])
  have hr : orderX e A (e.symm (root n))=1 := by simpa [orderX] using hB.2.2.2.2
  exact ⟨hEq,fun i => hB.2.2.1 hn (e i),fun i => hB.2.1 (e i),
    primitive_of_one _ (e.symm (root n)) hr,hr⟩


theorem lift_gcd (A : Option I → Option I → Nat) (x : I → Nat) :
    Finset.univ.gcd (liftX A x) = Finset.univ.gcd x := by
  apply Nat.dvd_antisymm
  · apply Finset.dvd_gcd
    intro j hj
    exact Finset.gcd_dvd (f := liftX A x) (b := some j) (Finset.mem_univ _)
  · apply Finset.dvd_gcd
    intro j hj
    cases j with
    | none =>
      change Finset.univ.gcd x ∣ ∑ i, A none (some i)*x i
      apply Finset.dvd_sum
      intro i hi
      exact dvd_mul_of_dvd_right (Finset.gcd_dvd hi) _
    | some j => exact Finset.gcd_dvd (Finset.mem_univ j)

theorem reduce_gcd (A : Option I → Option I → Nat) (d x : Option I → Nat)
    (hl : Loopless A) (h : Equations A d x) (hd : d none=1) :
    Finset.univ.gcd (restrictX x)=Finset.univ.gcd x := by
  have he : liftX A (restrictX x)=x := by
    funext i
    cases i with
    | none => exact (pivot_coordinate A d x hl h hd).symm
    | some i => rfl
  have hg := lift_gcd A (restrictX x)
  rw [he] at hg
  exact hg.symm

theorem reduced_positive (A : Option I → Option I → Nat) (d x : Option I → Nat)
    (hs : Symmetric A) (hl : Loopless A) (hc : CutConnected A)
    (h : Equations A d x) (hd : d none=1) (hx : Positive x)
    (hn : ∀ i : I, ∃ j,j≠i) : Positive (reduceD A d) :=
  equations_positiveD (fill A) _ _ (reduce_equations A d x hs hl h hd hx)
    (fun i => hx (some i)) (connected_noisolated (fill A) (fill_connected A hs hc) hn)

end ArithmeticPivot

#print axioms ArithmeticPivot.fill_symmetric
#print axioms ArithmeticPivot.fill_loopless
#print axioms ArithmeticPivot.fill_sum
#print axioms ArithmeticPivot.inverse_equations
#print axioms ArithmeticPivot.lift_positiveX
#print axioms ArithmeticPivot.equations_positiveD
#print axioms ArithmeticPivot.primitive_of_one
#print axioms ArithmeticPivot.actual_lift
#print axioms ArithmeticPivot.pivot_coordinate
#print axioms ArithmeticPivot.pivot_diagonal_bound
#print axioms ArithmeticPivot.reduce_equations
#print axioms ArithmeticPivot.reduce_lift_inverse
#print axioms ArithmeticPivot.lift_reduce_inverse
#print axioms ArithmeticPivot.unit_vertex
#print axioms ArithmeticPivot.neighbor_bound
#print axioms ArithmeticPivot.no_other_neighbor
#print axioms ArithmeticPivot.adjacent_units_isolated
#print axioms ArithmeticPivot.unit_nonadjacent
#print axioms ArithmeticPivot.commute_fill
#print axioms ArithmeticPivot.commute_diagonal
#print axioms ArithmeticPivot.commute_coordinates
#print axioms ArithmeticPivot.nonadjacent_commutes
#print axioms ArithmeticPivot.connected_noisolated
#print axioms ArithmeticPivot.connected_units_nonadjacent
#print axioms ArithmeticPivot.fill_connected
#print axioms ArithmeticPivot.tower_no_singleton
#print axioms ArithmeticPivot.build_arithmetic
#print axioms ArithmeticPivot.tower_card
#print axioms ArithmeticPivot.reindex_connected
#print axioms ArithmeticPivot.ordered_arithmetic
#print axioms ArithmeticPivot.lift_gcd
#print axioms ArithmeticPivot.reduce_gcd
#print axioms ArithmeticPivot.reduced_positive
