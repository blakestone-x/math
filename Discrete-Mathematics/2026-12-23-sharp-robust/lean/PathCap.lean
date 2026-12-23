import Mixed
namespace Sharp
open Finset SimpleGraph
set_option maxHeartbeats 900000

variable {V : Type} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]

/-- Short paths of length one or two with distinct interior vertices.
There is one direct path when the two distinct vertices are adjacent. -/
def Vertex (r : ℕ) : Prop :=
  ∀ u v, u ≠ v → r ≤ (G.commonNeighbors u v).ncard + if G.Adj u v then 1 else 0

omit [DecidableEq V] in
theorem common_sum (u : V) :
    ∑ v, (G.commonNeighbors u v).ncard = ∑ x ∈ G.neighborFinset u, G.degree x := by
  have n (v) : (G.commonNeighbors u v).ncard =
      ∑ x ∈ G.neighborFinset u, if G.Adj x v then 1 else 0 := by
    rw [← card_filter]
    have e : G.commonNeighbors u v =
        ↑((G.neighborFinset u).filter (fun x => G.Adj x v)) := by
      ext x
      rw [mem_commonNeighbors,mem_coe,mem_filter,mem_neighborFinset,adj_comm (u:=v) (v:=x)]
    rw [e,Set.ncard_coe_finset]
  simp_rw [n]
  rw [sum_comm]
  apply sum_congr rfl
  intro x _
  rw [← card_filter,← neighborFinset_eq_filter,card_neighborFinset_eq_degree]

omit [DecidableEq V] in
theorem common_cap [Nonempty V] (D r : ℕ) (hd : ∀ x, G.degree x ≤ D)
    (h : ∀ u v, r ≤ (G.commonNeighbors u v).ncard) :
    r*Fintype.card V ≤ D^2 := by
  obtain ⟨u⟩ := ‹Nonempty V›
  have a := sum_le_sum (s:=univ) (fun v _ => h u v)
  rw [sum_const,smul_eq_mul,card_univ,common_sum, mul_comm] at a
  apply a.trans
  have b := sum_le_card_nsmul (G.neighborFinset u) (fun x => G.degree x) D (fun x _ => hd x)
  rw [smul_eq_mul,card_neighborFinset_eq_degree] at b
  exact b.trans (by rw [sq];exact Nat.mul_le_mul_right _ (hd u))

theorem vertex_cap [Nonempty V] (D r : ℕ) (hd : ∀ x, G.degree x ≤ D)
    (h : Vertex G r) : r*(Fintype.card V-1) ≤ D^2 := by
  obtain ⟨u⟩ := ‹Nonempty V›
  let f (v : V) := (G.commonNeighbors u v).ncard + if G.Adj u v then 1 else 0
  have self : f u = G.degree u := by
    have e : G.commonNeighbors u u = ↑(G.neighborFinset u) := by
      ext x
      simp [mem_commonNeighbors]
    simp [f,e]
  have eq : ∑ v ∈ univ.erase u, f v = ∑ x ∈ G.neighborFinset u, G.degree x := by
    apply Nat.add_right_cancel (m:=G.degree u)
    conv_lhs => rhs; rw [← self]
    rw [sum_erase_add _ _ (mem_univ u)]
    unfold f
    rw [sum_add_distrib,common_sum,← card_filter,← neighborFinset_eq_filter,
      card_neighborFinset_eq_degree]
  have a : ∑ _v ∈ univ.erase u, r ≤ ∑ v ∈ univ.erase u, f v :=
    sum_le_sum (fun v hv => h _ _ (Ne.symm (mem_erase.mp hv).1))
  rw [sum_const,smul_eq_mul,card_erase_of_mem (mem_univ u),card_univ,mul_comm,eq] at a
  have b := sum_le_card_nsmul (G.neighborFinset u) (fun x => G.degree x) D (fun x _ => hd x)
  rw [smul_eq_mul,card_neighborFinset_eq_degree] at b
  exact a.trans (b.trans (by rw [sq];exact Nat.mul_le_mul_right _ (hd u)))

#print axioms vertex_cap
end Sharp
