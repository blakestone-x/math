import Nested.Final
import Mathlib.Data.List.OfFn
import Mathlib.Data.List.Forall2
open scoped NNReal
namespace Nested
noncomputable section
open Classical Anchoring
variable {D : Type*} [Fintype D]
theorem listClose_forall₂ (e : ℝ) (X Y : List (D→ℝ)) :
    ListClose e X Y ↔ List.Forall₂ (fun x y=>dist x y≤e) X Y := by
  induction X generalizing Y with
  | nil => cases Y <;> simp [ListClose]
  | cons x X ih => cases Y <;> simp [ListClose,ih]
omit [Fintype D] in
theorem simultaneous_length (B : ℝ) (f : ℕ→List (D→ℝ)→D→ℝ) (alpha eps : ℕ→ℝ) (side : ℕ→Bool)
    (n : ℕ) (p X : List (D→ℝ)) (h : X.length=n) :
    (simultaneous B f alpha eps side n p X).length=n := by
  induction n generalizing p X with
  | zero => rfl
  | succ k ih =>
    cases X with
    | nil => simp at h
    | cons x X =>
      simp only [List.length_cons,Nat.succ.injEq] at h
      simp [simultaneous,ih _ _ h]
theorem simultaneous_lipschitz
    (B : ℝ) (f : ℕ→List (D→ℝ)→D→ℝ) (alpha eps : ℕ→ℝ) (side : ℕ→Bool)
    (hα : ∀ k,0<alpha k ∧ alpha k≤1)
    (hFclose : ∀ k p q e,0≤e→ListClose e p q→dist (f k p) (f k q)≤e)
    (n : ℕ) {c e : ℝ} (_hc : 0≤c) (he : 0≤e) (hco : ∀ k<n,1-alpha k≤c)
    (p q X Y : List (D→ℝ)) (hp : ListClose e p q) (hX : X.length=n) (hY : Y.length=n)
    (hXY : ListClose e X Y) :
    ListClose (c*e) (simultaneous B f alpha eps side n p X)
      (simultaneous B f alpha eps side n q Y) := by
  induction n generalizing p q X Y with
  | zero => trivial
  | succ k ih =>
    cases X with
    | nil => simp at hX
    | cons x X =>
      cases Y with
      | nil => simp at hY
      | cons y Y =>
        simp only [List.length_cons,Nat.succ.injEq] at hX hY
        have hh := hFclose k _ _ e he (listClose_append hp hXY)
        have hhead := compensated_cross B (alpha k) (eps k) (hα k).2 (side k)
          (fun _=>f k (p++x::X)) (fun _=>f k (q++y::Y)) x y
        have hhead' := hhead.trans ((mul_le_mul_of_nonneg_left hh (by linarith [(hα k).2])).trans
          (mul_le_mul_of_nonneg_right (hco k (Nat.lt_succ_self _)) he))
        have hp' := listClose_append hp (show ListClose e [x] [y] from ⟨hXY.1,trivial⟩)
        exact ⟨hhead',ih (fun j hj=>hco j (Nat.lt_trans hj (Nat.lt_succ_self _))) _ _ _ _ hp' hX hY hXY.2⟩
def simultaneousFn (B : ℝ) (f : ℕ→List (D→ℝ)→D→ℝ) (alpha eps : ℕ→ℝ) (side : ℕ→Bool)
    (n : ℕ) (p : List (D→ℝ)) (x : Fin n→D→ℝ) (i : Fin n) : D→ℝ :=
  (simultaneous B f alpha eps side n p (List.ofFn x)).get ⟨i.val, by
    simp [simultaneous_length B f alpha eps side n p (List.ofFn x) (by simp)]⟩
omit [Fintype D] in
theorem simultaneousFn_ofFn (B : ℝ) (f : ℕ→List (D→ℝ)→D→ℝ) (alpha eps : ℕ→ℝ) (side : ℕ→Bool)
    (n : ℕ) (p : List (D→ℝ)) (x : Fin n→D→ℝ) :
    List.ofFn (simultaneousFn B f alpha eps side n p x)=simultaneous B f alpha eps side n p (List.ofFn x) := by
  apply List.ext_get
  · rw [List.length_ofFn,simultaneous_length B f alpha eps side n p _ (by simp)]
  · intro i h1 h2
    rw [List.get_ofFn]
    rfl
