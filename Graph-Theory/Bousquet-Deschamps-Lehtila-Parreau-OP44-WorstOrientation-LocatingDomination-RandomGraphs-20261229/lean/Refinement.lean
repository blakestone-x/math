import Matching
import Mathlib.Data.Fintype.BigOperators
namespace OP44
open Finset
open scoped BigOperators
variable {V J:Type*} [DecidableEq V] [DecidableEq J] [Fintype J]
variable {G:SimpleGraph V} (D:Orientation G) [DecidableRel D.arc] [DecidableRel G.Adj]
variable (U:Finset V) (lab:V → J)

def refined (s:V) (v:V):J×Bool:=(lab v,if D.arc s v then true else false)

omit [Fintype J] [DecidableRel G.Adj] in theorem refined_group (s:V) (j:J) (b:Bool):
    group (U.erase s) (refined D lab s) (j,b)=splitGroup D U lab s j b:=by
  ext v
  cases b <;> by_cases h:D.arc s v <;> simp [group,refined,splitGroup,h,Prod.mk.injEq, and_left_comm, and_comm]

omit [DecidableRel G.Adj] in theorem refined_potential (s:V):
    potential (U.erase s) (refined D lab s)=afterPotential D U lab s:=by
  unfold potential afterPotential
  rw [Fintype.sum_prod_type]
  apply sum_congr rfl
  intro j _
  simp [Fintype.univ_bool,refined_group,add_comm]

omit [DecidableRel G.Adj] in theorem refined_entropy (s:V):
    entropy (U.erase s) (refined D lab s)=afterEntropy D U lab s:=by
  unfold entropy afterEntropy
  rw [Fintype.sum_prod_type]
  apply sum_congr rfl
  intro j _
  simp [Fintype.univ_bool,refined_group,add_comm]

theorem actual_large_step (L:ℕ) (hL:0<L) (β:ℝ) (hβ:0≤β)
    (hprop:∀ A B:Finset (PairIndex U lab),L≤A.card → L≤B.card → 
      β*(A.card:ℝ)*B.card≤Ccount (G:=G) (matchingEnd U lab) A B)
    (hlarge:16*(L:ℝ)^2≤potential U lab):
    ∃ s∈U,potential (U.erase s) (refined D lab s)≤(1-β/32)*potential U lab:=by
  obtain ⟨e,i,h⟩:=large_step D U lab (matchingEnd U lab) L hL β hβ hprop
    (matching_full U lab) (matching_in_U U lab) (matching_same_label U lab) (matching_inj U lab) hlarge
  exact ⟨matchingEnd U lab e i,matching_in_U U lab e i,by rwa [refined_potential]⟩

theorem actual_small_step (L:ℕ) (hL:0<L) (β:ℝ) (hβ:0≤β)
    (hprop:∀ A B:Finset (PairIndex U lab),L≤A.card → L≤B.card → 
      β*(A.card:ℝ)*B.card≤Ccount (G:=G) (matchingEnd U lab) A B)
    (ht:L≤Fintype.card (PairIndex U lab)):
    ∃ s∈U,entropy (U.erase s) (refined D lab s)≤entropy U lab-β*Real.log 2*(L:ℝ)/4:=by
  obtain ⟨e,i,h⟩:=small_step D U lab (matchingEnd U lab) L hL β hβ hprop
    (matching_in_U U lab) (matching_same_label U lab) (matching_inj U lab) ht
  exact ⟨matchingEnd U lab e i,matching_in_U U lab e i,by rwa [refined_entropy]⟩

-- The label for a directed locating set: actual in-neighbor trace in S.
def trace (S:Finset V) (v:V):Finset V:=S.filter (fun u=>D.arc u v)

omit [DecidableRel G.Adj] in theorem trace_erase (S:Finset V) (s v:V) (hs:s∉S):
    (trace D (insert s S) v).erase s=trace D S v:=by
  ext u
  by_cases hu:u=s
  · subst u; simp [trace,hs]
  · simp [trace,hu]

omit [DecidableRel G.Adj] in theorem trace_insert_eq_iff (S:Finset V) (s u v:V) (hs:s∉S):
    trace D (insert s S) u=trace D (insert s S) v ↔
      trace D S u=trace D S v∧(D.arc s u↔D.arc s v):=by
  constructor
  · intro he
    have hOld:=congrArg (fun t:Finset V=>t.erase s) he
    change (trace D (insert s S) u).erase s=(trace D (insert s S) v).erase s at hOld
    rw [trace_erase D S s u hs,trace_erase D S s v hs] at hOld
    have hArc:=congrArg (fun t:Finset V=>s∈t) he
    exact ⟨hOld,by simpa [trace] using hArc⟩
  · rintro ⟨hOld,hArc⟩
    ext x
    by_cases hx:x=s
    · subst x
      simpa [trace] using hArc
    · have hOldMem:=congrArg (fun t:Finset V=>x∈t) hOld
      simpa [trace,hx] using hOldMem

omit [DecidableRel G.Adj] in theorem trace_refine_iff (S:Finset V) (s u v:V) (hs:s∉S):
    trace D (insert s S) u=trace D (insert s S) v↔
      refined D (trace D S) s u=refined D (trace D S) s v:=by
  rw [trace_insert_eq_iff D S s u v hs]
  by_cases hu:D.arc s u <;> by_cases hv:D.arc s v <;> simp [refined,hu,hv,Prod.mk.injEq]

end OP44

#print axioms OP44.refined_group
#print axioms OP44.refined_potential
#print axioms OP44.refined_entropy
#print axioms OP44.actual_large_step
#print axioms OP44.actual_small_step
#print axioms OP44.trace_erase
#print axioms OP44.trace_insert_eq_iff
#print axioms OP44.trace_refine_iff
