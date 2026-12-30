import Layers
namespace PivotSupport
variable {A B : Type*} [LinearOrder A] [DecidableEq B]

def Repair (dom : A → Finset B) (x0 : Assignment A B) (x : Assignment A B) : Assignment A B :=
  fun a => if x a∈dom a then x a else x0 a

omit [LinearOrder A] in
theorem repair_feasible (dom : A → Finset B) (x0 x : Assignment A B) (hx0 : Feasible dom x0) :
    Feasible dom (Repair dom x0 x) := by
  intro a
  by_cases h : x a∈dom a <;> simp [Repair,h,hx0 a]

omit [LinearOrder A] in
theorem repair_identity (dom : A → Finset B) (x0 x : Assignment A B) (hx : Feasible dom x) :
    Repair dom x0 x=x := by
  funext a
  simp [Repair,hx a]

def FeasibleDependency (dom : A → Finset B) (N : A → Finset A) (F : Assignment A B → ℚ) : Prop :=
  ∀ x y m, Feasible dom x → Feasible dom y →
    (∀ w∈Closed N m.1,x w=y w) →
      (Improving dom F x m ↔ Improving dom F y m)

def RepairedOK (dom : A → Finset B) (F : Assignment A B → ℚ) (x0 : Assignment A B)
    (x : Assignment A B) (m : Move A B) : Prop :=
  Improving dom F (Repair dom x0 x) m

theorem repaired_local (dom : A → Finset B) (N : A → Finset A) (F : Assignment A B → ℚ)
    (x0 : Assignment A B) (hx0 : Feasible dom x0) (h : FeasibleDependency dom N F) :
    LocalDependency N (RepairedOK dom F x0) := by
  intro x y m hxy
  apply h _ _ _ (repair_feasible dom x0 x hx0) (repair_feasible dom x0 y hx0)
  intro w hw
  simp [Repair,hxy w hw]

theorem repaired_ok_iff (dom : A → Finset B) (F : Assignment A B → ℚ) (x0 x : Assignment A B)
    (hx : Feasible dom x) (m : Move A B) :
    RepairedOK dom F x0 x m ↔ Improving dom F x m := by
  unfold RepairedOK
  rw [repair_identity dom x0 x hx]

theorem repaired_legal_iff (dom : A → Finset B) (F : Assignment A B → ℚ) (x0 x : Assignment A B)
    (hx : Feasible dom x) (l : List (Move A B)) :
    LegalPath (RepairedOK dom F x0) x l ↔ LegalPath (Improving dom F) x l := by
  induction l generalizing x with
  | nil => rfl
  | cons m l ih =>
    rw [LegalPath,LegalPath,repaired_ok_iff dom F x0 x hx m]
    constructor
    · rintro ⟨h1,h2⟩
      exact ⟨h1,(ih _ (improving_preserves_feasible dom F hx m h1)).mp h2⟩
    · rintro ⟨h1,h2⟩
      exact ⟨h1,(ih _ (improving_preserves_feasible dom F hx m h1)).mpr h2⟩

theorem repaired_localopt_iff (dom : A → Finset B) (F : Assignment A B → ℚ) (x0 x : Assignment A B)
    (hx : Feasible dom x) :
    LocalOptimum (RepairedOK dom F x0) x ↔ LocalOptimum (Improving dom F) x := by
  unfold LocalOptimum
  simp [repaired_ok_iff dom F x0 x hx]

theorem repaired_roots [Fintype A] (dom : A → Finset B) (F : Assignment A B → ℚ) (x0 x : Assignment A B)
    (hx : Feasible dom x) :
    InitialRoots (RepairedOK dom F x0) x=InitialRoots (Improving dom F) x := by
  ext a
  simp [mem_roots,repaired_ok_iff dom F x0 x hx]

theorem repaired_depth_iff (dom : A → Finset B) (F : Assignment A B → ℚ) (x0 x : Assignment A B)
    (hx : Feasible dom x) (d : ℕ) :
    DepthFeasible (RepairedOK dom F x0) x d ↔ DepthFeasible (Improving dom F) x d := by
  constructor
  · rintro ⟨l,hl,hlegal,hopt⟩
    have hj := (repaired_legal_iff dom F x0 x hx l).mp hlegal
    exact ⟨l,hl,hj,(repaired_localopt_iff dom F x0 _ (improving_path_feasible dom F x l hx hj)).mp hopt⟩
  · rintro ⟨l,hl,hlegal,hopt⟩
    exact ⟨l,hl,(repaired_legal_iff dom F x0 x hx l).mpr hlegal,
      (repaired_localopt_iff dom F x0 _ (improving_path_feasible dom F x l hx hlegal)).mpr hopt⟩

