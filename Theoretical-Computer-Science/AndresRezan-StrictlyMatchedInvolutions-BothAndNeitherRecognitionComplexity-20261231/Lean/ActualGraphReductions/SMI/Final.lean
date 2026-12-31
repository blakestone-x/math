import SMI.Uncolor
namespace SMI
open scoped BigOperators
set_option linter.unusedSectionVars false
variable {I C : Type*}

def vertexEquiv : Vertex I C ≃ Bit ⊕ ((I×Bit×Bit) ⊕ (C×(Fin 3→Bit))) where
  toFun
  | .global a => .inl a
  | .var i a b => .inr (.inl (i,a,b))
  | .clause c z => .inr (.inr (c,z))
  invFun
  | .inl a => .global a
  | .inr (.inl (i,a,b)) => .var i a b
  | .inr (.inr (c,z)) => .clause c z
  left_inv u := by cases u <;> rfl
  right_inv u := by rcases u with a | (⟨i,a,b⟩|⟨c,z⟩) <;> rfl

noncomputable instance [Fintype I] [Fintype C] : Fintype (Vertex I C) :=
  Fintype.ofEquiv _ vertexEquiv.symm

def Class (I C : Type*) := Unit⊕(I⊕C)
noncomputable def indexedColor [Fintype I] [Fintype C] : Vertex I C→Fin (Fintype.card (Unit⊕(I⊕C))) :=
  fun v=>Fintype.equivFin _ (color v)

theorem color_surj : Function.Surjective (color : Vertex I C→Unit⊕(I⊕C)) := by
  rintro (u | (i|c))
  · exact ⟨.global 0,by cases u; rfl⟩
  · exact ⟨.var i 0 0,rfl⟩
  · exact ⟨.clause c (fun _=>0),rfl⟩

theorem indexedColor_surj [Fintype I] [Fintype C] :
    Function.Surjective (indexedColor (I:=I) (C:=C)) :=
  (Fintype.equivFin _).surjective.comp color_surj

theorem indexedColor_eq [Fintype I] [Fintype C] (u v : Vertex I C) :
    indexedColor u=indexedColor v ↔ color u=color v := (Fintype.equivFin _).injective.eq_iff

theorem colored_class_clique [Fintype I] [Fintype C] (F : Formula I C) :
    CliqueClasses (coloredGraph F) indexedColor := by
  intro u v he hn
  exact color_same_clique F u v ((indexedColor_eq u v).mp he) hn

theorem colored_external [Fintype I] [Fintype C] [Nonempty C] (F : Formula I C) :
    ExternalNeighbor (coloredGraph F) indexedColor := by
  classical
  intro u
  cases u with
  | global a =>
    let c : C := Classical.choice inferInstance
    exact ⟨.var (F.var c 0) a 0,fun h=>by have he := (indexedColor_eq _ _).mp h; simp [color] at he,rfl⟩
  | var i a b =>
    exact ⟨.global a,fun h=>by have he := (indexedColor_eq _ _).mp h; simp [color] at he,rfl⟩
  | clause c z =>
    refine ⟨.var (F.var c 0) 0 (z 0),fun h=>by have he := (indexedColor_eq _ _).mp h; simp [color] at he,?_⟩
    exact ⟨0,rfl,by simp⟩

noncomputable def uncoloredSAT [Fintype I] [Fintype C] (F : Formula I C) :=
  augment (coloredGraph F) indexedColor

theorem source_colored_equiv [Fintype I] [Fintype C] (F : Formula I C) :
    ColoredFree (coloredGraph F) indexedColor ↔ ColoredFF F := by
  unfold ColoredFree ColoredFF ColorPreserving
  simp only [indexedColor_eq]

theorem source_sat_reduction [Fintype I] [Fintype C] [Nonempty C] (F : Formula I C) :
    FF (uncoloredSAT F) ↔ ∃ x : I→Bit,Satisfies F x := by
  rw [uncoloredSAT,source_marker_color_removal _ _ indexedColor_surj (colored_class_clique F) (colored_external F),
    source_colored_equiv,source_colored_sat_iff]

def Connected {V : Type*} (G : Graph V) := ∀ u v,Relation.ReflTransGen G.Adj u v

theorem colored_to_hub (F : Formula I C) (u : Vertex I C) :
    Relation.ReflTransGen (coloredGraph F).Adj u (.global 0) := by
  have hglobal (a : Bit) : Relation.ReflTransGen (coloredGraph F).Adj (.global a) (.global 0) := by
    by_cases h : a=0
    · subst a; exact Relation.ReflTransGen.refl
    · exact Relation.ReflTransGen.single h
  cases u with
  | global a => exact hglobal a
  | var i a b => exact (hglobal a).head (show (coloredGraph F).Adj (.var i a b) (.global a) from rfl)
  | clause c z =>
    have h1 : (coloredGraph F).Adj (.clause c z) (.var (F.var c 0) 0 (z 0)) := ⟨0,rfl,by simp⟩
    have h2 : (coloredGraph F).Adj (.var (F.var c 0) 0 (z 0)) (.global 0) := rfl
    exact (Relation.ReflTransGen.single h2).head h1

