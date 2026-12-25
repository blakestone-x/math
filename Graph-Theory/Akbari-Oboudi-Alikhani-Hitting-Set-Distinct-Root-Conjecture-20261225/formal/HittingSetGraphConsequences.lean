import HittingSetDistinctRoots
open Finset Polynomial
open scoped BigOperators

namespace HittingRoots.GraphConsequences
noncomputable section

variable {m n : ℕ}

/-- Finite graph with labeled vertices and edges. No simplicity assumptions are
needed for the incidence statement; in a simple graph its cardinal is the degree. -/
def incident (ends : Fin m → Fin n × Fin n) (v : Fin n) : Finset (Fin m) := by
  classical exact univ.filter (fun e => (ends e).1 = v ∨ (ends e).2 = v)

@[simp] theorem mem_incident {ends : Fin m → Fin n × Fin n} {v : Fin n} {e : Fin m} :
    e ∈ incident ends v ↔ (ends e).1 = v ∨ (ends e).2 = v := by
  classical simp [incident]

def edgeFamily (ends : Fin m → Fin n × Fin n) : Finset (Finset (Fin m)) := by
  classical exact univ.image (incident ends)

def isEdgeCover (ends : Fin m → Fin n × Fin n) (T : Finset (Fin m)) : Prop :=
  ∀ v, ∃ e ∈ T, (ends e).1 = v ∨ (ends e).2 = v

theorem edgeCover_iff_hits (ends : Fin m → Fin n × Fin n) (T : Finset (Fin m)) :
    isEdgeCover ends T ↔ hits (edgeFamily ends) T := by
  classical
  constructor
  · intro h A hA
    obtain ⟨v,hv,rfl⟩ := mem_image.mp hA
    obtain ⟨e,he,hi⟩ := h v
    exact ⟨e,mem_inter.mpr ⟨he,mem_incident.mpr hi⟩⟩
  · intro h v
    have hi : incident ends v ∈ edgeFamily ends := mem_image.mpr ⟨v,mem_univ _,rfl⟩
    obtain ⟨e,he⟩ := h _ hi
    exact ⟨e,(mem_inter.mp he).1,mem_incident.mp (mem_inter.mp he).2⟩

def edgeCoverPoly (ends : Fin m → Fin n × Fin n) : Polynomial ℝ := by
  classical exact ∑ T ∈ univ.filter (isEdgeCover ends), X^T.card

theorem edgeCoverPoly_eq (ends : Fin m → Fin n × Fin n) :
    edgeCoverPoly ends = hitPoly (edgeFamily ends) := by
  classical
  unfold edgeCoverPoly hitPoly
  congr 1
  ext T
  simp [edgeCover_iff_hits]

theorem edge_cover_distinct_roots (ends : Fin m → Fin n × Fin n) (hn : 0 < n)
    (r : ℕ) (hr : 1 ≤ r) (hdegree : ∀ v, r ≤ (incident ends v).card) :
    r ≤ (awayMinusOne (complexPoly (edgeCoverPoly ends)).roots.toFinset).card ∧
    2*((r-1)/2) ≤ (nonreal (complexPoly (edgeCoverPoly ends)).roots.toFinset).card := by
  classical
  let v : Fin n := ⟨0,hn⟩
  have hf : (edgeFamily ends).Nonempty := ⟨incident ends v,mem_image.mpr ⟨v,mem_univ _,rfl⟩⟩
  rw [edgeCoverPoly_eq]
  apply hitting_set_bounds _ hf r hr
  intro A hA
  obtain ⟨v,hv,rfl⟩ := mem_image.mp hA
  exact hdegree v

/-- Open or closed neighborhoods, specified by an arbitrary finite relation.
For a simple undirected graph, choosing adjacency yields total domination;
choosing adjacency or equality yields ordinary domination. -/
def neighborhood (R : Fin n → Fin n → Prop) (v : Fin n) : Finset (Fin n) := by
  classical exact univ.filter (R v)

