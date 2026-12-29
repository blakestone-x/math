import Equality
namespace WalkFiber
open Finset
open scoped BigOperators
variable {V I:Type*} [Fintype I] [DecidableEq I]

def Checkerboard (Q:V→I→ℝ) (p:I→V) (A:Mat V):Prop:=
  ∀ v w i j,i≠j→Q v i≠0→Q w j≠0→
    A v w=(1+(2*A (p i) (p j)-1)*Q v i*Q w j)/2

omit [DecidableEq I] in theorem self_candidate (Q:V→I→ℝ) (p:I→V) (A:Mat V):
    candidate Q p A (fun i j=>A (p i) (p j))=A:=by
  funext v w
  simp [candidate,perturb]

omit [DecidableEq I] in theorem perturb_symmetric (Q:V→I→ℝ) (B:Mat I) (h:∀ i j,B i j=B j i) (v w:V):
    perturb Q B v w=perturb Q B w v:=by
  unfold perturb
  rw [Finset.sum_comm]
  apply sum_congr rfl
  intro i hi
  apply sum_congr rfl
  intro j hj
  rw [h j i]
  ring

omit [DecidableEq I] in theorem candidate_symmetric (Q:V→I→ℝ) (p:I→V) (A:Mat V) (R:Mat I)
    (hA:Simple A) (hR:Simple R) (v w:V):
    candidate Q p A R v w=candidate Q p A R w v:=by
  unfold candidate
  rw [hA.2.1 v w,perturb_symmetric Q _ (fun i j=>by rw [hR.2.1 i j,hA.2.1 (p i) (p j)])]

omit [DecidableEq I] in theorem candidate_local_same (Q:V→I→ℝ) (p:I→V) (A:Mat V) (R:Mat I)
    (hA:Simple A) (hR:Simple R) (h:DisjointRows Q) (v w:V) (i:I)
    (hi:Q v i≠0) (hj:Q w i≠0):
    candidate Q p A R v w=A v w:=by
  have he:=fixed_same_support Q p A h R (fun i j=>A (p i) (p j))
    hR ⟨fun i=>hA.1 _,fun i j=>hA.2.1 _ _,fun i j=>hA.2.2 _ _⟩ v w i hi hj
  rw [self_candidate] at he
  exact he

omit [DecidableEq I] in theorem candidate_zero_row (Q:V→I→ℝ) (p:I→V) (A:Mat V) (R:Mat I)
    (v w:V) (h:∀ i,Q v i=0):candidate Q p A R v w=A v w:=by
  simp [candidate,perturb_zero_row Q _ _ _ h]
omit [DecidableEq I] in theorem candidate_zero_col (Q:V→I→ℝ) (p:I→V) (A:Mat V) (R:Mat I)
    (v w:V) (h:∀ i,Q w i=0):candidate Q p A R v w=A v w:=by
  simp [candidate,perturb_zero_col Q _ _ _ h]

omit [DecidableEq I] in theorem candidate_checkerboard (Q:V→I→ℝ) (p:I→V) (A:Mat V) (R:Mat I)
    (hdis:DisjointRows Q) (hC:Checkerboard Q p A) (v w:V) (i j:I)
    (hij:i≠j) (hi:Q v i≠0) (hj:Q w j≠0):
    candidate Q p A R v w=(1+(2*R i j-1)*Q v i*Q w j)/2:=by
  unfold candidate
  rw [localized_perturb Q hdis _ v w i j hi hj,hC v w i j hij hi hj]
  ring

omit [DecidableEq I] in theorem checkerboard_saturates (Q:V→I→ℝ) (p:I→V) (A:Mat V)
    (hA:Simple A) (hdis:DisjointRows Q) (hs:SignedRows Q) (hC:Checkerboard Q p A):
    Saturated Q p A:=by
  intro R hR
  refine ⟨?_,candidate_symmetric Q p A R hA hR,?_⟩
  · intro v
    by_cases h:∀ i,Q v i=0
    · rw [candidate_zero_row Q p A R v v h,hA.1]
    · push Not at h
      obtain ⟨i,hi⟩:=h
      rw [candidate_local_same Q p A R hA hR hdis v v i hi hi,hA.1]
  · intro v w
    by_cases hv:∀ i,Q v i=0
    · rw [candidate_zero_row Q p A R v w hv]; exact hA.2.2 v w
    · by_cases hw:∀ j,Q w j=0
      · rw [candidate_zero_col Q p A R v w hw]; exact hA.2.2 v w
      · push Not at hv hw
        obtain ⟨i,hi⟩:=hv
        obtain ⟨j,hj⟩:=hw
        by_cases he:i=j
        · subst j
          rw [candidate_local_same Q p A R hA hR hdis v w i hi hj]
          exact hA.2.2 v w
        · rw [candidate_checkerboard Q p A R hdis hC v w i j he hi hj]
          have hp:=sign_product Q hs v w i j hi hj
          rw [show (2*R i j-1)*Q v i*Q w j=(2*R i j-1)*(Q v i*Q w j) by ring]
          rcases hp with hp|hp <;> rcases hR.2.2 i j with hR|hR <;> norm_num [hp,hR]

theorem sharp_equality_iff (Q:V→I→ℝ) (p:I→V) (A:Mat V) (hp:Pivot Q p)
    (hA:Simple A) (hn:∀ i:I,∃ j:I,j≠i):
    Saturated Q p A ↔ DisjointRows Q ∧ SignedRows Q ∧ Checkerboard Q p A:=by
  constructor
  · intro h
    refine ⟨saturation_disjoint Q p A h,saturation_signed Q p A hp h hn,?_⟩
    intro v w i j hij hi hj
    have he:=saturation_checkerboard Q p A hp h hn (fun i j=>A (p i) (p j))
      ⟨fun i=>hA.1 _,fun i j=>hA.2.1 _ _,fun i j=>hA.2.2 _ _⟩ v w i j hij hi hj
    rw [self_candidate] at he
    exact he
  · rintro ⟨h1,h2,h3⟩
    exact checkerboard_saturates Q p A hA h1 h2 h3

end WalkFiber

#print axioms WalkFiber.self_candidate
#print axioms WalkFiber.perturb_symmetric
#print axioms WalkFiber.candidate_symmetric
#print axioms WalkFiber.candidate_local_same
#print axioms WalkFiber.candidate_zero_row
#print axioms WalkFiber.candidate_zero_col
#print axioms WalkFiber.candidate_checkerboard
#print axioms WalkFiber.checkerboard_saturates
#print axioms WalkFiber.sharp_equality_iff
