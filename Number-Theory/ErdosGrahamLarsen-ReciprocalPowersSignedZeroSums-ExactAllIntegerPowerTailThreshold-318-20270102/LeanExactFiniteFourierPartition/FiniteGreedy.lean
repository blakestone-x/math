import Necessary
open scoped BigOperators
namespace Erdos318
variable {A : Type*} [DecidableEq A]
theorem sum_toFinset_of_nodup (w : A→ℝ) (xs : List A) (hn : xs.Nodup) :
    weightSum w xs.toFinset=(xs.map w).sum := by
  induction xs with
  | nil => simp [weightSum]
  | cons x xs ih =>
    have hx : x∉xs := (List.nodup_cons.mp hn).1
    have hx' : x∉xs.toFinset := by simpa using hx
    rw [weightSum,List.toFinset_cons,Finset.sum_insert hx',List.map_cons,List.sum_cons]
    exact congrArg (w x+·) (ih (List.nodup_cons.mp hn).2)
theorem greedy_finite_residual {ε K : ℝ} (he : 0<ε) (hK : (1+ε)^2≤K*ε)
    (w : A→ℝ) (xs : List A) (hn : xs.Nodup) (D Y : Finset A)
    (hdis : Disjoint xs.toFinset D) (hpos : ∀ x∈xs,0<w x)
    (hg : Good ε K (weightSum w (xs.toFinset∪D)) (weightSum w Y))
    (hmargin : ∀ pre x post,xs=pre++x::post→
      (1+ε)^2*w x<weightSum w (xs.toFinset∪D)-(pre.map w).sum-w x) :
    ∃ S⊆xs.toFinset, Disjoint S D ∧
      Good ε K (weightSum w D) (weightSum w Y-weightSum w S) := by
  let a := weightSum w (xs.toFinset∪D)
  let b := weightSum w Y
  let R := greedy ε w a b xs
  have hsub : R.1.Sublist xs := greedy_selected_sublist _ _ _ _ _
  have hnd : R.1.Nodup := hn.sublist hsub
  have hS : R.1.toFinset⊆xs.toFinset := fun x hx=>List.mem_toFinset.mpr (hsub.subset (List.mem_toFinset.mp hx))
  refine ⟨R.1.toFinset,hS,hdis.mono_left hS,?_⟩
  have hrg : Good ε K R.2.1 R.2.2 := greedy_good he hK w xs a b hg hpos hmargin
  have ha : R.2.1=weightSum w D := by
    change (greedy ε w a b xs).2.1=_
    rw [greedy_state_a,←sum_toFinset_of_nodup w xs hn]
    unfold a
    rw [weightSum_union hdis]
    ring
  have hb : R.2.2=weightSum w Y-weightSum w R.1.toFinset := by
    change (greedy ε w a b xs).2.2=_
    rw [greedy_state_b,←sum_toFinset_of_nodup w R.1 hnd]
  rw [ha,hb] at hrg
  exact hrg
theorem conditional_finite_partition_construction {ε K : ℝ} (he : 0<ε) (hK : (1+ε)^2≤K*ε)
    (w : A→ℝ) (hpositive : ∀ x,0<w x) (xs : List A) (hn : xs.Nodup)
    (D X Y : Finset A) (hdis : Disjoint xs.toFinset D)
    (hcover : xs.toFinset∪D⊆X∪Y)
    (hg : Good ε K (weightSum w (xs.toFinset∪D)) (weightSum w Y))
    (hmargin : ∀ pre x post,xs=pre++x::post→
      (1+ε)^2*w x<weightSum w (xs.toFinset∪D)-(pre.map w).sum-w x)
    (hreservoir : ∀ b,Good ε K (weightSum w D) b→
      ∃ V W : Finset A,V⊆D ∧ W⊆D ∧ V≠W ∧ weightSum w V=b ∧ weightSum w W=b) :
    ∃ U T : Finset A,U⊆X ∧ T⊆Y ∧ U.Nonempty ∧ T.Nonempty ∧ weightSum w U=weightSum w T := by
  obtain ⟨S,hS,hSD,hgood⟩ := greedy_finite_residual he hK w xs hn D Y hdis
    (fun x _=>hpositive x) hg hmargin
  obtain ⟨V,W,hV,hW,hne,hVW,hWW⟩ := hreservoir _ hgood
  have hcov : S∪D⊆X∪Y := by
    intro x hx
    exact hcover (Finset.mem_union.mpr ((Finset.mem_union.mp hx).imp (fun hx=>hS hx) id))
  exact two_reservoir_solutions_partition (fun x _=>hpositive x) hcov hSD hV hW hne (by linarith) (by linarith)
end Erdos318

#print axioms Erdos318.sum_toFinset_of_nodup
#print axioms Erdos318.greedy_finite_residual
#print axioms Erdos318.conditional_finite_partition_construction
