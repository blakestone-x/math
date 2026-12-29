import Pivot
namespace WalkFiber
open Finset
open scoped BigOperators
variable {V I:Type*} [Fintype I] [DecidableEq I]

def DisjointRows (Q:V→I→ℝ):Prop:=∀ v i j,i≠j→Q v i=0∨Q v j=0
def SignedRows (Q:V→I→ℝ):Prop:=∀ v i,Q v i=0∨Q v i=1∨Q v i= -1
def Saturated (Q:V→I→ℝ) (p:I→V) (A0:Mat V):Prop:=
  ∀ R:Mat I,Simple R→Simple (candidate Q p A0 R)

theorem edge_delta (Q:V→I→ℝ) (p:I→V) (A0:Mat V) (i j:I) (h:i≠j) (v w:V):
    candidate Q p A0 (edge i j) v w-candidate Q p A0 (fun _ _=>0) v w=
      Q v i*Q w j+Q v j*Q w i:=by
  rw [candidate_delta]
  simp only [sub_zero]
  exact edge_perturb Q i j h v w

theorem saturation_disjoint (Q:V→I→ℝ) (p:I→V) (A0:Mat V) (h:Saturated Q p A0):
    DisjointRows Q:=by
  intro v i j hij
  have h1:=(h (edge i j) (edge_simple i j hij)).1 v
  have h0:=(h (fun _ _=>0) zero_simple).1 v
  have he:=edge_delta Q p A0 i j hij v v
  rw [h1,h0] at he
  have hh:Q v i*Q v j=0:=by nlinarith
  exact mul_eq_zero.mp hh

theorem saturation_signed (Q:V→I→ℝ) (p:I→V) (A0:Mat V) (hp:Pivot Q p)
    (h:Saturated Q p A0) (hn:∀ i:I,∃ j:I,j≠i):SignedRows Q:=by
  intro v i
  obtain ⟨j,hji⟩:=hn i
  have hij: i≠j:=Ne.symm hji
  have h1:=(h (edge i j) (edge_simple i j hij)).2.2 v (p j)
  have h0:=(h (fun _ _=>0) zero_simple).2.2 v (p j)
  have he:=edge_delta Q p A0 i j hij v (p j)
  unfold Pivot at hp
  rw [hp j j,hp j i,if_pos rfl,if_neg hji] at he
  simp only [mul_one,mul_zero,add_zero] at he
  rcases h1 with h1|h1 <;> rcases h0 with h0|h0 <;> rw [h1,h0] at he
  · exact Or.inl (by linarith)
  · exact Or.inr (Or.inr (by linarith))
  · exact Or.inr (Or.inl (by linarith))
  · exact Or.inl (by linarith)

omit [Fintype I] [DecidableEq I] in theorem row_other_zero (Q:V→I→ℝ) (h:DisjointRows Q) (v:V) (i j:I)
    (hi:Q v i≠0) (hj:j≠i):Q v j=0:=(h v i j (Ne.symm hj)).resolve_left hi

omit [DecidableEq I] in theorem localized_perturb (Q:V→I→ℝ) (h:DisjointRows Q) (B:Mat I)
    (v w:V) (i j:I) (hi:Q v i≠0) (hj:Q w j≠0):
    perturb Q B v w=Q v i*B i j*Q w j:=by
  classical
  unfold perturb
  rw [Finset.sum_eq_single i]
  · rw [Finset.sum_eq_single j]
    · intro k hk hne; rw [row_other_zero Q h w j k hj hne,mul_zero]
    · simp
  · intro k hk hne
    rw [row_other_zero Q h v i k hi hne]
    simp
  · simp

omit [DecidableEq I] in theorem perturb_zero_row (Q:V→I→ℝ) (B:Mat I) (v w:V) (h:∀ i,Q v i=0):
    perturb Q B v w=0:=by simp [perturb,h]
omit [DecidableEq I] in theorem perturb_zero_col (Q:V→I→ℝ) (B:Mat I) (v w:V) (h:∀ j,Q w j=0):
    perturb Q B v w=0:=by simp [perturb,h]

