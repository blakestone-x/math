import Sorting.Stick
namespace Sorting
variable {I : Type*} [DecidableEq I]
namespace Layer

def edgeAt (L : Layer I) (i : I) : I×I :=
  if L.low i=true then (i,L.mate i) else (L.mate i,i)

omit [DecidableEq I] in
theorem edgeAt_edge (L : Layer I) (i : I) (h : L.mate i≠i) :
    L.edge (L.edgeAt i).1 (L.edgeAt i).2 := by
  unfold edgeAt
  split
  · exact ⟨rfl,Ne.symm h,by assumption⟩
  · rename_i hl
    exact ⟨L.inv i,h,by rw [L.opposite i h,Bool.eq_false_of_not_eq_true hl];rfl⟩

omit [DecidableEq I] in
theorem edgeAt_incident (L : Layer I) (i : I) :
    (L.edgeAt i).1=i ∨ (L.edgeAt i).2=i := by
  unfold edgeAt
  split <;> simp

omit [DecidableEq I] in
theorem edgeAt_endpoints (L : Layer I) (i : I) :
    ((L.edgeAt i).1=i ∧ (L.edgeAt i).2=L.mate i) ∨
      ((L.edgeAt i).1=L.mate i ∧ (L.edgeAt i).2=i) := by
  unfold edgeAt
  split <;> simp

omit [DecidableEq I] in
theorem edgeAt_distinct (L : Layer I) (a b : I) (hne : a≠b) (h : L.mate a≠b) :
    L.edgeAt a≠L.edgeAt b := by
  intro he
  have hh := L.edgeAt_incident b
  rw [←he] at hh
  rcases L.edgeAt_endpoints a with ⟨h₁,h₂⟩|⟨h₁,h₂⟩
  · rw [h₁,h₂] at hh; exact hh.elim hne h
  · rw [h₁,h₂] at hh; exact hh.elim h hne

end Layer

def crosses (a b : I) (p : I×I) : Prop :=
  ((p.1=a∨p.1=b) ∧ p.2≠a ∧ p.2≠b) ∨
  ((p.2=a∨p.2=b) ∧ p.1≠a ∧ p.1≠b)

theorem crosses_not_stick (F S : Layer I) (hn : noRepeat F S) (ha : noAligned F S)
    {a b : I} (he : twoStick F S a b) {p : I×I} (hc : crosses a b p) :
    ¬strict F S p.1 p.2 := by
  intro h
  rcases hc with ⟨ht,h₁,h₂⟩|⟨ht,h₁,h₂⟩
  · have hh := twoStick_only_edge F S hn ha he h (ht.elim Or.inl (fun h => Or.inr (Or.inl h)))
    exact h₂ hh.2
  · have hh := twoStick_only_edge F S hn ha he h (Or.inr (Or.inr ht))
    exact h₁ hh.1

theorem projection_crosses (F S : Layer I) (hn : noRepeat F S)
    {a b u v : I} (hs : S.edge a b) (he : F.edge u v) (h : u=a∨u=b∨v=a∨v=b) :
    crosses a b (S.lowOut u,S.highOut v) := by
  have hb : S.block a={a,b} := by ext i; simp [Layer.mem_block,hs.1]
  have hmate : S.block b=S.block a := S.block_same ((S.mem_block a b).2 (Or.inr hs.1.symm))
  have hlo (u : I) (hu : u=a∨u=b) : S.lowOut u∈S.block a := by
    rcases hu with h|h
    · rw [h]; exact S.lowOut_mem a
    · rw [h,←hmate];exact S.lowOut_mem b
  have hhi (v : I) (hv : v=a∨v=b) : S.highOut v∈S.block a := by
    rcases hv with h|h
    · rw [h]; exact S.highOut_mem a
    · rw [h,←hmate];exact S.highOut_mem b
  have hd := first_projection_distinct F S hn he
  rcases h with h|h|h|h
  · have hh := hlo u (Or.inl h)
    have heq := S.block_same hh
    rw [heq,hb] at hd
    rw [hb] at hh
    exact Or.inl ⟨by simpa using hh,by simpa using hd⟩
  · have hh := hlo u (Or.inr h)
    have heq := S.block_same hh
    rw [heq,hb] at hd
    rw [hb] at hh
    exact Or.inl ⟨by simpa using hh,by simpa using hd⟩
  · have hh := hhi v (Or.inl h)
    have hnot : S.lowOut u∉S.block a := by
      intro hm
      have heq := S.block_same hm
      rw [heq] at hd
      exact hd hh
    rw [hb] at hh hnot
    exact Or.inr ⟨by simpa using hh,by simpa using hnot⟩
  · have hh := hhi v (Or.inr h)
    have hnot : S.lowOut u∉S.block a := by
      intro hm
      have heq := S.block_same hm
      rw [heq] at hd
      exact hd hh
    rw [hb] at hh hnot
    exact Or.inr ⟨by simpa using hh,by simpa using hnot⟩

