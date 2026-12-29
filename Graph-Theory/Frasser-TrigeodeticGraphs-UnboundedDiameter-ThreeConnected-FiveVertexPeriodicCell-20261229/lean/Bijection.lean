import WalkCount
namespace Frasser
universe u
variable {V : Type u} (G : SimpleGraph V)

theorem walkTo_injective (n : ℕ) (u v : V) :
    Function.Injective (walkTo G (n:=n) (u:=u) (v:=v)) := by
  induction n generalizing u v with
  | zero =>
    intro p q _
    rcases p with ⟨⟨hp⟩⟩
    rcases q with ⟨⟨hq⟩⟩
    rfl
  | succ k ih =>
    rintro ⟨⟨w,hw⟩,p⟩ ⟨⟨w',hw'⟩,q⟩ h
    change SimpleGraph.Walk.cons hw (walkTo G p) = SimpleGraph.Walk.cons hw' (walkTo G q) at h
    have hx := SimpleGraph.Walk.cons.inj h
    obtain ⟨he,hq⟩ := hx
    subst w'
    have hp := ih w v (eq_of_heq hq)
    subst q
    rfl

noncomputable def lengthWalkEquiv (n : ℕ) (u v : V) :
    Walks G n u v ≃ {p : G.Walk u v // p.length=n} := by
  classical
  refine Equiv.ofBijective (fun p => ⟨walkTo G p,walkTo_length G p⟩) ⟨?_,?_⟩
  · intro p q hp
    exact walkTo_injective G n u v (congrArg Subtype.val hp)
  · rintro ⟨p,hp⟩
    subst n
    exact ⟨walkFrom G p,Subtype.ext (walkFrom_to G p)⟩

end Frasser

#print axioms Frasser.walkTo_injective
