import Nested.True
open scoped NNReal
namespace Nested
noncomputable section
open Classical Anchoring
variable {D : Type*} [Fintype D]
omit [Fintype D] in
theorem compensated_order (B alpha delta : ℝ) (ha1 : alpha≤1) (s : Bool)
    (q h : (D→ℝ)→D→ℝ) {x y : D→ℝ} (hxy : ∀ i,q x i≤h y i) :
    ∀ i,compensated B alpha delta s q x i≤compensated B alpha delta s h y i := by
  intro i
  unfold compensated
  apply posClip_mono
  linarith [mul_le_mul_of_nonneg_left (hxy i) (show 0≤1-alpha by linarith)]
theorem approximate_parameter_order
    (B : ℝ) (f w : ℕ→List (D→ℝ)→D→ℝ) (alpha eps : ℕ→ℝ) (side : ℕ→Bool)
    (hα : ∀ k,0<alpha k ∧ alpha k≤1)
    (hFclose : ∀ k p q e,0≤e→ListClose e p q→dist (f k p) (f k q)≤e)
    (hFmono : ∀ k p q,ListOrder p q→∀ i,f k p i≤f k q i)
    (hfixed : ∀ k p,perturbed B f w alpha eps side k p (w k p)=w k p) :
    ∀ n p q,ListOrder p q→ListOrder (solve w n p) (solve w n q) := by
  intro n
  induction n with
  | zero => intro p q hp; trivial
  | succ k ih =>
    intro p q hp
    have hcross : ∀ (p q : List (D→ℝ)) (x y : D→ℝ),ListOrder p q→(∀ i,x i≤y i)→∀ i,
      perturbed B f w alpha eps side k p x i≤perturbed B f w alpha eps side k q y i := by
      intro p q x y hP hxy
      have hl := listOrder_append hP (show ListOrder [x] [y] from ⟨hxy,trivial⟩)
      have hh := hFmono k _ _ (listOrder_append hl (ih _ _ hl))
      exact compensated_order B (alpha k) (eps k) (hα k).2 (side k) (raw f w k p) (raw f w k q) hh
    have hsub : ∀ i,w k p i≤perturbed B f w alpha eps side k q (w k p) i := by
      intro i
      have hh := hcross p q (w k p) (w k p) hp (fun _=>le_rfl) i
      rw [hfixed k p] at hh
      exact hh
    have hhead := subsolution_le_fixed
      (approximate_contracting_at B f w alpha eps side hα hFclose hfixed k q)
      (fun x y hxy=>hcross q q x y (listOrder_refl q) hxy)
      hsub (hfixed k q)
    exact ⟨hhead,ih _ _ (listOrder_append hp ⟨hhead,trivial⟩)⟩
theorem approximate_map_mono
    (B : ℝ) (f w : ℕ→List (D→ℝ)→D→ℝ) (alpha eps : ℕ→ℝ) (side : ℕ→Bool)
    (hα : ∀ k,0<alpha k ∧ alpha k≤1)
    (hFclose : ∀ k p q e,0≤e→ListClose e p q→dist (f k p) (f k q)≤e)
    (hFmono : ∀ k p q,ListOrder p q→∀ i,f k p i≤f k q i)
    (hfixed : ∀ k p,perturbed B f w alpha eps side k p (w k p)=w k p)
    (k : ℕ) (p : List (D→ℝ)) (x y : D→ℝ) (hxy : ∀ i,x i≤y i) :
    ∀ i,perturbed B f w alpha eps side k p x i≤perturbed B f w alpha eps side k p y i := by
  have hl := listOrder_append (listOrder_refl p) (show ListOrder [x] [y] from ⟨hxy,trivial⟩)
  have hh := hFmono k _ _ (listOrder_append hl
    (approximate_parameter_order B f w alpha eps side hα hFclose hFmono hfixed k _ _ hl))
  exact compensated_order B (alpha k) (eps k) (hα k).2 (side k) (raw f w k p) (raw f w k p) hh
/-- End-to-end grid system theorem from the literal finite nested input. The sole
remaining approximate-solution hypothesis is the fixed-point equations for each
parameter; uniqueness and all comparison properties are derived. -/
theorem finite_grid_nested_compilation
    (B K : ℕ) (hK : posK D B≤K)
    (f w : ℕ→List (D→ℝ)→D→ℝ) (alpha eps : ℕ→ℝ) (side : ℕ→Bool)
    (hα : ∀ k,0<alpha k ∧ alpha k≤1) (heps : ∀ k,0≤eps k) (heps0 : eps 0=0)
    (hbudget : ∀ k,(K:ℝ)*(B*alpha k+2*eps k)+eps k≤eps (k+1))
    (hFbox : ∀ k p,PosBox B (f k p))
    (hFgrid : ∀ k p,GridList p→Grid 1 (f k p))
    (hFclose : ∀ k p q e,0≤e→ListClose e p q→dist (f k p) (f k q)≤e)
    (hFmono : ∀ k p q,ListOrder p q→∀ i,f k p i≤f k q i)
    (hfixed : ∀ k p,perturbed B f w alpha eps side k p (w k p)=w k p)
    (n : ℕ) (p : List (D→ℝ)) (hp : GridList p) :
    let z := solve w n p
    let V := exactSolve B K f side n p
    simultaneous B f alpha eps side n p z=z ∧
    (∀ X : List (D→ℝ),X.length=n→simultaneous B f alpha eps side n p X=X→X=z) ∧
    ListClose (eps n) z V ∧
    (∀ (a : List (D→ℝ)) (e : ℝ),ListClose e a z→e+eps n<1/2→a.map (recover 1)=V) := by
  have h := simultaneous_depth_solution (B:ℝ) (Nat.cast_nonneg B) K f (exactV B K f side) w alpha eps side
    hα heps heps0 hbudget hFclose (exactV_true B K f side hK hFbox hFgrid hFmono)
    hfixed (approximate_map_mono B f w alpha eps side hα hFclose hFmono hfixed) n p hp
  simpa only [solve_exactV] using h
end
end Nested

#print axioms Nested.compensated_order
#print axioms Nested.approximate_parameter_order
#print axioms Nested.approximate_map_mono
#print axioms Nested.finite_grid_nested_compilation
