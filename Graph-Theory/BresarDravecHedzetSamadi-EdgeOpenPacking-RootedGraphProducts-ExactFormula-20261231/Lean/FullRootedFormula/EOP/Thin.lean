import EOP.Cases

open scoped BigOperators
namespace EOP
attribute [local instance] Classical.propDecidable
set_option linter.unusedSectionVars false
variable {V : Type*} [Fintype V] {G : Graph V}

noncomputable def childSet (F : Forest G) (v : V) : Finset V := by
  classical
  exact F.leaves.filter fun x => F.parent x=v

theorem mem_childSet (F : Forest G) (v x : V) :
    x∈childSet F v ↔ x∈F.leaves ∧ F.parent x=v := by
  classical
  simp [childSet]

def Thin (F : Forest G) : Prop := ∀ v, (childSet F v).card≤1

noncomputable def bigCenters (F : Forest G) : Finset V :=
  (centers F).filter fun v => 2≤(childSet F v).card

noncomputable def bigLeaves (F : Forest G) : Finset V := by
  classical
  exact F.leaves.filter fun x => F.parent x∈bigCenters F

theorem mem_bigCenters (F : Forest G) (v : V) :
    v∈bigCenters F ↔ v∈centers F ∧ 2≤(childSet F v).card := by
  simp [bigCenters]

theorem mem_bigLeaves (F : Forest G) (v : V) :
    v∈bigLeaves F ↔ v∈F.leaves ∧ F.parent v∈bigCenters F := by
  classical
  simp [bigLeaves]

theorem center_leaf_disjoint (F : Forest G) : Disjoint (centers F) F.leaves := by
  rw [Finset.disjoint_left]
  intro x hx hy
  exact ((Forest.mem_leaves F).1 hy).2 ((mem_centers F x).1 hx).2

theorem sel_eq_centers_leaves (F : Forest G) : F.sel=centers F ∪ F.leaves := by
  classical
  ext x
  simp [mem_centers,Forest.mem_leaves]
  tauto

theorem sel_card (F : Forest G) : F.sel.card=(centers F).card+F.leaves.card := by
  rw [sel_eq_centers_leaves F,Finset.card_union_of_disjoint (center_leaf_disjoint F)]

theorem bigLeaves_card (F : Forest G) :
    2*(bigCenters F).card≤(bigLeaves F).card := by
  classical
  have hmap (x : V) (hx : x∈bigLeaves F) : F.parent x∈bigCenters F :=
    ((mem_bigLeaves F x).1 hx).2
  have H := Finset.sum_fiberwise_of_maps_to hmap (fun _ => (1 : ℕ))
  simp only [Finset.sum_const,smul_eq_mul,mul_one] at H
  have he (v : V) (hv : v∈bigCenters F) :
      (Finset.filter (fun i => F.parent i=v) (bigLeaves F)) = childSet F v := by
    ext x
    simp only [Finset.mem_filter,mem_bigLeaves,mem_childSet]
    constructor
    · tauto
    · rintro ⟨hx,hp⟩
      exact ⟨⟨hx,hp ▸ hv⟩,hp⟩
  calc
    _ = ∑ v ∈ bigCenters F, (2 : ℕ) := by simp [Finset.sum_const]; ring
    _ ≤ ∑ v ∈ bigCenters F, (childSet F v).card :=
      Finset.sum_le_sum fun v hv => ((mem_bigCenters F v).1 hv).2
    _ = _ := by rw [← H]; exact Finset.sum_congr rfl (fun v hv => by rw [he v hv])

noncomputable def trim (F : Forest G) : Forest G := by
  classical
  exact F.restrict (Finset.univ \ bigCenters F)

theorem trim_sel (F : Forest G) : (trim F).sel = F.sel \ bigCenters F := by
  classical
  ext x
  simp [trim,Forest.restrict,Finset.mem_sdiff]

