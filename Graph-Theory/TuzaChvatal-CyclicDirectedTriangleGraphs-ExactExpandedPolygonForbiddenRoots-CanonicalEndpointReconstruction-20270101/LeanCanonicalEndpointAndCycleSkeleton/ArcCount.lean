import Skeleton
namespace TuzaCyclic
open Finset
variable {V:Type*} [DecidableEq V]
theorem induced_cycle_exact_arc_count (n:ℕ) (hn:5≤n) (T:Fin n→Finset (Arc V))
    (hT:∀ i,cyclic (T i)) (hTi:Function.Injective T)
    (hAdj:∀ i j,i≠j→(intersects (T i) (T j)↔cycleAdjLinear n i j)) :
    (arcUnion ((univ:Finset (Fin n)).image T)).card=2*n := by
  classical
  obtain ⟨e,p,he,hp,hdisj,htri⟩:=induced_cycle_private_arcs n hn T hT hTi hAdj
  have hu : arcUnion ((univ:Finset (Fin n)).image T)=
      ((univ:Finset (Fin n)).image e)∪((univ:Finset (Fin n)).image p) := by
    ext a
    simp only [arcUnion,mem_biUnion,mem_image,mem_univ,true_and,id_eq,mem_union]
    constructor
    · rintro ⟨Q,⟨i,rfl⟩,ha⟩
      rw [htri i] at ha
      simp only [mem_insert,mem_singleton] at ha
      rcases ha with rfl|rfl|rfl
      · exact Or.inl ⟨prevIndex n (by omega) i,rfl⟩
      · exact Or.inl ⟨i,rfl⟩
      · exact Or.inr ⟨i,rfl⟩
    · intro ha
      rcases ha with ⟨i,rfl⟩|⟨i,rfl⟩
      · exact ⟨T i,⟨i,rfl⟩,by rw [htri i]; simp⟩
      · exact ⟨T i,⟨i,rfl⟩,by rw [htri i]; simp⟩
  have hd:Disjoint ((univ:Finset (Fin n)).image e) ((univ:Finset (Fin n)).image p) := by
    rw [disjoint_left]
    intro a ha hb
    obtain ⟨i,_,rfl⟩:=mem_image.mp ha
    obtain ⟨j,_,heq⟩:=mem_image.mp hb
    exact hdisj j i heq
  rw [hu,card_union_of_disjoint hd,card_image_of_injective univ he,card_image_of_injective univ hp]
  simp [two_mul]
end TuzaCyclic
namespace TuzaCyclic
theorem cycleAdjacent_linear_equiv (n:ℕ) (hn:2≤n) (i j:Fin n) :
    cycleAdjacent n i j↔cycleAdjLinear n i j := by
  unfold cycleAdjacent cycleAdjLinear
  by_cases hi:i.val+1<n
  · rw [Nat.mod_eq_of_lt hi]
    by_cases hj:j.val+1<n
    · rw [Nat.mod_eq_of_lt hj]; omega
    · have hje:j.val+1=n:=by omega
      rw [hje,Nat.mod_self]; omega
  · have hie:i.val+1=n:=by omega
    rw [hie,Nat.mod_self]
    by_cases hj:j.val+1<n
    · rw [Nat.mod_eq_of_lt hj]; omega
    · have hje:j.val+1=n:=by omega
      rw [hje,Nat.mod_self]; omega
end TuzaCyclic

#print axioms TuzaCyclic.induced_cycle_exact_arc_count
#print axioms TuzaCyclic.cycleAdjacent_linear_equiv
