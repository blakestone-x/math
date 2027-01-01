import Pairing
namespace SP71
open Matrix
variable {C R : Type*} [Fintype C] [DecidableEq C] [CommRing R]
abbrev ChainIndex (L:C→ℕ) := (c:C) × Fin (L c)
def chainRev (L:C→ℕ) (i:ChainIndex L) : ChainIndex L := ⟨i.1,i.2.rev⟩
omit [Fintype C] [DecidableEq C] in theorem chainRev_involutive (L:C→ℕ) : Function.Involutive (chainRev L) := by
  rintro ⟨c,i⟩
  simp [chainRev]
def chainJordan (L:C→ℕ) (lam:C→R) : Matrix (ChainIndex L) (ChainIndex L) R :=
  fun i j => if i=j then lam i.1 else if i.1=j.1 ∧ i.2.val+1=j.2.val then 1 else 0
omit [Fintype C] in theorem chainJordan_persymmetric (L:C→ℕ) (lam:C→R) :
    ∀ i j, chainJordan L lam i j=chainJordan L lam (chainRev L j) (chainRev L i) := by
  rintro ⟨c,i⟩ ⟨d,j⟩
  by_cases h:c=d
  · subst d
    have he : (⟨c,i⟩:ChainIndex L)=⟨c,j⟩ ↔ (⟨c,j.rev⟩:ChainIndex L)=⟨c,i.rev⟩ := by
      simp only [Sigma.mk.injEq,heq_eq_eq,true_and]
      constructor
      · rintro rfl; rfl
      · intro e
        exact (Fin.rev_injective e).symm
    have hs : i.val+1=j.val ↔ j.rev.val+1=i.rev.val := by
      simp only [Fin.val_rev]
      omega
    simp only [chainJordan,chainRev,he,hs,true_and]
  · have h1 : (⟨c,i⟩:ChainIndex L)≠⟨d,j⟩ := fun e=>h (congrArg Sigma.fst e)
    have h2 : (⟨d,j.rev⟩:ChainIndex L)≠⟨c,i.rev⟩ := fun e=>h (congrArg Sigma.fst e).symm
    have hd : d≠c := Ne.symm h
    simp [chainJordan,chainRev,h,hd,h1,h2]
theorem chain_pairing (L:C→ℕ) (lam:C→R) (A B U V:Matrix (ChainIndex L) (ChainIndex L) R)
    (hA:A*U=U*chainJordan L lam) (hB:B.transpose*V=V*chainJordan L lam) :
    A*paired (chainRev L) U V=paired (chainRev L) U V*B :=
  paired_intertwines _ (chainRev_involutive L) _ _ _ _ _ hA hB (chainJordan_persymmetric L lam)
theorem chain_pairing_nonsingular [IsDomain R] (L:C→ℕ) (U V:Matrix (ChainIndex L) (ChainIndex L) R)
    (hU:U.det≠0) (hV:V.det≠0) : (paired (chainRev L) U V).det≠0 :=
  paired_det_nonzero _ (chainRev_involutive L) _ _ hU hV
end SP71

#print axioms SP71.ChainIndex
#print axioms SP71.chainRev
#print axioms SP71.chainRev_involutive
#print axioms SP71.chainJordan
#print axioms SP71.chainJordan_persymmetric
#print axioms SP71.chain_pairing
#print axioms SP71.chain_pairing_nonsingular