omit [Fintype I] [DecidableEq I] in theorem sign_product (Q:V→I→ℝ) (h:SignedRows Q) (v w:V) (i j:I)
    (hi:Q v i≠0) (hj:Q w j≠0):Q v i*Q w j=1∨Q v i*Q w j= -1:=by
  have h1:Q v i=1∨Q v i= -1:=(h v i).resolve_left hi
  have h2:Q w j=1∨Q w j= -1:=(h w j).resolve_left hj
  rcases h1 with h1|h1 <;> rcases h2 with h2|h2 <;> norm_num [h1,h2]

-- Exact sign checkerboard for every binary pivot graph, not merely a
-- witness for one switch.  Sigma equals 2*R(i,j)-1 at the pivots.
theorem saturation_checkerboard (Q:V→I→ℝ) (p:I→V) (A0:Mat V) (hp:Pivot Q p)
    (h:Saturated Q p A0) (hn:∀ i:I,∃ j:I,j≠i)
    (R:Mat I) (_hR:Simple R) (v w:V) (i j:I)
    (hij:i≠j) (hi:Q v i≠0) (hj:Q w j≠0):
    candidate Q p A0 R v w=(1+(2*R i j-1)*Q v i*Q w j)/2:=by
  have hdis:=saturation_disjoint Q p A0 h
  have hsign:=saturation_signed Q p A0 hp h hn
  have hs:=sign_product Q hsign v w i j hi hj
  have h0:=(h (fun _ _=>0) zero_simple).2.2 v w
  have h1:=(h (edge i j) (edge_simple i j hij)).2.2 v w
  have hdelta:=edge_delta Q p A0 i j hij v w
  rw [row_other_zero Q hdis v i j hi (Ne.symm hij),zero_mul,add_zero] at hdelta
  have hRdelta:=candidate_delta Q p A0 R (fun _ _=>0) v w
  simp only [sub_zero] at hRdelta
  rw [localized_perturb Q hdis R v w i j hi hj] at hRdelta
  rcases hs with hs|hs
  · have hbase:candidate Q p A0 (fun _ _=>0) v w=0:=by
      rw [hs] at hdelta
      rcases h0 with h0|h0 <;> rcases h1 with h1|h1 <;> linarith
    rw [hbase] at hRdelta
    have he:Q v i*R i j*Q w j=R i j*(Q v i*Q w j):=by ring
    rw [he,hs] at hRdelta
    calc
      candidate Q p A0 R v w=R i j:=by linarith
      _=(1+(2*R i j-1)*Q v i*Q w j)/2:=by
        rw [show (2*R i j-1)*Q v i*Q w j=(2*R i j-1)*(Q v i*Q w j) by ring,hs]
        ring
  · have hbase:candidate Q p A0 (fun _ _=>0) v w=1:=by
      rw [hs] at hdelta
      rcases h0 with h0|h0 <;> rcases h1 with h1|h1 <;> linarith
    rw [hbase] at hRdelta
    have he:Q v i*R i j*Q w j=R i j*(Q v i*Q w j):=by ring
    rw [he,hs] at hRdelta
    calc
      candidate Q p A0 R v w=1-R i j:=by linarith
      _=(1+(2*R i j-1)*Q v i*Q w j)/2:=by
        rw [show (2*R i j-1)*Q v i*Q w j=(2*R i j-1)*(Q v i*Q w j) by ring,hs]
        ring

omit [DecidableEq I] in theorem fixed_same_support (Q:V→I→ℝ) (p:I→V) (A0:Mat V) (h:DisjointRows Q)
    (R S:Mat I) (hR:Simple R) (hS:Simple S) (v w:V) (i:I)
    (hi:Q v i≠0) (hj:Q w i≠0):
    candidate Q p A0 R v w=candidate Q p A0 S v w:=by
  apply sub_eq_zero.mp
  rw [candidate_delta,localized_perturb Q h _ v w i i hi hj,hR.1 i,hS.1 i]
  ring

end WalkFiber

#print axioms WalkFiber.edge_delta
#print axioms WalkFiber.saturation_disjoint
#print axioms WalkFiber.saturation_signed
#print axioms WalkFiber.row_other_zero
#print axioms WalkFiber.localized_perturb
#print axioms WalkFiber.perturb_zero_row
#print axioms WalkFiber.perturb_zero_col
#print axioms WalkFiber.sign_product
#print axioms WalkFiber.saturation_checkerboard
#print axioms WalkFiber.fixed_same_support
