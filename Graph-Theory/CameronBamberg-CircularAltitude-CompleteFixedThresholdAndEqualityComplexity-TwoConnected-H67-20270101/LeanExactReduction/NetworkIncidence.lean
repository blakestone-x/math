import AmalgamClique
namespace H67
open SimpleGraph Classical
noncomputable section
variable {V W : Type*}
theorem terminal_no_old_old {G : SimpleGraph V} {L : SimpleGraph W} {x y : W} {hxy:x≠y}
    (u v:V) : ¬(terminalGraph G L x y hxy).Adj (Sum.inl u) (Sum.inl v) := by
  intro H
  rcases H with ⟨e,a,b,hab,ha,hb⟩|⟨e,H⟩
  · by_cases h1:a=x <;> by_cases h2:b=x
    · exact hab.ne (h1.trans h2.symm)
    · simp [copyVertex,h2] at hb
    · simp [copyVertex,h1] at ha
    · simp [copyVertex,h1] at ha
  · rcases H with ⟨H,_⟩|⟨H,_⟩ <;> simp [copyVertex,hxy.symm] at H

theorem terminal_private_private {G : SimpleGraph V} {L : SimpleGraph W} {x y : W} {hxy:x≠y}
    {e f:DirectedEdge G} {a b:{w:W // w≠x}}
    (H : (terminalGraph G L x y hxy).Adj (Sum.inr (e,a)) (Sum.inr (f,b))) :
    e=f ∧ (removedEdge L x y).Adj a.val b.val := by
  rcases H with ⟨g,c,d,hcd,hc,hd⟩|⟨g,hg⟩
  · by_cases h1:c=x
    · simp [copyVertex,h1] at hc
    by_cases h2:d=x
    · simp [copyVertex,h2] at hd
    rw [copyVertex_ne G x g c h1] at hc
    rw [copyVertex_ne G x g d h2] at hd
    have hc' := Sum.inr.inj hc
    have hd' := Sum.inr.inj hd
    have heg : e=g := congrArg Prod.fst hc'
    have hfg : f=g := congrArg Prod.fst hd'
    have hac : a.val=c := congrArg (fun q=>q.2.val) hc'
    have hbd : b.val=d := congrArg (fun q=>q.2.val) hd'
    exact ⟨heg.trans hfg.symm,by rwa [hac,hbd]⟩
  · rcases hg with ⟨_,h⟩|⟨_,h⟩ <;> cases h

theorem terminal_old_private {G : SimpleGraph V} {L : SimpleGraph W} {x y : W} {hxy:x≠y}
    {u:V} {e:DirectedEdge G} {a:{w:W // w≠x}}
    (H : (terminalGraph G L x y hxy).Adj (Sum.inl u) (Sum.inr (e,a))) :
    (u=e.val.1 ∧ (removedEdge L x y).Adj x a.val) ∨ (u=e.val.2 ∧ a.val=y) := by
  rcases H with ⟨g,c,d,hcd,hc,hd⟩|⟨g,hg⟩
  · by_cases h1:c=x
    · subst c
      rw [copyVertex_x] at hc
      by_cases h2:d=x
      · simp [copyVertex,h2] at hd
      rw [copyVertex_ne G x g d h2] at hd
      have hd' := Sum.inr.inj hd
      have heg : e=g := congrArg Prod.fst hd'
      have had : a.val=d := congrArg (fun q=>q.2.val) hd'
      exact Or.inl ⟨by rw [heg]; exact Sum.inl.inj hc,by rwa [had]⟩
    · simp [copyVertex,h1] at hc
  · rcases hg with ⟨_,h⟩|⟨h1,h2⟩
    · cases h
    · rw [copyVertex_ne G x g y hxy.symm] at h1
      have hh := Sum.inr.inj h1
      exact Or.inr ⟨by have hEg:e=g:=congrArg Prod.fst hh; rw [hEg]; exact Sum.inl.inj h2,congrArg (fun q=>q.2.val) hh⟩

theorem network_private_run {G : SimpleGraph V} {L : SimpleGraph W} {x y : W} {hxy:x≠y}
    (e:DirectedEdge G) (a:{w:W // w≠x}) (ps:List (DirectedEdge G × {w:W // w≠x}))
    (H : (List.map Sum.inr ((e,a)::ps)).IsChain (terminalGraph G L x y hxy).Adj) :
    (∀ z∈ps,z.1=e) ∧ (List.map (fun q=>q.2.val) ((e,a)::ps)).IsChain (removedEdge L x y).Adj := by
  induction ps generalizing e a with
  | nil => simp
  | cons z zs ih =>
    rcases z with ⟨f,b⟩
    simp only [List.map_cons] at H
    have HH := List.isChain_cons_cons.mp H
    obtain ⟨hef,hab⟩ := terminal_private_private HH.1
    obtain ⟨h1,h2⟩ := ih f b (by simpa using HH.2)
    constructor
    · intro z hz
      rcases List.mem_cons.mp hz with rfl|hz
      · exact hef.symm
      · exact (h1 z hz).trans hef.symm
    · simp only [List.map_cons]
      exact List.isChain_cons_cons.mpr ⟨hab,h2⟩

end
end H67

#print axioms H67.terminal_no_old_old
#print axioms H67.terminal_private_private
#print axioms H67.terminal_old_private
#print axioms H67.network_private_run
