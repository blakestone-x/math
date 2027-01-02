import CompleteGraph
namespace DegreeParity.AllStars
noncomputable section
open scoped BigOperators
open Classical
variable {W : Type*} [Fintype W] [DecidableEq W] [LinearOrder W]
abbrev Side (X : Finset W) := {w : W // w∈X}
abbrev Rest (X : Finset W) := {w : W // w∉X}
def partitionEquiv (X : Finset W) : Side X⊕Rest X ≃ W := Equiv.sumCompl (fun w=>w∈X)
def origNeighbors (G : SimpleGraph W) (X : Finset W) (s : Side X) : Finset (Rest X) :=
  Finset.univ.filter (fun r=>G.Adj s.val r.val)
def origRest (G : SimpleGraph W) (X : Finset W) : SimpleGraph (Rest X) :=
  G.comap Subtype.val
def IndependentSide (G : SimpleGraph W) (X : Finset W) : Prop :=
  ∀ u∈X,∀v∈X,¬G.Adj u v

omit [LinearOrder W] in
theorem host_repr (G : SimpleGraph W) (X : Finset W) (hX : IndependentSide G X) :
    graphOf (origNeighbors G X) (origRest G X)=G.comap (partitionEquiv X) := by
  ext x y
  cases x <;> cases y
  · rename_i u v
    exact iff_of_false id (hX u.val u.property v.val v.property)
  · simp [graphOf,origNeighbors,partitionEquiv]
  · rw [SimpleGraph.comap_adj, G.adj_comm]
    simp [graphOf,origNeighbors,partitionEquiv]
  · rfl

omit [LinearOrder W] in
theorem orig_neighbors_degree (G : SimpleGraph W) (X : Finset W) (hX : IndependentSide G X) (s : Side X) :
    (origNeighbors G X s).card=G.degree s.val := by
  rw [←SimpleGraph.card_neighborFinset_eq_degree]
  apply Finset.card_bij (fun r _=>r.val)
  · intro r hr
    exact (SimpleGraph.mem_neighborFinset G _ _).mpr (Finset.mem_filter.mp hr).2
  · intro u hu v hv h
    exact Subtype.ext h
  · intro w hw
    have hw' := (SimpleGraph.mem_neighborFinset G _ _).mp hw
    have hnot : w∉X := fun h=>hX s.val s.property w h hw'
    exact ⟨⟨w,hnot⟩,Finset.mem_filter.mpr ⟨Finset.mem_univ _,hw'⟩,rfl⟩

theorem degree_comap_equiv {A B : Type*} [Fintype A] [Fintype B] (e : A≃B) (G : SimpleGraph B) (a : A) :
    (G.comap e).degree a=G.degree (e a) := by
  rw [←SimpleGraph.card_neighborFinset_eq_degree,←SimpleGraph.card_neighborFinset_eq_degree]
  apply Finset.card_bij (fun b _=>e b)
  · intro b hb
    exact (SimpleGraph.mem_neighborFinset G _ _).mpr ((SimpleGraph.mem_neighborFinset (G.comap e) a b).mp hb)
  · intro u hu v hv h
    exact e.injective h
  · intro b hb
    refine ⟨e.symm b,(SimpleGraph.mem_neighborFinset _ _ _).mpr ?_,e.apply_symm_apply b⟩
    change G.Adj (e a) (e (e.symm b))
    rw [e.apply_symm_apply]
    exact (SimpleGraph.mem_neighborFinset G _ _).mp hb

def comapIsoEquiv {A B : Type*} (e : A≃B) (G : SimpleGraph B) : G.comap e ≃g G :=
  { toEquiv:=e
    map_rel_iff' := by intros; rfl }

theorem comapEquiv_inj {A B : Type*} (e : A≃B) : Function.Injective (fun G : SimpleGraph B=>G.comap e) := by
  intro G H h
  ext u v
  have he := congrArg (fun T : SimpleGraph A=>T.Adj (e.symm u) (e.symm v)) h
  simpa using he

theorem comapEquiv_round {A B : Type*} (e : A≃B) (G : SimpleGraph A) : (G.comap e.symm).comap e=G := by
  ext u v
  simp

def OrigGood (G : SimpleGraph W) (X : Finset W) (D : W→Finset ℕ) :=
  {T : SimpleGraph W // T≤G ∧ T.IsTree ∧ ∀x∈X,T.degree x∈D x}

def toTyped (G : SimpleGraph W) (X : Finset W) (D : W→Finset ℕ) (hX : IndependentSide G X)
    (T : OrigGood G X D) : GoodTrees (origNeighbors G X) (fun s=>D s.val) (origRest G X) := by
  refine ⟨T.val.comap (partitionEquiv X),?_,?_,?_⟩
  · rw [host_repr G X hX]
    exact fun _ _ h=>T.property.1 h
  · exact (SimpleGraph.Iso.isTree_iff (comapIsoEquiv (partitionEquiv X) T.val)).mpr T.property.2.1
  · intro s
    have hh := degree_comap_equiv (partitionEquiv X) T.val (Sum.inl s)
    have he := congrArg (fun n : ℕ=> n∈D s.val) hh
    have hm := T.property.2.2 s.val s.property
    apply (Iff.of_eq ?_).mpr hm
    convert he using 2

omit [LinearOrder W] in
theorem toTyped_inj (G : SimpleGraph W) (X : Finset W) (D : W→Finset ℕ) (hX : IndependentSide G X) :
    Function.Injective (toTyped G X D hX) := by
  intro T U h
  apply Subtype.ext
  exact comapEquiv_inj (partitionEquiv X) (congrArg Subtype.val h)

omit [LinearOrder W] in
theorem toTyped_surj (G : SimpleGraph W) (X : Finset W) (D : W→Finset ℕ) (hX : IndependentSide G X) :
    Function.Surjective (toTyped G X D hX) := by
  intro U
  let e := partitionEquiv X
  have hle : U.val≤G.comap e := by rw [←host_repr G X hX]; exact U.property.1
  let T := U.val.comap e.symm
  have hT : T≤G := by
    intro u v h
    have hh := hle h
    simpa [T,e] using hh
  have htree : T.IsTree := (SimpleGraph.Iso.isTree_iff (comapIsoEquiv e.symm U.val)).mpr U.property.2.1
  have hdegrees : ∀x∈X,T.degree x∈D x := by
    intro x hx
    change (U.val.comap e.symm).degree x∈D x
    rw [degree_comap_equiv]
    have he : e.symm x=Sum.inl ⟨x,hx⟩ := Equiv.sumCompl_symm_apply_of_pos hx
    rw [he]
    exact U.property.2.2 ⟨x,hx⟩
  refine ⟨⟨T,hT,htree,hdegrees⟩,?_⟩
  apply Subtype.ext
  exact comapEquiv_round e U.val

omit [LinearOrder W] in
theorem orig_count_typed (G : SimpleGraph W) (X : Finset W) (D : W→Finset ℕ) (hX : IndependentSide G X) :
    Nat.card (OrigGood G X D)=Nat.card (GoodTrees (origNeighbors G X) (fun s=>D s.val) (origRest G X)) :=
  Nat.card_congr (Equiv.ofBijective _ ⟨toTyped_inj G X D hX,toTyped_surj G X D hX⟩)

end
end DegreeParity.AllStars

namespace DegreeParity.AllStars
noncomputable section
open scoped BigOperators
open Classical
variable {W : Type*} [Fintype W] [DecidableEq W] [LinearOrder W]
theorem original_full_parity_determinants (G : SimpleGraph W) (X : Finset W) (D : W→Finset ℕ)
    (hX : IndependentSide G X) (hdeg : ∀s∈X,G.degree s≤4) (r : Rest X) :
    (Nat.card (OrigGood G X D):ZMod 2)=0 ∨
      ∃ (M : List (V (RootCoord r))) (Q : List (V (RootCoord r)×V (RootCoord r))),
      M.length≤3*X.card ∧ Q.length≤X.card ∧
      (Nat.card (OrigGood G X D):ZMod 2)=
        (factorState M (restList (origRest G X) r) Q false).detValue+
        (factorState M (restList (origRest G X) r) Q true).detValue := by
  letI : LinearOrder (Side X⊕Rest X) := LinearOrder.lift' (partitionEquiv X) (partitionEquiv X).injective
  rw [orig_count_typed G X D hX]
  have hN : ∀s : Side X,(origNeighbors G X s).card≤4 := by
    intro s
    rw [orig_neighbors_degree G X hX]
    exact hdeg s.val s.property
  simpa only [Fintype.card_coe] using full_graph_parity_determinants
    (origNeighbors G X) (fun s=>D s.val) (origRest G X) r hN

end
end DegreeParity.AllStars

namespace DegreeParity.AllStars
noncomputable section
open scoped BigOperators
open Classical
variable {W : Type*} [Fintype W] [DecidableEq W] [LinearOrder W]

omit [DecidableEq W] [LinearOrder W] in
theorem bot_tree_iff_card_one : (⊥ : SimpleGraph W).IsTree ↔ Fintype.card W=1 := by
  constructor
  · intro h
    have hh := (SimpleGraph.isTree_iff_connected_and_card.mp h).2
    simpa [Nat.card_eq_fintype_card] using hh.symm
  · intro h
    letI : Nonempty W := Fintype.card_pos_iff.mp (by omega)
    letI : Subsingleton W := Fintype.card_le_one_iff_subsingleton.mp (by omega)
    exact SimpleGraph.IsTree.of_subsingleton

omit [Fintype W] [DecidableEq W] [LinearOrder W] in
theorem bot_degree_any (x : W) [Fintype ((⊥ : SimpleGraph W).neighborSet x)] :
    (⊥ : SimpleGraph W).degree x=0 := by
  rw [←SimpleGraph.card_neighborFinset_eq_degree]
  apply Finset.card_eq_zero.mpr
  ext y
  simp [SimpleGraph.mem_neighborFinset]

omit [LinearOrder W] in
theorem original_no_rest_count (G : SimpleGraph W) (X : Finset W) (D : W→Finset ℕ)
    (hX : IndependentSide G X) (hall : ∀w,w∈X) :
    Nat.card (OrigGood G X D)=if Fintype.card W=1 ∧ (∀x∈X,0∈D x) then 1 else 0 := by
  have hb : G=⊥ := by
    apply bot_unique
    intro u v h
    exact hX u (hall u) v (hall v) h
  have hbot : ∀T : OrigGood G X D,T.val=⊥ := by
    intro T
    exact bot_unique (hb ▸ T.property.1)
  by_cases h : Fintype.card W=1 ∧ (∀x∈X,0∈D x)
  · rw [if_pos h]
    let T : OrigGood G X D := ⟨⊥,bot_le,bot_tree_iff_card_one.mpr h.1,by simpa [bot_degree_any] using h.2⟩
    letI : Unique (OrigGood G X D) := ⟨⟨T⟩,fun U=>Subtype.ext (hbot U)⟩
    exact Nat.card_unique
  · rw [if_neg h]
    letI : IsEmpty (OrigGood G X D) := ⟨fun T=>by
      obtain ⟨H,hHG,hHT,hHD⟩ := T
      have hH : H=⊥ := bot_unique (hb ▸ hHG)
      subst H
      exact h ⟨bot_tree_iff_card_one.mp hHT,by simpa [bot_degree_any] using hHD⟩⟩
    exact Nat.card_of_isEmpty

end
end DegreeParity.AllStars

#print axioms DegreeParity.AllStars.host_repr
#print axioms DegreeParity.AllStars.orig_neighbors_degree
#print axioms DegreeParity.AllStars.degree_comap_equiv
#print axioms DegreeParity.AllStars.comapEquiv_inj
#print axioms DegreeParity.AllStars.comapEquiv_round
#print axioms DegreeParity.AllStars.toTyped_inj
#print axioms DegreeParity.AllStars.toTyped_surj
#print axioms DegreeParity.AllStars.orig_count_typed
#print axioms DegreeParity.AllStars.original_full_parity_determinants
#print axioms DegreeParity.AllStars.bot_tree_iff_card_one
#print axioms DegreeParity.AllStars.bot_degree_any
#print axioms DegreeParity.AllStars.original_no_rest_count
