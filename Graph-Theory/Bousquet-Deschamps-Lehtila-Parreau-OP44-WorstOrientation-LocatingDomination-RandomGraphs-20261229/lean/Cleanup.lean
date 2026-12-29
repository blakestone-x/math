import Refinement
import Mathlib.Data.Fintype.Powerset
namespace OP44
open Finset
open scoped BigOperators
variable {V J E:Type*} [DecidableEq V] [DecidableEq J] [Fintype J] [DecidableEq E] [Fintype E]
variable (U:Finset V) (lab:V → J) (endp:E → Bool → V)

def bad:Finset V:=U.filter (fun v=>2≤(group U lab (lab v)).card)

omit [DecidableEq V] [Fintype J] in theorem bad_fiber (j:J):group (bad U lab) lab j=
    if 2≤(group U lab j).card then group U lab j else ∅:=by
  by_cases h:2≤(group U lab j).card
  · rw [if_pos h]
    ext v
    constructor
    · intro hv
      have hh:=mem_filter.mp hv
      exact mem_filter.mpr ⟨(mem_filter.mp hh.1).1,hh.2⟩
    · intro hv
      have hh:=mem_filter.mp hv
      exact mem_filter.mpr ⟨mem_filter.mpr ⟨hh.1,by rw [hh.2]; exact h⟩,hh.2⟩
  · rw [if_neg h]
    ext v
    simp only [Finset.notMem_empty,iff_false]
    intro hv
    obtain ⟨hv,hj⟩:=mem_filter.mp hv
    have hh:2≤(group U lab (lab v)).card:=(mem_filter.mp hv).2
    rw [hj] at hh
    exact h hh

omit [DecidableEq V] [DecidableEq E] in theorem matchCount_sum : (∑ j:J,matchCount lab endp j)=Fintype.card E:=by
  unfold matchCount
  have h:(univ:Finset E).card=∑ j:J,(univ.filter (fun e:E=>lab (endp e false)=j)).card:=
    card_eq_sum_card_fiberwise (f:=fun e=>lab (endp e false)) (fun _ _=>mem_univ _)
  simpa using h.symm

omit [DecidableEq V] [DecidableEq E] in theorem bad_card_le (hfull:∀ j:J, matchCount lab endp j=(group U lab j).card/2):
    (bad U lab).card≤3*Fintype.card E:=by
  have hc:(bad U lab).card=∑ j:J,(group (bad U lab) lab j).card:=
    card_eq_sum_card_fiberwise (f:=lab) (fun _ _=>mem_univ _)
  rw [hc,←matchCount_sum lab endp,mul_sum]
  apply sum_le_sum
  intro j _
  rw [bad_fiber,hfull]
  split
  · omega
  · simp

omit [DecidableEq V] in theorem bad_card_pairIndex : (bad U lab).card≤3*Fintype.card (PairIndex U lab):=
  bad_card_le U lab (matchingEnd U lab) (matching_full U lab)

variable {G:SimpleGraph V} (D:Orientation G) [DecidableRel D.arc]
variable [Fintype V]

def outside (S:Finset V):Finset V:=univ\S

def distinguishes (S:Finset V):Prop:=∀ u v:V,u∉S → v∉S → u≠v → trace D S u≠trace D S v
def locDom (S:Finset V):Prop:=distinguishes D S ∧ ∀ v:V,v∉S → (trace D S v).Nonempty

omit [Fintype V] in theorem trace_restrict {S T:Finset V} (h:S⊆T) (v:V):trace D S v=(trace D T v)∩S:=by
  ext u
  simp [trace]
  constructor
  · intro hu; exact ⟨⟨h hu.1,hu.2⟩,hu.1⟩
  · intro hu; exact ⟨hu.2,hu.1.2⟩

omit [Fintype V] in theorem trace_mono {S T:Finset V} (h:S⊆T) (v:V):trace D S v⊆trace D T v:=by
  rw [trace_restrict D h]
  exact inter_subset_left

omit [Fintype V] in theorem distinguishes_mono {S T:Finset V} (h:S⊆T) (hD:distinguishes D S):distinguishes D T:=by
  intro u v hu hv hne he
  exact hD u v (fun hm=>hu (h hm)) (fun hm=>hv (h hm)) hne
    (by rw [trace_restrict D h u,trace_restrict D h v,he])

