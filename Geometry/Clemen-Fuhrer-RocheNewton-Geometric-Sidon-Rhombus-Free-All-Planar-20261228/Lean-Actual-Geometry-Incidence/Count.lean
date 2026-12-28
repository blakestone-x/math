import Common
namespace Rhombus
noncomputable section
open Classical

def RhombusSet (S : Finset Pt) : Prop := ∃ a b c d : Pt, Cyclic a b c d ∧ S = {a,b,c,d}

def CompletionSet (S : Finset Pt) (v : Pt) : Prop := ∃ a b c : Pt, S = {a,b,c} ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ apex a b c v

theorem erase_four {a b c v : Pt} (h : Cyclic a b c v) : ({a,b,c,v} : Finset Pt).erase v = {a,b,c} := by
  rcases h with ⟨_,_,hav,_,hbv,hcv,_,_,_⟩
  ext p
  simp
  constructor
  · rintro ⟨_, hp|hp|hp|hp⟩ <;> simp_all
  · intro hp; rcases hp with hp|hp|hp <;> simp_all

theorem complete_of_rhombus (S : Finset Pt) (v : Pt) (hv : v ∉ S) (h : RhombusSet (insert v S)) : CompletionSet S v := by
  obtain ⟨a,b,c,d,hcy,he⟩ := h
  have hm : v ∈ ({a,b,c,d} : Finset Pt) := he ▸ Finset.mem_insert_self _ _
  have hlast : ∀ a b c, Cyclic a b c v → insert v S = ({a,b,c,v} : Finset Pt) → CompletionSet S v := by
    intro a b c hh hs
    have hs' : S = ({a,b,c} : Finset Pt) := by
      have he' := congrArg (fun s : Finset Pt => s.erase v) hs
      change (insert v S).erase v = ({a,b,c,v} : Finset Pt).erase v at he'
      rw [Finset.erase_insert hv, erase_four hh] at he'
      exact he'
    refine ⟨b,a,c,?_,hh.1.symm,hh.2.2.2.1,hh.2.1,cyclic_apex hh⟩
    rw [hs']; ext p; simp [or_left_comm]
  simp only [Finset.mem_insert,Finset.mem_singleton] at hm
  rcases hm with rfl|rfl|rfl|rfl
  · apply hlast b c d (cyclic_rotate hcy)
    rw [he]; ext p; simp [or_comm,or_left_comm]
  · apply hlast c d a (cyclic_rotate (cyclic_rotate hcy))
    rw [he]; ext p; simp [or_comm,or_left_comm]
  · apply hlast d a b (cyclic_rotate (cyclic_rotate (cyclic_rotate hcy)))
    rw [he]; ext p; simp [or_comm,or_left_comm]
  · exact hlast a b c hcy he

theorem completion_of_set {S : Finset Pt} {a b c v : Pt} (he : S = {a,b,c}) (h : CompletionSet S v) : completion a b c v := by
  obtain ⟨p,q,r,hs,hpq,hpr,hqr,hap⟩ := h
  have msgs : ∀ x : Pt, x ∈ S → x=a ∨ x=b ∨ x=c := by intro x hx; simpa [he] using hx
  have hp := msgs p (by rw [hs]; simp)
  have hq := msgs q (by rw [hs]; simp)
  have hr := msgs r (by rw [hs]; simp)
  rcases hp with rfl|rfl|rfl <;> rcases hq with rfl|rfl|rfl <;> rcases hr with rfl|rfl|rfl <;> simp_all [completion,apex_swap]

theorem witness_two_sets {a b c a' b' c' v w : Pt} (hvw : v ≠ w)
    (h : equiWitness a b c v w) (h' : equiWitness a' b' c' v w) :
    ({a',b',c'} : Finset Pt) = {a,b,c} ∨ ({a',b',c'} : Finset Pt) = {a,negAt a c,negAt a b} := by
  obtain ⟨ha,hz,hm|hm⟩ := witness_rigid hvw h h'
  · subst a'
    have h1 := congrArg Prod.fst hz; have h2 := congrArg Prod.snd hz
    have h3 := congrArg Prod.fst hm; have h4 := congrArg Prod.snd hm
    simp [mid] at h1 h2 h3 h4
    have hb : b'=b := Prod.ext (by linarith) (by linarith)
    have hc : c'=c := Prod.ext (by linarith) (by linarith)
    exact Or.inl (by rw [hb,hc])
  · subst a'
    have h1 := congrArg Prod.fst hz; have h2 := congrArg Prod.snd hz
    have h3 := congrArg Prod.fst hm; have h4 := congrArg Prod.snd hm
    simp [mid] at h1 h2 h3 h4
    have hb : b'=negAt a c := Prod.ext (by simp [negAt]; linarith) (by simp [negAt]; linarith)
    have hc : c'=negAt a b := Prod.ext (by simp [negAt]; linarith) (by simp [negAt]; linarith)
    exact Or.inr (by rw [hb,hc])

theorem common_triple_witness {S : Finset Pt} {v w : Pt} (hvw : v ≠ w)
    (hv : v ∉ S) (hw : w ∉ S) (h1 : RhombusSet (insert v S)) (h2 : RhombusSet (insert w S)) :
    ∃ a b c : Pt, S = {a,b,c} ∧ equiWitness a b c v w := by
  obtain ⟨a,b,c,he,_,_,_,hap⟩ := complete_of_rhombus S v hv h1
  have hcv : completion a b c v := Or.inl hap
  have hcw : completion a b c w := completion_of_set he (complete_of_rhombus S w hw h2)
  obtain ⟨x,y,z,hs,hh⟩ := common_order a b c v w hvw hcv hcw
  exact ⟨x,y,z,he.trans hs.symm,hh⟩

-- Literal codegree bound for any finite family of unordered common triples.
theorem gamma_le_two (F : Finset (Finset Pt)) (v w : Pt) (hvw : v ≠ w)
    (h : ∀ S ∈ F, v ∉ S ∧ w ∉ S ∧ RhombusSet (insert v S) ∧ RhombusSet (insert w S)) : F.card ≤ 2 := by
  by_cases hf : F.Nonempty
  · obtain ⟨S,hS⟩ := hf
    obtain ⟨a,b,c,_,hbase⟩ := common_triple_witness hvw (h S hS).1 (h S hS).2.1 (h S hS).2.2.1 (h S hS).2.2.2
    have hsub : F ⊆ {{a,b,c},{a,negAt a c,negAt a b}} := by
      intro T hT
      obtain ⟨a',b',c',ht,hh⟩ := common_triple_witness hvw (h T hT).1 (h T hT).2.1 (h T hT).2.2.1 (h T hT).2.2.2
      rw [ht]
      exact Finset.mem_insert.mpr ((witness_two_sets hvw hbase hh).imp_right Finset.mem_singleton.mpr)
    exact (Finset.card_le_card hsub).trans ((Finset.card_insert_le _ _).trans (by simp))
  · rw [Finset.not_nonempty_iff_eq_empty.mp hf]; simp
end
end Rhombus

#print axioms Rhombus.RhombusSet
#print axioms Rhombus.CompletionSet
#print axioms Rhombus.erase_four
#print axioms Rhombus.complete_of_rhombus
#print axioms Rhombus.completion_of_set
#print axioms Rhombus.witness_two_sets
#print axioms Rhombus.common_triple_witness
#print axioms Rhombus.gamma_le_two