theorem repaired_layers_eq [Fintype A] [Fintype B] (dom : A → Finset B) (F : Assignment A B → ℚ) (x0 x : Assignment A B)
    (hx : Feasible dom x) (S : Finset A) (d : ℕ) :
    ReachLayer (RepairedOK dom F x0) S x d=ReachLayer (Improving dom F) S x d := by
  ext y
  rw [layer_exact,layer_exact]
  constructor
  · rintro ⟨l,hl,hs,hlegal,he⟩
    exact ⟨l,hl,hs,(repaired_legal_iff dom F x0 x hx l).mp hlegal,he⟩
  · rintro ⟨l,hl,hs,hlegal,he⟩
    exact ⟨l,hl,hs,(repaired_legal_iff dom F x0 x hx l).mpr hlegal,he⟩

theorem repaired_test_iff [Fintype A] (dom : A → Finset B) (F : Assignment A B → ℚ) (x0 x : Assignment A B)
    (hx : Feasible dom x) (N : A → Finset A) (D d : ℕ) :
    DepthTest N D (RepairedOK dom F x0) x d ↔ DepthTest N D (Improving dom F) x d := by
  unfold DepthTest
  rw [repaired_roots dom F x0 x hx]
  constructor
  · rintro ⟨hr,S,hS,l,hl,hs,hlegal,hopt⟩
    have hj := (repaired_legal_iff dom F x0 x hx l).mp hlegal
    exact ⟨hr,S,hS,l,hl,hs,hj,(repaired_localopt_iff dom F x0 _ (improving_path_feasible dom F x l hx hj)).mp hopt⟩
  · rintro ⟨hr,S,hS,l,hl,hs,hlegal,hopt⟩
    exact ⟨hr,S,hS,l,hl,hs,(repaired_legal_iff dom F x0 x hx l).mpr hlegal,
      (repaired_localopt_iff dom F x0 _ (improving_path_feasible dom F x l hx hlegal)).mpr hopt⟩

theorem feasible_layer_test_exact [Fintype A] [Fintype B] (N : A → Finset A) (hN : SymmetricN N) (D : ℕ)
    (hD : ∀ a,(N a).card ≤ D) (dom : A → Finset B) (F : Assignment A B → ℚ)
    (hlocal : FeasibleDependency dom N F) (x : Assignment A B) (hx : Feasible dom x) (d : ℕ) :
    LayerTest N D (Improving dom F) x d ↔ DepthFeasible (Improving dom F) x d := by
  have h := depth_test_exact N hN D hD (RepairedOK dom F x) (repaired_local dom N F x hx hlocal) x d
  rw [repaired_test_iff dom F x x hx N D d,repaired_depth_iff dom F x x hx d] at h
  exact (layer_test_equiv N D _ x d).trans h

theorem actual_nearest_pivot [Fintype A] [Fintype B] (N : A → Finset A) (hN : SymmetricN N) (D : ℕ)
    (hD : ∀ a,(N a).card ≤ D) (dom : A → Finset B) (F : Assignment A B → ℚ)
    (hlocal : FeasibleDependency dom N F) (x : Assignment A B) (hx : Feasible dom x)
    (q : ℕ) (hq : ∀ a,(dom a).card ≤ q) :
    ∃ ell : ℕ, LayerTest N D (Improving dom F) x ell ∧
      (∀ d < ell,¬LayerTest N D (Improving dom F) x d) ∧
      (Supports N (InitialRoots (Improving dom F) x) ell).length ≤ Nat.choose ((2*D+2)*ell) ell ∧
      ∀ S∈Supports N (InitialRoots (Improving dom F) x) ell,
        (ReachLayer (Improving dom F) S x ell).card ≤ q^S.card := by
  classical
  obtain ⟨l,hl,hopt⟩ := finite_reachable_optimum (Improving dom F) F (fun x m h => h.2.2) x
  have he : ∃ d, DepthFeasible (Improving dom F) x d := ⟨l.length,l,le_rfl,hl,hopt⟩
  let ell := Nat.find he
  have htest := (feasible_layer_test_exact N hN D hD dom F hlocal x hx ell).2 (Nat.find_spec he)
  refine ⟨ell,htest,?_,supports_binomial N _ D ell hD htest.1,?_⟩
  · intro d hd ht
    exact (not_le_of_gt hd) (Nat.find_min' he ((feasible_layer_test_exact N hN D hD dom F hlocal x hx d).1 ht))
  · intro S _
    exact layer_states_bound dom F x hx S ell q hq

#print axioms repair_feasible
#print axioms repair_identity
#print axioms repaired_local
#print axioms repaired_ok_iff
#print axioms repaired_legal_iff
#print axioms repaired_localopt_iff
#print axioms repaired_roots
#print axioms repaired_depth_iff
#print axioms repaired_layers_eq
#print axioms repaired_test_iff
#print axioms feasible_layer_test_exact
#print axioms actual_nearest_pivot

end PivotSupport
