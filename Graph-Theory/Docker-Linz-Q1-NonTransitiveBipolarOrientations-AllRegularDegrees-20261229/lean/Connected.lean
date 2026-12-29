import Degree
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
namespace PrismNT
variable {V : Type*}

theorem lift_reachable {G : SimpleGraph V} {u v : V} (h : G.Reachable u v) (i : Bool) :
    (prism G).Reachable (u,i) (v,i) := by
  rw [G.reachable_iff_reflTransGen] at h
  induction h with
  | refl => exact SimpleGraph.Reachable.refl _
  | tail _ h ih => exact ih.trans (horizontal_edge h i).reachable

theorem prism_connected {G : SimpleGraph V} (hG : G.Connected) : (prism G).Connected := by
  rw [SimpleGraph.connected_iff]
  constructor
  · rintro ⟨u,i⟩ ⟨v,j⟩
    have h := lift_reachable (hG.preconnected u v) i
    by_cases he : i=j
    · simpa [he] using h
    · have hj : j = !i := by cases i <;> cases j <;> simp_all
      rw [hj]
      exact h.trans (vertical_edge (G:=G) v i).reachable
  · obtain ⟨v⟩ := hG.nonempty
    exact ⟨(v,false)⟩

theorem prism_vertex_count [Fintype V] : Fintype.card (V × Bool) = 2*Fintype.card V := by
  rw [Fintype.card_prod]
  simp [Nat.mul_comm]

end PrismNT

#print axioms PrismNT.lift_reachable
#print axioms PrismNT.prism_connected
#print axioms PrismNT.prism_vertex_count
