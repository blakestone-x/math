import Cleanup
namespace OP44
open Finset
open scoped BigOperators
variable {V J K:Type*} [DecidableEq V] [DecidableEq J] [Fintype J] [DecidableEq K] [Fintype K]
variable (U:Finset V) (lab:V → J)

omit [DecidableEq V] in theorem potential_vertex_sum:
    potential U lab=∑ v∈U,(((group U lab (lab v)).card:ℝ)-1)/2:=by
  rw [←sum_fiberwise U lab]
  unfold potential
  apply sum_congr rfl
  intro j _
  change pot (group U lab j).card=∑ v∈group U lab j,(((group U lab (lab v)).card:ℝ)-1)/2
  have he:(∑ v∈group U lab j,(((group U lab (lab v)).card:ℝ)-1)/2)=
      ∑ _v∈group U lab j,(((group U lab j).card:ℝ)-1)/2:=by
    apply sum_congr rfl
    intro v hv
    rw [(mem_filter.mp hv).2]
  rw [he,sum_const,nsmul_eq_mul]
  unfold pot
  ring

omit [DecidableEq V] in theorem entropy_vertex_sum:
    entropy U lab=∑ v∈U,Real.log ((group U lab (lab v)).card:ℝ):=by
  rw [←sum_fiberwise U lab]
  unfold entropy
  apply sum_congr rfl
  intro j _
  change ent (group U lab j).card=∑ v∈group U lab j,Real.log ((group U lab (lab v)).card:ℝ)
  have he:(∑ v∈group U lab j,Real.log ((group U lab (lab v)).card:ℝ))=
      ∑ _v∈group U lab j,Real.log ((group U lab j).card:ℝ):=by
    apply sum_congr rfl
    intro v hv
    rw [(mem_filter.mp hv).2]
  rw [he,sum_const,nsmul_eq_mul]
  rfl

omit [DecidableEq V] [Fintype J] [Fintype K] in theorem group_equiv (lab2:V → K) (heq:∀ u v:V,lab u=lab v↔lab2 u=lab2 v) (v:V):
    group U lab (lab v)=group U lab2 (lab2 v):=by
  ext u
  simp only [group,mem_filter]
  rw [heq]

omit [DecidableEq V] in theorem potential_equiv (lab2:V → K) (heq:∀ u v:V,lab u=lab v↔lab2 u=lab2 v):
    potential U lab=potential U lab2:=by
  rw [potential_vertex_sum,potential_vertex_sum]
  apply sum_congr rfl
  intro v _
  rw [group_equiv U lab lab2 heq v]

omit [DecidableEq V] in theorem entropy_equiv (lab2:V → K) (heq:∀ u v:V,lab u=lab v↔lab2 u=lab2 v):
    entropy U lab=entropy U lab2:=by
  rw [entropy_vertex_sum,entropy_vertex_sum]
  apply sum_congr rfl
  intro v _
  rw [group_equiv U lab lab2 heq v]

variable {G:SimpleGraph V} (D:Orientation G) [DecidableRel D.arc] [DecidableRel G.Adj] [Fintype V]

noncomputable def pTrace (S:Finset V):ℝ:=potential (outside S) (trace D S)
noncomputable def eTrace (S:Finset V):ℝ:=entropy (outside S) (trace D S)
def tTrace (S:Finset V):ℕ:=Fintype.card (PairIndex (outside S) (trace D S))

def uniform (L:ℕ) (β:ℝ):Prop:=
    ∀ S:Finset V,∀ A B:Finset (PairIndex (outside S) (trace D S)),
      L≤A.card → L≤B.card → β*(A.card:ℝ)*B.card≤Ccount (G:=G) (matchingEnd (outside S) (trace D S)) A B

omit [DecidableRel G.Adj] in theorem pTrace_insert (S:Finset V) (s:V) (hs:s∉S):
    pTrace D (insert s S)=afterPotential D (outside S) (trace D S) s:=by
  unfold pTrace
  have he:outside (insert s S)=(outside S).erase s:=Finset.sdiff_insert _ _ _
  rw [he,←refined_potential]
  exact potential_equiv _ _ _ (fun u v=>trace_refine_iff D S s u v hs)

