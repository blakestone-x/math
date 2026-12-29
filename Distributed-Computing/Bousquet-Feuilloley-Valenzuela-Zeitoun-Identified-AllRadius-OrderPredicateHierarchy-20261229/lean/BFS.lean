import Local
import Mathlib.Combinatorics.SimpleGraph.Metric

namespace UnaryRadius
open Finset
open scoped BigOperators
variable {n : ℕ} [NeZero n]

noncomputable def bfsLabels (G : SimpleGraph (Fin n)) (v : Fin n) : ZMod 3 :=
  (G.dist 0 v : ℕ)

theorem predecessor_exists (G : SimpleGraph (Fin n)) (hc : G.Connected) {v : Fin n}
    (hv : v≠0) : ∃ w, G.Adj v w ∧ G.dist 0 w+1=G.dist 0 v := by
  obtain ⟨p,hp⟩ := hc.exists_walk_length_eq_dist v 0
  cases p with
  | nil => exact (hv rfl).elim
  | cons ha p =>
    rename_i u
    refine ⟨u,ha,?_⟩
    have h1 := G.dist_le p
    have h2 : G.dist v 0 ≤ G.dist v u + G.dist u 0 := hc.dist_triangle
    have h3 : G.dist v u=1 := G.dist_eq_one_iff_adj.mpr ha
    simp only [SimpleGraph.Walk.length_cons] at hp
    rw [G.dist_comm (u:=0) (v:=u),G.dist_comm (u:=0) (v:=v)]
    omega

theorem bfs_parent_exists (G : SimpleGraph (Fin n)) (hc : G.Connected) {v : Fin n}
    (hv : v≠0) : ∃ w, parent G (bfsLabels G) v=some w := by
  classical
  obtain ⟨w,ha,hd⟩ := predecessor_exists G hc hv
  have hm : w ∈ candidates G (bfsLabels G) v := by
    unfold candidates
    simp only [mem_filter,mem_univ,true_and]
    refine ⟨ha,?_⟩
    unfold bfsLabels
    apply eq_sub_of_add_eq
    have hcast : ((G.dist 0 w+1 : ℕ) : ZMod 3) = (G.dist 0 v : ℕ) := congrArg (fun k : ℕ => (k : ZMod 3)) hd
    push_cast at hcast
    exact hcast
  have hv' : v.val≠0 := fun h => hv (Fin.ext h)
  unfold parent
  simp only [hv',if_false]
  rw [dif_pos ⟨w,hm⟩]
  exact ⟨_,rfl⟩

theorem bfs_parent_decreases (G : SimpleGraph (Fin n)) {v w : Fin n}
    (h : parent G (bfsLabels G) v=some w) :
    G.dist 0 w+1 = G.dist 0 v := by
  have hp := parent_candidate G (bfsLabels G) h
  have hmod : ((G.dist 0 w+1 : ℕ) : ZMod 3) = (G.dist 0 v : ℕ) := by
    push_cast
    exact (eq_sub_iff_add_eq.mp hp.2)
  have hm := (ZMod.natCast_eq_natCast_iff' _ _ 3).mp hmod
  have hd := hp.1.diff_dist_adj (u:=0)
  rcases hd with hd|hd|hd <;> omega

theorem bfs_parent_root_iff (G : SimpleGraph (Fin n)) (hc : G.Connected) (v : Fin n) :
    parent G (bfsLabels G) v=none ↔ v=0 := by
  constructor
  · intro h
    by_contra hn
    obtain ⟨w,hw⟩ := bfs_parent_exists G hc hn
    rw [h] at hw
    contradiction
  · rintro rfl
    exact parent_id_root G (bfsLabels G) 0 (by simp)

end UnaryRadius

#print axioms UnaryRadius.predecessor_exists
#print axioms UnaryRadius.bfs_parent_exists
#print axioms UnaryRadius.bfs_parent_decreases
#print axioms UnaryRadius.bfs_parent_root_iff
