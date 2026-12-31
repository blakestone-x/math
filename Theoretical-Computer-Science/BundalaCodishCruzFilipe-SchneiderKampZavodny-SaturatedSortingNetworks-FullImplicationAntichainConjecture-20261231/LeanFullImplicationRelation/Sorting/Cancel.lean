import Sorting.FourBlock
namespace Sorting
variable {I : Type*} [Fintype I] [DecidableEq I]

theorem perfect_src_count (F S : Layer I) (hS : S.free.card=0) :
    (srcSet F S).card=S.edgeSet.card := by
  have hset : srcSet F S=S.pairedLow := by
    ext i
    rw [mem_srcSet,S.mem_pairedLow]
    have h := free_card_zero S hS i
    simp [src,h]
  rw [hset,S.edge_card]
theorem perfect_snk_count (F S : Layer I) (hS : S.free.card=0) :
    (snkSet F S).card=S.edgeSet.card := by
  have hset : snkSet F S=S.pairedHigh := by
    ext i
    rw [mem_snkSet,S.mem_pairedHigh]
    have h := free_card_zero S hS i
    simp [snk,h]
  rw [hset,S.high_card,S.edge_card]

theorem four_opposite_complete (F S : Layer I) (hn : noRepeat F S) (ha : noAligned F S)
    (hF : F.free.card=0) (hS : S.free.card=0) (hI : Fintype.card I=4) :
    (srcSet F S).card=2 ∧ (snkSet F S).card=2 ∧
    strictSet F S=(srcSet F S).product (snkSet F S) := by
  have hf := F.edge_card_formula
  have hs := S.edge_card_formula
  have hc := strictSet_card F S hn ha
  have hl := perfect_src_count F S hS
  have hh := perfect_snk_count F S hS
  refine ⟨by omega,by omega,?_⟩
  have hsub : strictSet F S⊆(srcSet F S).product (snkSet F S) := by
    intro a ha'
    have hh := strict_types F S hn ha ((mem_strictSet F S a).1 ha')
    exact Finset.mem_product.mpr ⟨(mem_srcSet F S _).2 hh.1,(mem_snkSet F S _).2 hh.2⟩
  apply Finset.eq_of_subset_of_card_le hsub
  change ((srcSet F S) ×ˢ (snkSet F S)).card ≤ _
  rw [Finset.card_product]
  have h2 : (srcSet F S).card=2 := by omega
  have h2' : (snkSet F S).card=2 := by omega
  rw [h2,h2']
  omega

omit [Fintype I] in
theorem diamond_unique_branch (F S : Layer I) (hn : noRepeat F S) {i j a b c : I}
    (hal : aligned F S i j) (ha : a∈diamond S i j) (hb : b∈diamond S i j) (hc : c∈diamond S i j)
    (h₁ : strict F S a b) (h₂ : strict F S a c) (hne : b≠c) : a=S.lowOut i := by
  have hh := S.low_high_distinct i hal.1
  have hhh := S.low_high_distinct j hal.2.1
  have hd := S.block_disjoint (aligned_disjoint F S hn hal)
  have hcross (x y : I) (hx : x∈S.block i) (hy : y∈S.block j) : x≠y :=
    fun h => Set.disjoint_left.mp hd hx (h.symm ▸ hy)
  have p := hcross _ _ (S.lowOut_mem i) (S.lowOut_mem j)
  have q := hcross _ _ (S.lowOut_mem i) (S.highOut_mem j)
  have r := hcross _ _ (S.highOut_mem i) (S.lowOut_mem j)
  have s := hcross _ _ (S.highOut_mem i) (S.highOut_mem j)
  have hf := (diamond_five_exact F S hn hal ha hb).1 h₁
  have hg := (diamond_five_exact F S hn hal ha hc).1 h₂
  unfold diamondFive at hf hg
  rcases hf with hf|hf|hf|hf|hf
  · exact hf.1
  · rcases hf with ⟨he,he'⟩
    rw [he] at hg
    simp [p.symm,r.symm] at hg
    exact (hne (he'.trans hg.symm)).elim
  · exact hf.1
  · exact hf.1
  · rcases hf with ⟨he,he'⟩
    rw [he] at hg
    simp [hh.symm,r] at hg
    exact (hne (he'.trans hg.symm)).elim

theorem C_diamond_D_diamond (F S G T : Layer I) (hC : Structural F S) (hD : Structural G T)
    (hincl : ∀ i j,strict G T i j→strict F S i j)
    {i j : I} (hal : aligned F S i j) :
    ∃ a b,aligned G T a b ∧ diamond T a b=diamond S i j := by
  classical
  let U := diamondFin S i j
  have hU : U.card=4 := diamond_card F S hC.noRepeat hal
  have he : (↑U:Set I)=diamond S i j := diamond_cast S i j
  have hF : closed F (↑U:Set I) := by rw [he];exact diamond_closed_first F S hal
  have hS : closed S (↑U:Set I) := by rw [he];exact diamond_closed_second S i j
  obtain ⟨hG,hT⟩ := closure_from_implication F S G T hC.noRepeat hD.noRepeat hincl _ hF hS
  let G' := G.restrict (↑U:Set I) hG
  let T' := T.restrict (↑U:Set I) hT
  have hGp : G'.free.card=0 := closed_four_first_perfect G hD.maximalFirst U hG hU
  have hTp : T'.free.card=0 := closed_four_second_perfect G T hD U hG hT hU
  have hn := restrict_noRepeat G T _ hG hT hD.noRepeat
  by_cases ha : ∃ a b,aligned G' T' a b
  · obtain ⟨a,b,ha⟩ := ha
    have ha' := (restrict_aligned G T _ hG hT a b).1 ha
    refine ⟨a.val,b.val,ha',?_⟩
    have hsub : diamondFin T a.val b.val⊆U := by
      intro x hx
      have hh := (mem_diamondFin T a.val b.val x).1 hx
      rcases hh with hh|hh
      · exact closed_block T (↑U:Set I) hT a.property hh
      · exact closed_block T (↑U:Set I) hT b.property hh
    have hc := diamond_card G T hD.noRepeat ha'
    have heq := Finset.eq_of_subset_of_card_le hsub (by omega)
    rw [←diamond_cast T a.val b.val,heq,he]
  · have hnA : noAligned G' T' := fun a b h => ha ⟨a,b,h⟩
    have hI : Fintype.card (↑U:Set I)=4 := (card_set_finset U).trans hU
    obtain ⟨hc₁,hc₂,hgraph⟩ := four_opposite_complete G' T' hn hnA hGp hTp hI
    have hsrc : ∃ a b : (↑U:Set I), a∈srcSet G' T' ∧ b∈srcSet G' T' ∧ a≠b := by
      by_contra! h
      have hc : (srcSet G' T').card≤1 := Finset.card_le_one.mpr (fun a ha b hb => h a b ha hb)
      omega
    have hsnk : ∃ c d : (↑U:Set I), c∈snkSet G' T' ∧ d∈snkSet G' T' ∧ c≠d := by
      by_contra! h
      have hc : (snkSet G' T').card≤1 := Finset.card_le_one.mpr (fun a ha b hb => h a b ha hb)
      omega
    obtain ⟨a,b,ha',hb',hab⟩ := hsrc
    obtain ⟨c,d,hc',hd',hcd⟩ := hsnk
    have hh (x y : (↑U:Set I)) (hx : x∈srcSet G' T') (hy : y∈snkSet G' T') : strict F S x.val y.val := by
      apply hincl
      apply (restrict_strict G T _ hG hT x y).1
      apply (mem_strictSet G' T' (x,y)).1
      rw [hgraph]
      exact Finset.mem_product.mpr ⟨hx,hy⟩
    have hmem (x : (↑U:Set I)) : x.val∈diamond S i j := by rw [←he];exact x.property
    have hcd' : c.val≠d.val := fun h => hcd (Subtype.ext h)
    have haEq := diamond_unique_branch F S hC.noRepeat hal (hmem a) (hmem c) (hmem d) (hh a c ha' hc') (hh a d ha' hd') hcd'
    have hbEq := diamond_unique_branch F S hC.noRepeat hal (hmem b) (hmem c) (hmem d) (hh b c hb' hc') (hh b d hb' hd') hcd'
    exact (hab (Subtype.ext (haEq.trans hbEq.symm))).elim

noncomputable def strictOn (F S : Layer I) (U : Finset I) : Finset (I×I) :=
  (strictSet F S).filter (fun a=>a.1∈U∧a.2∈U)

def diamondEdges (S : Layer I) (i j : I) : Finset (I×I) :=
  {(S.lowOut i,S.highOut i),(S.lowOut j,S.highOut j),(S.lowOut i,S.highOut j),
    (S.lowOut i,S.lowOut j),(S.highOut i,S.highOut j)}

omit [Fintype I] in
theorem diamond_edges_card (F S : Layer I) (hn : noRepeat F S) {i j : I} (ha : aligned F S i j) :
    (diamondEdges S i j).card=5 := by
  have hh := S.low_high_distinct i ha.1
  have hhh := S.low_high_distinct j ha.2.1
  have hd := S.block_disjoint (aligned_disjoint F S hn ha)
  have hcross (x y : I) (hx : x∈S.block i) (hy : y∈S.block j) : x≠y :=
    fun h => Set.disjoint_left.mp hd hx (h.symm ▸ hy)
  have p := hcross _ _ (S.lowOut_mem i) (S.lowOut_mem j)
  have q := hcross _ _ (S.lowOut_mem i) (S.highOut_mem j)
  have r := hcross _ _ (S.highOut_mem i) (S.lowOut_mem j)
  have s := hcross _ _ (S.highOut_mem i) (S.highOut_mem j)
  unfold diamondEdges
  rw [Finset.card_insert_of_notMem,Finset.card_insert_of_notMem,Finset.card_insert_of_notMem,
    Finset.card_insert_of_notMem,Finset.card_singleton] <;> simp [hh,hhh,hhh.symm,p,p.symm,r,r.symm,s]

theorem diamond_strictOn (F S : Layer I) (hn : noRepeat F S) {i j : I} (hal : aligned F S i j) :
    strictOn F S (diamondFin S i j)=diamondEdges S i j := by
  classical
  ext p
  rcases p with ⟨a,b⟩
  simp only [strictOn,Finset.mem_filter,mem_strictSet,mem_diamondFin]
  have he : (a,b)∈diamondEdges S i j ↔ diamondFive S i j a b := by
    simp [diamondEdges,diamondFive,Prod.ext_iff]
  rw [he]
  constructor
  · rintro ⟨hs,ha,hb⟩
    exact (diamond_five_exact F S hn hal ha hb).1 hs
  · intro h
    have ha : a∈diamond S i j := by
      rcases h with ⟨rfl,_⟩|⟨rfl,_⟩|⟨rfl,_⟩|⟨rfl,_⟩|⟨rfl,_⟩
      · exact Or.inl (S.lowOut_mem i)
      · exact Or.inr (S.lowOut_mem j)
      · exact Or.inl (S.lowOut_mem i)
      · exact Or.inl (S.lowOut_mem i)
      · exact Or.inl (S.highOut_mem i)
    have hb : b∈diamond S i j := by
      rcases h with ⟨_,rfl⟩|⟨_,rfl⟩|⟨_,rfl⟩|⟨_,rfl⟩|⟨_,rfl⟩
      · exact Or.inl (S.highOut_mem i)
      · exact Or.inr (S.highOut_mem j)
      · exact Or.inr (S.highOut_mem j)
      · exact Or.inr (S.lowOut_mem j)
      · exact Or.inr (S.highOut_mem j)
    exact ⟨(diamond_five_exact F S hn hal ha hb).2 h,ha,hb⟩

theorem diamond_cancel (F S G T : Layer I) (hC : Structural F S) (hD : Structural G T)
    (hincl : ∀ i j,strict G T i j→strict F S i j)
    {i j : I} (hal : aligned F S i j) {a b : I}
    (ha : a∈diamond S i j) (hb : b∈diamond S i j) :
    strict F S a b↔strict G T a b := by
  classical
  obtain ⟨u,v,huv,hEq⟩ := C_diamond_D_diamond F S G T hC hD hincl hal
  have hFin : diamondFin T u v=diamondFin S i j := by
    ext x
    rw [mem_diamondFin,mem_diamondFin,hEq]
  have hsub : strictOn G T (diamondFin S i j)⊆strictOn F S (diamondFin S i j) := by
    intro p hp
    simp only [strictOn,Finset.mem_filter,mem_strictSet] at hp ⊢
    exact ⟨hincl _ _ hp.1,hp.2⟩
  have hc : (strictOn F S (diamondFin S i j)).card=5 := by rw [diamond_strictOn F S hC.noRepeat hal,diamond_edges_card F S hC.noRepeat hal]
  have hd : (strictOn G T (diamondFin S i j)).card=5 := by rw [←hFin,diamond_strictOn G T hD.noRepeat huv,diamond_edges_card G T hD.noRepeat huv]
  have he := Finset.eq_of_subset_of_card_le hsub (by omega)
  have ha' := (mem_diamondFin S i j a).2 ha
  have hb' := (mem_diamondFin S i j b).2 hb
  have hh := congrArg (fun s : Finset (I×I) => (a,b)∈s) he.symm
  simpa [strictOn,mem_strictSet,ha',hb'] using Iff.of_eq hh
end Sorting

#print axioms Sorting.perfect_src_count
#print axioms Sorting.perfect_snk_count
#print axioms Sorting.four_opposite_complete
#print axioms Sorting.diamond_unique_branch
#print axioms Sorting.C_diamond_D_diamond
#print axioms Sorting.strictOn
#print axioms Sorting.diamondEdges
#print axioms Sorting.diamond_edges_card
#print axioms Sorting.diamond_strictOn
#print axioms Sorting.diamond_cancel
