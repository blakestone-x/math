import Tags
import Semantics
namespace Gima
variable {q c:ℕ} (idx : Occ c→Fin q) (sign : Occ c→Bool)
abbrev WV := Vert idx sign

def IsOcc (v:WV idx sign):Prop:=TypeTag idx sign 5 v ∨ TypeTag idx sign 6 v
def Good (X:Finset (WV idx sign)):Prop:=
  (∀ v∈X,IsOcc idx sign v) ∧
  ∀ k,TypeTag idx sign 4 k→∃ a,adj idx sign k a ∧
    ((TypeTag idx sign 5 a ∧ a∈X) ∨ (TypeTag idx sign 6 a ∧ a∉X))

def Test (a b p r:WV idx sign) (Y:Finset (WV idx sign)):Prop:=
  IsOcc idx sign a ∧ IsOcc idx sign b ∧ a≠b ∧ TypeTag idx sign 7 p ∧ TypeTag idx sign 8 r ∧
  adj idx sign a p ∧ adj idx sign b r ∧
  ∀ v,v∈Y ↔ deg idx sign v=1 ∧ (adj idx sign p v ∨ adj idx sign r v)

def Conflict (X Y:Finset (WV idx sign)):Prop:=
  ∃ a b p r,Test idx sign a b p r Y ∧ (¬(a∈X ↔ b∈X))

theorem occ_exact (v:WV idx sign) : IsOcc idx sign v ↔ ∃ a:Occ c,v=V.core (.occ a) := by
  simp only [IsOcc,type_exact]
  constructor
  · rintro (⟨x,rfl,h⟩|⟨x,rfl,h⟩) <;> cases x <;> simp [tagCount] at h
    all_goals try (rename_i a; exact ⟨a,rfl⟩)
    all_goals split at h <;> contradiction
  · rintro ⟨a,rfl⟩
    cases hs:sign a
    · exact Or.inr ⟨_,rfl,by simp [tagCount,hs]⟩
    · exact Or.inl ⟨_,rfl,by simp [tagCount,hs]⟩

theorem tag_clause (v:WV idx sign) : TypeTag idx sign 4 v ↔ ∃ k:Fin c,v=V.core (.clause k) := by
  rw [type_exact]
  constructor
  · rintro ⟨x,rfl,h⟩
    cases x <;> simp [tagCount] at h
    · exact ⟨_,rfl⟩
    all_goals split at h <;> contradiction
  · rintro ⟨k,rfl⟩; exact ⟨_,rfl,rfl⟩

theorem tag_pos (v:WV idx sign) : TypeTag idx sign 5 v ↔ ∃ a:Occ c,v=V.core (.occ a) ∧ sign a=true := by
  rw [type_exact]
  constructor
  · rintro ⟨x,rfl,h⟩
    cases x <;> simp [tagCount] at h
    · exact ⟨_,rfl,h⟩
    · split at h <;> contradiction
  · rintro ⟨a,rfl,h⟩; exact ⟨_,rfl,by simp [tagCount,h]⟩

theorem tag_neg (v:WV idx sign) : TypeTag idx sign 6 v ↔ ∃ a:Occ c,v=V.core (.occ a) ∧ sign a=false := by
  rw [type_exact]
  constructor
  · rintro ⟨x,rfl,h⟩
    cases x <;> simp [tagCount] at h
    · exact ⟨_,rfl,h⟩
    · split at h <;> contradiction
  · rintro ⟨a,rfl,h⟩; exact ⟨_,rfl,by simp [tagCount,h]⟩

theorem tag_bundle (v:WV idx sign) (b:Bool) :
    TypeTag idx sign (if b then 7 else 8) v ↔ ∃ a:Occ c,v=V.core (.bundle a b) := by
  rw [type_exact]
  constructor
  · rintro ⟨x,rfl,h⟩
    cases b <;> cases x <;> simp [tagCount] at h
    all_goals try (split at h <;> contradiction)
    all_goals rename_i a d
              subst d
              exact ⟨a,rfl⟩
  · rintro ⟨a,rfl⟩; exact ⟨_,rfl,rfl⟩

theorem clause_occ_adj (k:Fin c) (a:Occ c) :
    adj idx sign (V.core (.clause k)) (V.core (.occ a)) ↔ a.1=k := by
  simp [adj,parent]
theorem occ_bundle_adj (a b:Occ c) (d:Bool) :
    adj idx sign (V.core (.occ a)) (V.core (.bundle b d)) ↔ b=a := by
  simp [adj,parent]

def occEmbed : Occ c ↪ WV idx sign := ⟨fun a=>V.core (.occ a),by intro a b h; simpa using h⟩

def liftOcc (X:Finset (Occ c)):Finset (WV idx sign):=X.map (occEmbed idx sign)

theorem lift_mem (X:Finset (Occ c)) (a:Occ c) :
    V.core (.occ a) ∈ liftOcc idx sign X ↔ a∈X := by
  simp [liftOcc,occEmbed]

theorem lift_good (X:Finset (Occ c)) : Good idx sign (liftOcc idx sign X) ↔ Local sign X := by
  constructor
  · rintro ⟨_,h⟩
    intro k
    obtain ⟨v,ha,hv⟩:=h (V.core (.clause k)) ((tag_clause idx sign _).2 ⟨k,rfl⟩)
    rcases hv with ⟨hp,hm⟩|⟨hn,hm⟩
    · obtain ⟨a,rfl,hs⟩:=(tag_pos idx sign v).1 hp
      have he: a.1=k := (clause_occ_adj idx sign k a).1 ha
      obtain ⟨a,j⟩:=a
      dsimp at he
      subst a
      exact ⟨j,by simp [hs,(lift_mem idx sign X (k,j)).1 hm]⟩
    · obtain ⟨a,rfl,hs⟩:=(tag_neg idx sign v).1 hn
      have he:a.1=k := (clause_occ_adj idx sign k a).1 ha
      obtain ⟨a,j⟩:=a
      dsimp at he
      subst a
      exact ⟨j,by simp [hs,show (k,j)∉X by simpa [lift_mem idx sign] using hm]⟩
  · intro h
    constructor
    · intro v hv
      obtain ⟨a,_,rfl⟩:=Finset.mem_map.mp hv
      exact (occ_exact idx sign _).2 ⟨a,rfl⟩
    · intro v hv
      obtain ⟨k,rfl⟩:=(tag_clause idx sign v).1 hv
      obtain ⟨j,hj⟩:=h k
      refine ⟨V.core (.occ (k,j)),(clause_occ_adj idx sign k (k,j)).2 rfl,?_⟩
      cases hs:sign (k,j)
      · right
        exact ⟨(tag_neg idx sign _).2 ⟨_,rfl,hs⟩,by simpa [lift_mem idx sign,hs] using hj⟩
      · left
        exact ⟨(tag_pos idx sign _).2 ⟨_,rfl,hs⟩,by simpa [lift_mem idx sign,hs] using hj⟩

end Gima

#print axioms Gima.WV
#print axioms Gima.IsOcc
#print axioms Gima.Good
#print axioms Gima.Test
#print axioms Gima.Conflict
#print axioms Gima.occ_exact
#print axioms Gima.tag_clause
#print axioms Gima.tag_pos
#print axioms Gima.tag_neg
#print axioms Gima.tag_bundle
#print axioms Gima.clause_occ_adj
#print axioms Gima.occ_bundle_adj
#print axioms Gima.occEmbed
#print axioms Gima.liftOcc
#print axioms Gima.lift_mem
#print axioms Gima.lift_good
