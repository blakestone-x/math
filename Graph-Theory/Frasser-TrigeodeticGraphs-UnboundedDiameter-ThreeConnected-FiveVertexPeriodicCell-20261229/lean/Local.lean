import Verify
namespace Frasser
open Finset
open scoped BigOperators

def localDistTable : List (List (List ℕ)) := [[[4, 6, 6, 5, 5], [3, 5, 5, 4, 4], [2, 4, 4, 3, 3], [1, 3, 3, 2, 2], [0, 2, 2, 1, 1], [1, 2, 2, 2, 2], [2, 3, 3, 3, 3], [3, 4, 4, 4, 4], [4, 5, 5, 5, 5]], [[5, 7, 7, 6, 6], [4, 6, 6, 5, 5], [3, 4, 4, 3, 3], [2, 2, 2, 1, 2], [2, 0, 1, 1, 2], [3, 2, 3, 3, 4], [4, 4, 5, 5, 5], [5, 6, 6, 6, 6], [6, 7, 7, 7, 7]], [[5, 7, 7, 6, 6], [4, 6, 6, 5, 5], [3, 5, 5, 4, 4], [2, 3, 3, 2, 1], [2, 1, 0, 1, 2], [3, 2, 3, 3, 4], [4, 4, 5, 5, 5], [5, 6, 6, 6, 6], [6, 7, 7, 7, 7]], [[5, 7, 7, 6, 6], [4, 6, 6, 5, 5], [3, 5, 5, 4, 4], [2, 3, 3, 2, 2], [1, 1, 1, 0, 1], [2, 1, 2, 2, 3], [3, 3, 4, 4, 4], [4, 5, 5, 5, 5], [5, 6, 6, 6, 6]], [[5, 7, 7, 6, 6], [4, 6, 6, 5, 5], [3, 5, 5, 4, 4], [2, 4, 4, 3, 3], [1, 2, 2, 1, 0], [2, 2, 1, 2, 3], [3, 3, 4, 4, 4], [4, 5, 5, 5, 5], [5, 6, 6, 6, 6]]]

def localDist (a : Fin 5) (k : Fin 9) (b : Fin 5) : ℕ := (((localDistTable[a.val]?.getD [])[k.val]?.getD [])[b.val]?.getD 0)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem local_cert_checked : ∀ a : Fin 5, ∀ k : Fin 9, ∀ b : Fin 5,
    localDist a k b≤7 ∧
    0<cert a (localDist a k b) (target k b) ∧
    cert a (localDist a k b) (target k b)≤3 ∧
    (∀ j : Fin 8, j.val<localDist a k b → cert a j.val (target k b)=0) := by
  intro a
  fin_cases a <;> decide

theorem local_exact (a : Fin 5) (k : Fin 9) (b : Fin 5) :
    win.dist (target k b) (source a)=localDist a k b ∧
    0<Fintype.card (Walks win (localDist a k b) (target k b) (source a)) ∧
    Fintype.card (Walks win (localDist a k b) (target k b) (source a))≤3 := by
  obtain ⟨hd,hpos,hmax,hmin⟩ := local_cert_checked a k b
  rw [cert_correct a hd] at hpos hmax
  refine ⟨card_nonzero_distance win hpos ?_,hpos,hmax⟩
  intro j hj
  have hj' : j<8 := by omega
  have h := hmin ⟨j,hj'⟩ hj
  rw [cert_correct a (by omega : j≤7)] at h
  exact h

theorem witness_exact :
    win.dist (target 6 2) (source 1)=5 ∧
    Fintype.card (Walks win 5 (target 6 2) (source 1))=3 := by
  have h := (local_exact 1 6 2).1
  have hd : localDist 1 6 2=5 := by decide
  rw [hd] at h
  refine ⟨h,?_⟩
  rw [←cert_correct 1 (by decide : 5≤7)]
  decide

end Frasser

#print axioms Frasser.local_cert_checked
#print axioms Frasser.local_exact
#print axioms Frasser.witness_exact
