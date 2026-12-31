import Hamilton.Semigroup
namespace Hamilton

theorem no_first_three_199 (a b d : ℕ) : Weight a b d 0≠199 := by
  unfold Weight
  omega

theorem exact_three_collision (a b d a' b' d' : ℕ)
    (h : Weight a b d 0=Weight a' b' d' 0) (hC : Weight a b d 0<214) :
    ((a,b,d)=(a',b',d')) ∨ Weight a b d 0=198 := by
  unfold Weight at *
  have ha : a%11=a'%11 := by omega
  have hb : b%9=b'%9 := by omega
  have hd : d%2=d'%2 := by omega
  by_cases hA : a=a'
  · by_cases hB : b=b'
    · left
      have hD : d=d' := by omega
      simp [hA,hB,hD]
    · right
      have H : b=9 ∨ b'=9 := by omega
      rcases H with H|H <;> omega
  · right
    have H : a=11 ∨ a'=11 := by omega
    rcases H with H|H <;> omega

theorem exact_198_triples (a b d e : ℕ) :
    Weight a b d e=198 ↔ (a,b,d,e)=(11,0,0,0) ∨
      (a,b,d,e)=(0,9,0,0) ∨ (a,b,d,e)=(0,0,2,0) := by
  unfold Weight
  constructor
  · intro h
    have he : e=0 := by omega
    have ha : a%11=0 := by omega
    have hb : b%9=0 := by omega
    have hd : d%2=0 := by omega
    simp only [Prod.mk.injEq]
    omega
  · rintro (h|h|h) <;> simp only [Prod.mk.injEq] at h <;> omega

theorem exact_collision (a b d e a' b' d' e' : ℕ)
    (h : Weight a b d e=Weight a' b' d' e') (hC : Weight a b d e<214) :
    ((a,b,d,e)=(a',b',d',e')) ∨ Weight a b d e=198 := by
  have hC' : Weight a' b' d' e'<214 := by omega
  by_cases he : e=0
  · by_cases he' : e'=0
    · subst e
      subst e'
      rcases exact_three_collision a b d a' b' d' h hC with H|H
      · left
        simpa only [Prod.mk.injEq] using (show a=a' ∧ b=b' ∧ d=d' ∧ (0:ℕ)=0 by
          simpa only [Prod.mk.injEq, and_true] using H)
      · exact Or.inr H
    · exfalso
      have H : a'=0 ∧ b'=0 ∧ d'=0 ∧ e'=1 := by unfold Weight at hC'; omega
      obtain ⟨rfl,rfl,rfl,rfl⟩:=H
      exact no_first_three_199 a b d (by simpa [he,Weight] using h)
  · have H : a=0 ∧ b=0 ∧ d=0 ∧ e=1 := by unfold Weight at hC; omega
    obtain ⟨rfl,rfl,rfl,rfl⟩:=H
    by_cases he' : e'=0
    · exfalso
      exact no_first_three_199 a' b' d' (by simpa [he',Weight] using h.symm)
    · left
      have H : a'=0 ∧ b'=0 ∧ d'=0 ∧ e'=1 := by unfold Weight at hC'; omega
      obtain ⟨rfl,rfl,rfl,rfl⟩:=H
      rfl

theorem generator_minimality :
    (∀ a b d e, Weight a b d e=18 → (a,b,d,e)=(1,0,0,0)) ∧
    (∀ a b d e, Weight a b d e=22 → (a,b,d,e)=(0,1,0,0)) ∧
    (∀ a b d e, Weight a b d e=99 → (a,b,d,e)=(0,0,1,0)) ∧
    (∀ a b d e, Weight a b d e=199 → (a,b,d,e)=(0,0,0,1)) := by
  refine ⟨?_,?_,?_,?_⟩
  · intro a b d e h
    unfold Weight at h
    have H : b=0 ∧ d=0 ∧ e=0 := by omega
    obtain ⟨rfl,rfl,rfl⟩:=H
    simp [Prod.mk.injEq]
    omega
  · intro a b d e h
    unfold Weight at h
    have H : d=0 ∧ e=0 := by omega
    obtain ⟨rfl,rfl⟩:=H
    simp [Prod.mk.injEq]
    omega
  · intro a b d e h
    unfold Weight at h
    have H : e=0 := by omega
    subst e
    have H : d=1 := by omega
    subst d
    simp [Prod.mk.injEq]
    omega
  · intro a b d e h
    by_cases he : e=0
    · subst e
      exact (no_first_three_199 a b d h).elim
    · unfold Weight at h
      simp only [Prod.mk.injEq]
      omega

end Hamilton

#print axioms Hamilton.no_first_three_199
#print axioms Hamilton.exact_three_collision
#print axioms Hamilton.exact_198_triples
#print axioms Hamilton.exact_collision
#print axioms Hamilton.generator_minimality
