import Final
namespace PivotSupport
variable {A B : Type*} [LinearOrder A] [DecidableEq B] [Fintype A] [Fintype B]

noncomputable def Successors (ok : Assignment A B → Move A B → Prop) (S : Finset A)
    (x : Assignment A B) : Finset (Assignment A B) := by
  classical
  exact ((S.product (Finset.univ : Finset B)).filter (ok x)).image (applyMove x)

theorem mem_successors (ok : Assignment A B → Move A B → Prop) (S : Finset A)
    (x y : Assignment A B) :
    y∈Successors ok S x ↔ ∃ m : Move A B, m.1∈S ∧ ok x m ∧ applyMove x m=y := by
  classical
  simp [Successors,Finset.mem_image,Finset.mem_filter,Finset.mem_product,and_assoc]

noncomputable def ReachLayer (ok : Assignment A B → Move A B → Prop) (S : Finset A)
    (x : Assignment A B) : ℕ → Finset (Assignment A B)
  | 0 => {x}
  | d+1 => by
    classical
    exact ReachLayer ok S x d∪(ReachLayer ok S x d).biUnion (Successors ok S)

theorem list_last_split {T : Type*} {l : List T} (h : l≠[]) : ∃ r m, l=r++[m] := by
  induction l using List.reverseRecOn with
  | nil => exact (h rfl).elim
  | append_singleton l m _ => exact ⟨l,m,rfl⟩

theorem layer_exact (ok : Assignment A B → Move A B → Prop) (S : Finset A)
    (x y : Assignment A B) (d : ℕ) :
    y∈ReachLayer ok S x d ↔
      ∃ l : List (Move A B), l.length ≤ d ∧ support l⊆S ∧ LegalPath ok x l ∧ endState x l=y := by
  classical
  induction d generalizing y with
  | zero =>
    constructor
    · intro h
      have he : y=x := by simpa [ReachLayer] using h
      exact ⟨[],by simp,by simp [support],trivial,he.symm⟩
    · rintro ⟨l,hl,hs,hlegal,he⟩
      have hn : l=[] := List.length_eq_zero_iff.mp (by omega)
      subst l
      simpa [ReachLayer,endState,eq_comm] using he
  | succ d ih =>
    rw [ReachLayer,Finset.mem_union,Finset.mem_biUnion]
    constructor
    · rintro (h|⟨z,hz,hnext⟩)
      · obtain ⟨l,hl,hs,hlegal,he⟩ := (ih y).mp h
        exact ⟨l,by omega,hs,hlegal,he⟩
      · obtain ⟨m,hm,hok,hmend⟩ := (mem_successors ok S z y).mp hnext
        obtain ⟨l,hl,hs,hlegal,he⟩ := (ih z).mp hz
        refine ⟨l++[m],by simp; omega,?_,?_,?_⟩
        · rw [support_append,support_single]
          exact Finset.union_subset hs (Finset.singleton_subset_iff.mpr hm)
        · apply (legalPath_append x l [m]).2
          exact ⟨hlegal,by rw [he]; exact ⟨hok,trivial⟩⟩
        · rw [endState_append,he]
          exact hmend
    · rintro ⟨l,hl,hs,hlegal,he⟩
      by_cases hsmall : l.length ≤ d
      · exact Or.inl ((ih y).mpr ⟨l,hsmall,hs,hlegal,he⟩)
      · have hne : l≠[] := fun h => by rw [h] at hsmall; simp at hsmall
        obtain ⟨r,m,rfl⟩ := list_last_split hne
        have hr : r.length ≤ d := by simp at hl; omega
        rw [support_append,support_single] at hs
        have hpre := (legalPath_append x r [m]).mp hlegal
        have hsub : support r⊆S := (Finset.subset_union_left).trans hs
        have hm : m.1∈S := hs (Finset.mem_union_right _ (Finset.mem_singleton_self _))
        have hz : endState x r∈ReachLayer ok S x d :=
          (ih (endState x r)).mpr ⟨r,hr,hsub,hpre.1,rfl⟩
        refine Or.inr ⟨endState x r,hz,(mem_successors ok S _ y).mpr ⟨m,hm,hpre.2.1,?_⟩⟩
        rw [endState_append] at he
        exact he