@[simp] theorem mem_neighborhood {R : Fin n → Fin n → Prop} {v x : Fin n} :
    x ∈ neighborhood R v ↔ R v x := by classical simp [neighborhood]

def neighborFamily (R : Fin n → Fin n → Prop) : Finset (Finset (Fin n)) := by
  classical exact univ.image (neighborhood R)

def dominates (R : Fin n → Fin n → Prop) (T : Finset (Fin n)) : Prop :=
  ∀ v, ∃ x ∈ T, R v x

theorem dominates_iff_hits (R : Fin n → Fin n → Prop) (T : Finset (Fin n)) :
    dominates R T ↔ hits (neighborFamily R) T := by
  classical
  constructor
  · intro h A hA
    obtain ⟨v,hv,rfl⟩ := mem_image.mp hA
    obtain ⟨x,hx,hR⟩ := h v
    exact ⟨x,mem_inter.mpr ⟨hx,mem_neighborhood.mpr hR⟩⟩
  · intro h v
    have hi : neighborhood R v ∈ neighborFamily R := mem_image.mpr ⟨v,mem_univ _,rfl⟩
    obtain ⟨x,hx⟩ := h _ hi
    exact ⟨x,(mem_inter.mp hx).1,mem_neighborhood.mp (mem_inter.mp hx).2⟩

def dominationPoly (R : Fin n → Fin n → Prop) : Polynomial ℝ := by
  classical exact ∑ T ∈ univ.filter (dominates R), X^T.card

theorem dominationPoly_eq (R : Fin n → Fin n → Prop) :
    dominationPoly R = hitPoly (neighborFamily R) := by
  classical
  unfold dominationPoly hitPoly
  congr 1
  ext T
  simp [dominates_iff_hits]

theorem domination_distinct_roots (R : Fin n → Fin n → Prop) (hn : 0 < n)
    (r : ℕ) (hr : 1 ≤ r) (hdegree : ∀ v, r ≤ (neighborhood R v).card) :
    r ≤ (awayMinusOne (complexPoly (dominationPoly R)).roots.toFinset).card ∧
    2*((r-1)/2) ≤ (nonreal (complexPoly (dominationPoly R)).roots.toFinset).card := by
  classical
  let v : Fin n := ⟨0,hn⟩
  have hf : (neighborFamily R).Nonempty := ⟨neighborhood R v,mem_image.mpr ⟨v,mem_univ _,rfl⟩⟩
  rw [dominationPoly_eq]
  apply hitting_set_bounds _ hf r hr
  intro A hA
  obtain ⟨v,hv,rfl⟩ := mem_image.mp hA
  exact hdegree v

def closedRelation (R : Fin n → Fin n → Prop) (v x : Fin n) : Prop := v = x ∨ R v x

theorem closed_neighborhood_card (R : Fin n → Fin n → Prop) (hirr : ∀ v, ¬R v v)
    (v : Fin n) : (neighborhood (closedRelation R) v).card = (neighborhood R v).card+1 := by
  classical
  have he : neighborhood (closedRelation R) v = insert v (neighborhood R v) := by
    ext x
    simp [closedRelation,eq_comm]
  rw [he,card_insert_of_not_mem]
  simpa using hirr v

theorem ordinary_domination_distinct_roots (R : Fin n → Fin n → Prop) (hn : 0 < n)
    (hirr : ∀ v, ¬R v v) (r : ℕ) (hdegree : ∀ v, r ≤ (neighborhood R v).card) :
    r+1 ≤ (awayMinusOne (complexPoly (dominationPoly (closedRelation R))).roots.toFinset).card ∧
    2*(r/2) ≤ (nonreal (complexPoly (dominationPoly (closedRelation R))).roots.toFinset).card := by
  have ha := domination_distinct_roots (closedRelation R) hn (r+1) (by omega)
    (fun v => by rw [closed_neighborhood_card R hirr v]; exact Nat.succ_le_succ (hdegree v))
  simpa using ha

end
end HittingRoots.GraphConsequences
