import Sorting.DiamondReconstruct
namespace Sorting
variable {I : Type*} [Fintype I] [DecidableEq I]
set_option linter.unusedSectionVars false

theorem diamond_subset_closed_of_mem (F S : Layer I) (hn : noRepeat F S) {i j : I} (hal : aligned F S i j)
    (U : Set I) (hF : closed F U) (hS : closed S U) {x : I} (hx : x∈diamond S i j) (h : x∈U) :
    diamond S i j⊆U := by
  have hi1 : S.lowOut i∈diamond S i j := Or.inl (S.lowOut_mem i)
  have hi2 : S.highOut i∈diamond S i j := Or.inl (S.highOut_mem i)
  have hj1 : S.lowOut j∈diamond S i j := Or.inr (S.lowOut_mem j)
  have hj2 : S.highOut j∈diamond S i j := Or.inr (S.highOut_mem j)
  have e1 := (diamond_five_exact F S hn hal hi1 hi2).2 (Or.inl ⟨rfl,rfl⟩)
  have e2 := (diamond_five_exact F S hn hal hi1 hj1).2 (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl,rfl⟩))))
  have e3 := (diamond_five_exact F S hn hal hi1 hj2).2 (Or.inr (Or.inr (Or.inl ⟨rfl,rfl⟩)))
  have h1 := strict_closed F S hn U hF hS e1
  have h2 := strict_closed F S hn U hF hS e2
  have h3 := strict_closed F S hn U hF hS e3
  have lr : S.lowOut i∈U := by
    rcases hx with hx|hx
    · rcases (S.block_reps i x).1 hx with rfl|rfl
      · exact h
      · exact h1.2 h
    · rcases (S.block_reps j x).1 hx with rfl|rfl
      · exact h2.2 h
      · exact h3.2 h
  intro y hy
  rcases hy with hy|hy
  · rcases (S.block_reps i y).1 hy with rfl|rfl
    · exact lr
    · exact h1.1 lr
  · rcases (S.block_reps j y).1 hy with rfl|rfl
    · exact h2.1 lr
    · exact h3.1 lr

theorem diamonds_overlap_equal (F S : Layer I) (hn : noRepeat F S) {i j a b x : I}
    (ha : aligned F S i j) (hb : aligned F S a b)
    (hx : x∈diamond S i j) (hy : x∈diamond S a b) : diamond S i j=diamond S a b :=
  Set.Subset.antisymm
    (diamond_subset_closed_of_mem F S hn ha _ (diamond_closed_first F S hb) (diamond_closed_second S a b) hx hy)
    (diamond_subset_closed_of_mem F S hn hb _ (diamond_closed_first F S ha) (diamond_closed_second S i j) hy hx)

def portion (F S : Layer I) (x : I) : Set I :=
  {y | (∃ i j, aligned F S i j ∧ x∈diamond S i j∧y∈diamond S i j) ∨
    (x∉diamondVertices F S ∧ y∉diamondVertices F S)}

