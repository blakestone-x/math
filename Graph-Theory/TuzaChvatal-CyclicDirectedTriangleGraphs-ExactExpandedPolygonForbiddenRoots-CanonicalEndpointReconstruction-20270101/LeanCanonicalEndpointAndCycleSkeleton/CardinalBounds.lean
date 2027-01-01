import Antiholes
namespace TuzaCyclic
variable {S T:Type*}
theorem canonical_tail_surjective (order:T→Fin 3→S)
    (hcover:∀ a,∃ v i,order v i=a) :
    Function.Surjective (fun a:S=>(canonicalArc order a).1) := by
  intro z
  refine Quotient.inductionOn z ?_
  rintro ⟨a,b⟩
  cases b
  · exact ⟨a,rfl⟩
  · obtain ⟨v,i,rfl⟩:=hcover a
    exact ⟨order v (i+1),(canonical_head_tail order v i).symm⟩
theorem canonical_vertex_bound [Fintype S] [Fintype T] (order:T→Fin 3→S)
    (hcover:∀ a,∃ v i,order v i=a) :
    Nat.card (CanonicalVertex order)≤3*Fintype.card T ∧ Fintype.card S≤3*Fintype.card T := by
  have h1:=Nat.card_le_card_of_surjective (fun a:S=>(canonicalArc order a).1) (canonical_tail_surjective order hcover)
  have h2:Fintype.card S≤Fintype.card (T×Fin 3):=
    Fintype.card_le_of_surjective (fun x:T×Fin 3=>order x.1 x.2) (by intro a; obtain ⟨v,i,h⟩:=hcover a; exact ⟨(v,i),h⟩)
  simp [Fintype.card_prod] at h2
  rw [Nat.mul_comm] at h2
  rw [Nat.card_eq_fintype_card (α:=S)] at h1
  exact ⟨h1.trans h2,h2⟩
end TuzaCyclic

#print axioms TuzaCyclic.canonical_tail_surjective
#print axioms TuzaCyclic.canonical_vertex_bound
