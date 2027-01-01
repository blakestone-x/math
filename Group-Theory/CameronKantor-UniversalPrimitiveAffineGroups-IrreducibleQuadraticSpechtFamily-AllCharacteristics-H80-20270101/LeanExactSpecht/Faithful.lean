import Irreducible
namespace H80
open Classical BigOperators
noncomputable section
variable {F : Type*} [Field F]
theorem choose_four_avoiding {n:ℕ} (hn:5≤n) {a j:Fin n} (haj:a≠j) :
    ∃ b c d:Fin n,fourDistinct a b c d ∧ b≠j∧c≠j∧d≠j := by
  let S:Finset (Fin n):=(Finset.univ.erase a).erase j
  have hS:S.card=n-2 := by
    dsimp [S]
    rw [Finset.card_erase_of_mem (Finset.mem_erase.mpr ⟨haj.symm,Finset.mem_univ _⟩),
      Finset.card_erase_of_mem (Finset.mem_univ _),Finset.card_univ,Fintype.card_fin]
    omega
  obtain ⟨b,hb⟩:=Finset.card_pos.mp (show 0<S.card by omega)
  have hcS:(S.erase b).card=S.card-1 := Finset.card_erase_of_mem hb
  obtain ⟨c,hc⟩:=Finset.card_pos.mp (show 0<(S.erase b).card by omega)
  have hdS:((S.erase b).erase c).card=(S.erase b).card-1 := Finset.card_erase_of_mem hc
  obtain ⟨d,hd⟩:=Finset.card_pos.mp (show 0<((S.erase b).erase c).card by omega)
  have hcb:=Finset.ne_of_mem_erase hc
  have hdc:=Finset.ne_of_mem_erase hd
  have hd' : d∈S.erase b := (Finset.mem_erase.mp hd).2
  have hdb:=Finset.ne_of_mem_erase hd'
  have hc' : c∈S := (Finset.mem_erase.mp hc).2
  have hd'' : d∈S := (Finset.mem_erase.mp hd').2
  have hbja : b≠j ∧ b∈Finset.univ.erase a := Finset.mem_erase.mp hb
  have hcja : c≠j ∧ c∈Finset.univ.erase a := Finset.mem_erase.mp hc'
  have hdja : d≠j ∧ d∈Finset.univ.erase a := Finset.mem_erase.mp hd''
  exact ⟨b,c,d,⟨(Finset.ne_of_mem_erase hbja.2).symm,(Finset.ne_of_mem_erase hcja.2).symm,
    (Finset.ne_of_mem_erase hdja.2).symm,hcb.symm,hdb.symm,hdc.symm⟩,hbja.1,hcja.1,hdja.1⟩

theorem rectangle_nonzero_edge {n:ℕ} (a b c d:Fin n) (h:fourDistinct a b c d) :
    rectangle (F:=F) a b c d h (edge a c h.2.1)=1 := by
  rw [rectangle_edge_apply]
  obtain ⟨hab,hac,had,hbc,hbd,hcd⟩:=h
  simp [hab,hac,had,hcd,hac.symm,hbc.symm]

theorem rectangle_zero_outside {n:ℕ} (a b c d i j:Fin n) (h:fourDistinct a b c d) (hij:i≠j)
    (hi1:i≠a) (hi2:i≠b) (hi3:i≠c) (hi4:i≠d) :
    rectangle (F:=F) a b c d h (edge i j hij)=0 := by
  rw [rectangle_edge_apply]
  simp [hi1,hi2,hi3,hi4]

theorem specht_faithful {n:ℕ} (hn:5≤n) (s:Equiv.Perm (Fin n))
    (hs:∀ z∈specht F n,permute s z=z) : s=1 := by
  apply Equiv.ext
  intro a
  change s a=a
  by_contra H
  obtain ⟨b,c,d,h,hb,hc,hd⟩:=choose_four_avoiding hn (Ne.symm H)
  let z:M F n:=rectangle a b c d h
  have hz:z∈specht F n := Submodule.subset_span ⟨a,b,c,d,h,rfl⟩
  have E:permute s z=z:=hs z hz
  have E' := congrFun E (edge (s a) (s c) (s.injective.ne h.2.1))
  change permute s (rectangle a b c d h) _=rectangle a b c d h _ at E'
  rw [permute_rectangle,rectangle_nonzero_edge,rectangle_zero_outside _ _ _ _ _ _ _ _ H hb.symm hc.symm hd.symm] at E'
  exact one_ne_zero E'
end
end H80

#print axioms H80.choose_four_avoiding
#print axioms H80.rectangle_nonzero_edge
#print axioms H80.rectangle_zero_outside
#print axioms H80.specht_faithful
