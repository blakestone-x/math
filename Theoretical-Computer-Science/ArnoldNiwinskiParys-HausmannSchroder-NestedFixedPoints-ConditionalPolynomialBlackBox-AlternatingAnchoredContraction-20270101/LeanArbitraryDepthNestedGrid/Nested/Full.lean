import Nested.Regular
import Nested.PositiveGrid
open scoped NNReal
namespace Nested
noncomputable section
open Classical Anchoring
variable {D : Type*} [Fintype D]
/-- Simultaneous map evaluates every block against the same concatenated input. -/
def simultaneous (B : ℝ) (f : ℕ→List (D→ℝ)→D→ℝ) (alpha eps : ℕ→ℝ) (side : ℕ→Bool) :
    ℕ → List (D→ℝ) → List (D→ℝ) → List (D→ℝ)
  | 0,_,_ => []
  | _,_,[] => []
  | k+1,p,u::U =>
    compensated B (alpha k) (eps k) (side k) (fun _=>f k (p++(u::U))) u ::
      simultaneous B f alpha eps side k (p++[u]) U
omit [Fintype D] in
theorem solve_length (w : ℕ→List (D→ℝ)→D→ℝ) (n : ℕ) (p : List (D→ℝ)) :
    (solve w n p).length=n := by
  induction n generalizing p with
  | zero => rfl
  | succ k ih => simp [solve,ih]
omit [Fintype D] in
theorem solve_simultaneous_fixed (B : ℝ) (f w : ℕ→List (D→ℝ)→D→ℝ)
    (alpha eps : ℕ→ℝ) (side : ℕ→Bool)
    (hfixed : ∀ k p,perturbed B f w alpha eps side k p (w k p)=w k p)
    (n : ℕ) (p : List (D→ℝ)) :
    simultaneous B f alpha eps side n p (solve w n p)=solve w n p := by
  induction n generalizing p with
  | zero => rfl
  | succ k ih =>
    simp only [solve,simultaneous,ih,List.cons.injEq,and_true]
    have hh := hfixed k p
    unfold perturbed raw at hh
    -- The constant map in the simultaneous head evaluates the same raw expression.
    simpa [compensated,List.append_assoc] using hh
theorem simultaneous_unique (B : ℝ) (f w : ℕ→List (D→ℝ)→D→ℝ)
    (alpha eps : ℕ→ℝ) (side : ℕ→Bool)
    (hfixed : ∀ k p,perturbed B f w alpha eps side k p (w k p)=w k p)
    (hGc : ∀ k p, ContractingWith (Real.toNNReal (1-alpha k)) (perturbed B f w alpha eps side k p))
    (n : ℕ) (p X : List (D→ℝ)) (hlen : X.length=n)
    (hX : simultaneous B f alpha eps side n p X=X) :
    X=solve w n p := by
  induction n generalizing p X with
  | zero => simpa [solve] using List.length_eq_zero_iff.mp hlen
  | succ k ih =>
    cases X with
    | nil => simp at hlen
    | cons u U =>
      simp only [List.length_cons,Nat.succ.injEq] at hlen
      simp only [simultaneous,List.cons.injEq] at hX
      have htail := ih (p++[u]) U hlen hX.2
      have hhead := hX.1
      rw [htail] at hhead
      have hu : perturbed B f w alpha eps side k p u=u := by
        unfold perturbed compensated raw
        unfold compensated at hhead
        simpa [List.append_assoc] using hhead
      have hw := (hGc k p).fixedPoint_unique' hu (hfixed k p)
      simp [solve,htail,hw]
theorem approximate_contracting_at
    (B : ℝ) (f w : ℕ→List (D→ℝ)→D→ℝ) (alpha eps : ℕ→ℝ) (side : ℕ→Bool)
    (hα : ∀ k,0<alpha k ∧ alpha k≤1)
    (hFclose : ∀ k p q e,0≤e→ListClose e p q→dist (f k p) (f k q)≤e)
    (hfixed : ∀ k p,perturbed B f w alpha eps side k p (w k p)=w k p) (k : ℕ) (p : List (D→ℝ)) :
    ContractingWith (Real.toNNReal (1-alpha k)) (perturbed B f w alpha eps side k p) := by
  unfold perturbed
  apply compensated_contracting B (alpha k) (eps k) (hα k).1 (hα k).2 (side k)
  intro x y
  let e := dist x y
  have hp : ListClose e (p++[x]) (p++[y]) :=
    listClose_append (listClose_refl dist_nonneg p) ⟨le_rfl,trivial⟩
  have hh := approximate_parameter_regular B f w alpha eps side hα hFclose hfixed k _ _ e dist_nonneg hp
  unfold raw
  exact hFclose k _ _ e dist_nonneg (listClose_append hp hh)