def LayerTest (N : A → Finset A) (D : ℕ)
    (ok : Assignment A B → Move A B → Prop) (x : Assignment A B) (d : ℕ) : Prop :=
  (InitialRoots ok x).card ≤ (D+1)*d ∧
    ∃ S∈Supports N (InitialRoots ok x) d,
      ∃ y∈ReachLayer ok S x d, LocalOptimum ok y

theorem layer_test_equiv (N : A → Finset A) (D : ℕ)
    (ok : Assignment A B → Move A B → Prop) (x : Assignment A B) (d : ℕ) :
    LayerTest N D ok x d ↔ DepthTest N D ok x d := by
  constructor
  · rintro ⟨hr,S,hS,y,hy,hopt⟩
    obtain ⟨l,hl,hs,hlegal,he⟩ := (layer_exact ok S x y d).mp hy
    exact ⟨hr,S,hS,l,hl,hs,hlegal,by rwa [he]⟩
  · rintro ⟨hr,S,hS,l,hl,hs,hlegal,hopt⟩
    exact ⟨hr,S,hS,endState x l,(layer_exact ok S x _ d).mpr ⟨l,hl,hs,hlegal,rfl⟩,hopt⟩

theorem layer_test_exact (N : A → Finset A) (hN : SymmetricN N) (D : ℕ)
    (hD : ∀ a,(N a).card ≤ D) (ok : Assignment A B → Move A B → Prop)
    (hlocal : LocalDependency N ok) (x : Assignment A B) (d : ℕ) :
    LayerTest N D ok x d ↔ DepthFeasible ok x d :=
  (layer_test_equiv N D ok x d).trans (depth_test_exact N hN D hD ok hlocal x d)

theorem layer_states_bound (dom : A → Finset B) (F : Assignment A B → ℚ)
    (x : Assignment A B) (hx : Feasible dom x) (S : Finset A) (d q : ℕ)
    (hq : ∀ a,(dom a).card ≤ q) :
    (ReachLayer (Improving dom F) S x d).card ≤ q^S.card := by
  classical
  let L := ReachLayer (Improving dom F) S x d
  let f : L → Restricted dom x S := fun y => ⟨y.val,by
    obtain ⟨l,hl,hs,hlegal,he⟩ := (layer_exact (Improving dom F) S x y.val d).mp y.property
    constructor
    · rw [← he]
      exact improving_path_feasible dom F x l hx hlegal
    · intro a ha
      rw [← he]
      exact endState_unchanged x l a (fun h => ha (hs h))⟩
  have hf : Function.Injective f := by
    intro a b he
    apply Subtype.ext
    have hh := congrArg (fun z : Restricted dom x S => z.val) he
    exact hh
  have hh := Fintype.card_le_of_injective f hf
  have hb := restricted_state_bound dom x hx S q hq
  have hc : L.card ≤ Fintype.card (Restricted dom x S) := by simpa using hh
  exact hc.trans hb

theorem nearest_layer_depth (N : A → Finset A) (hN : SymmetricN N) (D : ℕ)
    (hD : ∀ a,(N a).card ≤ D) (dom : A → Finset B) (F : Assignment A B → ℚ)
    (hlocal : LocalDependency N (Improving dom F)) (x : Assignment A B) (hx : Feasible dom x)
    (q : ℕ) (hq : ∀ a,(dom a).card ≤ q) :
    ∃ ell : ℕ, LayerTest N D (Improving dom F) x ell ∧
      (∀ d < ell,¬LayerTest N D (Improving dom F) x d) ∧
      (Supports N (InitialRoots (Improving dom F) x) ell).length ≤ Nat.choose ((2*D+2)*ell) ell ∧
      ∀ S∈Supports N (InitialRoots (Improving dom F) x) ell,
        (ReachLayer (Improving dom F) S x ell).card ≤ q^S.card := by
  obtain ⟨ell,htest,hmin,hbound⟩ := nearest_depth_complete N hN D hD dom F hlocal x
  exact ⟨ell,(layer_test_equiv N D _ x ell).2 htest,
    fun d hd h => hmin d hd ((layer_test_equiv N D _ x d).1 h),hbound,
    fun S _ => layer_states_bound dom F x hx S ell q hq⟩

#print axioms mem_successors
#print axioms list_last_split
#print axioms layer_exact
#print axioms layer_test_equiv
#print axioms layer_test_exact
#print axioms layer_states_bound
#print axioms nearest_layer_depth

end PivotSupport
