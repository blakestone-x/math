import GraftCount
namespace Domination
open scoped BigOperators
variable {W:Type*} [Fintype W] [DecidableEq W]
variable {R:Type*} [CommRing R]

instance domAt_dec (G:SimpleGraph W) [DecidableRel G.Adj] (s:Selection W) (v:W):
    Decidable (domAt G s v):=by unfold domAt; infer_instance

instance dominating_dec (G:SimpleGraph W) [DecidableRel G.Adj] (s:Selection W):
    Decidable (dominating G s):=by unfold dominating; infer_instance

instance privateOK_dec (H:SimpleGraph W) [DecidableRel H.Adj] (r:W→Prop) [DecidablePred r]
    (b:Bool) (t:Selection W):Decidable (privateOK H r b t):=by unfold privateOK; infer_instance

instance rootFree_dec (r:W→Prop) [DecidablePred r] (t:Selection W):
    Decidable (rootFree r t):=by unfold rootFree; infer_instance

def Acalc (H:SimpleGraph W) [DecidableRel H.Adj] (r:W→Prop) [DecidablePred r] (x:R):R:=
  ∑t:Selection W,if privateOK H r true t then weight x t else 0

def Bcalc (H:SimpleGraph W) [DecidableRel H.Adj] (x:R):R:=
  ∑t:Selection W,if dominating H t then weight x t else 0

def Ccalc (H:SimpleGraph W) [DecidableRel H.Adj] (r:W→Prop) [DecidablePred r] (x:R):R:=
  ∑t:Selection W,if dominating H t ∧ rootFree r t then weight x t else 0

theorem A_eq_calc (H:SimpleGraph W) [DecidableRel H.Adj] (r:W→Prop) [DecidablePred r] (x:R):
    A H r x=Acalc H r x:=by
  classical
  unfold A Acalc
  apply Finset.sum_congr rfl
  intro t _
  split_ifs <;> rfl

theorem B_eq_calc (H:SimpleGraph W) [DecidableRel H.Adj] (x:R):
    B H x=Bcalc H x:=by
  classical
  unfold B D Bcalc
  apply Finset.sum_congr rfl
  intro t _
  split_ifs <;> rfl

theorem C_eq_calc (H:SimpleGraph W) [DecidableRel H.Adj] (r:W→Prop) [DecidablePred r] (x:R):
    C H r x=Ccalc H r x:=by
  classical
  unfold C Ccalc
  apply Finset.sum_congr rfl
  intro t _
  split_ifs <;> rfl

def cycle4 : SimpleGraph (Fin 4) where
  Adj i j:=(i.val+1)%4=j.val ∨ (j.val+1)%4=i.val
  symm:=fun _ _ h=>h.symm
  loopless:=⟨by intro i; fin_cases i <;> decide⟩

instance :DecidableRel cycle4.Adj:=by intro i j; unfold cycle4; infer_instance

def cycleRoot (w:Fin 4):Prop:=w=0
instance :DecidablePred cycleRoot:=by intro w; unfold cycleRoot; infer_instance

def triangleLeaves : SimpleGraph (Fin 5) where
  Adj i j := (i.val < 3 ∧ j.val < 3 ∧ i ≠ j) ∨ (i = 0 ∧ (3 ≤ j.val)) ∨ (j = 0 ∧ (3 ≤ i.val))
  symm:=by
    intro i j
    rintro (⟨hi,hj,hne⟩|h|h)
    · exact Or.inl ⟨hj,hi,hne.symm⟩
    · exact Or.inr (Or.inr h)
    · exact Or.inr (Or.inl h)
  loopless:=⟨by intro i; fin_cases i <;> decide⟩

instance :DecidableRel triangleLeaves.Adj:=by intro i j; unfold triangleLeaves; infer_instance
def triangleRoot (w:Fin 5):Prop:=w=1∨w=2
instance :DecidablePred triangleRoot:=by intro w; unfold triangleRoot; infer_instance

set_option maxRecDepth 10000 in
theorem cycle_weights :
    A cycle4 cycleRoot (-1:ℤ)=2 ∧ B cycle4 (-1:ℤ)=3 ∧ C cycle4 cycleRoot (-1:ℤ)=2:=by
  rw [A_eq_calc,B_eq_calc,C_eq_calc]
  decide

set_option maxRecDepth 10000 in
theorem triangle_weights :
    A triangleLeaves triangleRoot (-2:ℤ)=2 ∧ B triangleLeaves (-2:ℤ)= -2 ∧ C triangleLeaves triangleRoot (-2:ℤ)= -2:=by
  rw [A_eq_calc,B_eq_calc,C_eq_calc]
  decide

end Domination
#print axioms Domination.A_eq_calc
#print axioms Domination.B_eq_calc
#print axioms Domination.C_eq_calc
#print axioms Domination.cycle_weights
#print axioms Domination.triangle_weights
