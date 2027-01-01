import Nested.Full
namespace Nested
noncomputable section
open Classical Anchoring
variable {D : Type*}
def ListOrder : List (D→ℝ)→List (D→ℝ)→Prop
  | [],[] => True
  | x::xs,y::ys => (∀ i,x i≤y i) ∧ ListOrder xs ys
  | _,_ => False
theorem listOrder_refl (p : List (D→ℝ)) : ListOrder p p := by
  induction p with
  | nil => trivial
  | cons x xs ih => exact ⟨fun _=>le_rfl,ih⟩
theorem listOrder_append {p q U V : List (D→ℝ)} (h : ListOrder p q) (h' : ListOrder U V) :
    ListOrder (p++U) (q++V) := by
  induction p generalizing q with
  | nil => cases q with
    | nil => exact h'
    | cons y ys => exact False.elim h
  | cons x xs ih =>
    cases q with
    | nil => exact False.elim h
    | cons y ys => exact ⟨h.1,ih h.2⟩
def exactSolve (B : ℕ) (K : ℕ) (f : ℕ→List (D→ℝ)→D→ℝ) (side : ℕ→Bool) :
    ℕ→List (D→ℝ)→List (D→ℝ)
  | 0,_ => []
  | k+1,p =>
    let h := fun u=>f k (p++[u]++exactSolve B K f side k (p++[u]))
    let v := h^[K] (sideAnchor (side k) B)
    v :: exactSolve B K f side k (p++[v])
def exactV (B K : ℕ) (f : ℕ→List (D→ℝ)→D→ℝ) (side : ℕ→Bool)
    (k : ℕ) (p : List (D→ℝ)) : D→ℝ :=
    (fun u=>f k (p++[u]++exactSolve B K f side k (p++[u])))^[K] (sideAnchor (side k) B)
theorem solve_exactV (B K : ℕ) (f : ℕ→List (D→ℝ)→D→ℝ) (side : ℕ→Bool)
    (n : ℕ) (p : List (D→ℝ)) :
    solve (exactV B K f side) n p=exactSolve B K f side n p := by
  induction n generalizing p with
  | zero => rfl
  | succ k ih => simp only [solve,exactV,exactSolve,ih]
theorem exactSolve_order (B K : ℕ) (f : ℕ→List (D→ℝ)→D→ℝ) (side : ℕ→Bool)
    (hf : ∀ k p q,ListOrder p q→∀ i,f k p i≤f k q i) :
    ∀ n p q,ListOrder p q→ListOrder (exactSolve B K f side n p) (exactSolve B K f side n q) := by
  intro n
  induction n with
  | zero => intro p q hp; trivial
  | succ k ih =>
    intro p q hp
    let h := fun u=>f k (p++[u]++exactSolve B K f side k (p++[u]))
    let g := fun u=>f k (q++[u]++exactSolve B K f side k (q++[u]))
    have hiter : ∀ j : ℕ,∀ i,(h^[j] (sideAnchor (side k) B)) i≤(g^[j] (sideAnchor (side k) B)) i := by
      intro j
      induction j with
      | zero => exact fun _=>le_rfl
      | succ j ihj =>
        rw [Function.iterate_succ_apply',Function.iterate_succ_apply']
        intro i
        have hcl := listOrder_append hp (show ListOrder [h^[j] (sideAnchor (side k) B)] [g^[j] (sideAnchor (side k) B)] from ⟨ihj,trivial⟩)
        exact hf _ _ _ (listOrder_append hcl (ih _ _ hcl)) i
    change ListOrder ((h^[K] (sideAnchor (side k) B)) :: _) ((g^[K] (sideAnchor (side k) B)) :: _)
    exact ⟨hiter K,ih _ _ (listOrder_append hp ⟨hiter K,trivial⟩)⟩
variable [Fintype D]
set_option linter.unusedSectionVars false in
theorem exactSolve_grid (B K : ℕ) (f : ℕ→List (D→ℝ)→D→ℝ) (side : ℕ→Bool)
    (hf : ∀ k p,GridList p→Grid 1 (f k p)) :
    ∀ n p,GridList p→GridList (exactSolve B K f side n p) := by
  intro n
  induction n with
  | zero => intro p hp u hu; simp [exactSolve] at hu
  | succ k ih =>
    intro p hp
    let h := fun u=>f k (p++[u]++exactSolve B K f side k (p++[u]))
    have hg : ∀ u,Grid 1 u→Grid 1 (h u) := by
      intro u hu
      exact hf _ _ (fun x hx => by
        rcases List.mem_append.mp hx with hx|hx
        · exact gridList_snoc hp hu x hx
        · exact ih _ (gridList_snoc hp hu) x hx)
    have hiter : ∀ j : ℕ,Grid 1 (h^[j] (sideAnchor (side k) B)) := by
      intro j
      induction j with
      | zero => exact sideAnchor_grid B _
      | succ j ihj => rw [Function.iterate_succ_apply']; exact hg _ ihj
    intro u hu
    rw [exactSolve] at hu
    rcases List.mem_cons.mp hu with heu|hu
    · rw [heu]; exact hiter K
    · exact ih _ (gridList_snoc hp (hiter K)) u hu
theorem exactV_true (B K : ℕ) (f : ℕ→List (D→ℝ)→D→ℝ) (side : ℕ→Bool) (hK : posK D B≤K)
    (hFbox : ∀ k p,PosBox B (f k p))
    (hFgrid : ∀ k p,GridList p→Grid 1 (f k p))
    (hFmono : ∀ k p q,ListOrder p q→∀ i,f k p i≤f k q i)
    (k : ℕ) (p : List (D→ℝ)) (hp : GridList p) :
    let v := exactV B K f side
    let h := raw f v k p
    let a := sideAnchor (side k) B
    v k p=h^[K] a ∧ h (v k p)=v k p ∧
      (∀ j : ℕ,Grid 1 (h^[j] a)) ∧ (∀ j : ℕ,PosBox B (h^[j] a)) := by
  let H := fun u=>f k (p++[u]++exactSolve B K f side k (p++[u]))
  have hEq : raw f (exactV B K f side) k p=H := by
    funext u
    unfold raw H
    rw [solve_exactV]
  dsimp only
  rw [hEq]
  have hm : PosMaps B H := fun u _ => hFbox _ _
  have hmono : PosMono B H := by
    intro x y _ _ hxy i
    have hp' := listOrder_append (listOrder_refl p) (show ListOrder [x] [y] from ⟨hxy,trivial⟩)
    exact hFmono _ _ _ (listOrder_append hp' (exactSolve_order B K f side hFmono k _ _ hp')) i
  have hg : PosGridMaps B H := by
    intro u _ hu
    apply hFgrid
    intro x hx
    rcases List.mem_append.mp hx with hx|hx
    · exact gridList_snoc hp hu x hx
    · exact exactSolve_grid B K f side hFgrid k _ (gridList_snoc hp hu) x hx
  have hst := pos_stabilizes hm hmono hg (side k)
  have hst' : H (H^[K] (sideAnchor (side k) B))=H^[K] (sideAnchor (side k) B) := by
    rw [← Function.iterate_succ_apply' H (posK D B)] at hst
    rw [← Function.iterate_succ_apply' H K]
    exact iterate_eq_propagates H _ hK hst
  exact ⟨rfl,hst',pos_iterate_grid hm hg (sideAnchor_box B _) (sideAnchor_grid B _),
    pos_iterate_box hm (sideAnchor_box B _)⟩
omit [Fintype D] in
theorem exactV_selected_extremum (B K : ℕ) (f : ℕ→List (D→ℝ)→D→ℝ) (side : ℕ→Bool)
    (hFbox : ∀ k p,PosBox B (f k p))
    (hFmono : ∀ k p q,ListOrder p q→∀ i,f k p i≤f k q i)
    (k : ℕ) (p : List (D→ℝ)) {z : D→ℝ} (hz : PosBox B z)
    (hfix : raw f (exactV B K f side) k p z=z) :
    if side k then ∀ i,exactV B K f side k p i≤z i
    else ∀ i,z i≤exactV B K f side k p i := by
  let H := fun u=>f k (p++[u]++exactSolve B K f side k (p++[u]))
  have hEq : raw f (exactV B K f side) k p=H := by
    funext u
    unfold raw H
    rw [solve_exactV]
  rw [hEq] at hfix
  have hm : PosMaps B H := fun u _ => hFbox _ _
  have hmono : PosMono B H := by
    intro x y _ _ hxy i
    have hp' := listOrder_append (listOrder_refl p) (show ListOrder [x] [y] from ⟨hxy,trivial⟩)
    exact hFmono _ _ _ (listOrder_append hp' (exactSolve_order B K f side hFmono k _ _ hp')) i
  exact pos_anchored_extremal hm hmono (side k) K hz hfix
end
end Nested

#print axioms Nested.ListOrder
#print axioms Nested.listOrder_refl
#print axioms Nested.listOrder_append
#print axioms Nested.exactSolve
#print axioms Nested.exactV
#print axioms Nested.solve_exactV
#print axioms Nested.exactSolve_order
#print axioms Nested.exactSolve_grid
#print axioms Nested.exactV_true
#print axioms Nested.exactV_selected_extremum
