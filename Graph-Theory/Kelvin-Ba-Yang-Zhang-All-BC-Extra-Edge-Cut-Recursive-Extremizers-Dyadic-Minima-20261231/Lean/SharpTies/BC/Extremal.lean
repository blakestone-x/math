import BC.Graph
namespace BC
open scoped BigOperators

theorem child_size_le {n : ℕ} (X : Finset (Vertex n)) : X.card≤2^n := by
  simpa using Finset.card_le_univ X

@[simp] theorem childL_univ (n : ℕ) : childL (Finset.univ : Finset (Vertex (n+1)))=Finset.univ := by
  ext; simp
@[simp] theorem childR_univ (n : ℕ) : childR (Finset.univ : Finset (Vertex (n+1)))=Finset.univ := by
  ext; simp

theorem ed_le {n : ℕ} (G : Graph n) (X : Finset (Vertex n)) : ed G X≤E X.card := by
  induction G with
  | leaf => simp [ed,induced,edgeSet]
  | @join n G H σ ihG ihH =>
    rw [ed_join,child_card X]
    have h1 := ihG (childL X)
    have h2 := ihH (childR X)
    have h3 := cross_bound σ (childL X) (childR X)
    have h4 := E_min_add (childL X).card (childR X).card
    omega

theorem ed_univ {n : ℕ} (G : Graph n) : ed G Finset.univ=E (2^n) := by
  induction G with
  | leaf => simp [ed,induced,edgeSet,E,pop_zero]
  | @join n G H σ ihG ihH =>
    rw [ed_join,childL_univ,childR_univ,ihG,ihH,cross_full_left_card]
    simp only [Finset.card_univ,Fintype.card_fin]
    rw [E_pow_succ]
    omega

theorem attain {n : ℕ} (G : Graph n) (r : ℕ) (hr : r≤2^n) :
    ∃ X : Finset (Vertex n), X.card=r ∧ ed G X=E r := by
  induction G generalizing r with
  | leaf =>
    have h : r=0 ∨ r=1 := by simp at hr; omega
    rcases h with rfl | rfl
    · exact ⟨∅,rfl,by simp [E_zero]⟩
    · exact ⟨Finset.univ,by simp,ed_univ Graph.leaf⟩
  | @join n G H σ ihG ihH =>
    by_cases h : r≤2^n
    · obtain ⟨A,hA,heA⟩ := ihG r h
      refine ⟨joinX A ∅,by simp [join_card,hA],?_⟩
      rw [ed_join,childL_join,childR_join,heA,ed_empty]
      have hz : cross σ A ∅=∅ := by simp [cross]
      simp [hz]
    · rw [two_pow_succ] at hr
      obtain ⟨B,hB,heB⟩ := ihH (r-2^n) (by omega)
      refine ⟨joinX Finset.univ B,by simp [join_card,hB]; omega,?_⟩
      rw [ed_join,childL_join,childR_join,ed_univ,heB,cross_full_left_card,hB]
      have he := E_pow_add n (r-2^n) (by omega)
      rw [show 2^n+(r-2^n)=r by omega] at he
      exact he.symm

/-- Genuine maximization over all subsets of the same cardinality. -/
def Extremal {n : ℕ} (G : Graph n) (X : Finset (Vertex n)) : Prop :=
  ∀ Y : Finset (Vertex n), Y.card=X.card → ed G Y≤ed G X

theorem extremal_iff {n : ℕ} (G : Graph n) (X : Finset (Vertex n)) :
    Extremal G X ↔ ed G X=E X.card := by
  constructor
  · intro h
    obtain ⟨Y,hY,heY⟩ := attain G X.card (child_size_le X)
    exact le_antisymm (ed_le G X) (by rw [← heY]; exact h Y hY)
  · intro he Y hY
    rw [he,← hY]
    exact ed_le G Y

