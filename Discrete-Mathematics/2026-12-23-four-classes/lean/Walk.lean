import Stability
import Model
import ParitySplit

/-! Return to actual symmetric two-step covers of even cyclic groups.
Add the identity before splitting into the even and odd layers. -/
namespace Layers
open Finset Parity Descent Column
set_option maxHeartbeats 1600000
variable {m : ℕ} [NeZero m] {S : Finset (ZMod (2*m))}

private theorem parts {x : ZMod (2*m)} (hx : x ∈ S) :
    (∃ i ∈ evenPart S, dbl m i=x) ∨ ∃ j ∈ oddPart S, dbl m j+1=x := by
  rcases parity_cases x with ⟨a,rfl⟩|⟨a,rfl⟩
  · exact .inl ⟨a,by simp [evenPart,hx],rfl⟩
  exact .inr ⟨a,by simp [oddPart,hx],rfl⟩

private theorem mixed_walk (cover : ∀ z, ∃ i ∈ S, ∃ j ∈ S, i+j=z) :
    onto (evenPart S) (oddPart S) 1 := by
  intro z
  obtain ⟨x,hx,y,hy,r⟩ := cover (dbl m z+1)
  rcases parts hx with ⟨i,hi,rfl⟩|⟨i,hi,rfl⟩ <;>
    rcases parts hy with ⟨j,hj,rfl⟩|⟨j,hj,rfl⟩
  · rw [← map_add] at r
    exact False.elim (even_ne_odd _ _ r)
  · rw [← add_assoc,← map_add] at r
    exact ⟨i,hi,j,hj,by rw [one_mul];exact even_inj (add_right_cancel r)⟩
  · rw [add_comm (dbl m i+1),← add_assoc,← map_add] at r
    exact ⟨j,hj,i,hi,by rw [one_mul];exact even_inj (add_right_cancel r)⟩
  rw [← add_assoc,add_right_cancel_iff,add_right_comm,← map_add] at r
  exact False.elim (even_ne_odd _ _ r.symm)

theorem layers (sym : ∀ i ∈ S, -i ∈ S) (cover : ∀ z, ∃ i ∈ S, ∃ j ∈ S, i+j=z) :
    Sym (evenPart S) ∧ Sym (oddPart S) ∧
    (∀ z, z ∈ diffs (evenPart S) ∨ z ∈ diffs (oddPart S)) ∧
    onto (evenPart S) (oddPart S) 1 := by
  have e (x) (h : x ∈ evenPart S) : -x ∈ evenPart S :=
    mem_filter.mpr ⟨mem_univ _,by rw [map_neg];exact sym _ (mem_filter.mp h).2⟩
  have one : dbl m 1=2 := by simpa using dbl_int m 1
  have y (j : ZMod m) : dbl m (-1-j)+1= -(dbl m j+1) := by
    rw [map_sub,map_neg,one];ring
  have o (j) (h : j ∈ oddPart S) : -1-j ∈ oddPart S :=
    mem_filter.mpr ⟨mem_univ _,by rw [y];exact sym _ (mem_filter.mp h).2⟩
  refine ⟨⟨0,fun i hi => by rw [zero_sub];exact e i hi⟩,⟨-1,o⟩,?_,mixed_walk cover⟩
  intro z
  obtain ⟨x,hx,b,hb,g⟩ := cover (dbl m z)
  rcases parts hx with ⟨i,hi,rfl⟩|⟨i,hi,rfl⟩ <;>
    rcases parts hb with ⟨j,hj,rfl⟩|⟨j,hj,rfl⟩
  · rw [← map_add] at g
    exact .inl (mem_diffs.mpr ⟨i,hi,-j,e j hj,by rw [sub_neg_eq_add];exact even_inj g⟩)
  · rw [← add_assoc,← map_add] at g
    exact False.elim (even_ne_odd _ _ g.symm)
  · rw [add_right_comm,← map_add] at g
    exact False.elim (even_ne_odd _ _ g.symm)
  refine .inr (mem_diffs.mpr ⟨i,hi,-1-j,o j hj,even_inj ?_⟩)
  rw [← g,map_sub]
  have t := y j
  rw [show dbl m (-1-j) = -(dbl m j+1)-1 from eq_sub_of_add_eq t]
  abel

theorem circulant (T : Finset (ZMod (2*m))) (no : 0 ∉ T) (sym : ∀ i ∈ T, -i ∈ T)
    (cover : ∀ z, ∃ x ∈ insert 0 T, ∃ y ∈ insert 0 T, x+y=z)
    (cond : let S := insert 0 T
            Confined (evenPart S) ∨ Confined (oddPart S) ∨
              (TwoPrimes m ∧ (evenPart S).card*(oddPart S).card=m)) :
    9*(2*m) ≤ (2*T.card+3)^2 := by
  let S := insert 0 T
  have sy : ∀ i ∈ S, -i ∈ S := by
    intro i hi
    rcases mem_insert.mp hi with rfl|h
    · exact mem_insert.mpr (.inl neg_zero)
    exact mem_insert_of_mem (sym _ h)
  obtain ⟨e,o,g,u⟩ := layers sy cover
  have k : m ≤ (evenPart S).card*(oddPart S).card := mixed S cover
  have t : 18*m ≤ (2*((evenPart S).card+(oddPart S).card)+1)^2 := by
    rcases cond with a|b|⟨w,v⟩
    · rw [add_comm (evenPart S).card]
      exact bound o (fun z => (g z).symm) (by rwa [mul_comm]) a
    · exact bound e g k b
    exact two_factors w e o g v u
  rw [counts S,show S.card=T.card+1 from card_insert_of_notMem no] at t
  convert t using 1;ring

#print axioms layers
#print axioms circulant
end Layers