omit [Fintype V] in theorem card_atLeastTwo {S:Finset V} {u v:V} (hu:u∈S) (hv:v∈S) (hne:u≠v):2≤S.card:=by
  have hsub:({u,v}:Finset V)⊆S:=by intro w hw; simp at hw; rcases hw with rfl|rfl <;> assumption
  simpa [hne] using card_le_card hsub

theorem cleanup_distinguishes (S:Finset V):
    distinguishes D (S∪bad (outside S) (trace D S)):=by
  let B:=bad (outside S) (trace D S)
  have hsub:S⊆S∪B:=subset_union_left
  intro u v hu hv hne he
  have huS:u∉S:=fun hm=>hu (mem_union_left _ hm)
  have hvS:v∉S:=fun hm=>hv (mem_union_left _ hm)
  have huU:u∈outside S:=by simp [outside,huS]
  have hvU:v∈outside S:=by simp [outside,hvS]
  have hOld:trace D S u=trace D S v:=by
    rw [trace_restrict D hsub u,trace_restrict D hsub v,he]
  have hmu:u∈group (outside S) (trace D S) (trace D S u):=mem_filter.mpr ⟨huU,rfl⟩
  have hmv:v∈group (outside S) (trace D S) (trace D S u):=mem_filter.mpr ⟨hvU,hOld.symm⟩
  have hc:=card_atLeastTwo hmu hmv hne
  exact hu (mem_union_right _ (mem_filter.mpr ⟨huU,hc⟩))

theorem finish_empty_trace (S:Finset V) (hS:distinguishes D S):
    ∃ T:Finset V,S⊆T∧T.card≤S.card+1∧locDom D T:=by
  classical
  by_cases he:∃ w:V,w∉S∧trace D S w=∅
  · obtain ⟨w,hw,he⟩:=he
    have hsub:S⊆insert w S:=subset_insert _ _
    refine ⟨insert w S,hsub,card_insert_le _ _,distinguishes_mono D hsub hS,?_⟩
    intro v hv
    have hvS:v∉S:=fun hm=>hv (mem_insert_of_mem hm)
    have hne:v≠w:=fun he=>hv (he.symm ▸ mem_insert_self w S)
    have htrace:(trace D S v).Nonempty:=by
      by_contra hn
      have hh:trace D S v=∅:=not_nonempty_iff_eq_empty.mp hn
      exact hS v w hvS hw hne (hh.trans he.symm)
    exact htrace.mono (trace_mono D hsub v)
  · refine ⟨S,subset_rfl,by omega,hS,?_⟩
    intro v hv
    by_contra hn
    exact he ⟨v,hv,not_nonempty_iff_eq_empty.mp hn⟩

theorem actual_cleanup (S:Finset V):
    ∃ T:Finset V,S⊆T∧T.card≤S.card+3*Fintype.card (PairIndex (outside S) (trace D S))+1∧locDom D T:=by
  let B:=bad (outside S) (trace D S)
  obtain ⟨T,hsub,hcard,hT⟩:=finish_empty_trace D (S∪B) (cleanup_distinguishes D S)
  have hB:=bad_card_pairIndex (outside S) (trace D S)
  have hUnion:=card_union_le S B
  refine ⟨T,subset_trans subset_union_left hsub,?_,hT⟩
  change T.card≤S.card+3*Fintype.card (PairIndex (outside S) (trace D S))+1
  change B.card≤3*Fintype.card (PairIndex (outside S) (trace D S)) at hB
  omega

end OP44

#print axioms OP44.bad_fiber
#print axioms OP44.matchCount_sum
#print axioms OP44.bad_card_le
#print axioms OP44.bad_card_pairIndex
#print axioms OP44.trace_restrict
#print axioms OP44.trace_mono
#print axioms OP44.distinguishes_mono
#print axioms OP44.card_atLeastTwo
#print axioms OP44.cleanup_distinguishes
#print axioms OP44.finish_empty_trace
#print axioms OP44.actual_cleanup