theorem source_colored_connected (F : Formula I C) : Connected (coloredGraph F) := by
  intro u v
  exact (colored_to_hub F u).trans (Relation.ReflTransGen.symmetric (fun _ _ h=> (coloredGraph F).symm _ _ h) (colored_to_hub F v))

theorem augment_connected {V : Type*} [Fintype V] {L : ℕ} (G : Graph V) (c : V→Fin L)
    (hs : Function.Surjective c) (hG : Connected G) (v0 : V) : Connected (augment G c) := by
  have hOrig (v : V) : Relation.ReflTransGen (augment G c).Adj (.inl v) (.inl v0) :=
    Relation.ReflTransGen.lift Sum.inl (fun _ _ h=>h) (hG v v0)
  have hHub (u : V⊕Marker V L) : Relation.ReflTransGen (augment G c).Adj u (.inl v0) := by
    cases u with
    | inl u => exact hOrig u
    | inr m =>
      obtain ⟨v,hv⟩ := hs m.1
      exact (hOrig v).head (show (augment G c).Adj (.inr m) (.inl v) from hv)
  intro u v
  exact (hHub u).trans (Relation.ReflTransGen.symmetric (fun _ _ h=>(augment G c).symm _ _ h) (hHub v))

theorem source_sat_connected [Fintype I] [Fintype C] (F : Formula I C) :
    Connected (uncoloredSAT F) :=
  augment_connected _ _ indexedColor_surj (source_colored_connected F) (.global 0)

theorem marker_vertex_bound {V : Type*} [Fintype V] {L : ℕ} :
    Fintype.card (Marker V L)≤2*Fintype.card V*L^2 := by
  rw [Fintype.card_sigma]
  calc
    _ ≤ ∑ _i : Fin L,2*Fintype.card V*L := by
      apply Finset.sum_le_sum
      intro i hi
      rw [Fintype.card_fin,M]
      exact Nat.mul_le_mul_left _ (by omega)
    _ = _ := by simp [Finset.sum_const]; ring

theorem source_sat_size_bound [Fintype I] [Fintype C] :
    let N := Fintype.card (Vertex I C)
    Fintype.card (Vertex I C⊕Marker (Vertex I C) (Fintype.card (Unit⊕(I⊕C))))≤N+2*N^3 := by
  let N := Fintype.card (Vertex I C)
  let L := Fintype.card (Unit⊕(I⊕C))
  have hL : L≤N := Fintype.card_le_of_surjective _ color_surj
  have hm := marker_vertex_bound (V:=Vertex I C) (L:=L)
  change _≤N+2*N^3
  rw [Fintype.card_sum]
  change N+Fintype.card (Marker (Vertex I C) L)≤N+2*N^3
  have hs : L^2≤N^2 := Nat.pow_le_pow_left hL 2
  have hh := Nat.mul_le_mul_left (2*N) hs
  change _≤2*N*L^2 at hm
  have hEq : 2*N*N^2=2*N^3 := by ring
  rw [hEq] at hh
  omega


theorem source_sat_both [Fintype I] [Fintype C] [Nonempty C] (F : Formula I C) :
    (MI (sumGraph (uncoloredSAT F) (uncoloredSAT F)) ∧
      MI (complement (sumGraph (uncoloredSAT F) (uncoloredSAT F)))) ↔ ∃ x : I→Bit,Satisfies F x := by
  rw [source_both_reduction,source_sat_reduction]

theorem source_colored_assignment_unique (F : Formula I C) (x y : I→Bit)
    (he : Translation F 1 x=Translation F 1 y) : x=y := by
  funext i
  have h := congrFun he (.var i 0 0)
  simp only [Translation,zero_add,Vertex.var.injEq,true_and] at h
  exact h

theorem source_original_size [Fintype I] [Fintype C] :
    Fintype.card (Vertex I C)=2+4*Fintype.card I+8*Fintype.card C := by
  rw [Fintype.card_congr (vertexEquiv (I:=I) (C:=C))]
  simp [Fintype.card_sum,Fintype.card_prod,ZMod.card]
  ring


#print axioms SMI.color_surj
#print axioms SMI.indexedColor_surj
#print axioms SMI.indexedColor_eq
#print axioms SMI.colored_class_clique
#print axioms SMI.colored_external
#print axioms SMI.source_colored_equiv
#print axioms SMI.source_sat_reduction
#print axioms SMI.colored_to_hub
#print axioms SMI.source_colored_connected
#print axioms SMI.augment_connected
#print axioms SMI.source_sat_connected
#print axioms SMI.marker_vertex_bound
#print axioms SMI.source_sat_size_bound
#print axioms SMI.source_sat_both
#print axioms SMI.source_colored_assignment_unique
#print axioms SMI.source_original_size

end SMI
