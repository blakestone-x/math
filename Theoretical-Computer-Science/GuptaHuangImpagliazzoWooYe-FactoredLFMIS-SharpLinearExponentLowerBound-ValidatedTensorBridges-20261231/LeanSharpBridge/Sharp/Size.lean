import Sharp.ConcreteBridge
namespace Sharp
abbrev DigitAlphabet (b m : ℕ) := Fin b × Fin b × Fin (1+(m+2)*6)
abbrev RoleAlphabet (k : ℕ) := Fin k ⊕ ((Fin 4 × Fin k × Bool) ⊕ Fin 4)
abbrev TermAlphabet := (Fin 4 × Mask) ⊕ (Fin 4 ⊕ (Fin 4 ⊕ Fin 4))
theorem digit_alphabet_card (b m : ℕ) :
    Fintype.card (DigitAlphabet b m) = b^2*(1+(m+2)*6) := by
  simp [DigitAlphabet]; ring
theorem role_alphabet_card (k : ℕ) :
    Fintype.card (RoleAlphabet k)=9*k+4 := by simp [RoleAlphabet]; omega
theorem term_alphabet_card : Fintype.card TermAlphabet=140 := by
  norm_num [TermAlphabet,Mask]
def encodedDigit {b m : ℕ} (x : DigitAlphabet b m) : Label b :=
  ⟨x.1,encodeAux x.1 x.2.1,x.2.2.val⟩
theorem encodedDigit_injective (b m : ℕ) : Function.Injective (@encodedDigit b m) := by
  intro x y h
  have h1 := congrArg Label.actual h
  have h2 := congrArg Label.aux h
  have h3 := congrArg Label.phase h
  change x.1=y.1 at h1
  change encodeAux x.1 x.2.1=encodeAux y.1 y.2.1 at h2
  change x.2.2.val=y.2.2.val at h3
  have hdec := congrArg (decodeAux x.1) h2
  rw [← h1,decode_encode,decode_encode] at hdec
  exact Prod.ext h1 (Prod.ext (Fin.ext hdec) (Fin.ext h3))
theorem term_leaf_count (d : ℕ) :
    Fintype.card TermAlphabet*(2*d+1)=140*(2*d+1) := by rw [term_alphabet_card]
end Sharp

#print axioms Sharp.DigitAlphabet
#print axioms Sharp.RoleAlphabet
#print axioms Sharp.TermAlphabet
#print axioms Sharp.digit_alphabet_card
#print axioms Sharp.role_alphabet_card
#print axioms Sharp.term_alphabet_card
#print axioms Sharp.encodedDigit
#print axioms Sharp.encodedDigit_injective
#print axioms Sharp.term_leaf_count
