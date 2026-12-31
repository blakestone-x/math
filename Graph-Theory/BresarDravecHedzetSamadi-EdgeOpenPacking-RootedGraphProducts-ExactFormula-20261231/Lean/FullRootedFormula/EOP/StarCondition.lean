import EOP.Matching

open scoped BigOperators
namespace EOP
attribute [local instance] Classical.propDecidable
set_option linter.unusedSectionVars false
variable {V : Type*} [Fintype V] {G : Graph V}

def High (G : Graph V) (S : Finset V) (x : V) : Prop :=
  ∃ y∈S, ∃ z∈S, y≠z ∧ G.Adj x y ∧ G.Adj x z

def StarCondition (G : Graph V) (S : Finset V) : Prop :=
  ∀ x∈S, ∀ y∈S, G.Adj x y → ¬(High G S x ∧ High G S y)

theorem low_unique {S : Finset V} {x y z : V} (h : ¬High G S x)
    (hy : y∈S) (hz : z∈S) (hxy : G.Adj x y) (hxz : G.Adj x z) : y=z := by
  by_contra hn
  exact h ⟨y,hy,z,hz,hn,hxy,hxz⟩

theorem forest_starCondition (F : Forest G) : StarCondition G F.sel := by
  intro x hx y hy he ⟨hhx,hhy⟩
  rcases (F.edge_iff x hx y hy).1 he with ⟨hn,hp⟩ | ⟨hn,hp⟩
  · have hlf : F.parent x≠x := by rw [hp]; exact Ne.symm hn
    obtain ⟨a,ha,b,hb,hab,hea,heb⟩ := hhx
    exact hab ((F.leaf_unique_neighbor hx ha hlf hea).trans (F.leaf_unique_neighbor hx hb hlf heb).symm)
  · have hlf : F.parent y≠y := by rw [hp]; exact Ne.symm hn
    obtain ⟨a,ha,b,hb,hab,hea,heb⟩ := hhy
    exact hab ((F.leaf_unique_neighbor hy ha hlf hea).trans (F.leaf_unique_neighbor hy hb hlf heb).symm)

noncomputable def idx (x : V) : Fin (Fintype.card V) := Fintype.equivFin V x

noncomputable def centerParent (G : Graph V) (S : Finset V) (x : V) : V :=
  if High G S x then x else
    if h : ∃ y∈S, G.Adj x y then
      let y := Classical.choose h
      if High G S y ∨ idx x < idx y then y else x
    else x

theorem centerParent_high {S : Finset V} {x : V} (hh : High G S x) :
    centerParent G S x=x := by simp [centerParent,hh]

theorem centerParent_low_adj {S : Finset V} {x y : V} (hl : ¬High G S x)
    (hy : y∈S) (he : G.Adj x y) :
    centerParent G S x = if High G S y ∨ idx x < idx y then y else x := by
  have h : ∃ y∈S, G.Adj x y := ⟨y,hy,he⟩
  have h' := Classical.choose_spec h
  have heq := low_unique hl h'.1 hy h'.2 he
  rw [centerParent,if_neg hl,dif_pos h,heq]

theorem centerParent_ne_spec {S : Finset V} {x : V} (h : centerParent G S x≠x) :
    ¬High G S x ∧ centerParent G S x∈S ∧ G.Adj x (centerParent G S x) ∧
      (High G S (centerParent G S x) ∨ idx x < idx (centerParent G S x)) := by
  have hl : ¬High G S x := fun hh => h (centerParent_high hh)
  have hn : ∃ y∈S, G.Adj x y := by
    by_contra hh
    simp [centerParent,hl,hh] at h
  obtain ⟨y,hy,he⟩ := hn
  have hchoose := centerParent_low_adj hl hy he
  have hcond : High G S y ∨ idx x < idx y := by
    by_contra hc
    exact h (by simp [hchoose,hc])
  have hP := hchoose.trans (if_pos hcond)
  exact ⟨hl,hP.symm ▸ hy,hP.symm ▸ he,hP.symm ▸ hcond⟩

noncomputable def forestOfStar {S : Finset V} (hS : StarCondition G S) : Forest G where
  sel := S
  parent := centerParent G S
  parent_mem := by
    intro x hx
    by_cases h : centerParent G S x=x
    · rwa [h]
    · exact (centerParent_ne_spec h).2.1
  parent_fix := by
    intro x hx
    by_cases h : centerParent G S x=x
    · rw [h,h]
    · obtain ⟨hl,hy,he,hcond⟩ := centerParent_ne_spec h
      rcases hcond with hyh | hi
      · exact centerParent_high hyh
      · by_cases hh : High G S (centerParent G S x)
        · exact centerParent_high hh
        · rw [centerParent_low_adj hh hx (G.symm he)]
          have hn : ¬(High G S x ∨ idx (centerParent G S x) < idx x) := by
            exact not_or.mpr ⟨hl,not_lt_of_ge hi.le⟩
          rw [if_neg hn]
  edge_iff := by
    intro x hx y hy
    constructor
    · intro he
      have hn : x≠y := fun h => G.loopless x (h ▸ he)
      by_cases hxh : High G S x
      · have hyl : ¬High G S y := fun h => hS x hx y hy he ⟨hxh,h⟩
        exact Or.inr ⟨Ne.symm hn,by rw [centerParent_low_adj hyl hx (G.symm he),if_pos (Or.inl hxh)]⟩
      · by_cases hyh : High G S y
        · exact Or.inl ⟨hn,by rw [centerParent_low_adj hxh hy he,if_pos (Or.inl hyh)]⟩
        · have hidx : idx x≠idx y := fun h => hn ((Fintype.equivFin V).injective h)
          rcases lt_or_gt_of_ne hidx with h|h
          · exact Or.inl ⟨hn,by rw [centerParent_low_adj hxh hy he,if_pos (Or.inr h)]⟩
          · exact Or.inr ⟨Ne.symm hn,by rw [centerParent_low_adj hyh hx (G.symm he),if_pos (Or.inr h)]⟩
    · rintro (⟨hn,hp⟩ | ⟨hn,hp⟩)
      · have H := (centerParent_ne_spec (show centerParent G S x≠x by rw [hp]; exact Ne.symm hn)).2.2.1
        rwa [hp] at H
      · have H := (centerParent_ne_spec (show centerParent G S y≠y by rw [hp]; exact Ne.symm hn)).2.2.1
        rw [hp] at H
        exact G.symm H