theorem portion_diamond (F S : Layer I) (hn : noRepeat F S) {x i j : I}
    (hal : aligned F S i j) (hx : x∈diamond S i j) : portion F S x=diamond S i j := by
  ext y
  constructor
  · rintro (⟨a,b,ha,hx',hy⟩|⟨hh,_⟩)
    · rwa [diamonds_overlap_equal F S hn ha hal hx' hx] at hy
    · exact (hh ⟨i,j,hal,hx⟩).elim
  · intro hy;exact Or.inl ⟨i,j,hal,hx,hy⟩

theorem portion_residual (F S : Layer I) {x : I} (hx : x∉diamondVertices F S) :
    portion F S x=(diamondVertices F S)ᶜ := by
  ext y
  constructor
  · rintro (⟨i,j,ha,hx',hy⟩|⟨_,h⟩)
    · exact (hx ⟨i,j,ha,hx'⟩).elim
    · exact h
  · intro hy;exact Or.inr ⟨hx,hy⟩

theorem portion_mem_self (F S : Layer I) (x : I) : x∈portion F S x := by
  classical
  by_cases h : x∈diamondVertices F S
  · obtain ⟨i,j,ha,hx⟩ := h
    exact Or.inl ⟨i,j,ha,hx,hx⟩
  · exact Or.inr ⟨h,h⟩

theorem portion_eq (F S : Layer I) (hn : noRepeat F S) {x y : I} (h : y∈portion F S x) :
    portion F S x=portion F S y := by
  rcases h with ⟨i,j,ha,hx,hy⟩|⟨hx,hy⟩
  · rw [portion_diamond F S hn ha hx,portion_diamond F S hn ha hy]
  · rw [portion_residual F S hx,portion_residual F S hy]

def portionSetoid (F S : Layer I) : Setoid I where
  r x y := portion F S x=portion F S y
  iseqv := ⟨fun _=>rfl,Eq.symm,Eq.trans⟩

noncomputable def portionRep (F S : Layer I) (x : I) : I :=
  (Quotient.mk (portionSetoid F S) x).out

theorem portionRep_eq (F S : Layer I) (x : I) : portion F S (portionRep F S x)=portion F S x :=
  Quotient.mk_out (s:=portionSetoid F S) x

theorem portionRep_mem (F S : Layer I) (x : I) : x∈portion F S (portionRep F S x) := by
  rw [portionRep_eq];exact portion_mem_self F S x

theorem portionRep_congr (F S : Layer I) (hn : noRepeat F S) {x y : I} (h : y∈portion F S (portionRep F S x)) :
    portionRep F S x=portionRep F S y := by
  have he := portion_eq F S hn h
  unfold portionRep
  rw [Quotient.sound (s:=portionSetoid F S) ((portionRep_eq F S x).symm.trans he)]

structure LocalNetworkEquiv (F S G T : Layer I) (U : Set I) where
  map : I≃I
  mem : ∀ i∈U,map i∈U
  invMem : ∀ i∈U,map.symm i∈U
  first : ∀ i∈U,map (F.mate i)=G.mate (map i)
  second : ∀ i∈U,map (S.mate i)=T.mate (map i)
  low : ∀ i∈U,F.mate i≠i→F.low i=G.low (map i)

noncomputable def extend_local (F S G T : Layer I) (U : Set I)
    (hF : closed F U) (hS : closed S U) (hG : closed G U) (hT : closed T U)
    (e : U≃U)
    (heF : ∀ i,e ((F.restrict U hF).mate i)=(G.restrict U hG).mate (e i))
    (heS : ∀ i,e ((S.restrict U hS).mate i)=(T.restrict U hT).mate (e i))
    (heL : ∀ i,(F.restrict U hF).mate i≠i→(F.restrict U hF).low i=(G.restrict U hG).low (e i)) :
    LocalNetworkEquiv F S G T U := by
  classical
  let f : Equiv.Perm I := Equiv.Perm.ofSubtype e
  have hf (i : I) (hi : i∈U) : f i=(e ⟨i,hi⟩).val := Equiv.Perm.ofSubtype_apply_of_mem e hi
  have hf' (i : I) (hi : i∈U) : f.symm i=(e.symm ⟨i,hi⟩).val := by
    have h : f⁻¹=Equiv.Perm.ofSubtype e⁻¹ := (map_inv Equiv.Perm.ofSubtype e).symm
    change f⁻¹ i=_
    rw [h]
    exact Equiv.Perm.ofSubtype_apply_of_mem e⁻¹ hi
  refine ⟨f,?_,?_,?_,?_,?_⟩
  · intro i hi;rw [hf i hi];exact (e ⟨i,hi⟩).property
  · intro i hi;rw [hf' i hi];exact (e.symm ⟨i,hi⟩).property
  · intro i hi;rw [hf i hi,hf _ (hF i hi)];exact congrArg Subtype.val (heF ⟨i,hi⟩)
  · intro i hi;rw [hf i hi,hf _ (hS i hi)];exact congrArg Subtype.val (heS ⟨i,hi⟩)
  · intro i hi h;rw [hf i hi];exact heL ⟨i,hi⟩ (fun he => h (congrArg Subtype.val he))

theorem portion_local (F S G T : Layer I) (hC : Structural F S) (hD : Structural G T)
    (hincl : ∀ a b,strict G T a b→strict F S a b) (x : I) :
    Nonempty (LocalNetworkEquiv F S G T (portion F S x)) := by
  classical
  have hr := saturated_implication_relation_antichain F S G T hC hD hincl
  have hEq := diamonds_equal F S G T hC hD hincl
  by_cases hx : x∈diamondVertices F S
  · obtain ⟨i,j,hal,hx⟩ := hx
    rw [portion_diamond F S hC.noRepeat hal hx]
    let U := diamond S i j
    letI : Fintype U := Fintype.ofFinite _
    have hF : closed F U := diamond_closed_first F S hal
    have hS : closed S U := diamond_closed_second S i j
    obtain ⟨a,b,ha,hU⟩ := C_diamond_D_diamond F S G T hC hD hincl hal
    have hG : closed G U := by change closed G (diamond S i j); rw [←hU];exact diamond_closed_first G T ha
    have hT : closed T U := by change closed T (diamond S i j); rw [←hU];exact diamond_closed_second T a b
    have hi : i∈U := Or.inl ((S.mem_block i i).2 (Or.inl rfl))
    have hj : j∈U := Or.inr ((S.mem_block j j).2 (Or.inl rfl))
    have ha' : a∈U := by change a∈diamond S i j; rw [←hU]; exact Or.inl ((T.mem_block a a).2 (Or.inl rfl))
    have hb' : b∈U := by change b∈diamond S i j; rw [←hU]; exact Or.inr ((T.mem_block b b).2 (Or.inl rfl))
    have hc : Fintype.card U=4 := by
      have he : (↑(diamondFin S i j):Set I)=U := diamond_cast S i j
      exact (Fintype.card_congr (Equiv.setCongr he.symm)).trans ((card_set_finset _).trans (diamond_card F S hC.noRepeat hal))
    obtain ⟨e,heF,heS,heL⟩ := diamond_four_equiv (F.restrict U hF) (S.restrict U hS)
      (G.restrict U hG) (T.restrict U hT) (restrict_noRepeat F S U hF hS hC.noRepeat)
      (restrict_noRepeat G T U hG hT hD.noRepeat) hc
      ((restrict_aligned F S U hF hS ⟨i,hi⟩ ⟨j,hj⟩).2 hal)
      ((restrict_aligned G T U hG hT ⟨a,ha'⟩ ⟨b,hb'⟩).2 ha)
    exact ⟨extend_local F S G T U hF hS hG hT e heF heS heL⟩
  · rw [portion_residual F S hx,←residual_set F S]
    let U := residual F S
    have hu : U=residual G T := by ext x; rw [residual_iff,residual_iff,hEq]
    have hF : closed F (↑U:Set I) := by rw [residual_set];exact closed_compl F _ (diamondVertices_closed_first F S)
    have hS : closed S (↑U:Set I) := by rw [residual_set];exact closed_compl S _ (diamondVertices_closed_second F S)
    have hG : closed G (↑U:Set I) := by rw [hu,residual_set];exact closed_compl G _ (diamondVertices_closed_first G T)
    have hT : closed T (↑U:Set I) := by rw [hu,residual_set];exact closed_compl T _ (diamondVertices_closed_second G T)
    have hC' := restrict_residual_structural F S hC U rfl hF hS
    have hD' := restrict_residual_structural G T hD U hu hG hT
    have he : ∀ a b, strict (F.restrict (↑U:Set I) hF) (S.restrict (↑U:Set I) hS) a b ↔
        strict (G.restrict (↑U:Set I) hG) (T.restrict (↑U:Set I) hT) a b := by
      intro a b;rw [restrict_strict,restrict_strict,hr]
    obtain ⟨e,heF,heS,heL⟩ := reconstruct_nodiamond _ _ _ _ hC'.noRepeat hC'.noAligned hD'.noRepeat hD'.noAligned hC'.maximalFirst hD'.maximalFirst he
    exact ⟨extend_local F S G T (↑U:Set I) hF hS hG hT e heF heS heL⟩

theorem saturated_network_equivalence (F S G T : Layer I) (hC : Structural F S) (hD : Structural G T)
    (hincl : ∀ a b,strict G T a b→strict F S a b) : NetworkEquiv F S G T := by
  classical
  let f (i : I) := Classical.choice (portion_local F S G T hC hD hincl i)
  let g (i : I) := (f (portionRep F S i)).map i
  let inv (i : I) := (f (portionRep F S i)).map.symm i
  have hg (i : I) : portionRep F S (g i)=portionRep F S i :=
    (portionRep_congr F S hC.noRepeat ((f _).mem i (portionRep_mem F S i))).symm
  have hi (i : I) : portionRep F S (inv i)=portionRep F S i :=
    (portionRep_congr F S hC.noRepeat ((f _).invMem i (portionRep_mem F S i))).symm
  let e : I≃I := ⟨g,inv,by intro i; unfold inv g; rw [hg]; exact Equiv.symm_apply_apply _ _,by intro i; unfold g inv;rw [hi];exact Equiv.apply_symm_apply _ _⟩
  have hmemF (i : I) : F.mate i∈portion F S (portionRep F S i) := by
    have hm := portionRep_mem F S i
    rcases hm with ⟨a,b,ha,hrep,hi⟩|⟨hrep,hi⟩
    · exact Or.inl ⟨a,b,ha,hrep,diamond_closed_first F S ha i hi⟩
    · exact Or.inr ⟨hrep,closed_compl F _ (diamondVertices_closed_first F S) i hi⟩
  have hmemS (i : I) : S.mate i∈portion F S (portionRep F S i) := by
    have hm := portionRep_mem F S i
    rcases hm with ⟨a,b,ha,hrep,hi⟩|⟨hrep,hi⟩
    · exact Or.inl ⟨a,b,ha,hrep,diamond_closed_second S a b i hi⟩
    · exact Or.inr ⟨hrep,closed_compl S _ (diamondVertices_closed_second F S) i hi⟩
  refine ⟨e,?_,?_,?_⟩
  · intro i
    change g (F.mate i)=G.mate (g i)
    unfold g
    rw [←portionRep_congr F S hC.noRepeat (hmemF i)]
    exact (f _).first i (portionRep_mem F S i)
  · intro i
    change g (S.mate i)=T.mate (g i)
    unfold g
    rw [←portionRep_congr F S hC.noRepeat (hmemS i)]
    exact (f _).second i (portionRep_mem F S i)
  · intro i hi
    exact (f _).low i (portionRep_mem F S i) hi

theorem saturated_boolean_subsumption_antichain (F S G T : Layer I) (hC : Structural F S) (hD : Structural G T)
    (h : outputSet F S⊆outputSet G T) : NetworkEquiv F S G T :=
  saturated_network_equivalence F S G T hC hD (output_inclusion_implication F S G T h)
end Sorting

#print axioms Sorting.diamond_subset_closed_of_mem
#print axioms Sorting.diamonds_overlap_equal
#print axioms Sorting.portion
#print axioms Sorting.portion_diamond
#print axioms Sorting.portion_residual
#print axioms Sorting.portion_mem_self
#print axioms Sorting.portion_eq
#print axioms Sorting.portionSetoid
#print axioms Sorting.portionRep
#print axioms Sorting.portionRep_eq
#print axioms Sorting.portionRep_mem
#print axioms Sorting.portionRep_congr
#print axioms Sorting.LocalNetworkEquiv
#print axioms Sorting.extend_local
#print axioms Sorting.portion_local
#print axioms Sorting.saturated_network_equivalence
#print axioms Sorting.saturated_boolean_subsumption_antichain
