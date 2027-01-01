import Paths
open Matrix
open scoped BigOperators ENNReal Matrix.Norms.Operator
namespace AldousUniform
variable {V : Type*} [Fintype V] [DecidableEq V]
omit [DecidableEq V] in
theorem pathLaw_support_length_head (P : Matrix V V ℝ) (h : Stoch P) (n : ℕ) (i : V) (l : List V)
    (hl : l ∈ (pathLaw P h n i).support) : l.length=n+1 ∧ l.head?=some i := by
  induction n generalizing i l with
  | zero =>
    simp [pathLaw] at hl
    subst l
    simp
  | succ n ih =>
    rw [pathLaw,PMF.mem_support_bind_iff] at hl
    obtain ⟨j,hj,hl⟩:=hl
    rw [PMF.mem_support_map_iff] at hl
    obtain ⟨p,hp,rfl⟩ := hl
    obtain ⟨hlen,_⟩ := ih j p hp
    simp [hlen,Nat.add_comm]
end AldousUniform
namespace AldousUniform
variable {V : Type*}
theorem avoidance_event_probability (p : PMF (List V)) (D : V→Prop) [DecidablePred D] :
    (p.map (avoids D) true).toReal=(p.toOuterMeasure {l | avoids D l=true}).toReal := by
  have h := PMF.toOuterMeasure_map_apply (avoids D) p ({true}:Set Bool)
  rw [PMF.toOuterMeasure_apply_singleton] at h
  exact congrArg ENNReal.toReal h
end AldousUniform
#print axioms AldousUniform.pathLaw_support_length_head
#print axioms AldousUniform.avoidance_event_probability
