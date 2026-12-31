import BC.Extremal
namespace BC
open scoped BigOperators

def outside {n : ℕ} (X : Finset (Vertex n)) := Finset.univ \ X
@[simp] theorem outside_mem {n : ℕ} (X : Finset (Vertex n)) (v : Vertex n) :
    v∈outside X ↔ v∉X := by simp [outside]

theorem outside_card_add {n : ℕ} (X : Finset (Vertex n)) :
    (outside X).card+X.card=2^n := by
  simpa [outside,Fintype.card_fin] using Finset.card_sdiff_add_card_eq_card (Finset.subset_univ X)

theorem outside_card {n : ℕ} (X : Finset (Vertex n)) :
    (outside X).card=2^n-X.card := by have := outside_card_add X; omega

@[simp] theorem childL_outside {n : ℕ} (X : Finset (Vertex (n+1))) :
    childL (outside X)=outside (childL X) := by ext; simp
@[simp] theorem childR_outside {n : ℕ} (X : Finset (Vertex (n+1))) :
    childR (outside X)=outside (childR X) := by ext; simp

def pullback {n : ℕ} (σ : Equiv.Perm (Vertex n)) (B : Finset (Vertex n)) :=
  B.map σ.symm.toEmbedding

@[simp] theorem mem_pullback {n : ℕ} (σ : Equiv.Perm (Vertex n)) (B : Finset (Vertex n))
    (v : Vertex n) : v∈pullback σ B ↔ σ v∈B := by
  unfold pullback
  simp only [Finset.mem_map,Equiv.toEmbedding_apply]
  constructor
  · rintro ⟨y,hy,rfl⟩; simpa using hy
  · intro hv; exact ⟨σ v,hv,σ.symm_apply_apply v⟩

theorem cross_inter {n : ℕ} (σ : Equiv.Perm (Vertex n)) (A B : Finset (Vertex n)) :
    cross σ A B=A∩pullback σ B := by ext; simp [cross]

theorem cross_outside {n : ℕ} (σ : Equiv.Perm (Vertex n)) (A B : Finset (Vertex n)) :
    cross σ (outside A) (outside B)=outside (A∪pullback σ B) := by
  ext; simp [cross,not_or]

theorem cross_outside_count {n : ℕ} (σ : Equiv.Perm (Vertex n)) (A B : Finset (Vertex n)) :
    (cross σ (outside A) (outside B)).card+A.card+B.card =
      2^n+(cross σ A B).card := by
  rw [cross_outside,cross_inter]
  have h1 := outside_card_add (A∪pullback σ B)
  have h2 := Finset.card_union_add_card_inter A (pullback σ B)
  have h3 : (pullback σ B).card=B.card := Finset.card_map _
  omega

/-- Exact regular-complement counting identity derived from the actual recursive
edges and perfect matching, without assuming the numerical profile. -/
theorem ed_complement {n : ℕ} (G : Graph n) (X : Finset (Vertex n)) :
    ed G (outside X)+n*X.card=E (2^n)+ed G X := by
  induction G with
  | leaf => simp [ed,induced,edgeSet,E,pop_zero]
  | @join n G H σ ihG ihH =>
    rw [ed_join,childL_outside,childR_outside,child_card X,E_pow_succ,ed_join]
    have h1 := ihG (childL X)
    have h2 := ihH (childR X)
    have h3 := cross_outside_count σ (childL X) (childR X)
    simp only [Nat.mul_add,Nat.succ_mul] at *
    omega

theorem extremal_complement {n : ℕ} (G : Graph n) (X : Finset (Vertex n))
    (hX : Extremal G X) : Extremal G (outside X) := by
  rw [extremal_iff] at hX ⊢
  have h1 := ed_complement G X
  have h2 := E_complement n X.card (child_size_le X)
  rw [outside_card]
  omega

theorem complement_connected {n : ℕ} (G : Graph n) (X : Finset (Vertex n))
    (hX : Extremal G X) : Connected G (outside X) :=
  extremal_connected G (outside X) (extremal_complement G X hX)