theorem extremal_join_iff {n : ℕ} (G H : Graph n) (σ : Equiv.Perm (Vertex n))
    (X : Finset (Vertex (n+1))) :
    Extremal (Graph.join G H σ) X ↔
      Extremal G (childL X) ∧ Extremal H (childR X) ∧
      (cross σ (childL X) (childR X)).card=min (childL X).card (childR X).card ∧
      E X.card=E (childL X).card+E (childR X).card+min (childL X).card (childR X).card := by
  simp only [extremal_iff,ed_join,child_card X]
  have h1 := ed_le G (childL X)
  have h2 := ed_le H (childR X)
  have h3 := cross_bound σ (childL X) (childR X)
  have h4 := E_min_add (childL X).card (childR X).card
  omega

/-- Actual undirected adjacency of two vertices in an induced subgraph. -/
def Adj {n : ℕ} (G : Graph n) (X : Finset (Vertex n)) (u v : Vertex n) : Prop :=
  (u,v)∈induced G X ∨ (v,u)∈induced G X

def Connected {n : ℕ} (G : Graph n) (X : Finset (Vertex n)) : Prop :=
  ∀ u∈X, ∀ v∈X, Relation.ReflTransGen (Adj G X) u v

theorem Adj_symm {n : ℕ} {G : Graph n} {X : Finset (Vertex n)} {u v : Vertex n} :
    Adj G X u v → Adj G X v u := Or.symm

theorem path_reverse {n : ℕ} {G : Graph n} {X : Finset (Vertex n)} {u v : Vertex n}
    (h : Relation.ReflTransGen (Adj G X) u v) :
    Relation.ReflTransGen (Adj G X) v u := by
  induction h with
  | refl => exact Relation.ReflTransGen.refl
  | tail _ he ih => exact (Relation.ReflTransGen.single (Adj_symm he)).trans ih

theorem adj_left {n : ℕ} (G H : Graph n) (σ : Equiv.Perm (Vertex n))
    (X : Finset (Vertex (n+1))) (u v : Vertex n)
    (h : Adj G (childL X) u v) :
    Adj (Graph.join G H σ) X (left n u) (left n v) := by
  unfold Adj
  rw [induced_join]
  rcases h with h | h
  · exact Or.inl (Finset.mem_union_left _ (Finset.mem_union_left _ (Finset.mem_map.mpr ⟨(u,v),h,rfl⟩)))
  · exact Or.inr (Finset.mem_union_left _ (Finset.mem_union_left _ (Finset.mem_map.mpr ⟨(v,u),h,rfl⟩)))

theorem adj_right {n : ℕ} (G H : Graph n) (σ : Equiv.Perm (Vertex n))
    (X : Finset (Vertex (n+1))) (u v : Vertex n)
    (h : Adj H (childR X) u v) :
    Adj (Graph.join G H σ) X (right n u) (right n v) := by
  unfold Adj
  rw [induced_join]
  rcases h with h | h
  · exact Or.inl (Finset.mem_union_left _ (Finset.mem_union_right _ (Finset.mem_map.mpr ⟨(u,v),h,rfl⟩)))
  · exact Or.inr (Finset.mem_union_left _ (Finset.mem_union_right _ (Finset.mem_map.mpr ⟨(v,u),h,rfl⟩)))

theorem path_left {n : ℕ} (G H : Graph n) (σ : Equiv.Perm (Vertex n))
    (X : Finset (Vertex (n+1))) {u v : Vertex n}
    (h : Relation.ReflTransGen (Adj G (childL X)) u v) :
    Relation.ReflTransGen (Adj (Graph.join G H σ) X) (left n u) (left n v) := by
  induction h with
  | refl => exact Relation.ReflTransGen.refl
  | tail _ he ih => exact ih.tail (adj_left G H σ X _ _ he)