omit [DecidableEq I] in
theorem diagonal_crosses (S : Layer I) {a b : I} (hn : S.mate a≠a) (hn' : S.mate a≠b) :
    crosses a b (S.edgeAt a) := by
  rcases S.edgeAt_endpoints a with ⟨h₁,h₂⟩|⟨h₁,h₂⟩
  · exact Or.inl ⟨Or.inl h₁,by rw [h₂];exact hn,by rw [h₂];exact hn'⟩
  · exact Or.inr ⟨Or.inl h₂,by rw [h₁];exact hn,by rw [h₁];exact hn'⟩

omit [DecidableEq I] in
theorem diagonal_crosses_right (S : Layer I) {a b : I} (hn : S.mate b≠b) (hn' : S.mate b≠a) :
    crosses a b (S.edgeAt b) := by
  rcases S.edgeAt_endpoints b with ⟨h₁,h₂⟩|⟨h₁,h₂⟩
  · exact Or.inl ⟨Or.inr h₁,by rw [h₂];exact hn',by rw [h₂];exact hn⟩
  · exact Or.inr ⟨Or.inr h₂,by rw [h₁];exact hn',by rw [h₁];exact hn⟩

theorem perfect_has_two_crossing (F S : Layer I) (hn : noRepeat F S) (ha : noAligned F S)
    (hf : ∀ i,F.mate i≠i) (hs : ∀ i,S.mate i≠i) {a b : I} (he : strict F S a b) :
    ∃ p q : I×I,p≠q ∧ strict F S p.1 p.2 ∧ strict F S q.1 q.2 ∧ crosses a b p ∧ crosses a b q := by
  rcases (strict_ordinary_iff F S hn ha a b).1 he with hd|⟨u,v,hf',hu,hv⟩
  · let p := (S.lowOut (F.edgeAt a).1,S.highOut (F.edgeAt a).2)
    let q := (S.lowOut (F.edgeAt b).1,S.highOut (F.edgeAt b).2)
    have hp := F.edgeAt_edge a (hf a)
    have hq := F.edgeAt_edge b (hf b)
    have hne : F.edgeAt a≠F.edgeAt b := F.edgeAt_distinct a b hd.2.1
      (fun h => hn a (hf a) (hd.1.trans h.symm))
    refine ⟨p,q,?_,first_projection_imp F S hn hp,first_projection_imp F S hn hq,?_,?_⟩
    · intro h
      have hh := first_projection_injective F S ha hp hq (congrArg Prod.fst h) (congrArg Prod.snd h)
      exact hne (Prod.ext hh.1 hh.2)
    · apply projection_crosses F S hn hd hp
      exact (F.edgeAt_incident a).elim Or.inl (fun h => Or.inr (Or.inr (Or.inl h)))
    · apply projection_crosses F S hn hd hq
      exact (F.edgeAt_incident b).elim (fun h => Or.inr (Or.inl h)) (fun h => Or.inr (Or.inr (Or.inr h)))
  · have hd := first_projection_distinct F S hn hf'
    rw [hu,hv] at hd
    have hn₁ : S.mate a≠b := fun h => hd ((S.mem_block a b).2 (Or.inr h.symm))
    have hn₂ : S.mate b≠a := fun h => hn₁ (by rw [←h,S.inv])
    have hp := S.edgeAt_edge a (hs a)
    have hq := S.edgeAt_edge b (hs b)
    refine ⟨S.edgeAt a,S.edgeAt b,S.edgeAt_distinct a b he.1 hn₁,
      (strict_ordinary_iff F S hn ha _ _).2 (Or.inl hp),
      (strict_ordinary_iff F S hn ha _ _).2 (Or.inl hq),
      diagonal_crosses S (hs a) hn₁,diagonal_crosses_right S (hs b) hn₂⟩
end Sorting

#print axioms Sorting.Layer.edgeAt
#print axioms Sorting.Layer.edgeAt_edge
#print axioms Sorting.Layer.edgeAt_incident
#print axioms Sorting.Layer.edgeAt_endpoints
#print axioms Sorting.Layer.edgeAt_distinct
#print axioms Sorting.crosses
#print axioms Sorting.crosses_not_stick
#print axioms Sorting.projection_crosses
#print axioms Sorting.diagonal_crosses
#print axioms Sorting.diagonal_crosses_right
#print axioms Sorting.perfect_has_two_crossing