theorem simultaneousFn_contracting
    (B : ℝ) (f : ℕ→List (D→ℝ)→D→ℝ) (alpha eps : ℕ→ℝ) (side : ℕ→Bool)
    (hα : ∀ k,0<alpha k ∧ alpha k≤1)
    (hFclose : ∀ k p q e,0≤e→ListClose e p q→dist (f k p) (f k q)≤e)
    {n : ℕ} (hn : 0<n) (p : List (D→ℝ)) :
    ∃ c : ℝ≥0, ContractingWith c (simultaneousFn B f alpha eps side n p) := by
  let S := Finset.range n
  have hs : S.Nonempty := ⟨0,Finset.mem_range.mpr hn⟩
  let c := S.sup' hs (fun k=>1-alpha k)
  have hc0 : 0≤c := (show 0≤1-alpha 0 by linarith [(hα 0).2]).trans
    (Finset.le_sup' (fun k=>1-alpha k) (Finset.mem_range.mpr hn))
  have hc1 : c<1 := by
    obtain ⟨k,hk,he⟩ := Finset.exists_mem_eq_sup' hs (fun k=>1-alpha k)
    change c=1-alpha k at he
    rw [he]; linarith [(hα k).1]
  refine ⟨⟨c,hc0⟩,?_,LipschitzWith.of_dist_le_mul ?_⟩
  · exact_mod_cast hc1
  · intro x y
    let e := dist x y
    have hxy : ListClose e (List.ofFn x) (List.ofFn y) := by
      rw [listClose_forall₂,List.forall₂_iff_get]
      constructor
      · simp
      · intro i hi1 hi2
        simp only [List.get_ofFn]
        exact (dist_pi_le_iff dist_nonneg).1 (show dist x y≤dist x y from le_rfl) _
    have hh := simultaneous_lipschitz B f alpha eps side hα hFclose n hc0 dist_nonneg
      (fun k hk=>Finset.le_sup' (fun k=>1-alpha k) (Finset.mem_range.mpr hk))
      p p (List.ofFn x) (List.ofFn y) (listClose_refl dist_nonneg p) (by simp) (by simp) hxy
    rw [listClose_forall₂,List.forall₂_iff_get] at hh
    apply (dist_pi_le_iff (mul_nonneg hc0 dist_nonneg)).2
    intro i
    exact hh.2 i.val _ _
theorem simultaneous_exists (B : ℝ) (f : ℕ→List (D→ℝ)→D→ℝ) (alpha eps : ℕ→ℝ) (side : ℕ→Bool)
    (hα : ∀ k,0<alpha k ∧ alpha k≤1)
    (hFclose : ∀ k p q e,0≤e→ListClose e p q→dist (f k p) (f k q)≤e)
    (n : ℕ) (p : List (D→ℝ)) :
    ∃! X : List (D→ℝ), X.length=n ∧ simultaneous B f alpha eps side n p X=X := by
  rcases n.eq_zero_or_pos with rfl|hn
  · exact ⟨[],⟨rfl,rfl⟩,fun X hX=>List.length_eq_zero_iff.mp hX.1⟩
  obtain ⟨c,hc⟩ := simultaneousFn_contracting B f alpha eps side hα hFclose hn p
  let x := hc.fixedPoint _
  have hx : simultaneousFn B f alpha eps side n p x=x := hc.fixedPoint_isFixedPt.eq
  refine ⟨List.ofFn x,⟨by simp,?_⟩,?_⟩
  · rw [← simultaneousFn_ofFn,hx]
  · intro Y hY
    let y : Fin n→D→ℝ := fun i=>Y.get (Fin.cast hY.1.symm i)
    have hy : List.ofFn y=Y := by
      apply List.ext_get
      · simpa using hY.1.symm
      · intro i h1 h2
        rw [List.get_ofFn]
        rfl
    have hyfix : simultaneousFn B f alpha eps side n p y=y := by
      apply List.ofFn_injective
      rw [simultaneousFn_ofFn,hy,hY.2]
    rw [← hy,hc.fixedPoint_unique hyfix]
def simultaneousSolution (B : ℝ) (f : ℕ→List (D→ℝ)→D→ℝ) (alpha eps : ℕ→ℝ) (side : ℕ→Bool)
    (hα : ∀ k,0<alpha k ∧ alpha k≤1)
    (hFclose : ∀ k p q e,0≤e→ListClose e p q→dist (f k p) (f k q)≤e)
    (n : ℕ) (p : List (D→ℝ)) : List (D→ℝ) :=
  Classical.choose (simultaneous_exists B f alpha eps side hα hFclose n p).exists
theorem simultaneousSolution_spec (B : ℝ) (f : ℕ→List (D→ℝ)→D→ℝ) (alpha eps : ℕ→ℝ) (side : ℕ→Bool)
    (hα : ∀ k,0<alpha k ∧ alpha k≤1)
    (hFclose : ∀ k p q e,0≤e→ListClose e p q→dist (f k p) (f k q)≤e)
    (n : ℕ) (p : List (D→ℝ)) :
    let X := simultaneousSolution B f alpha eps side hα hFclose n p
    X.length=n ∧ simultaneous B f alpha eps side n p X=X :=
  Classical.choose_spec (simultaneous_exists B f alpha eps side hα hFclose n p).exists
theorem simultaneousSolution_unique (B : ℝ) (f : ℕ→List (D→ℝ)→D→ℝ) (alpha eps : ℕ→ℝ) (side : ℕ→Bool)
    (hα : ∀ k,0<alpha k ∧ alpha k≤1)
    (hFclose : ∀ k p q e,0≤e→ListClose e p q→dist (f k p) (f k q)≤e)
    (n : ℕ) (p X : List (D→ℝ)) (hlen : X.length=n)
    (hfix : simultaneous B f alpha eps side n p X=X) :
    X=simultaneousSolution B f alpha eps side hα hFclose n p := by
  obtain ⟨Y,hY,huniq⟩ := simultaneous_exists B f alpha eps side hα hFclose n p
  exact (huniq X ⟨hlen,hfix⟩).trans (huniq _ (simultaneousSolution_spec B f alpha eps side hα hFclose n p)).symm
def approxHead (B : ℝ) (f : ℕ→List (D→ℝ)→D→ℝ) (alpha eps : ℕ→ℝ) (side : ℕ→Bool)
    (hα : ∀ k,0<alpha k ∧ alpha k≤1)
    (hFclose : ∀ k p q e,0≤e→ListClose e p q→dist (f k p) (f k q)≤e)
    (k : ℕ) (p : List (D→ℝ)) : D→ℝ :=
  (simultaneousSolution B f alpha eps side hα hFclose (k+1) p).head (by
    intro h
    have hh := (simultaneousSolution_spec B f alpha eps side hα hFclose (k+1) p).1
    rw [h] at hh; simp at hh)
theorem simultaneousSolution_succ (B : ℝ) (f : ℕ→List (D→ℝ)→D→ℝ) (alpha eps : ℕ→ℝ) (side : ℕ→Bool)
    (hα : ∀ k,0<alpha k ∧ alpha k≤1)
    (hFclose : ∀ k p q e,0≤e→ListClose e p q→dist (f k p) (f k q)≤e)
    (k : ℕ) (p : List (D→ℝ)) :
    let w := approxHead B f alpha eps side hα hFclose k p
    simultaneousSolution B f alpha eps side hα hFclose (k+1) p=
      w::simultaneousSolution B f alpha eps side hα hFclose k (p++[w]) := by
  have hs := simultaneousSolution_spec B f alpha eps side hα hFclose (k+1) p
  cases he : simultaneousSolution B f alpha eps side hα hFclose (k+1) p with
  | nil => rw [he] at hs; simp at hs
  | cons u U =>
    rw [he] at hs
    have hlen : U.length=k := by simpa using hs.1
    have hf : simultaneous B f alpha eps side k (p++[u]) U=U := by
      have hh := hs.2
      simp only [simultaneous,List.cons.injEq] at hh
      exact hh.2
    have hu : approxHead B f alpha eps side hα hFclose k p=u := by
      unfold approxHead
      simp [he]
    dsimp only
    rw [hu]
    exact congrArg (List.cons u) (simultaneousSolution_unique B f alpha eps side hα hFclose k (p++[u]) U hlen hf)
theorem solve_approxHead (B : ℝ) (f : ℕ→List (D→ℝ)→D→ℝ) (alpha eps : ℕ→ℝ) (side : ℕ→Bool)
    (hα : ∀ k,0<alpha k ∧ alpha k≤1)
    (hFclose : ∀ k p q e,0≤e→ListClose e p q→dist (f k p) (f k q)≤e)
    (n : ℕ) (p : List (D→ℝ)) :
    solve (approxHead B f alpha eps side hα hFclose) n p=
    simultaneousSolution B f alpha eps side hα hFclose n p := by
  induction n generalizing p with
  | zero =>
    exact (List.length_eq_zero_iff.mp (simultaneousSolution_spec B f alpha eps side hα hFclose 0 p).1).symm
  | succ k ih => rw [solve,ih,simultaneousSolution_succ]
theorem approxHead_fixed (B : ℝ) (f : ℕ→List (D→ℝ)→D→ℝ) (alpha eps : ℕ→ℝ) (side : ℕ→Bool)
    (hα : ∀ k,0<alpha k ∧ alpha k≤1)
    (hFclose : ∀ k p q e,0≤e→ListClose e p q→dist (f k p) (f k q)≤e)
    (k : ℕ) (p : List (D→ℝ)) :
    let w := approxHead B f alpha eps side hα hFclose
    perturbed B f w alpha eps side k p (w k p)=w k p := by
  have h := (simultaneousSolution_spec B f alpha eps side hα hFclose (k+1) p).2
  rw [simultaneousSolution_succ] at h
  simp only [simultaneous,List.cons.injEq] at h
  dsimp only
  unfold perturbed compensated raw
  rw [solve_approxHead]
  have hh := h.1
  unfold compensated at hh
  simpa [List.append_assoc] using hh
/-- Complete finite-dimensional nested-grid approximation theorem: no supplied
approximate fixed-point oracle or per-level fixed-point functions are assumed. -/
theorem nested_grid_simultaneous
    (B K : ℕ) (hK : posK D B≤K) (f : ℕ→List (D→ℝ)→D→ℝ)
    (alpha eps : ℕ→ℝ) (side : ℕ→Bool)
    (hα : ∀ k,0<alpha k ∧ alpha k≤1) (heps : ∀ k,0≤eps k) (heps0 : eps 0=0)
    (hbudget : ∀ k,(K:ℝ)*(B*alpha k+2*eps k)+eps k≤eps (k+1))
    (hFbox : ∀ k p,PosBox B (f k p))
    (hFgrid : ∀ k p,GridList p→Grid 1 (f k p))
    (hFclose : ∀ k p q e,0≤e→ListClose e p q→dist (f k p) (f k q)≤e)
    (hFmono : ∀ k p q,ListOrder p q→∀ i,f k p i≤f k q i)
    (n : ℕ) (p : List (D→ℝ)) (hp : GridList p) :
    let V := exactSolve B K f side n p
    ∃! z : List (D→ℝ), z.length=n ∧ simultaneous B f alpha eps side n p z=z ∧
      ListClose (eps n) z V ∧
      (∀ (a : List (D→ℝ)) (e : ℝ),ListClose e a z→e+eps n<1/2→a.map (recover 1)=V) := by
  let w := approxHead B f alpha eps side hα hFclose
  have h := finite_grid_nested_compilation B K hK f w alpha eps side hα heps heps0 hbudget
    hFbox hFgrid hFclose hFmono (approxHead_fixed B f alpha eps side hα hFclose) n p hp
  exact ⟨solve w n p,⟨solve_length w n p,h.1,h.2.2.1,h.2.2.2⟩,
    fun z hz=>h.2.1 z hz.1 hz.2.1⟩
end
end Nested

#print axioms Nested.listClose_forall₂
#print axioms Nested.simultaneous_length
#print axioms Nested.simultaneous_lipschitz
#print axioms Nested.simultaneousFn
#print axioms Nested.simultaneousFn_ofFn
#print axioms Nested.simultaneousFn_contracting
#print axioms Nested.simultaneous_exists
#print axioms Nested.simultaneousSolution
#print axioms Nested.simultaneousSolution_spec
#print axioms Nested.simultaneousSolution_unique
#print axioms Nested.approxHead
#print axioms Nested.simultaneousSolution_succ
#print axioms Nested.solve_approxHead
#print axioms Nested.approxHead_fixed
#print axioms Nested.nested_grid_simultaneous