/-- Actual boundary edge set, counted once in the canonical orientation. -/
def boundary {n : ℕ} (G : Graph n) (X : Finset (Vertex n)) : Finset (Edge n) :=
  (edgeSet G).filter (fun e => (e.1∈X ∧ e.2∉X) ∨ (e.1∉X ∧ e.2∈X))

theorem boundary_subset {n : ℕ} (G : Graph n) (X : Finset (Vertex n)) :
    boundary G X ⊆ edgeSet G := Finset.filter_subset _ _

theorem edge_partition {n : ℕ} (G : Graph n) (X : Finset (Vertex n)) :
    edgeSet G=induced G X ∪ induced G (outside X) ∪ boundary G X := by
  ext e
  simp only [induced,boundary,Finset.mem_union,Finset.mem_filter,outside_mem]
  tauto

theorem edge_partition_disjoint {n : ℕ} (G : Graph n) (X : Finset (Vertex n)) :
    Disjoint (induced G X) (induced G (outside X)) ∧
    Disjoint (induced G X ∪ induced G (outside X)) (boundary G X) := by
  constructor <;> rw [Finset.disjoint_left] <;>
    simp only [induced,boundary,Finset.mem_union,Finset.mem_filter,outside_mem] <;> tauto

theorem edge_total {n : ℕ} (G : Graph n) : (edgeSet G).card=E (2^n) := by
  have he := ed_univ G
  simpa [ed,induced] using he

theorem boundary_identity {n : ℕ} (G : Graph n) (X : Finset (Vertex n)) :
    (boundary G X).card+2*ed G X=n*X.card := by
  have hd := edge_partition_disjoint G X
  have h1 := congrArg Finset.card (edge_partition G X)
  rw [Finset.card_union_of_disjoint hd.2,Finset.card_union_of_disjoint hd.1,
    edge_total] at h1
  have h2 := ed_complement G X
  unfold ed at *
  omega

/-- Actual numerical boundary profile with natural subtraction (nonnegative
on the range of the theorem). -/
def xi (n r : ℕ) : ℕ := n*r-2*E r

theorem boundary_lower {n : ℕ} (G : Graph n) (X : Finset (Vertex n)) :
    xi n X.card≤(boundary G X).card := by
  have h1 := boundary_identity G X
  have h2 := ed_le G X
  unfold xi
  omega

theorem boundary_extremal {n : ℕ} (G : Graph n) (X : Finset (Vertex n))
    (hX : Extremal G X) : (boundary G X).card=xi n X.card := by
  have h1 := boundary_identity G X
  rw [extremal_iff] at hX
  unfold xi
  omega

theorem xi_nonneg_exact (n r : ℕ) (hr : r≤2^n) :
    2*E r≤n*r := by
  -- Every admissible order is actually attained in a concrete recursive graph.
  let G : Graph n := (Nat.rec Graph.leaf (fun _ H => Graph.join H H (Equiv.refl _)) n)
  obtain ⟨X,hX,heX⟩ := attain G r hr
  have h := boundary_identity G X
  rw [hX,heX] at h
  omega

theorem boundary_eq_iff {n : ℕ} (G : Graph n) (X : Finset (Vertex n)) :
    (boundary G X).card=xi n X.card ↔ Extremal G X := by
  constructor
  · intro h
    have h1 := boundary_identity G X
    have h2 := xi_nonneg_exact n X.card (child_size_le X)
    rw [extremal_iff]
    unfold xi at h
    omega
  · exact boundary_extremal G X

#print axioms BC.outside_mem
#print axioms BC.outside_card_add
#print axioms BC.outside_card
#print axioms BC.childL_outside
#print axioms BC.childR_outside
#print axioms BC.mem_pullback
#print axioms BC.cross_inter
#print axioms BC.cross_outside
#print axioms BC.cross_outside_count
#print axioms BC.ed_complement
#print axioms BC.extremal_complement
#print axioms BC.complement_connected
#print axioms BC.boundary_subset
#print axioms BC.edge_partition
#print axioms BC.edge_partition_disjoint
#print axioms BC.edge_total
#print axioms BC.boundary_identity
#print axioms BC.boundary_lower
#print axioms BC.boundary_extremal
#print axioms BC.xi_nonneg_exact
#print axioms BC.boundary_eq_iff

end BC
