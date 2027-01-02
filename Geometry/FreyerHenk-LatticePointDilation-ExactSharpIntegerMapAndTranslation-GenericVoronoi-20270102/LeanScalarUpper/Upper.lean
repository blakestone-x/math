import Mathlib.Analysis.Convex.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Module.Pi
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Int.Cast.Field
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Push
open scoped BigOperators
namespace FreyerHenk
abbrev ZVec (n : ℕ) := Fin n→ℤ
abbrev RVec (n : ℕ) := Fin n→ℝ
noncomputable def castVec {n : ℕ} (x : ZVec n) : RVec n := fun i=>x i
noncomputable def scaledPoint {n : ℕ} (m : ℕ) (t : RVec n) (x : ZVec n) : RVec n :=
  fun i=>((x i:ℝ)-t i)/(m:ℝ)
def residue {n : ℕ} (m : ℕ) (x : ZVec n) : Fin n→ZMod (2*m) :=
  fun i=>(x i:ZMod (2*m))
def halfDifference {n : ℕ} (m : ℕ) (x x0 : ZVec n) : ZVec n :=
  fun i=>(x i-x0 i)/(2*(m:ℤ))
theorem same_residue_difference {n m : ℕ} {x x0 : ZVec n} (h : residue m x=residue m x0) (i : Fin n) :
    (2*(m:ℤ))*halfDifference m x x0 i=x i-x0 i := by
  have h' := congrFun h i
  have hd : (2*(m:ℤ)) ∣ x i-x0 i := by
    have hz : ((x i-x0 i:ℤ):ZMod (2*m))=0 := by simp [residue] at h'; simp [h']
    simpa only [Nat.cast_mul,Nat.cast_ofNat] using (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp hz
  rw [halfDifference,mul_comm,Int.ediv_mul_cancel hd]
theorem halfDifference_injective {n m : ℕ} (x0 : ZVec n) {x y : ZVec n}
    (hx : residue m x=residue m x0) (hy : residue m y=residue m x0)
    (h : halfDifference m x x0=halfDifference m y x0) : x=y := by
  funext i
  have hx' := same_residue_difference hx i
  have hy' := same_residue_difference hy i
  rw [h,hy'] at hx'
  omega
theorem halfDifference_in_K {n m : ℕ} (hm : 0<m) {K : Set (RVec n)}
    (hK : Convex ℝ K) (hsym : ∀ x∈K,-x∈K) (t : RVec n) {x x0 : ZVec n}
    (hres : residue m x=residue m x0) (hx : scaledPoint m t x∈K) (hx0 : scaledPoint m t x0∈K) :
    castVec (halfDifference m x x0)∈K := by
  have hmid := hK hx (hsym _ hx0) (a:=(1/2:ℝ)) (b:=(1/2:ℝ)) (by norm_num) (by norm_num) (by norm_num)
  have he : castVec (halfDifference m x x0)=(1/2:ℝ) • scaledPoint m t x+(1/2:ℝ) • -scaledPoint m t x0 := by
    funext i
    have h := same_residue_difference hres i
    have h' : (2*(m:ℝ))*(halfDifference m x x0 i:ℝ)=(x i:ℝ)-(x0 i:ℝ) := by exact_mod_cast h
    have hm' : (m:ℝ)≠0 := by exact_mod_cast (Nat.ne_of_gt hm)
    simp only [castVec,scaledPoint,Pi.add_apply,Pi.smul_apply,Pi.neg_apply,smul_eq_mul]
    field_simp
    linarith
  rw [he]
  exact hmid
theorem fiber_bound {n m : ℕ} (hm : 0<m) (K : Set (RVec n)) (hK : Convex ℝ K)
    (hsym : ∀ x∈K,-x∈K) (S T : Finset (ZVec n)) (t : RVec n)
    (hS : ∀ x,x∈S↔castVec x∈K) (hT : ∀ x,x∈T↔scaledPoint m t x∈K)
    (c : Fin n→ZMod (2*m)) :
    (T.filter (fun x=>residue m x=c)).card≤S.card := by
  classical
  let F := T.filter (fun x=>residue m x=c)
  by_cases he : F.Nonempty
  · obtain ⟨x0,hx0⟩ := he
    have hr0 := (Finset.mem_filter.mp hx0).2
    apply Finset.card_le_card_of_injOn (fun x=>halfDifference m x x0)
    · intro x hx
      apply (hS _).mpr
      exact halfDifference_in_K hm hK hsym t ((Finset.mem_filter.mp hx).2.trans hr0.symm)
        ((hT _).mp (Finset.mem_filter.mp hx).1) ((hT _).mp (Finset.mem_filter.mp hx0).1)
    · intro x hx y hy hh
      exact halfDifference_injective x0 ((Finset.mem_filter.mp hx).2.trans hr0.symm)
        ((Finset.mem_filter.mp hy).2.trans hr0.symm) hh
  · have h0 : F=∅ := Finset.not_nonempty_iff_eq_empty.mp he
    change F.card≤S.card
    rw [h0]
    simp
theorem card_le_by_fibers {α β : Type*} [DecidableEq α] [DecidableEq β] (T : Finset α)
    (r : α→β) (C : Finset β) (b : ℕ) (h : ∀ c∈C,(T.filter (fun x=>r x=c)).card≤b) :
    (T.filter (fun x=>r x∈C)).card≤C.card*b := by
  rw [←Finset.sum_card_fiberwise_eq_card_filter T C r]
  calc
    _ ≤ ∑ c∈C,b := Finset.sum_le_sum h
    _ = _ := by simp
theorem translation_upper {n m : ℕ} (hm : 0<m) (K : Set (RVec n)) (hK : Convex ℝ K)
    (hsym : ∀ x∈K,-x∈K) (S T : Finset (ZVec n)) (t : RVec n)
    (hS : ∀ x,x∈S↔castVec x∈K) (hT : ∀ x,x∈T↔scaledPoint m t x∈K) :
    T.card≤(2*m)^n*S.card := by
  classical
  letI : NeZero (2*m) := ⟨by omega⟩
  have h := card_le_by_fibers T (residue m) (Finset.univ : Finset (Fin n→ZMod (2*m))) S.card
    (fun c _=>fiber_bound hm K hK hsym S T t hS hT c)
  simpa [ZMod.card] using h
end FreyerHenk
#print axioms FreyerHenk.same_residue_difference
#print axioms FreyerHenk.halfDifference_injective
#print axioms FreyerHenk.halfDifference_in_K
#print axioms FreyerHenk.fiber_bound
#print axioms FreyerHenk.card_le_by_fibers
#print axioms FreyerHenk.translation_upper
