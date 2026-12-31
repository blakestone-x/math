import Lee.Core
namespace Lee
open Function

/-- The first len states of the deterministic trajectory, excluding destination. -/
def orbitList {α : Type*} (f : α→α) (x : α) (len : ℕ) : List α :=
  (List.range len).map (fun j => (f^[j]) x)

def Segment {α : Type*} (f : α→α) (x y : α) (xs : List α) : Prop :=
  xs = orbitList f x xs.length ∧ (f^[xs.length]) x = y

theorem of_steps {α : Type*} (f : α→α) (X : ℕ→α) (len : ℕ) (y : α)
    (hlen : 0<len) (hs : ∀ j, j+1 < len → f (X j) = X (j+1))
    (he : f (X (len-1)) = y) :
    Segment f (X 0) y ((List.range len).map X) := by
  have hit : ∀ j < len, (f^[j]) (X 0) = X j := by
    intro j
    induction j with
    | zero => intro _; rfl
    | succ j ih =>
      intro hj
      rw [Function.iterate_succ_apply',ih (by omega),hs j hj]
  simp only [Segment,List.length_map,List.length_range,orbitList]
  constructor
  · apply List.map_congr_left
    intro j hj
    exact (hit j (List.mem_range.mp hj)).symm
  · have hsub : len-1+1=len := by omega
    conv_lhs => rw [← hsub]
    rw [Function.iterate_succ_apply',hit (len-1) (by omega),he]

theorem segment_append {α : Type*} (f : α→α) (x y z : α) (xs ys : List α)
    (hx : Segment f x y xs) (hy : Segment f y z ys) :
    Segment f x z (xs++ys) := by
  rcases hx with ⟨hx,hxe⟩
  rcases hy with ⟨hy,hye⟩
  simp only [Segment,List.length_append]
  constructor
  · rw [hx,hy]
    unfold orbitList
    simp only [List.length_map,List.length_range]
    rw [List.range_add,List.map_append,List.map_map]
    congr 1
    apply List.map_congr_left
    intro j hj
    simp only [Function.comp_apply]
    rw [Nat.add_comm,Function.iterate_add_apply,hxe]
  · rw [Nat.add_comm,Function.iterate_add_apply,hxe,hye]

theorem iterate_no_repeat {α : Type*} (f : α→α) (x : α) (N : ℕ)
    (hret : (f^[N]) x=x)
    (hfirst : ∀ n, 0<n → n<N → (f^[n]) x≠x) :
    (orbitList f x N).Nodup := by
  rw [List.nodup_iff_injective_get]
  intro i j hij
  apply Fin.ext
  have hi : i.val<N := by simpa [orbitList] using i.isLt
  have hj : j.val<N := by simpa [orbitList] using j.isLt
  have he : (f^[i.val]) x=(f^[j.val]) x := by
    simpa only [List.get_eq_getElem,orbitList,List.getElem_map,List.getElem_range] using hij
  have hnot (a b : ℕ) (hab : a<b) (hb : b<N) :
      (f^[a]) x ≠ (f^[b]) x := by
    intro he
    have happly := congrArg (fun v => (f^[N-b]) v) he
    dsimp only at happly
    rw [← Function.iterate_add_apply,← Function.iterate_add_apply] at happly
    have hsum : N-b+b=N := by omega
    rw [hsum,hret] at happly
    exact hfirst _ (by omega) (by omega) happly
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · exact hnot _ _ hlt hj he
  · exact hnot _ _ hgt hi he.symm

#print axioms Lee.of_steps
#print axioms Lee.segment_append
#print axioms Lee.iterate_no_repeat

end Lee
