import ArithmeticPivot
import Mathlib.GroupTheory.QuotientGroup.Basic

open scoped BigOperators
open ArithmeticPivot

namespace ArithmeticPivotCokernel

set_option linter.unusedSectionVars false

variable {I : Type} [Fintype I] [DecidableEq I]

def lap {V : Type} [Fintype V] (A : V → V → Nat) (d : V → Nat) (z : V → Int) (i : V) : Int :=
  (d i:Int)*z i - ∑ j, (A i j:Int)*z j

def dot {V : Type} [Fintype V] (x : V → Nat) (b : V → Int) : Int :=
  ∑ i, (x i:Int)*b i

def pushRhs (A : Option I → Option I → Nat) (b : Option I → Int) (i : I) : Int :=
  b (some i)+(A (some i) none:Int)*b none

def liftSolution (A : Option I → Option I → Nat) (b : Option I → Int) (z : I → Int) : Option I → Int
  | none => b none + ∑ j, (A none (some j):Int)*z j
  | some i => z i

theorem fill_sum_int (A : Option I → Option I → Nat)
    (hs : Symmetric A) (hl : Loopless A) (z : I → Int) (i : I) :
    (∑ j, (fill A i j:Int)*z j) + (A (some i) none:Int)^2 * z i =
      (∑ j, (A (some i) (some j):Int)*z j) + (A (some i) none:Int) * (∑ j, (A none (some j):Int)*z j) := by
  rw [Finset.mul_sum, ← Finset.sum_add_distrib]
  have h : ∀ j : I, (A (some i) (some j):Int)*z j+(A (some i) none:Int)*((A none (some j):Int)*z j) =
      (fill A i j:Int)*z j + (if j=i then (A (some i) none:Int)^2*z i else 0) := by
    intro j
    by_cases he : j=i
    · subst j
      simp [fill, hl (some i), ← hs (some i) none]
      ring
    · simp [fill, Ne.symm he, he]
      ring
  simp_rw [h, Finset.sum_add_distrib]
  simp

theorem lap_lift_none (A : Option I → Option I → Nat) (hl : Loopless A)
    (d : I → Nat) (b : Option I → Int) (z : I → Int) :
    lap A (liftD A d) (liftSolution A b z) none = b none := by
  simp [lap,liftD,liftSolution,Fintype.sum_option,hl none]

theorem lap_lift_some (A : Option I → Option I → Nat) (hs : Symmetric A) (hl : Loopless A)
    (d : I → Nat) (b : Option I → Int) (z : I → Int) (i : I) :
    lap A (liftD A d) (liftSolution A b z) (some i) =
      lap (fill A) d z i - (A (some i) none:Int)*b none := by
  simp only [lap,liftD,liftSolution,Fintype.sum_option,Nat.cast_add,Nat.cast_pow]
  have h := fill_sum_int A hs hl z i
  linarith

theorem lift_solves (A : Option I → Option I → Nat) (hs : Symmetric A) (hl : Loopless A)
    (d : I → Nat) (b : Option I → Int) (z : I → Int)
    (h : ∀ i, lap (fill A) d z i = pushRhs A b i) :
    ∀ i, lap A (liftD A d) (liftSolution A b z) i = b i := by
  intro i
  cases i with
  | none => exact lap_lift_none A hl d b z
  | some i => rw [lap_lift_some A hs hl d b z i,h i]; simp [pushRhs]

theorem reduce_solves (A : Option I → Option I → Nat) (hs : Symmetric A) (hl : Loopless A)
    (d : I → Nat) (b z : Option I → Int)
    (h : ∀ i, lap A (liftD A d) z i = b i) :
    ∀ i, lap (fill A) d (fun j => z (some j)) i = pushRhs A b i := by
  have hnone := h none
  simp [lap,liftD,Fintype.sum_option,hl none] at hnone
  have hEq : liftSolution A b (fun j => z (some j))=z := by
    funext i
    cases i with
    | none => simp [liftSolution]; linarith
    | some i => rfl
  intro i
  have hh := lap_lift_some A hs hl d b (fun j => z (some j)) i
  rw [hEq,h (some i)] at hh
  unfold pushRhs
  linarith

theorem dot_lift (A : Option I → Option I → Nat) (hs : Symmetric A)
    (x : I → Nat) (b : Option I → Int) :
    dot (liftX A x) b = dot x (pushRhs A b) := by
  unfold dot
  simp only [Fintype.sum_option,liftX,pushRhs,Nat.cast_sum,Nat.cast_mul]
  rw [Finset.sum_mul]
  simp_rw [mul_add, Finset.sum_add_distrib]
  rw [add_comm]
  congr 1
  apply Finset.sum_congr rfl
  intro i hi
  rw [hs none (some i)]
  ring

