import Gadget
namespace Gima
variable {q c:ℕ} (idx : Occ c→Fin q) (sign : Occ c→Bool)
abbrev W := Vert idx sign

def neighbors (v:W idx sign) : Finset (W idx sign) :=
  Finset.univ.filter (adj idx sign v)

def deg (v:W idx sign) : ℕ := (neighbors idx sign v).card

theorem neighbor_leaf (v:Core c) (i:Fin (tagCount c sign v)) :
    neighbors idx sign (.leaf v i) = {V.middle v i} := by
  ext w
  simp only [neighbors,Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_singleton]
  cases w <;> simp [adj,parent,eq_comm]
  rename_i x
  cases x <;> simp

theorem neighbor_middle (v:Core c) (i:Fin (tagCount c sign v)) :
    neighbors idx sign (.middle v i) = {V.core v,V.leaf v i} := by
  ext w
  simp only [neighbors,Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_insert,Finset.mem_singleton]
  cases w <;> simp [adj,parent,eq_comm]
  rename_i x
  cases x <;> simp

theorem neighbor_data (a:Occ c) (b:Bool) (i:Fin (dataCount q c idx a b)) :
    neighbors idx sign (.data a b i) = {V.core (.bundle a b)} := by
  ext w
  simp only [neighbors,Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_singleton]
  cases w <;> simp [adj,parent,eq_comm]
  rename_i x
  cases x <;> simp

theorem deg_leaf (v:Core c) (i:Fin (tagCount c sign v)) : deg idx sign (.leaf v i)=1 := by
  simp [deg,neighbor_leaf]
theorem deg_middle (v:Core c) (i:Fin (tagCount c sign v)) : deg idx sign (.middle v i)=2 := by
  simp [deg,neighbor_middle]
theorem deg_data (a:Occ c) (b:Bool) (i:Fin (dataCount q c idx a b)) : deg idx sign (.data a b i)=1 := by
  simp [deg,neighbor_data]
theorem tag_ge3 (v:Core c) : 3≤tagCount c sign v := by
  cases v <;> simp [tagCount]
  all_goals split <;> decide
theorem deg_core (v:Core c) : 3≤deg idx sign (.core v) := by
  let f : Fin (tagCount c sign v) ↪ W idx sign := ⟨V.middle v,by intro a b h; cases h; rfl⟩
  have hsub : Finset.univ.map f ⊆ neighbors idx sign (.core v) := by
    intro w hw
    obtain ⟨i,_,rfl⟩:=Finset.mem_map.mp hw
    simp [neighbors,adj,parent,f]
  have hcard:=Finset.card_le_card hsub
  rw [Finset.card_map,Finset.card_univ,Fintype.card_fin] at hcard
  exact (tag_ge3 sign v).trans hcard

def Twig (v:W idx sign) : Prop := deg idx sign v=2 ∧ ∃ w,adj idx sign v w ∧ deg idx sign w=1
instance (v:W idx sign) : Decidable (Twig idx sign v) := by unfold Twig; infer_instance

theorem twig_exact (v:W idx sign) : Twig idx sign v ↔ ∃ (x:Core c) (i:Fin (tagCount c sign x)),v=V.middle x i := by
  cases v with
  | core x =>
      have h:=deg_core idx sign x
      simp [Twig]; omega
  | middle x i =>
      constructor
      · intro _; exact ⟨x,i,rfl⟩
      · intro _; exact ⟨deg_middle idx sign x i,V.leaf x i,Or.inr rfl,deg_leaf idx sign x i⟩
  | leaf x i => simp [Twig,deg_leaf]
  | data a b i => simp [Twig,deg_data]

def twigNeighbors (v:W idx sign) : Finset (W idx sign) := (neighbors idx sign v).filter (Twig idx sign)

theorem twig_neighbor_count (v:Core c) : (twigNeighbors idx sign (.core v)).card=tagCount c sign v := by
  let f : Fin (tagCount c sign v) ↪ W idx sign := ⟨V.middle v,by intro a b h; cases h; rfl⟩
  have he : twigNeighbors idx sign (.core v)=Finset.univ.map f := by
    ext w
    simp only [twigNeighbors,neighbors,Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_map,twig_exact]
    constructor
    · rintro ⟨ha,x,i,rfl⟩
      have hne : parent idx sign (.core v) ≠ some (.middle x i) := by cases v <;> simp [parent]
      rcases ha with ha|ha
      · contradiction
      simp [parent] at ha
      subst x
      exact ⟨i,rfl⟩
    · rintro ⟨i,_,rfl⟩
      exact ⟨Or.inr rfl,v,i,rfl⟩
  rw [he,Finset.card_map,Finset.card_univ,Fintype.card_fin]

def TypeTag (j:ℕ) (v:W idx sign) : Prop :=
  3≤deg idx sign v ∧ (twigNeighbors idx sign v).card=j

theorem type_exact (j:ℕ) (v:W idx sign) : TypeTag idx sign j v ↔ ∃ x:Core c,v=V.core x ∧ tagCount c sign x=j := by
  cases v with
  | core x => simp [TypeTag,deg_core,twig_neighbor_count]
  | middle x i => simp [TypeTag,deg_middle]
  | leaf x i => simp [TypeTag,deg_leaf]
  | data a b i => simp [TypeTag,deg_data]
end Gima

#print axioms Gima.W
#print axioms Gima.neighbors
#print axioms Gima.deg
#print axioms Gima.neighbor_leaf
#print axioms Gima.neighbor_middle
#print axioms Gima.neighbor_data
#print axioms Gima.deg_leaf
#print axioms Gima.deg_middle
#print axioms Gima.deg_data
#print axioms Gima.tag_ge3
#print axioms Gima.deg_core
#print axioms Gima.Twig
#print axioms Gima.twig_exact
#print axioms Gima.twigNeighbors
#print axioms Gima.twig_neighbor_count
#print axioms Gima.TypeTag
#print axioms Gima.type_exact
