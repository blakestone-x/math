import TraceStep
namespace OP44
open Finset
open scoped BigOperators
universe u
variable {V:Type u} [DecidableEq V] [Fintype V]
variable {G:SimpleGraph V} [DecidableRel G.Adj] (D:Orientation G) [DecidableRel D.arc]

def PairConflictProperty (L:ℕ) (β:ℝ):Prop:=
  ∀ (E:Type u) [DecidableEq E] [Fintype E] (endp:E → Bool → V),
    Function.Injective (fun p:E×Bool=>endp p.1 p.2)  → 
    ∀ A B:Finset E,L≤A.card → L≤B.card → β*(A.card:ℝ)*B.card≤Ccount (G:=G) endp A B

theorem uniform_from_pairs (L:ℕ) (β:ℝ) (h:PairConflictProperty (G:=G) L β):
    uniform D L β:=by
  intro S A B ha hb
  exact h (PairIndex (outside S) (trace D S)) (matchingEnd (outside S) (trace D S))
    (matching_inj (outside S) (trace D S)) A B ha hb

theorem large_loop (L A:ℕ) (hL:0<L) (β:ℝ) (hβ:0≤β) (hβmax:β≤32)
    (hprop:uniform D L β) (S:Finset V):
    ∃ T:Finset V,S⊆T∧T.card≤S.card+A∧
      (pTrace D T<16*(L:ℝ)^2∨pTrace D T≤(1-β/32)^A*pTrace D S):=by
  have hc:0≤1-β/32:=by linarith
  induction A generalizing S with
  | zero => exact ⟨S,subset_rfl,by simp,Or.inr (by simp)⟩
  | succ A ih =>
    by_cases hsmall:pTrace D S<16*(L:ℝ)^2
    · exact ⟨S,subset_rfl,by omega,Or.inl hsmall⟩
    · obtain ⟨s,hs,hstep⟩:=trace_large_step D S L hL β hβ hprop (le_of_not_gt hsmall)
      obtain ⟨T,hST,hcard,hgoal⟩:=ih (insert s S)
      have hcS:(insert s S).card=S.card+1:=card_insert_of_notMem hs
      refine ⟨T,subset_trans (subset_insert _ _) hST,by omega,?_⟩
      rcases hgoal with hsmall|hgeom
      · exact Or.inl hsmall
      · right
        calc
          _ ≤ (1-β/32)^A*pTrace D (insert s S):=hgeom
          _ ≤ (1-β/32)^A*((1-β/32)*pTrace D S):=mul_le_mul_of_nonneg_left hstep (pow_nonneg hc _)
          _ = _ := by rw [pow_succ]; ring

theorem small_loop (L B:ℕ) (hL:0<L) (β:ℝ) (hβ:0≤β)
    (hprop:uniform D L β) (S:Finset V):
    ∃ T:Finset V,S⊆T∧T.card≤S.card+B∧
      (tTrace D T<L∨eTrace D T≤eTrace D S-(B:ℝ)*(β*Real.log 2*(L:ℝ)/4)):=by
  induction B generalizing S with
  | zero => exact ⟨S,subset_rfl,by simp,Or.inr (by simp)⟩
  | succ B ih =>
    by_cases hsmall:tTrace D S<L
    · exact ⟨S,subset_rfl,by omega,Or.inl hsmall⟩
    · obtain ⟨s,hs,hstep⟩:=trace_small_step D S L hL β hβ hprop (le_of_not_gt hsmall)
      obtain ⟨T,hST,hcard,hgoal⟩:=ih (insert s S)
      have hcS:(insert s S).card=S.card+1:=card_insert_of_notMem hs
      refine ⟨T,subset_trans (subset_insert _ _) hST,by omega,?_⟩
      rcases hgoal with hsmall|hlin
      · exact Or.inl hsmall
      · right
        push_cast
        nlinarith

theorem finite_deterministic_bound (L A B:ℕ) (hL:0<L) (β:ℝ) (hβ:0≤β) (hβmax:β≤32)
    (hprop:uniform D L β)
    (hA:(1-β/32)^A*((Fintype.card V:ℝ)^2/2)<16*(L:ℝ)^2)
    (hB:32*(L:ℝ)^2≤(B:ℝ)*(β*Real.log 2*(L:ℝ)/4)):
    ∃ S:Finset V,locDom D S∧S.card≤A+B+3*L+1:=by
  obtain ⟨S,_,hScard,hS⟩:=large_loop D L A hL β hβ hβmax hprop (∅:Finset V)
  simp only [card_empty,zero_add] at hScard
  have hP:pTrace D S<16*(L:ℝ)^2:=by
    rcases hS with h|h
    · exact h
    · have hc:0≤1-β/32:=by linarith
      exact lt_of_le_of_lt (h.trans (mul_le_mul_of_nonneg_left (trace_initial_bound D) (pow_nonneg hc _))) hA
  obtain ⟨T,_,hTcard,hT⟩:=small_loop D L B hL β hβ hprop S
  have ht:tTrace D T<L:=by
    rcases hT with h|h
    · exact h
    · have hE:=trace_entropy_le D S
      have hE0:=trace_entropy_nonneg D T
      exfalso
      linarith
  obtain ⟨R,_,hR,hRloc⟩:=actual_cleanup D T
  refine ⟨R,hRloc,?_⟩
  change R.card≤T.card+3*tTrace D T+1 at hR
  omega

theorem graph_deterministic_bound (L A B:ℕ) (hL:0<L) (β:ℝ) (hβ:0≤β) (hβmax:β≤32)
    (hprop:PairConflictProperty (G:=G) L β)
    (hA:(1-β/32)^A*((Fintype.card V:ℝ)^2/2)<16*(L:ℝ)^2)
    (hB:32*(L:ℝ)^2≤(B:ℝ)*(β*Real.log 2*(L:ℝ)/4)):
    ∃ S:Finset V,locDom D S∧S.card≤A+B+3*L+1:=
  finite_deterministic_bound D L A B hL β hβ hβmax (uniform_from_pairs D L β hprop) hA hB

end OP44

#print axioms OP44.uniform_from_pairs
#print axioms OP44.large_loop
#print axioms OP44.small_loop
#print axioms OP44.finite_deterministic_bound
#print axioms OP44.graph_deterministic_bound