omit [DecidableRel G.Adj] in theorem eTrace_insert (S:Finset V) (s:V) (hs:s∉S):
    eTrace D (insert s S)=afterEntropy D (outside S) (trace D S) s:=by
  unfold eTrace
  have he:outside (insert s S)=(outside S).erase s:=Finset.sdiff_insert _ _ _
  rw [he,←refined_entropy]
  exact entropy_equiv _ _ _ (fun u v=>trace_refine_iff D S s u v hs)

theorem trace_large_step (S:Finset V) (L:ℕ) (hL:0<L) (β:ℝ) (hβ:0≤β)
    (hprop:uniform D L β) (hP:16*(L:ℝ)^2≤pTrace D S):
    ∃ s:V,s∉S∧pTrace D (insert s S)≤(1-β/32)*pTrace D S:=by
  obtain ⟨s,hs,he⟩:=actual_large_step D (outside S) (trace D S) L hL β hβ (hprop S) hP
  have hsn:s∉S:=(mem_sdiff.mp hs).2
  exact ⟨s,hsn,by rwa [pTrace_insert D S s hsn,←refined_potential]⟩

theorem trace_small_step (S:Finset V) (L:ℕ) (hL:0<L) (β:ℝ) (hβ:0≤β)
    (hprop:uniform D L β) (ht:L≤tTrace D S):
    ∃ s:V,s∉S∧eTrace D (insert s S)≤eTrace D S-β*Real.log 2*(L:ℝ)/4:=by
  obtain ⟨s,hs,he⟩:=actual_small_step D (outside S) (trace D S) L hL β hβ (hprop S) ht
  have hsn:s∉S:=(mem_sdiff.mp hs).2
  exact ⟨s,hsn,by rwa [eTrace_insert D S s hsn,←refined_entropy]⟩

omit [DecidableRel G.Adj] in theorem trace_entropy_le (S:Finset V):eTrace D S≤2*pTrace D S:=entropy_le_twice_potential _ _

omit [DecidableRel G.Adj] in theorem trace_entropy_nonneg (S:Finset V):0≤eTrace D S:=sum_nonneg (fun _ _=>ent_nonneg _)

omit [DecidableRel G.Adj] in theorem trace_potential_nonneg (S:Finset V):0≤pTrace D S:=sum_nonneg (fun _ _=>pot_nonneg _)

omit [DecidableRel G.Adj] in theorem trace_initial_bound:pTrace D ∅≤(Fintype.card V:ℝ)^2/2:=by
  unfold pTrace
  rw [potential_vertex_sum]
  calc
    _ ≤ ∑ v∈outside (∅:Finset V),(Fintype.card V:ℝ)/2 := by
      apply sum_le_sum
      intro v _
      have hc:(group (outside (∅:Finset V)) (trace D ∅) (trace D ∅ v)).card≤Fintype.card V:=by
        simpa using Finset.card_le_univ (s:=group (outside (∅:Finset V)) (trace D ∅) (trace D ∅ v))
      have hcr:((group (outside (∅:Finset V)) (trace D ∅) (trace D ∅ v)).card:ℝ)≤Fintype.card V:=by exact_mod_cast hc
      linarith
    _ = _ := by simp [outside,nsmul_eq_mul,pow_two]; ring

end OP44

#print axioms OP44.potential_vertex_sum
#print axioms OP44.entropy_vertex_sum
#print axioms OP44.group_equiv
#print axioms OP44.potential_equiv
#print axioms OP44.entropy_equiv
#print axioms OP44.pTrace_insert
#print axioms OP44.eTrace_insert
#print axioms OP44.trace_large_step
#print axioms OP44.trace_small_step
#print axioms OP44.trace_entropy_le
#print axioms OP44.trace_entropy_nonneg
#print axioms OP44.trace_potential_nonneg
#print axioms OP44.trace_initial_bound