theorem trim_leaves (F : Forest G) : (trim F).leaves = F.leaves \ bigLeaves F := by
  classical
  ext x
  simp only [Forest.mem_leaves,trim_sel,Finset.mem_sdiff,mem_bigLeaves]
  constructor
  · rintro ⟨⟨hx,hn⟩,hp⟩
    have hf : F.parent x≠x := by
      intro he
      change (if F.parent x∈Finset.univ\bigCenters F then F.parent x else x)≠x at hp
      simp [he] at hp
    refine ⟨⟨hx,hf⟩,?_⟩
    rintro ⟨_,hh⟩
    change (if F.parent x∈Finset.univ\bigCenters F then F.parent x else x)≠x at hp
    simp [hh] at hp
  · rintro ⟨⟨hx,hp⟩,hn⟩
    have hxb : x∉bigCenters F := by
      intro h
      exact Finset.disjoint_left.mp (center_leaf_disjoint F) ((mem_bigCenters F x).1 h).1
        ((Forest.mem_leaves F).2 ⟨hx,hp⟩)
    have hpb : F.parent x∉bigCenters F := fun h => hn ⟨⟨hx,hp⟩,h⟩
    refine ⟨⟨hx,hxb⟩,?_⟩
    change (if F.parent x∈Finset.univ\bigCenters F then F.parent x else x)≠x
    simp [hpb,hp]

theorem trim_parent_of_leaf (F : Forest G) {x : V} (h : x∈(trim F).leaves) :
    (trim F).parent x=F.parent x := by
  classical
  rw [trim_leaves,Finset.mem_sdiff] at h
  have hn : F.parent x∉bigCenters F := fun he => h.2 ((mem_bigLeaves F x).2 ⟨h.1,he⟩)
  simp [trim,Forest.restrict,hn]

theorem trim_thin (F : Forest G) : Thin (trim F) := by
  classical
  intro v
  by_cases h : (childSet (trim F) v).Nonempty
  · obtain ⟨x,hx⟩ := h
    obtain ⟨hxleaf,hp⟩ := (mem_childSet (trim F) v x).1 hx
    have hv := (trim F).parent_mem x ((Forest.mem_leaves (trim F)).1 hxleaf).1
    rw [hp,trim_sel,Finset.mem_sdiff] at hv
    have hf := trim_parent_of_leaf F hxleaf
    rw [hp] at hf
    have hvF := F.parent_fix x ((Forest.mem_leaves F).1 ((Finset.mem_sdiff.mp
      ((trim_leaves F) ▸ hxleaf)).1)).1
    rw [← hf] at hvF
    have hc : v∈centers F := (mem_centers F v).2 ⟨hv.1,hvF⟩
    have hsmall : (childSet F v).card≤1 := by
      by_contra hn
      exact hv.2 ((mem_bigCenters F v).2 ⟨hc,by omega⟩)
    refine (Finset.card_le_card ?_).trans hsmall
    intro y hy
    obtain ⟨hyL,hyP⟩ := (mem_childSet (trim F) v y).1 hy
    have hyL' : y∈F.leaves := (Finset.mem_sdiff.mp ((trim_leaves F) ▸ hyL)).1
    exact (mem_childSet F v y).2 ⟨hyL',(trim_parent_of_leaf F hyL).symm.trans hyP⟩
  · have H : (childSet (trim F) v).card=0 := by
      rw [Finset.card_eq_zero]
      exact Finset.not_nonempty_iff_eq_empty.mp h
    omega

noncomputable def weight (c : ℕ) (F : Forest G) : ℕ :=
  c*(centers F).card+F.leaves.card

theorem weight_trim (c : ℕ) (hc : 2≤c) (F : Forest G) :
    weight c F≤weight c (trim F) := by
  classical
  have hbig : bigCenters F ⊆ F.sel := fun x hx =>
    ((mem_centers F x).1 ((mem_bigCenters F x).1 hx).1).1
  have hleaves : bigLeaves F ⊆ F.leaves := fun x hx => ((mem_bigLeaves F x).1 hx).1
  have hs := sel_card F
  have hs' := sel_card (trim F)
  rw [trim_sel,trim_leaves,Finset.card_sdiff_of_subset hbig,
      Finset.card_sdiff_of_subset hleaves] at hs'
  have hbigc := Finset.card_le_card hbig
  have hbigl := Finset.card_le_card hleaves
  have hc' : (centers F).card+(bigLeaves F).card =
      (centers (trim F)).card+(bigCenters F).card := by omega
  have hl' : (F.leaves).card = (trim F).leaves.card+(bigLeaves F).card := by
    rw [trim_leaves,Finset.card_sdiff_of_subset hleaves]
    omega
  have h2 := bigLeaves_card F
  have hmul : c*(centers F).card+c*(bigLeaves F).card =
      c*(centers (trim F)).card+c*(bigCenters F).card := by
    simpa [Nat.mul_add] using congrArg (c*·) hc'
  have H : c*(bigCenters F).card+(bigLeaves F).card≤c*(bigLeaves F).card := by
    have h1 := Nat.mul_le_mul_left (c-1) h2
    have h2' := Nat.mul_le_mul_right (bigCenters F).card (show c≤2*(c-1) by omega)
    have hh := h2'.trans (by simpa [Nat.mul_assoc,Nat.mul_comm 2 (c-1)] using h1)
    have he : (c-1)*(bigLeaves F).card+(bigLeaves F).card=c*(bigLeaves F).card := by
      calc
        _ = ((c-1)+1)*(bigLeaves F).card := by rw [Nat.add_mul,Nat.one_mul]
        _ = _ := by congr 1; omega
    omega
  unfold weight
  omega

