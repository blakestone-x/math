import Faithful
namespace H80
open Classical BigOperators
noncomputable section
variable {F : Type*} [Field F]
theorem permute_one {n:ℕ} (z:M F n) : permute (1:Equiv.Perm (Fin n)) z=z := by
  funext e
  obtain ⟨i,j,h,rfl⟩:=edge_rep e
  change z (permEdge (1:Equiv.Perm (Fin n)).symm (edge i j h))=z (edge i j h)
  rw [permEdge_edge]
  rfl
theorem permute_mul {n:ℕ} (s t:Equiv.Perm (Fin n)) (z:M F n) :
    permute (s*t) z=permute s (permute t z) := by
  funext e
  obtain ⟨i,j,h,rfl⟩:=edge_rep e
  change z (permEdge (s*t).symm (edge i j h))=z (permEdge t.symm (permEdge s.symm (edge i j h)))
  rw [permEdge_edge,permEdge_edge,permEdge_edge]
  rfl
def spechtPermute {n:ℕ} (s:Equiv.Perm (Fin n)) : specht F n ≃ₗ[F] specht F n where
  toFun z:=⟨permute s z.val,specht_invariant F n s z.val z.property⟩
  invFun z:=⟨permute s.symm z.val,specht_invariant F n s.symm z.val z.property⟩
  left_inv z:=by
    apply Subtype.ext
    change permute s.symm (permute s z.val)=z.val
    rw [← permute_mul,show s.symm*s=1 by change s⁻¹*s=1; simp,permute_one]
  right_inv z:=by
    apply Subtype.ext
    change permute s (permute s.symm z.val)=z.val
    rw [← permute_mul,show s*s.symm=1 by change s*s⁻¹=1; simp,permute_one]
  map_add' a b:=by apply Subtype.ext; exact map_add _ _ _
  map_smul' r a:=by apply Subtype.ext; exact map_smul _ _ _
def spechtRepresentation (F:Type*) [Field F] (n:ℕ) : Equiv.Perm (Fin n) →* (specht F n ≃ₗ[F] specht F n) where
  toFun:=spechtPermute
  map_one':=by apply LinearEquiv.ext; intro z; apply Subtype.ext; exact permute_one z.val
  map_mul' s t:=by apply LinearEquiv.ext; intro z; apply Subtype.ext; exact permute_mul s t z.val
theorem actual_representation_faithful {n:ℕ} (hn:5≤n) (s:Equiv.Perm (Fin n))
    (hs:spechtRepresentation F n s=1) : s=1 := by
  apply specht_faithful (F:=F) hn s
  intro z hz
  have H:=congrArg (fun f : specht F n ≃ₗ[F] specht F n=> (f ⟨z,hz⟩).val) hs
  exact H
end
end H80

#print axioms H80.permute_one
#print axioms H80.permute_mul
#print axioms H80.spechtPermute
#print axioms H80.spechtRepresentation
#print axioms H80.actual_representation_faithful
