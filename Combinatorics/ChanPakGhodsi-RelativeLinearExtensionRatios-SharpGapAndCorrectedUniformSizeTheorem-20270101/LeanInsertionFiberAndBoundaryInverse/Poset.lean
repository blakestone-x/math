import BoundaryCount
namespace ChanPakInsertion
open scoped BigOperators
variable {α:Type*} [Fintype α]

omit [Fintype α] in
theorem boundary_poset_trans (r:α → α → Prop) (L U D:α → Prop)
    (hr:∀x,¬r x x) (ht:∀x y z,r x y → r y z → r x z)
    (hord:∀x y,D x  →  ¬D y  →  r x y)
    (hL:∀x,L x → D x) (hU:∀x,U x → ¬D x)
    (hR:∀x y z,markedRel r L U x y → markedRel r L U y z → markedRel r L U x z):
    ∀x y z, markedRel (markedRel r L U) (Lnew D) (Unew D) x y → 
      markedRel (markedRel r L U) (Lnew D) (Unew D) y z → 
      markedRel (markedRel r L U) (Lnew D) (Unew D) x z := by
  have hdown (x y:α) (hxy:r x y) (hy:D y):D x:=by
    by_contra hx
    exact hr x (ht x y x hxy (hord y x hy hx))
  have hup (x y:α) (hxy:r x y) (hx:¬D x):¬D y:=fun hy=>hx (hdown x y hxy hy)
  intro x y z hxy hyz
  rcases x with _|(_|x) <;> rcases y with _|(_|y) <;> rcases z with _|(_|z) <;>
    simp [markedRel,Lnew,Unew] at *
  all_goals first
    | exact hxy hyz
    | exact hyz hxy
    | exact hU _ hxy hyz
    | exact hxy (hL _ hyz)
    | exact hup _ _ hyz hxy
    | exact hdown _ _ hxy hyz
    | exact hord _ _ hxy hyz
    | exact hR none (some y) none hxy hyz
    | exact hR none (some y) (some z) hxy hyz
    | exact hR (some x) none (some z) hxy hyz
    | exact hR (some x) (some y) none hxy hyz
    | exact hR (some x) (some y) (some z) hxy hyz

omit [Fintype α] in
theorem boundary_poset_irrefl (r:α → α → Prop) (L U D:α → Prop)
    (hr:∀x,¬r x x):
    ∀x,¬markedRel (markedRel r L U) (Lnew D) (Unew D) x x := by
  rintro (_|(_|x)) <;> simp [markedRel,hr]

def anti (r:α → α → Prop) (s:Finset α):Prop:=
  ∀x∈s,∀y∈s,x≠y → ¬r x y

omit [Fintype α] in
theorem boundary_width (r:α → α → Prop) (L U D:α → Prop) (W:ℕ)
    (hW:∀s:Finset (Option α),anti (markedRel r L U) s → s.card≤W):
    ∀s:Finset (Option (Option α)),
      anti (markedRel (markedRel r L U) (Lnew D) (Unew D)) s → s.card≤max W 2 := by
  classical
  intro s hs
  by_cases h:none∈s
  · have H:s⊆{none,some none}:=by
      intro x hx
      rcases x with _|(_|x)
      · simp
      · simp
      · by_cases hd:D x
        · exact False.elim (hs (some (some x)) hx none h (by simp) hd)
        · exact False.elim (hs none h (some (some x)) hx (by simp) hd)
    have HH:=Finset.card_le_card H
    simp at HH
    exact HH.trans (le_max_right _ _)
  · let t:=s.image (fun x=>x.getD none)
    have hsome (x:Option (Option α)) (hx:x∈s):some (x.getD none)=x:=by
      cases x <;> simp_all
    have hi:Set.InjOn (fun x:Option (Option α)=>x.getD none) (↑s:Set (Option (Option α))) := by
      intro x hx y hy he
      change x.getD none=y.getD none at he
      rw [←hsome x hx,←hsome y hy,he]
    have hcard:t.card=s.card:=Finset.card_image_of_injOn hi
    have ht:anti (markedRel r L U) t:=by
      intro x hx y hy hxy hR
      obtain ⟨x',hx',hex⟩:=Finset.mem_image.mp hx
      obtain ⟨y',hy',hey⟩:=Finset.mem_image.mp hy
      have ex:some x=x':=by rw [←hex,hsome x' hx']
      have ey:some y=y':=by rw [←hey,hsome y' hy']
      exact hs x' hx' y' hy' (by intro h'; exact hxy (hex.symm.trans ((congrArg (fun z=>z.getD none) h').trans hey))) (by rw [←ex,←ey]; exact hR)
    rw [←hcard]
    exact (hW t ht).trans (le_max_left _ _)

end ChanPakInsertion
#print axioms ChanPakInsertion.boundary_poset_trans
#print axioms ChanPakInsertion.boundary_poset_irrefl
#print axioms ChanPakInsertion.boundary_width