theorem build_image_iff (n : Nat) (A : Tower n → Tower n → Nat)
    (hs : Symmetric A) (hl : Loopless A) (b : Tower n → Int) :
    (∃ z : Tower n → Int, ∀ i, lap A (buildD n A) z i=b i) ↔
      dot (buildX n A) b=0 := by
  induction n with
  | zero =>
    constructor
    · rintro ⟨z,h⟩
      have hh := h ()
      change (0:Int)*z ()-(∑ j : Unit, (A () j:Int)*z j)=b () at hh
      simp [hl ()] at hh
      change (∑ i : Unit, (1:Int)*b i)=0
      simpa using hh.symm
    · intro h
      change (∑ i : Unit, (1:Int)*b i)=0 at h
      have hh : b ()=0 := by simpa using h
      refine ⟨fun _=>0,?_⟩
      intro i
      cases i
      simp [lap,buildD,hh]
  | succ n ih =>
    have hS := ih (fill A) (fill_symmetric A hs) (fill_loopless A) (pushRhs A b)
    change (∃ z : Option (Tower n) → Int, ∀ i,
      lap A (liftD A (buildD n (fill A))) z i=b i) ↔ dot (liftX A (buildX n (fill A))) b=0
    rw [dot_lift A hs, ← hS]
    constructor
    · rintro ⟨z,h⟩
      exact ⟨fun i => z (some i), reduce_solves A hs hl _ b z h⟩
    · rintro ⟨z,h⟩
      exact ⟨liftSolution A b z,lift_solves A hs hl _ b z h⟩

theorem build_image_saturated (n : Nat) (A : Tower n → Tower n → Nat)
    (hs : Symmetric A) (hl : Loopless A) (b : Tower n → Int) (k : Int) (hk : k≠0)
    (h : ∃ z : Tower n → Int, ∀ i, lap A (buildD n A) z i=k*b i) :
    ∃ z : Tower n → Int, ∀ i, lap A (buildD n A) z i=b i := by
  have hdot := (build_image_iff n A hs hl (fun i => k*b i)).mp h
  apply (build_image_iff n A hs hl b).mpr
  have heq : dot (buildX n A) (fun i => k*b i)=k*dot (buildX n A) b := by
    unfold dot
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i hi
    ring
  rw [heq] at hdot
  exact (Int.mul_eq_zero.mp hdot).resolve_left hk


def lapHom {V : Type} [Fintype V] (A : V → V → Nat) (d : V → Nat) : (V→Int) →+ (V→Int) where
  toFun := lap A d
  map_zero' := by funext i; simp [lap]
  map_add' := by
    intro a b
    funext i
    simp [lap,mul_add,Finset.sum_add_distrib]
    ring

def dotHom {V : Type} [Fintype V] (x : V → Nat) : (V→Int) →+ Int where
  toFun := dot x
  map_zero' := by simp [dot]
  map_add' := by intro a b; simp [dot,mul_add,Finset.sum_add_distrib]

theorem range_eq_kernel (n : Nat) (A : Tower n → Tower n → Nat)
    (hs : Symmetric A) (hl : Loopless A) :
    (lapHom A (buildD n A)).range=(dotHom (buildX n A)).ker := by
  ext b
  change (∃ z, lap A (buildD n A) z=b) ↔ dot (buildX n A) b=0
  simp only [funext_iff]
  exact build_image_iff n A hs hl b

theorem dot_surjective (n : Nat) (A : Tower n → Tower n → Nat)
    (hs : Symmetric A) (hl : Loopless A) (hc : CutConnected A) :
    Function.Surjective (dotHom (buildX n A)) := by
  intro t
  let b : Tower n → Int := fun i => if i=root n then t else 0
  refine ⟨b,?_⟩
  have h := (build_arithmetic n A hs hl hc).2.2.2.2
  change ∑ i, (buildX n A i:Int)*b i = t
  simp [b,mul_ite,h]

/-- The actual finite abelian group cokernel of the integer arithmetic
Laplacian of the pivot construction is isomorphic to the integers.
In particular its torsion critical group is trivial. -/
noncomputable def build_cokernel_equiv_int (n : Nat) (A : Tower n → Tower n → Nat)
    (hs : Symmetric A) (hl : Loopless A) (hc : CutConnected A) :
    ((Tower n→Int) ⧸ (lapHom A (buildD n A)).range) ≃+ Int := by
  rw [range_eq_kernel n A hs hl]
  exact QuotientAddGroup.quotientKerEquivOfSurjective (dotHom (buildX n A)) (dot_surjective n A hs hl hc)