omit [Fintype D] in theorem solve_grid
    (B : ℝ) (K : ℕ) (f v : ℕ→List (D→ℝ)→D→ℝ) (side : ℕ→Bool)
    (hTrue : ∀ k p,GridList p → v k p=(raw f v k p)^[K] (sideAnchor (side k) B) ∧
      ∀ j : ℕ, Grid 1 ((raw f v k p)^[j] (sideAnchor (side k) B))) :
    ∀ n p,GridList p→GridList (solve v n p) := by
  intro n
  induction n with
  | zero => intro p hp u hu; simp [solve] at hu
  | succ k ih =>
    intro p hp
    have hh := hTrue k p hp
    have hv : Grid 1 (v k p) := by rw [hh.1]; exact hh.2 K
    intro u hu
    rw [solve] at hu
    rcases List.mem_cons.mp hu with rfl|hu
    · exact hv
    · exact ih _ (gridList_snoc hp hv) u hu
theorem list_round_correct {e : ℝ} (he : e<1/2) {X V : List (D→ℝ)}
    (hV : GridList V) (h : ListClose e X V) : X.map (recover 1)=V := by
  induction X generalizing V with
  | nil =>
    cases V with
    | nil => rfl
    | cons v V => exact False.elim h
  | cons x X ih =>
    cases V with
    | nil => exact False.elim h
    | cons v V =>
      have hgrid := hV v (by simp)
      have htail : GridList V := fun y hy=>hV y (List.mem_cons_of_mem _ hy)
      have hx : recover 1 x=v := recover_exact (by decide) hgrid (by norm_num; exact h.1.trans_lt he)
      simp [hx,ih htail h.2]
/-- Full recursive exact comparison with the literal simultaneous system and rounding.
Only the mathematical selected true trajectories and monotonicity of reduced perturbed
maps are supplied; real-parameter regularity and contraction are derived. -/
theorem simultaneous_depth_solution
    (B : ℝ) (hB : 0≤B) (K : ℕ)
    (f v w : ℕ→List (D→ℝ)→D→ℝ) (alpha eps : ℕ→ℝ) (side : ℕ→Bool)
    (hα : ∀ k,0<alpha k ∧ alpha k≤1) (heps : ∀ k,0≤eps k) (heps0 : eps 0=0)
    (hbudget : ∀ k,(K:ℝ)*(B*alpha k+2*eps k)+eps k≤eps (k+1))
    (hFclose : ∀ k p q e,0≤e→ListClose e p q→dist (f k p) (f k q)≤e)
    (hTrue : ∀ k p,GridList p →
      let h := raw f v k p
      let a := sideAnchor (side k) B
      v k p=h^[K] a ∧ h (v k p)=v k p ∧
      (∀ j : ℕ,Grid 1 (h^[j] a)) ∧ (∀ j : ℕ,PosBox B (h^[j] a)))
    (hfixed : ∀ k p,perturbed B f w alpha eps side k p (w k p)=w k p)
    (hmono : ∀ k p x y,(∀ i,x i≤y i)→∀ i,perturbed B f w alpha eps side k p x i≤perturbed B f w alpha eps side k p y i)
    (n : ℕ) (p : List (D→ℝ)) (hp : GridList p) :
    let z := solve w n p
    let V := solve v n p
    simultaneous B f alpha eps side n p z=z ∧
    (∀ X : List (D→ℝ),X.length=n→simultaneous B f alpha eps side n p X=X→X=z) ∧
    ListClose (eps n) z V ∧
    (∀ (a : List (D→ℝ)) (e : ℝ),ListClose e a z→e+eps n<1/2→a.map (recover 1)=V) := by
  have hGc := approximate_contracting_at B f w alpha eps side hα hFclose hfixed
  have hreg := approximate_parameter_regular B f w alpha eps side hα hFclose hfixed
  have herr := arbitrary_depth_error B hB K f v w alpha eps side hα heps heps0 hbudget hFclose hreg hTrue
    (fun k p hp => ⟨hGc k p,hmono k p,hfixed k p,by
      rw [← hfixed k p]; exact compensated_box hB _ _ _⟩) n p hp
  refine ⟨solve_simultaneous_fixed B f w alpha eps side hfixed n p,
    fun X hlen hX=>simultaneous_unique B f w alpha eps side hfixed hGc n p X hlen hX,
    herr,?_⟩
  intro a e ha he
  have hg := solve_grid B K f v side (fun k p hp=>⟨(hTrue k p hp).1,(hTrue k p hp).2.2.1⟩) n p hp
  exact list_round_correct he hg (listClose_triangle ha herr)
end
end Nested

#print axioms Nested.simultaneous
#print axioms Nested.solve_length
#print axioms Nested.solve_simultaneous_fixed
#print axioms Nested.simultaneous_unique
#print axioms Nested.approximate_contracting_at
#print axioms Nested.solve_grid
#print axioms Nested.list_round_correct
#print axioms Nested.simultaneous_depth_solution