theorem starCondition_iff_forest (S : Finset V) :
    StarCondition G S ↔ ∃ F : Forest G, F.sel=S := by
  constructor
  · intro h; exact ⟨forestOfStar h,rfl⟩
  · rintro ⟨F,rfl⟩
    exact forest_starCondition F


noncomputable def orderedEdges (G : Graph V) (S : Finset V) : Finset (V×V) :=
  (S ×ˢ S).filter fun p => G.Adj p.1 p.2

theorem forest_ordered_edge_card (F : Forest G) :
    (orderedEdges G F.sel).card=2*F.score := by
  classical
  let A := F.leaves.image (fun x => (x,F.parent x))
  let B := F.leaves.image (fun x => (F.parent x,x))
  have hA : A.card=F.leaves.card := by
    apply Finset.card_image_of_injective
    intro x y h; exact congrArg Prod.fst h
  have hB : B.card=F.leaves.card := by
    apply Finset.card_image_of_injective
    intro x y h; exact congrArg Prod.snd h
  have hd : Disjoint A B := by
    rw [Finset.disjoint_left]
    intro p hp hq
    obtain ⟨x,hx,he⟩ := Finset.mem_image.mp hp
    obtain ⟨y,hy,hf⟩ := Finset.mem_image.mp hq
    have h := he.trans hf.symm
    have hxy : x=F.parent y := congrArg Prod.fst h
    have ⟨hs,hn⟩ := (Forest.mem_leaves F).1 hy
    have hxF := (Forest.mem_leaves F).1 hx
    exact hxF.2 (by rw [hxy,F.parent_fix y hs])
  have he : orderedEdges G F.sel=A∪B := by
    ext p
    rcases p with ⟨x,y⟩
    constructor
    · intro hp
      obtain ⟨hs,hadj⟩ := Finset.mem_filter.mp hp
      obtain ⟨hx,hy⟩ := Finset.mem_product.mp hs
      rcases (F.edge_iff x hx y hy).1 hadj with ⟨hn,h⟩ | ⟨hn,h⟩
      · exact Finset.mem_union.mpr (Or.inl (Finset.mem_image.mpr
          ⟨x,(Forest.mem_leaves F).2 ⟨hx,by rw [h]; exact Ne.symm hn⟩,by simp [h]⟩))
      · exact Finset.mem_union.mpr (Or.inr (Finset.mem_image.mpr
          ⟨y,(Forest.mem_leaves F).2 ⟨hy,by rw [h]; exact Ne.symm hn⟩,by simp [h]⟩))
    · intro hp
      rcases Finset.mem_union.mp hp with hp|hp
      · obtain ⟨a,ha,he⟩ := Finset.mem_image.mp hp
        obtain ⟨hs,hn⟩ := (Forest.mem_leaves F).1 ha
        rw [← he]
        exact Finset.mem_filter.mpr ⟨Finset.mem_product.mpr ⟨hs,F.parent_mem _ hs⟩,F.parent_adj hs hn⟩
      · obtain ⟨a,ha,he⟩ := Finset.mem_image.mp hp
        obtain ⟨hs,hn⟩ := (Forest.mem_leaves F).1 ha
        rw [← he]
        exact Finset.mem_filter.mpr ⟨Finset.mem_product.mpr ⟨F.parent_mem _ hs,hs⟩,G.symm (F.parent_adj hs hn)⟩
  rw [he,Finset.card_union_of_disjoint hd,hA,hB,Forest.score]
  omega

noncomputable def starEdgeOpt (G : Graph V) : ℕ :=
  (Finset.univ.filter (StarCondition G)).sup (fun S => (orderedEdges G S).card/2)

theorem rho_eq_starEdgeOpt (G : Graph V) : rho G=starEdgeOpt G := by
  classical
  obtain ⟨F,_,hf⟩ := (rho_best G).1
  have hs := forest_starCondition F
  have H : (orderedEdges G F.sel).card/2≤starEdgeOpt G :=
    Finset.le_sup (s:=Finset.univ.filter (StarCondition G))
      (f:=fun S => (orderedEdges G S).card/2) (by simp [hs])
  rw [forest_ordered_edge_card,hf] at H
  have hlo : rho G≤starEdgeOpt G := by omega
  apply le_antisymm hlo
  apply Finset.sup_le
  intro S hS
  obtain ⟨P,hP⟩ := (starCondition_iff_forest S).1 ((Finset.mem_filter.mp hS).2)
  have he := forest_ordered_edge_card P
  rw [hP] at he
  have h := (rho_best G).2 P trivial
  omega

end EOP

#print axioms EOP.low_unique
#print axioms EOP.forest_starCondition
#print axioms EOP.centerParent_high
#print axioms EOP.centerParent_low_adj
#print axioms EOP.centerParent_ne_spec
#print axioms EOP.starCondition_iff_forest
#print axioms EOP.forest_ordered_edge_card
#print axioms EOP.rho_eq_starEdgeOpt
