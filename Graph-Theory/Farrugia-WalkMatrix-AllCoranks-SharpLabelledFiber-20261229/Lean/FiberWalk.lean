import Kernel
import Converse
import Count
namespace WalkFiber
open Finset
open scoped BigOperators
variable {V I:Type*} [Fintype V] [Fintype I] [DecidableEq I]

def WalkSpans (A:Mat V) (x:V→ℝ) (n r:ℕ):Prop:=
  ∀ j<n,∃ c:Fin r→ℝ,∀ v,walk A x j v=∑ k,c k*walk A x k.val v

theorem annihilator_walk_preservation (A B:Mat V) (x:V→ℝ) (n r:ℕ)
    (hs:WalkSpans A x n r)
    (h:Annihilates (fun v w=>B v w-A v w) (fun v (k:Fin r)=>walk A x k.val v)):
    SameWalk A B x n:=by
  unfold Annihilates at h
  intro j hj
  induction j with
  | zero=>rfl
  | succ j ih=>
    have hj':j<n:=by omega
    have hW:=ih hj'
    rw [walk_step,walk_step,←hW]
    funext v
    unfold mulVec
    apply (sub_eq_zero.mp (show (∑ w,B v w*walk A x j w)-(∑ w,A v w*walk A x j w)=0 by
      obtain ⟨c,hc⟩:=hs j hj'
      simp_rw [hc,Finset.mul_sum]
      rw [←Finset.sum_sub_distrib]
      simp_rw [←Finset.sum_sub_distrib]
      have he (w:V) (k:Fin r):B v w*(c k*walk A x k.val w)-A v w*(c k*walk A x k.val w)=
        c k*((B v w-A v w)*walk A x k.val w):=by ring
      simp_rw [he]
      rw [Finset.sum_comm]
      simp_rw [←Finset.mul_sum]
      simp only [h,mul_zero,Finset.sum_const_zero])).symm

omit [DecidableEq I] in theorem candidate_preserves_walk (Q:V→I→ℝ) (p:I→V) (A:Mat V) (x:V→ℝ) (n r:ℕ)
    (hs:WalkSpans A x n r)
    (horth:Orthogonal Q (fun v (k:Fin r)=>walk A x k.val v))
    (R:Mat I):SameWalk A (candidate Q p A R) x n:=by
  apply annihilator_walk_preservation A _ x n r hs
  have h:=perturb_annihilates Q (fun v (k:Fin r)=>walk A x k.val v) horth
    (fun i j=>R i j-A (p i) (p j))
  unfold Annihilates at *
  intro v j
  convert h v j using 1
  apply sum_congr rfl
  intro w hw
  unfold candidate
  ring

theorem actual_fiber_iff (Q:V→I→ℝ) (p:I→V) (A A':Mat V) (x:V→ℝ)
    (n r:ℕ) (hr:r<n) (hp:Pivot Q p) (hA:Simple A)
    (hspan:KernelSpans Q (fun v (k:Fin r)=>walk A x k.val v))
    (horth:Orthogonal Q (fun v (k:Fin r)=>walk A x k.val v))
    (hs:WalkSpans A x n r):
    A'∈candidateFiber Q p A ↔ Simple A'∧SameWalk A A' x n:=by
  rw [mem_candidateFiber]
  constructor
  · rintro ⟨R,hR,hA',he⟩
    exact ⟨hA',he ▸ (candidate_preserves_walk Q p A x n r hs horth R)⟩
  · rintro ⟨hA',hW⟩
    have hrec:=actual_walk_pivot_reconstruction Q p A A' x n r hr hp hspan hA hA' hW
    exact ⟨fun i j=>A' (p i) (p j),⟨fun i=>hA'.1 _,fun i j=>hA'.2.1 _ _,fun i j=>hA'.2.2 _ _⟩,hA',hrec⟩

theorem actual_fiber_card_and_equality (Q:V→I→ℝ) (p:I→V) (A:Mat V) (x:V→ℝ)
    (n r:ℕ) (hr:r<n) (hp:Pivot Q p) (hA:Simple A)
    (hspan:KernelSpans Q (fun v (k:Fin r)=>walk A x k.val v))
    (horth:Orthogonal Q (fun v (k:Fin r)=>walk A x k.val v))
    (hs:WalkSpans A x n r) (hn:∀ i:I,∃ j:I,j≠i):
    ∃ F:Finset (Mat V),
      (∀ A',A'∈F↔Simple A'∧SameWalk A A' x n) ∧
      F.card≤2^(Fintype.card I).choose 2 ∧
      (F.card=2^(Fintype.card I).choose 2↔DisjointRows Q∧SignedRows Q∧Checkerboard Q p A):=by
  refine ⟨candidateFiber Q p A,fun A'=>actual_fiber_iff Q p A A' x n r hr hp hA hspan horth hs,
    candidateFiber_card Q p hp A,?_⟩
  exact (card_eq_iff_saturated Q p hp A).trans (sharp_equality_iff Q p A hp hA hn)

end WalkFiber

#print axioms WalkFiber.annihilator_walk_preservation
#print axioms WalkFiber.candidate_preserves_walk
#print axioms WalkFiber.actual_fiber_iff
#print axioms WalkFiber.actual_fiber_card_and_equality