theorem profile_large_expr (F : Forest G) (a c : ℕ) :
    profile a a (a+c) (a+c) F = Fintype.card V*a+weight c F := by
  classical
  unfold profile weight
  have H (v : V) : roleScore a a (a+c) (a+c) F v =
      a+(if v∈centers F then c else 0)+(if v∈F.leaves then 1 else 0) := by
    by_cases hs : v∈F.sel
    · by_cases hp : F.parent v=v <;> simp [roleScore,mem_centers,Forest.mem_leaves,hs,hp]
    · simp [roleScore,mem_centers,Forest.mem_leaves,hs]
  simp_rw [H,Finset.sum_add_distrib]
  rw [← Finset.sum_filter,← Finset.card_filter]
  have h1 : (Finset.univ.filter fun v => v∈centers F)=centers F := by ext v; simp
  have h2 : (Finset.univ.filter fun v => v∈F.leaves)=F.leaves := by ext v; simp
  rw [h1,h2]
  simp [Finset.sum_const]
  ring

noncomputable def Wc (G : Graph V) (c : ℕ) : ℕ :=
  (Finset.univ.filter (Thin : Forest G → Prop)).sup (weight c)

theorem Wc_bound (F : Forest G) (h : Thin F) (c : ℕ) : weight c F ≤ Wc G c :=
  Finset.le_sup (s:=Finset.univ.filter Thin) (f:=weight c) (by simp [h])

theorem Wc_attained (G : Graph V) (c : ℕ) : ∃ F : Forest G, Thin F ∧ weight c F=Wc G c := by
  have hn : (Finset.univ.filter (Thin : Forest G→Prop)).Nonempty := by
    refine ⟨Forest.empty G,Finset.mem_filter.mpr ⟨Finset.mem_univ _,?_⟩⟩
    intro v
    simp [childSet,Forest.leaves,Forest.empty]
  obtain ⟨F,hF,h⟩ := Finset.exists_mem_eq_sup _ hn (weight c)
  exact ⟨F,(Finset.mem_filter.mp hF).2,h.symm⟩

theorem profile_case_large (G : Graph V) (a c : ℕ) (hc : 2≤c) :
    profileMax G a a (a+c) (a+c) = Fintype.card V*a+Wc G c := by
  obtain ⟨F,hF⟩ := profileMax_attained G a a (a+c) (a+c)
  obtain ⟨E,hE,he⟩ := Wc_attained G c
  have H := profileMax_bound E a a (a+c) (a+c)
  rw [profile_large_expr,he] at H
  rw [← hF,profile_large_expr] at H ⊢
  have hup := (weight_trim c hc F).trans (Wc_bound (trim F) (trim_thin F) c)
  omega

end EOP

#print axioms EOP.mem_childSet
#print axioms EOP.mem_bigCenters
#print axioms EOP.mem_bigLeaves
#print axioms EOP.center_leaf_disjoint
#print axioms EOP.sel_eq_centers_leaves
#print axioms EOP.sel_card
#print axioms EOP.bigLeaves_card
#print axioms EOP.trim_sel
#print axioms EOP.trim_leaves
#print axioms EOP.trim_parent_of_leaf
#print axioms EOP.trim_thin
#print axioms EOP.weight_trim
#print axioms EOP.profile_large_expr
#print axioms EOP.Wc_bound
#print axioms EOP.Wc_attained
#print axioms EOP.profile_case_large
