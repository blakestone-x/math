import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Tactic


namespace TuzaCyclic
open Finset
variable {V:Type*} [DecidableEq V]
abbrev Arc (V:Type*) := V×V
def tri (a b c:V) : Finset (Arc V) := {(a,b),(b,c),(c,a)}
def cyclic (T:Finset (Arc V)) : Prop := ∃ a b c:V,a≠b∧b≠c∧c≠a∧T=tri a b c
theorem tri_rotate (a b c:V) : tri a b c=tri b c a := by
  ext e
  simp [tri]
  tauto
theorem tri_rotate₂ (a b c:V) : tri a b c=tri c a b := (tri_rotate a b c).trans (tri_rotate b c a)
theorem tri_card (a b c:V) (hab:a≠b) (hbc:b≠c) (hca:c≠a) : (tri a b c).card=3 := by
  have hba:b≠a:=Ne.symm hab
  have hcb:c≠b:=Ne.symm hbc
  have hac:a≠c:=Ne.symm hca
  simp [tri,hab,hbc,hca,hba,hac]
theorem cyclic_card (T:Finset (Arc V)) (h:cyclic T) : T.card=3 := by
  obtain ⟨a,b,c,ha,hb,hc,rfl⟩:=h
  exact tri_card a b c ha hb hc
theorem cyclic_rooted (T:Finset (Arc V)) (h:cyclic T) (a b:V) (he:(a,b)∈T) :
    ∃ c:V,a≠b∧b≠c∧c≠a∧T=tri a b c := by
  obtain ⟨x,y,z,hxy,hyz,hzx,rfl⟩:=h
  simp only [tri,mem_insert,mem_singleton,Prod.mk.injEq] at he
  rcases he with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · exact ⟨z,hxy,hyz,hzx,rfl⟩
  · exact ⟨x,hyz,hzx,hxy,tri_rotate _ _ _⟩
  · exact ⟨y,hzx,hxy,hyz,tri_rotate₂ _ _ _⟩
theorem tri_arc_mem (a b c:V) (e:Arc V) : e∈tri a b c↔e=(a,b)∨e=(b,c)∨e=(c,a) := by
  simp [tri]
theorem cyclic_no_loop (T:Finset (Arc V)) (h:cyclic T) (e:Arc V) (he:e∈T) : e.1≠e.2 := by
  obtain ⟨a,b,c,hab,hbc,hca,rfl⟩:=h
  rcases (tri_arc_mem a b c e).mp he with rfl|rfl|rfl
  · exact hab
  · exact hbc
  · exact hca
theorem cyclic_distinct_arcs_incident (T:Finset (Arc V)) (h:cyclic T) (e f:Arc V)
    (he:e∈T) (hf:f∈T) (hne:e≠f) : e.2=f.1∨f.2=e.1 := by
  obtain ⟨a,b,c,hab,hbc,hca,rfl⟩:=h
  rcases (tri_arc_mem a b c e).mp he with rfl|rfl|rfl <;>
    rcases (tri_arc_mem a b c f).mp hf with rfl|rfl|rfl <;> simp_all
theorem rooted_shared_unique (a b c d:V) (hab:a≠b) (hbc:b≠c) (hca:c≠a)
    (hbd:b≠d) (hcd:c≠d) (e:Arc V) (hc:e∈tri a b c) (hd:e∈tri a b d) :
    e=(a,b) := by
  rcases (tri_arc_mem a b c e).mp hc with rfl|rfl|rfl
  · rfl
  · rcases (tri_arc_mem a b d (b,c)).mp hd with h|h|h
    · exact False.elim (hab (congrArg Prod.fst h).symm)
    · exact False.elim (hcd (congrArg Prod.snd h))
    · exact False.elim (hbd (congrArg Prod.fst h))
  · rcases (tri_arc_mem a b d (c,a)).mp hd with h|h|h
    · exact False.elim (hca (congrArg Prod.fst h))
    · exact False.elim (hbc (congrArg Prod.fst h).symm)
    · exact False.elim (hcd (congrArg Prod.fst h))
theorem two_cycles_share_unique (T U:Finset (Arc V)) (hT:cyclic T) (hU:cyclic U) (hne:T≠U)
    (e f:Arc V) (heT:e∈T) (heU:e∈U) (hfT:f∈T) (hfU:f∈U) : e=f := by
  rcases e with ⟨a,b⟩
  obtain ⟨c,hab,hbc,hca,rfl⟩:=cyclic_rooted T hT a b heT
  obtain ⟨d,_,hbd,_,rfl⟩:=cyclic_rooted U hU a b heU
  have hcd:c≠d:=fun h=>hne (by rw [h])
  exact (rooted_shared_unique a b c d hab hbc hca hbd hcd f hfT hfU).symm
def intersects (T U:Finset (Arc V)) : Prop := ∃ e,e∈T∧e∈U
theorem three_cycles_common_arc (T U W:Finset (Arc V)) (hT:cyclic T) (hU:cyclic U) (hW:cyclic W)
    (hTU:T≠U) (hTW:intersects T W) (hUW:intersects U W) (hi:intersects T U) :
    ∃ e,e∈T∧e∈U∧e∈W := by
  obtain ⟨⟨a,b⟩,heT,heU⟩:=hi
  obtain ⟨c,hab,hbc,hca,ht⟩:=cyclic_rooted T hT a b heT
  obtain ⟨d,_,hbd,hda,hu⟩:=cyclic_rooted U hU a b heU
  have hcd:c≠d:=fun h=>hTU (by rw [ht,hu,h])
  by_cases h:(a,b)∈W
  · exact ⟨(a,b),heT,heU,h⟩
  · obtain ⟨e,heT',heW⟩:=hTW
    obtain ⟨f,hfU',hfW⟩:=hUW
    rw [ht,tri_arc_mem] at heT'
    rw [hu,tri_arc_mem] at hfU'
    rcases heT' with rfl|rfl|rfl
    · contradiction
    · rcases hfU' with rfl|rfl|rfl
      · contradiction
      · have hh:=cyclic_distinct_arcs_incident W hW (b,c) (b,d) heW hfW (by simp [hcd])
        simp [Ne.symm hbc,Ne.symm hbd] at hh
      · have hh:=cyclic_distinct_arcs_incident W hW (b,c) (d,a) heW hfW (by simp [hbd])
        simp [hcd,hab] at hh
    · rcases hfU' with rfl|rfl|rfl
      · contradiction
      · have hh:=cyclic_distinct_arcs_incident W hW (c,a) (b,d) heW hfW (by simp [Ne.symm hbc])
        simp [hab,Ne.symm hcd] at hh
      · have hh:=cyclic_distinct_arcs_incident W hW (c,a) (d,a) heW hfW (by simp [hcd])
        simp [Ne.symm hca,Ne.symm hda] at hh
end TuzaCyclic

#print axioms TuzaCyclic.Arc
#print axioms TuzaCyclic.tri
#print axioms TuzaCyclic.cyclic
#print axioms TuzaCyclic.tri_rotate
#print axioms TuzaCyclic.tri_rotate₂
#print axioms TuzaCyclic.tri_card
#print axioms TuzaCyclic.cyclic_card
#print axioms TuzaCyclic.cyclic_rooted
#print axioms TuzaCyclic.tri_arc_mem
#print axioms TuzaCyclic.cyclic_no_loop
#print axioms TuzaCyclic.cyclic_distinct_arcs_incident
#print axioms TuzaCyclic.rooted_shared_unique
#print axioms TuzaCyclic.two_cycles_share_unique
#print axioms TuzaCyclic.intersects
#print axioms TuzaCyclic.three_cycles_common_arc
