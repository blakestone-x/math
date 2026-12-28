import LiteralDecision

open scoped BigOperators
namespace X3CGraph
variable {m : ℕ}

def ownerSlot : V m → Fin 2
  | .a _ | .x _ | .s _ => 0
  | .b _ | .y _ | .t _ => 1

def pairVertex (i : Owner m) (j : Fin 2) : V m :=
  match i with
  | .inl a => if j=0 then .a a else .b a
  | .inr (.inl b) => if j=0 then .x b else .y b
  | .inr (.inr t) => if j=0 then .s t else .t t

theorem pairVertex_owner (i : Owner m) (j : Fin 2) : owner (pairVertex i j)=i := by
  rcases i with i | i | i <;> by_cases hj : j=0 <;> simp [pairVertex,owner,hj]

theorem fin2_one_of_ne_zero (j : Fin 2) (h : j≠0) : j=1 := by
  apply Fin.ext
  have hj := j.isLt
  have h0 : j.val≠0 := fun h' => h (Fin.ext h')
  change j.val=1
  omega

theorem pairVertex_slot (i : Owner m) (j : Fin 2) : ownerSlot (pairVertex i j)=j := by
  rcases i with i | i | i <;> by_cases hj : j=0 <;> simp [pairVertex,ownerSlot,hj]
  all_goals exact (fin2_one_of_ne_zero j hj).symm

theorem pairVertex_inverse (v : V m) : pairVertex (owner v) (ownerSlot v)=v := by
  cases v <;> simp [pairVertex,owner,ownerSlot]

abbrev LiteralNode (m : ℕ) := CloneChain.Node (fun a : V m => literalLen (owner a))

def literalNodeEquiv (m : ℕ) : LiteralNode m ≃ (CloneChain.CloneOwner (@literalLen m) × Fin 2) where
  toFun n := (CloneChain.ownerNode literalLen owner n,ownerSlot n.val.1)
  invFun p := CloneChain.nodeAt _ (pairVertex p.1.1 p.2) p.1.2.val (by
    have h := p.1.2.isLt
    change p.1.2.val ≤ literalLen (owner (pairVertex p.1.1 p.2))
    rw [pairVertex_owner]
    omega)
  left_inv n := by
    apply Subtype.ext
    exact Prod.ext (pairVertex_inverse n.val.1) rfl
  right_inv p := by
    rcases p with ⟨⟨i,j⟩,k⟩
    apply Prod.ext
    · apply Sigma.ext
      · exact pairVertex_owner i k
      · exact (Fin.heq_ext_iff (congrArg (fun a : Owner m => literalLen a+1) (pairVertex_owner i k))).mpr rfl
    · exact pairVertex_slot i k

noncomputable instance instFintypeLiteralNode (m : ℕ) : Fintype (LiteralNode m) :=
  Fintype.ofEquiv (CloneChain.CloneOwner (@literalLen m) × Fin 2) (literalNodeEquiv m).symm

def literalOwner (n : LiteralNode m) : CloneChain.CloneOwner (@literalLen m) :=
  CloneChain.ownerNode literalLen owner n