theorem path_right {n : ℕ} (G H : Graph n) (σ : Equiv.Perm (Vertex n))
    (X : Finset (Vertex (n+1))) {u v : Vertex n}
    (h : Relation.ReflTransGen (Adj H (childR X)) u v) :
    Relation.ReflTransGen (Adj (Graph.join G H σ) X) (right n u) (right n v) := by
  induction h with
  | refl => exact Relation.ReflTransGen.refl
  | tail _ he ih => exact ih.tail (adj_right G H σ X _ _ he)

theorem adj_cross {n : ℕ} (G H : Graph n) (σ : Equiv.Perm (Vertex n))
    (X : Finset (Vertex (n+1))) (z : Vertex n)
    (hz : z∈cross σ (childL X) (childR X)) :
    Adj (Graph.join G H σ) X (left n z) (right n (σ z)) := by
  unfold Adj
  rw [induced_join]
  exact Or.inl (Finset.mem_union_right _ (Finset.mem_map.mpr ⟨z,hz,rfl⟩))

theorem connect_across {n : ℕ} (G H : Graph n) (σ : Equiv.Perm (Vertex n))
    (X : Finset (Vertex (n+1))) (hL : Connected G (childL X))
    (hR : Connected H (childR X))
    (hC : (cross σ (childL X) (childR X)).card = min (childL X).card (childR X).card)
    (u v : Vertex n) (hu : u∈childL X) (hv : v∈childR X) :
    Relation.ReflTransGen (Adj (Graph.join G H σ) X) (left n u) (right n v) := by
  have hpos : 0<(cross σ (childL X) (childR X)).card := by
    rw [hC]; exact lt_min (Finset.card_pos.mpr ⟨u,hu⟩) (Finset.card_pos.mpr ⟨v,hv⟩)
  obtain ⟨z,hz⟩ := Finset.card_pos.mp hpos
  have hzL := (Finset.mem_filter.mp hz).1
  have hzR := (Finset.mem_filter.mp hz).2
  exact ((path_left G H σ X (hL u hu z hzL)).tail (adj_cross G H σ X z hz)).trans
    (path_right G H σ X (hR (σ z) hzR v hv))

theorem extremal_connected {n : ℕ} (G : Graph n) (X : Finset (Vertex n)) (hX : Extremal G X) :
    Connected G X := by
  induction G with
  | leaf =>
    intro u hu v hv
    have he : u=v := Fin.ext (by have hu' := u.isLt; have hv' := v.isLt; simp at hu' hv'; omega)
    subst v; exact Relation.ReflTransGen.refl
  | @join n G H σ ihG ihH =>
    obtain ⟨heL,heR,hC,_⟩ := (extremal_join_iff G H σ X).mp hX
    have hL := ihG (childL X) heL
    have hR := ihH (childR X) heR
    intro u hu v hv
    rcases vertex_cases n u with ⟨a,rfl⟩ | ⟨a,rfl⟩ <;>
      rcases vertex_cases n v with ⟨b,rfl⟩ | ⟨b,rfl⟩
    · exact path_left G H σ X (hL a (childL_mem X a |>.mpr hu) b (childL_mem X b |>.mpr hv))
    · exact connect_across G H σ X hL hR hC a b (childL_mem X a |>.mpr hu) (childR_mem X b |>.mpr hv)
    · exact path_reverse (connect_across G H σ X hL hR hC b a (childL_mem X b |>.mpr hv) (childR_mem X a |>.mpr hu))
    · exact path_right G H σ X (hR a (childR_mem X a |>.mpr hu) b (childR_mem X b |>.mpr hv))

#print axioms BC.child_size_le
#print axioms BC.childL_univ
#print axioms BC.childR_univ
#print axioms BC.ed_le
#print axioms BC.ed_univ
#print axioms BC.attain
#print axioms BC.extremal_iff
#print axioms BC.extremal_join_iff
#print axioms BC.Adj_symm
#print axioms BC.path_reverse
#print axioms BC.adj_left
#print axioms BC.adj_right
#print axioms BC.path_left
#print axioms BC.path_right
#print axioms BC.adj_cross
#print axioms BC.connect_across
#print axioms BC.extremal_connected

end BC
