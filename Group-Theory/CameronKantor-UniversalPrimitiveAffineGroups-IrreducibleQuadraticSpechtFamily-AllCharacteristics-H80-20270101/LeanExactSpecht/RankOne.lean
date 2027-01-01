import PermutationAction
namespace H80
open Classical BigOperators
noncomputable section
variable {F : Type*} [Field F]
def doubleSwap {n:ℕ} (a b c d:Fin n) (z:M F n) : M F n :=
  z-permute (Equiv.swap a b) z-permute (Equiv.swap c d) z+
    permute (Equiv.swap a b) (permute (Equiv.swap c d) z)
theorem rectangle_edge_apply {n:ℕ} (a b c d:Fin n) (h:fourDistinct a b c d)
    (i j:Fin n) (hij:i≠j) :
    rectangle (F:=F) a b c d h (edge i j hij) =
      (if (i=a∧j=c)∨(i=c∧j=a) then 1 else 0)-
      (if (i=a∧j=d)∨(i=d∧j=a) then 1 else 0)-
      (if (i=b∧j=c)∨(i=c∧j=b) then 1 else 0)+
      (if (i=b∧j=d)∨(i=d∧j=b) then 1 else 0) := by
  simp only [rectangle,Pi.add_apply,Pi.sub_apply,unitEdge,Pi.single_apply,edge_eq]
theorem doubleSwap_edge_apply {n:ℕ} (a b c d:Fin n) (z:M F n) (i j:Fin n) (hij:i≠j) :
    doubleSwap a b c d z (edge i j hij) =
      coeff z i j-coeff z (Equiv.swap a b i) (Equiv.swap a b j)-
      coeff z (Equiv.swap c d i) (Equiv.swap c d j)+
      coeff z (Equiv.swap c d (Equiv.swap a b i)) (Equiv.swap c d (Equiv.swap a b j)) := by
  simp only [doubleSwap,Pi.add_apply,Pi.sub_apply]
  rw [← coeff_ne (permute (Equiv.swap a b) z) i j hij,
    ← coeff_ne (permute (Equiv.swap c d) z) i j hij,
    ← coeff_ne (permute (Equiv.swap a b) (permute (Equiv.swap c d) z)) i j hij,
    ← coeff_ne z i j hij]
  rw [permute_coeff _ _ _ _ hij,permute_coeff _ _ _ _ hij,permute_coeff _ _ _ _ hij]
  simp only [Equiv.symm_swap]
  rw [permute_coeff _ _ _ _ ((Equiv.swap a b).injective.ne hij)]
  simp only [Equiv.symm_swap]
theorem axis_cases {n:ℕ} (i a b c d:Fin n) :
    i=a∨i=b∨i=c∨i=d∨(i≠a∧i≠b∧i≠c∧i≠d) := by tauto
theorem doubleSwap_rank_one {n:ℕ} (a b c d:Fin n) (h:fourDistinct a b c d) (z:M F n) :
    doubleSwap a b c d z=(pairForm F n (rectangle a b c d h) z) • rectangle a b c d h := by
  funext e
  obtain ⟨i,j,hij,rfl⟩:=edge_rep e
  rw [doubleSwap_edge_apply,Pi.smul_apply,smul_eq_mul,rectangle_pairing,rectangle_edge_apply]
  obtain ⟨hab,hac,had,hbc,hbd,hcd⟩:=h
  have hba:=hab.symm
  have hca:=hac.symm
  have hda:=had.symm
  have hcb:=hbc.symm
  have hdb:=hbd.symm
  have hdc:=hcd.symm
  rcases axis_cases i a b c d with hia|hib|hic|hid|hi
  all_goals rcases axis_cases j a b c d with hja|hjb|hjc|hjd|hj
  all_goals try subst i
  all_goals try subst j
  all_goals try exact False.elim (hij rfl)
  all_goals simp_all [Equiv.swap_apply_def]
  all_goals try simp only [coeff_symm z c a,coeff_symm z c b,coeff_symm z d a,coeff_symm z d b]
  all_goals ring
end
end H80

#print axioms H80.doubleSwap
#print axioms H80.rectangle_edge_apply
#print axioms H80.doubleSwap_edge_apply
#print axioms H80.axis_cases
#print axioms H80.doubleSwap_rank_one