def literalFiber (c : CloneChain.CloneOwner (@literalLen m)) :=
  {n : LiteralNode m // literalOwner n=c}

def literalFiberEquiv (c : CloneChain.CloneOwner (@literalLen m)) : literalFiber c ≃ Fin 2 where
  toFun n := (literalNodeEquiv m n.val).2
  invFun k := ⟨(literalNodeEquiv m).symm (c,k), by
    change (literalNodeEquiv m ((literalNodeEquiv m).symm (c,k))).1=c
    rw [Equiv.apply_symm_apply]⟩
  left_inv n := by
    apply Subtype.ext
    apply (literalNodeEquiv m).injective
    rw [Equiv.apply_symm_apply]
    exact Prod.ext n.property.symm rfl
  right_inv k := by
    change ((literalNodeEquiv m) ((literalNodeEquiv m).symm (c,k))).2=k
    rw [Equiv.apply_symm_apply]

theorem literal_width_exact_two (c : CloneChain.CloneOwner (@literalLen m)) [Fintype (literalFiber c)] :
    Fintype.card (literalFiber c)=2 := by
  simpa using Fintype.card_congr (literalFiberEquiv c)

theorem literal_player_count_exact (hm : 1≤m) :
    Fintype.card (CloneChain.CloneOwner (@literalLen m))=3888*m*m*m := by
  have h := literal_players_card hm
  rw [← den_cast] at h
  have he : ((3888*m*m*m:ℕ):ℚ) = (denNat m:ℚ)*(36*(m:ℚ)) := by
    simp [denNat]
    ring
  rw [← he] at h
  exact_mod_cast h

theorem literal_vertex_count_exact (hm : 1≤m) : Fintype.card (LiteralNode m)=7776*m*m*m := by
  have h := Fintype.card_congr (literalNodeEquiv m)
  rw [Fintype.card_prod,Fintype.card_fin,literal_player_count_exact hm] at h
  rw [h]
  ring

def literalWeight (x : LiteralNode m) : ℕ :=
  if x.val.2 < literalLen (owner x.val.1) then 1 else 4*denNat m-literalLen (owner x.val.1)

theorem literal_weight_bounds (hm : 1≤m) (x : LiteralNode m) :
    1≤literalWeight x ∧ literalWeight x≤4*denNat m := by
  have hD := den_lower hm
  have hk := (clone_count_bounds hm (owner x.val.1)).2
  unfold literalWeight literalLen
  split <;> constructor <;> omega

theorem literal_arc_weight_exact (hm : 1≤m) (x y : LiteralNode m) (h : y≠x) :
    CloneChain.arcUtility (fun _ _ : V m => 4*CloneChain.sourceDen m) x y = (literalWeight x:ℚ) := by
  unfold CloneChain.arcUtility literalWeight
  rw [if_neg h]
  change (if x.val.2<literalLen (owner x.val.1) then (1:ℚ) else
      4*CloneChain.sourceDen m-(literalLen (owner x.val.1):ℚ)) =
    ((if x.val.2<literalLen (owner x.val.1) then 1 else 4*denNat m-literalLen (owner x.val.1):ℕ):ℚ)
  split
  · rfl
  · have hle : literalLen (owner x.val.1) ≤ 4*denNat m := by
      have h := (clone_count_bounds hm (owner x.val.1)).2
      unfold literalLen
      omega
    push_cast [Nat.cast_sub hle,den_cast]
    rfl

def literalArc (elem : Occ m → Fin (3*m)) (x y : LiteralNode m) : Prop :=
  x≠y ∧ CloneChain.allowed (Arc elem) x y

noncomputable def literalArcs (elem : Occ m → Fin (3*m)) : Finset (LiteralNode m × LiteralNode m) := by
  classical
  exact Finset.univ.filter (fun p => literalArc elem p.1 p.2)

theorem literal_arcs_polynomial_bound (elem : Occ m → Fin (3*m)) (hm : 1≤m) :
    (literalArcs elem).card ≤ (7776*m*m*m)^2 := by
  have h := Finset.card_le_univ (s := literalArcs elem)
  rw [Fintype.card_prod,literal_vertex_count_exact hm] at h
  simpa [pow_two] using h

end X3CGraph

#print axioms X3CGraph.ownerSlot
#print axioms X3CGraph.pairVertex
#print axioms X3CGraph.pairVertex_owner
#print axioms X3CGraph.fin2_one_of_ne_zero
#print axioms X3CGraph.pairVertex_slot
#print axioms X3CGraph.pairVertex_inverse
#print axioms X3CGraph.LiteralNode
#print axioms X3CGraph.literalNodeEquiv
#print axioms X3CGraph.instFintypeLiteralNode
#print axioms X3CGraph.literalOwner
#print axioms X3CGraph.literalFiber
#print axioms X3CGraph.literalFiberEquiv
#print axioms X3CGraph.literal_width_exact_two
#print axioms X3CGraph.literal_player_count_exact
#print axioms X3CGraph.literal_vertex_count_exact
#print axioms X3CGraph.literalWeight
#print axioms X3CGraph.literal_weight_bounds
#print axioms X3CGraph.literal_arc_weight_exact
#print axioms X3CGraph.literalArc
#print axioms X3CGraph.literalArcs
#print axioms X3CGraph.literal_arcs_polynomial_bound
