import Nested.Local
open scoped NNReal
namespace Nested
noncomputable section
open Classical Anchoring
variable {D : Type*} [Fintype D]
def ListClose (e : ℝ) : List (D→ℝ) → List (D→ℝ) → Prop
  | [],[] => True
  | u::U,v::V => dist u v≤e ∧ ListClose e U V
  | _,_ => False
theorem listClose_refl {e : ℝ} (he : 0≤e) (xs : List (D→ℝ)) : ListClose e xs xs := by
  induction xs with
  | nil => trivial
  | cons x xs ih => exact ⟨by simpa using he,ih⟩
theorem listClose_mono {e e' : ℝ} (h : e≤e') {xs ys : List (D→ℝ)}
    (hc : ListClose e xs ys) : ListClose e' xs ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> exact hc
  | cons x xs ih =>
    cases ys with
    | nil => exact hc
    | cons y ys => exact ⟨hc.1.trans h,ih hc.2⟩
theorem listClose_append {e : ℝ} {xs ys zs ws : List (D→ℝ)}
    (h : ListClose e xs ys) (h' : ListClose e zs ws) :
    ListClose e (xs++zs) (ys++ws) := by
  induction xs generalizing ys with
  | nil => cases ys with
    | nil => exact h'
    | cons y ys => exact False.elim h
  | cons x xs ih =>
    cases ys with
    | nil => exact False.elim h
    | cons y ys => exact ⟨h.1,ih h.2⟩
theorem listClose_triangle {e d : ℝ} {xs ys zs : List (D→ℝ)}
    (h : ListClose e xs ys) (h' : ListClose d ys zs) : ListClose (e+d) xs zs := by
  induction xs generalizing ys zs with
  | nil =>
    cases ys with
    | nil => cases zs <;> exact h'
    | cons y ys => exact False.elim h
  | cons x xs ih =>
    cases ys with
    | nil => exact False.elim h
    | cons y ys =>
      cases zs with
      | nil => exact False.elim h'
      | cons z zs =>
        exact ⟨(dist_triangle x y z).trans (add_le_add h.1 h'.1),ih h.2 h'.2⟩
def GridList (p : List (D→ℝ)) : Prop := ∀ x∈p, Grid 1 x
omit [Fintype D] in
theorem gridList_snoc {p : List (D→ℝ)} {x : D→ℝ} (hp : GridList p) (hx : Grid 1 x) : GridList (p++[x]) := by
  intro y hy
  rcases List.mem_append.mp hy with hy|hy
  · exact hp y hy
  · rw [List.mem_singleton.mp hy]; exact hx
/-- The literal nested tuple with outermost block first. Index k counts inner blocks. -/
def solve (v : ℕ→List (D→ℝ)→D→ℝ) : ℕ→List (D→ℝ)→List (D→ℝ)
  | 0,_ => []
  | k+1,p => v k p :: solve v k (p++[v k p])
def raw (f : ℕ→List (D→ℝ)→D→ℝ) (v : ℕ→List (D→ℝ)→D→ℝ)
    (k : ℕ) (p : List (D→ℝ)) (u : D→ℝ) : D→ℝ :=
  f k (p++[u]++solve v k (p++[u]))
def perturbed (B : ℝ) (f w : ℕ→List (D→ℝ)→D→ℝ)
    (alpha eps : ℕ→ℝ) (side : ℕ→Bool) (k : ℕ) (p : List (D→ℝ)) : (D→ℝ)→D→ℝ :=
  compensated B (alpha k) (eps k) (side k) (raw f w k p)
/-- Actual arbitrary-depth signed-error induction, with all parameter and fixed-point
regularity hypotheses explicitly visible. Equal-width blocks suffice for the original
nested Boolean problem; arbitrary widths can be padded. -/
theorem arbitrary_depth_error
    (B : ℝ) (hB : 0≤B) (K : ℕ)
    (f v w : ℕ→List (D→ℝ)→D→ℝ)
    (alpha eps : ℕ→ℝ) (side : ℕ→Bool)
    (hα : ∀ k,0<alpha k ∧ alpha k≤1)
    (heps : ∀ k,0≤eps k) (_heps0 : eps 0=0)
    (hbudget : ∀ k,(K:ℝ)*(B*alpha k+2*eps k)+eps k≤eps (k+1))
    (hFclose : ∀ k p q e,0≤e→ListClose e p q→dist (f k p) (f k q)≤e)
    (hReg : ∀ k p q e,0≤e→ListClose e p q→ListClose e (solve w k p) (solve w k q))
    (hTrue : ∀ k p,GridList p →
      let h := raw f v k p
      let a := sideAnchor (side k) B
      v k p=h^[K] a ∧ h (v k p)=v k p ∧
      (∀ j : ℕ,Grid 1 (h^[j] a)) ∧ (∀ j : ℕ,PosBox B (h^[j] a)))
    (hApprox : ∀ k p,GridList p →
      let G := perturbed B f w alpha eps side k p
      ContractingWith (Real.toNNReal (1-alpha k)) G ∧
      (∀ x y,(∀ i,x i≤y i)→∀ i,G x i≤G y i) ∧
      G (w k p)=w k p ∧ PosBox B (w k p)) :
    ∀ n p,GridList p→ListClose (eps n) (solve w n p) (solve v n p) := by
  intro n
  induction n with
  | zero =>
    intro p hp
    trivial
  | succ k ih =>
    intro p hp
    let h := raw f v k p
    let q := raw f w k p
    let G := perturbed B f w alpha eps side k p
    let a := sideAnchor (D:=D) (side k) B
    have ⟨hV,hfix,hgrid,hbox⟩ := hTrue k p hp
    have ⟨hGc,hmono,hw,hWbox⟩ := hApprox k p hp
    have hcval : Real.toNNReal (1-alpha k)=(⟨1-alpha k,by linarith [(hα k).2]⟩:ℝ≥0) := by
      apply Subtype.ext
      exact Real.coe_toNNReal _ (by linarith [(hα k).2])
    rw [hcval] at hGc
    have hq : ∀ u,Grid 1 u→PosBox B u→dist (q u) (h u)≤eps k := by
      intro u hu _
      unfold q h raw
      apply hFclose _ _ _ _ (heps k)
      exact listClose_append (listClose_refl (heps k) (p++[u])) (ih _ (gridList_snoc hp hu))
    have hhead := compensated_fixed_error hB (hα k).1 (hα k).2 (heps k) (side k) q h G hGc hmono
      (fun u _ _ => rfl) hq K a rfl hgrid hbox hV hfix hw hWbox
    let e := (K:ℝ)*(B*alpha k+2*eps k)
    have he : 0≤e := by have ha := (hα k).1; have hd := heps k; dsimp [e]; positivity
    have hhead' : dist (w k p) (v k p)≤e := hhead
    have hvgrid : Grid 1 (v k p) := by rw [hV]; exact hgrid K
    have hparam : ListClose e (p++[w k p]) (p++[v k p]) :=
      listClose_append (listClose_refl he p) ⟨hhead',trivial⟩
    have htail1 := hReg k _ _ e he hparam
    have htail2 := ih (p++[v k p]) (gridList_snoc hp hvgrid)
    have htail := listClose_triangle htail1 htail2
    have he' : e+eps k≤eps (k+1) := hbudget k
    change ListClose (eps (k+1)) (w k p :: solve w k (p++[w k p]))
      (v k p :: solve v k (p++[v k p]))
    exact ⟨hhead'.trans (by linarith [heps k]),listClose_mono he' htail⟩
end
end Nested

#print axioms Nested.ListClose
#print axioms Nested.listClose_refl
#print axioms Nested.listClose_mono
#print axioms Nested.listClose_append
#print axioms Nested.listClose_triangle
#print axioms Nested.GridList
#print axioms Nested.gridList_snoc
#print axioms Nested.solve
#print axioms Nested.raw
#print axioms Nested.perturbed
#print axioms Nested.arbitrary_depth_error
