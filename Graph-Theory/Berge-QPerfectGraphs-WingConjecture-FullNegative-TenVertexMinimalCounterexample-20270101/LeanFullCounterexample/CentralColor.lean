import GraphModel

namespace BergeWing
def triFree (s : Finset V) : Prop := ∀ a∈s, ∀ b∈s, ∀ c∈s, ¬ triangle a b c
def centralColor (choice : Fin 3) (a : V) : Bool :=
  if choice = 0 then (a.val = 2 ∨ a.val = 4)
  else if choice = 1 then (a.val = 1 ∨ a.val = 4)
  else a.val = 2
def permitted (choice : Fin 3) (a : V) : Prop :=
  if choice = 0 then a ≠ 1 else if choice = 1 then a ≠ 2 else a ≠ 0 ∧ a ≠ 3
instance (k : Fin 3) (a : V) : Decidable (permitted k a) := by unfold permitted; split <;> infer_instance
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem central_color_good : ∀ (k : Fin 3) (a b : V), a.val < 5 → b.val < 5 → permitted k a → permitted k b → adj a b → centralColor k a ≠ centralColor k b := by decide
def colored (s : Finset V) (k : Fin 3) (a : V) : Bool :=
  if a.val < 5 then centralColor k a else
  if (⟨a.val - 5, by omega⟩ : V) ∈ s then !centralColor k ⟨a.val - 5, by omega⟩
  else !centralColor k ⟨(a.val - 4) % 5, by omega⟩
theorem wing_triangle : ∀ w : V, triangle w ⟨w.val - 5, by omega⟩ ⟨(w.val - 4) % 5, by omega⟩ ∨ w.val < 5 := by decide
theorem wing_color_good (s : Finset V) (k : Fin 3) (w a : V)
    (hs : triFree s) (hw : w ∈ s) (ha : a ∈ s)
    (hwv : 5 ≤ w.val) (hav : a.val < 5) (h : adj w a) :
    colored s k w ≠ colored s k a := by
  let x : V := ⟨w.val - 5, by omega⟩
  let y : V := ⟨(w.val - 4) % 5, by omega⟩
  have ht : triangle w x y := by
    exact (wing_triangle w).resolve_right (by omega)
  have hy : ¬ (x ∈ s ∧ y ∈ s) := fun hxy => hs w hw x hxy.1 y hxy.2 ht
  have hxy : a = x ∨ a = y := by
    unfold adj at h
    have hh : a.val = x.val ∨ a.val = y.val := by dsimp [x,y]; omega
    exact hh.elim (fun h => Or.inl (Fin.ext h)) (fun h => Or.inr (Fin.ext h))
  unfold colored
  rw [if_neg (by omega), if_pos hav]
  change (if x ∈ s then !centralColor k x else !centralColor k y) ≠ centralColor k a
  rcases hxy with hax|hay
  · rw [hax] at ha ⊢
    simp [ha]
  · rw [hay] at ha ⊢
    have hx : x ∉ s := fun hx => hy ⟨hx,ha⟩
    simp [hx]
end BergeWing

#print axioms BergeWing.triFree
#print axioms BergeWing.centralColor
#print axioms BergeWing.permitted
#print axioms BergeWing.central_color_good
#print axioms BergeWing.colored
#print axioms BergeWing.wing_triangle
#print axioms BergeWing.wing_color_good