theorem lap_reindex {V : Type} [Fintype V] {n : Nat}
    (e : V ≃ Tower n) (A : V → V → Nat) (z : V → Int) (i : V) :
    lap (reindex e A) (buildD n (reindex e A)) (fun j=>z (e.symm j)) (e i) =
      lap A (orderD e A) z i := by
  unfold lap orderD
  simp only [Equiv.symm_apply_apply]
  congr 1
  exact Fintype.sum_equiv e.symm _ _ (by intro j; simp [reindex])

theorem dot_reindex {V : Type} [Fintype V] {n : Nat}
    (e : V ≃ Tower n) (A : V → V → Nat) (b : V → Int) :
    dot (buildX n (reindex e A)) (fun i=>b (e.symm i))=dot (orderX e A) b := by
  unfold dot orderX
  exact Fintype.sum_equiv e.symm _ _ (by simp)

theorem ordered_image_iff {V : Type} [Fintype V] {n : Nat}
    (e : V ≃ Tower n) (A : V → V → Nat) (hs : Symmetric A) (hl : Loopless A)
    (b : V → Int) :
    (∃ z : V→Int, ∀ i, lap A (orderD e A) z i=b i) ↔ dot (orderX e A) b=0 := by
  rw [← dot_reindex e A b, ← build_image_iff n (reindex e A)
    (fun i j => hs _ _) (fun i => hl _) (fun i=>b (e.symm i))]
  constructor
  · rintro ⟨z,h⟩
    refine ⟨fun j=>z (e.symm j),?_⟩
    intro j
    simpa using (lap_reindex e A z (e.symm j)).trans (h (e.symm j))
  · rintro ⟨z,h⟩
    refine ⟨fun i=>z (e i),?_⟩
    intro i
    have hh := lap_reindex e A (fun j=>z (e j)) i
    simp only [Equiv.apply_symm_apply] at hh
    simpa using hh.symm.trans (h (e i))

theorem ordered_range_eq_kernel {V : Type} [Fintype V] {n : Nat}
    (e : V ≃ Tower n) (A : V → V → Nat) (hs : Symmetric A) (hl : Loopless A) :
    (lapHom A (orderD e A)).range=(dotHom (orderX e A)).ker := by
  ext b
  change (∃ z, lap A (orderD e A) z=b) ↔ dot (orderX e A) b=0
  simp only [funext_iff]
  exact ordered_image_iff e A hs hl b

theorem ordered_dot_surjective {V : Type} [Fintype V] [DecidableEq V] {n : Nat}
    (e : V ≃ Tower n) (A : V → V → Nat) (hs : Symmetric A) (hl : Loopless A)
    (hc : CutConnected A) (hn : 0<n) :
    Function.Surjective (dotHom (orderX e A)) := by
  intro t
  let b : V → Int := fun i=>if i=e.symm (root n) then t else 0
  refine ⟨b,?_⟩
  have h := (ordered_arithmetic e A hs hl hc hn).2.2.2.2
  change ∑ i,(orderX e A i:Int)*b i=t
  simp [b,mul_ite,h]

noncomputable def ordered_cokernel_equiv_int {V : Type} [Fintype V] [DecidableEq V] {n : Nat}
    (e : V ≃ Tower n) (A : V → V → Nat) (hs : Symmetric A) (hl : Loopless A)
    (hc : CutConnected A) (hn : 0<n) :
    ((V→Int) ⧸ (lapHom A (orderD e A)).range) ≃+ Int := by
  rw [ordered_range_eq_kernel e A hs hl]
  exact QuotientAddGroup.quotientKerEquivOfSurjective (dotHom (orderX e A))
    (ordered_dot_surjective e A hs hl hc hn)

end ArithmeticPivotCokernel

#print axioms ArithmeticPivotCokernel.fill_sum_int
#print axioms ArithmeticPivotCokernel.lap_lift_none
#print axioms ArithmeticPivotCokernel.lap_lift_some
#print axioms ArithmeticPivotCokernel.lift_solves
#print axioms ArithmeticPivotCokernel.reduce_solves
#print axioms ArithmeticPivotCokernel.dot_lift
#print axioms ArithmeticPivotCokernel.build_image_iff
#print axioms ArithmeticPivotCokernel.build_image_saturated
#print axioms ArithmeticPivotCokernel.range_eq_kernel
#print axioms ArithmeticPivotCokernel.dot_surjective
#print axioms ArithmeticPivotCokernel.lap_reindex
#print axioms ArithmeticPivotCokernel.dot_reindex
#print axioms ArithmeticPivotCokernel.ordered_image_iff
#print axioms ArithmeticPivotCokernel.ordered_range_eq_kernel
#print axioms ArithmeticPivotCokernel.ordered_dot_surjective
#print axioms ArithmeticPivotCokernel.build_cokernel_equiv_int
#print axioms ArithmeticPivotCokernel.ordered_cokernel_equiv_int
