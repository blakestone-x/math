import PairModule
namespace H80
open Classical BigOperators
noncomputable section
variable {F : Type*} [Field F]
def affinePair {n:ℕ} (u:Fin n→F) (eta:F) : M F n := fun e =>
  Sym2.lift ⟨fun i j=>u i+u j+eta,fun i j=>by ring⟩ e.val
theorem affinePair_edge {n:ℕ} (u:Fin n→F) (eta:F) {i j:Fin n} (h:i≠j) :
    affinePair u eta (edge i j h)=u i+u j+eta := rfl
theorem affinePair_coeff {n:ℕ} (u:Fin n→F) (eta:F) {i j:Fin n} (h:i≠j) :
    coeff (affinePair u eta) i j=u i+u j+eta := by rw [coeff_ne _ _ _ h,affinePair_edge]
theorem affinePair_vanish {n:ℕ} (u:Fin n→F) (eta:F) : vanishSquares (affinePair u eta) := by
  intro a b c d h
  rw [affinePair_coeff _ _ h.2.1,affinePair_coeff _ _ h.2.2.1,
    affinePair_coeff _ _ h.2.2.2.1,affinePair_coeff _ _ h.2.2.2.2.1]
  ring
theorem squares_affinePair {n:ℕ} (hn:3≤n) (z:M F n) (hz:vanishSquares z) :
    ∃ u:Fin n→F,∃ eta:F,z=affinePair u eta := by
  let a:Fin n:=⟨0,by omega⟩
  let b:Fin n:=⟨1,by omega⟩
  let c:Fin n:=⟨2,by omega⟩
  have hab:a≠b:=by intro h; have H:=congrArg Fin.val h; simp [a,b] at H
  have hac:a≠c:=by intro h; have H:=congrArg Fin.val h; simp [a,c] at H
  have hbc:b≠c:=by intro h; have H:=congrArg Fin.val h; simp [b,c] at H
  let delta:=coeff z c b-coeff z a c
  let eta:=delta-coeff z a b
  let u:Fin n→F:=fun i=>if i=a then -eta else if i=b then delta-eta else coeff z a i
  have hdiff : ∀ i:Fin n,i≠a→i≠b→coeff z i b-coeff z a i=delta := by
    intro i hi hj
    by_cases H:i=c
    · subst i; rfl
    have H1:=hz i a c b ⟨hi,H,hj,hac,hab,hbc.symm⟩
    have H2:=hz c a i b ⟨hac.symm,Ne.symm H,hbc.symm,hi.symm,hab,hj⟩
    rw [coeff_symm z c i] at H2
    dsimp [delta]
    linear_combination H2-H1
  have hformula : ∀ i j:Fin n,i≠j→i≠a→i≠b→j≠a→j≠b→
      coeff z i j=coeff z a i+coeff z a j+eta := by
    intro i j hij hi hib hj hjb
    have H:=hz i a j b ⟨hi,hij,hib,hj.symm,hab,hjb⟩
    have Hi:=hdiff i hi hib
    dsimp [eta]
    linear_combination H+Hi
  have hrow : ∀ i j:Fin n,i≠j→coeff z i j=u i+u j+eta := by
    intro i j hij
    by_cases hi:i=a
    · subst i
      by_cases hj:j=b
      · subst j; simp [u,hab.symm,eta]
      · have hja:j≠a:=hij.symm
        simp [u,hja,hj]
    · by_cases hj:j=a
      · subst j
        rw [coeff_symm z i a]
        by_cases hib:i=b
        · subst i; simp [u,hab.symm,eta]; ring
        · simp [u,hi,hib]
      · by_cases hib:i=b
        · subst i
          have hjb:j≠b:=hij.symm
          have H:=hdiff j hj hjb
          rw [coeff_symm z b j]
          simp [u,hab.symm,hj,hjb]
          linear_combination H
        · by_cases hjb:j=b
          · subst j
            have H:=hdiff i hi hib
            simp [u,hi,hib,hab.symm]
            linear_combination H
          · simpa [u,hi,hib,hj,hjb] using hformula i j hij hi hib hj hjb
  refine ⟨u,eta,?_⟩
  ext e
  obtain ⟨i,j,h,rfl⟩:=edge_rep e
  rw [affinePair_edge,← coeff_ne z i j h]
  exact hrow i j h

theorem orthogonal_iff_affinePair {n:ℕ} (hn:3≤n) (z:M F n) :
    z∈(pairForm F n).orthogonal (specht F n) ↔ ∃ u:Fin n→F,∃ eta:F,z=affinePair u eta := by
  rw [orthogonal_iff_squares]
  exact ⟨squares_affinePair hn z,by rintro ⟨u,eta,rfl⟩; exact affinePair_vanish u eta⟩
end
end H80

#print axioms H80.affinePair
#print axioms H80.affinePair_edge
#print axioms H80.affinePair_coeff
#print axioms H80.affinePair_vanish
#print axioms H80.squares_affinePair
#print axioms H80.orthogonal_iff_affinePair
