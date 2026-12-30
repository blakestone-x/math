import LePfender

open scoped BigOperators
namespace LePfender
namespace Sharp

variable {V C L : Type*} [Fintype C] [DecidableEq V] [DecidableEq C] [DecidableEq L]

def noBerge (cl : C→Finset V) : Prop :=
  ∀ a b c x y z, a≠b → b≠c → c≠a → x≠y → y≠z → z≠x →
    x∈cl a → x∈cl b → y∈cl b → y∈cl c → z∈cl c → z∈cl a → False

theorem anticomplete_groups (cl : C→Finset V) (hl : linear cl) (hb : noBerge cl)
    (v a b : C) (x y : V) (hxy : x≠y)
    (hx : x∈cl v) (hy : y∈cl v)
    (ha : a∈(Q cl x).erase v) (hb' : b∈(Q cl y).erase v) :
    ¬adj cl a b := by
  rintro ⟨hab,z,hza,hzb⟩
  obtain ⟨hav,hax⟩ := Finset.mem_erase.mp ha
  obtain ⟨hbv,hby⟩ := Finset.mem_erase.mp hb'
  have hax' := (mem_Q _ _ _).1 hax
  have hby' := (mem_Q _ _ _).1 hby
  have hzx : z≠x := by
    intro h
    subst z
    exact hxy (hl v b x y hbv.symm hx hy hzb hby')
  have hzy : z≠y := by
    intro h
    subst z
    exact hxy (hl v a x y hav.symm hx hy hax' hza)
  exact hb v a b x z y hav.symm hab hbv hzx.symm hzy hxy.symm hx hax' hza hzb hby' hy

theorem local_rigidity (cl : C→Finset V) (lab : C→Finset L) (hl : linear cl)
    (hu : uniform3 cl) (hrep : labelsRep cl lab) (hsize : ∀ x,2≤(Q cl x).card)
    (hb : noBerge cl) (v : C) :
    ∃ e : cl v ≃ lab v, ∀ x : cl v,LC lab (e x).val=Q cl x.val := by
  classical
  have hchoose (x : cl v) : ∃ l : lab v, ∃ a∈(Q cl x.val).erase v, a∈LC lab l.val := by
    have hne : ((Q cl x.val).erase v).Nonempty := Finset.card_pos.mp (by
      rw [Finset.card_erase_of_mem ((mem_Q _ _ _).2 x.property)]
      have := hsize x.val
      omega)
    obtain ⟨a,ha⟩ := hne
    obtain ⟨hav,hax⟩ := Finset.mem_erase.mp ha
    obtain ⟨l,hlv,hla⟩ := (hrep.2 v a hav.symm).1
      (Q_clique cl x.val ((mem_Q _ _ _).2 x.property) hax hav.symm)
    exact ⟨⟨l,hlv⟩,a,ha,(mem_LC _ _ _).2 hla⟩
  choose f a ha hal using hchoose
  have hsub (x : cl v) : LC lab (f x).val⊆Q cl x.val := by
    intro b hbl
    by_cases h : b=v
    · subst b
      exact (mem_Q _ _ _).2 x.property
    · obtain ⟨hne,y,hyv,hyb⟩ := LC_clique cl lab hrep (f x).val
        ((mem_LC _ _ _).2 (f x).property) hbl (Ne.symm h)
      by_contra! hbx
      have hxy : x.val≠y := by
        intro he
        exact hbx ((mem_Q _ _ _).2 (he.symm ▸ hyb))
      have hab : a x≠b := by
        intro he
        exact hbx (he ▸ (Finset.mem_erase.mp (ha x)).2)
      exact anticomplete_groups cl hl hb v (a x) b x.val y hxy x.property hyv (ha x)
        (Finset.mem_erase.mpr ⟨h,(mem_Q _ _ _).2 hyb⟩)
        (LC_clique cl lab hrep (f x).val (hal x) hbl hab)
  have hinj : Function.Injective f := by
    intro x y he
    by_contra! hxy
    have hxy' : x.val≠y.val := fun h=>hxy (Subtype.ext h)
    have hay : a x∈Q cl y.val := hsub y (by rw [←he]; exact hal x)
    exact (Finset.mem_erase.mp (ha x)).1
      (cooccur_unique cl hl x.val y.val hxy' (Finset.mem_erase.mp (ha x)).2 hay
        ((mem_Q _ _ _).2 x.property) ((mem_Q _ _ _).2 y.property))
  have hcard : Fintype.card (cl v)=Fintype.card (lab v) := by rw [Fintype.card_coe,Fintype.card_coe,hu v,hrep.1 v]
  have hbij := (Fintype.bijective_iff_injective_and_card f).2 ⟨hinj,hcard⟩
  let e := Equiv.ofBijective f hbij
  refine ⟨e,?_⟩
  intro x
  change LC lab (f x).val=Q cl x.val
  apply Finset.Subset.antisymm (hsub x)
  intro a ha
  by_cases he : a=v
  · subst a
    exact (mem_LC _ _ _).2 (f x).property
  · have hvx : v∈Q cl x.val := (mem_Q _ _ _).2 x.property
    obtain ⟨l,hlv,hla⟩ := (hrep.2 v a (Ne.symm he)).1 (Q_clique cl x.val hvx ha (Ne.symm he))
    obtain ⟨y,hy⟩ := hbij.2 ⟨l,hlv⟩
    have hay : a∈Q cl y.val := hsub y (by rw [hy]; exact (mem_LC _ _ _).2 hla)
    have hyx : y=x := by
      apply Subtype.ext
      by_contra! hne
      exact he (cooccur_unique cl hl y.val x.val hne hay ha ((mem_Q _ _ _).2 y.property) hvx)
    subst y
    rw [hy]
    exact (mem_LC _ _ _).2 hla

theorem Q_injective (cl : C→Finset V) (hl : linear cl)
    (hsize : ∀ x,2≤(Q cl x).card) : Function.Injective (Q cl) := by
  intro x y he
  by_contra! hxy
  have hc : 1<(Q cl x).card := by have := hsize x; omega
  obtain ⟨a,ha,b,hb,hab⟩ := Finset.one_lt_card.mp hc
  exact hab (cooccur_unique cl hl x y hxy ha (he ▸ ha) hb (he ▸ hb))

theorem global_label_unique (cl : C→Finset V) (lab : C→Finset L) (hl : linear cl)
    (hu : uniform3 cl) (hrep : labelsRep cl lab) (hsize : ∀ x,2≤(Q cl x).card) (hb : noBerge cl)
    (x : V) : ∃! l : L,LC lab l=Q cl x := by
  classical
  have hne : (Q cl x).Nonempty := Finset.card_pos.mp (by have := hsize x; omega)
  obtain ⟨v,hv⟩ := hne
  obtain ⟨e,he⟩ := local_rigidity cl lab hl hu hrep hsize hb v
  let z : cl v := ⟨x,(mem_Q _ _ _).1 hv⟩
  refine ⟨(e z).val,he z,?_⟩
  intro l h
  have hlv : l∈lab v := (mem_LC _ _ _).1 (h.symm ▸ hv)
  let y : cl v := e.symm ⟨l,hlv⟩
  have hy : e y=⟨l,hlv⟩ := e.apply_symm_apply _
  have hQ : Q cl y.val=Q cl x := (he y).symm.trans (by rw [hy]; exact h)
  have hyz : y=z := Subtype.ext (Q_injective cl hl hsize hQ)
  have hh := congrArg Subtype.val (hyz ▸ hy : e z=⟨l,hlv⟩)
  exact hh.symm

section Root
variable {E K : Type*} [DecidableEq E] [DecidableEq K]
theorem ordinary_implies_exact_one (cl : C→Finset V) (hl : linear cl) (hu : uniform3 cl)
    (hsize : ∀ x,2≤(Q cl x).card) (hb : noBerge cl)
    (e₁ e₂ : C→E) (col : C→K) (hre : RootRep cl e₁ e₂ col) :
    ∃ T : V→Bool,exactOne cl T := by
  classical
  let lab := typedLabels e₁ e₂ col
  have hrep := root_labels_rep cl e₁ e₂ col hre
  have hg (x : V) := global_label_unique cl lab hl hu hrep hsize hb x
  let f : V→E⊕K := fun x=>Classical.choose (hg x)
  have hf (x : V) : LC lab (f x)=Q cl x := (Classical.choose_spec (hg x)).1
  have huniq (x : V) (l : E⊕K) (h : LC lab l=Q cl x) : l=f x :=
    (Classical.choose_spec (hg x)).2 l h
  refine ⟨fun x=>isColor (f x),?_⟩
  intro v
  obtain ⟨e,he⟩ := local_rigidity cl lab hl hu hrep hsize hb v
  have hfe (x : cl v) : (e x).val=f x.val := huniq x.val (e x).val (he x)
  let l : lab v := ⟨Sum.inr (col v),by simp [lab,typedLabels]⟩
  let x : cl v := e.symm l
  have hx : e x=l := e.apply_symm_apply l
  refine ⟨x.val,⟨x.property,?_⟩,?_⟩
  · have hfx := hfe x
    rw [hx] at hfx
    change isColor (f x.val)=true
    rw [←hfx]
    rfl
  · intro y hy
    let y' : cl v := ⟨y,hy.1⟩
    have hy' : isColor (f y)=true := hy.2
    have hcol : (e y').val=Sum.inr (col v) := by
      apply only_color_label e₁ e₂ col v _ (e y').property
      rw [hfe y']
      exact hy'
    have hey : e y'=l := Subtype.ext hcol
    have heq : y'=x := e.injective (hey.trans hx.symm)
    exact congrArg Subtype.val heq

end Root

theorem exact_structural_equivalence (cl : C→Finset V) (hl : linear cl) (hu : uniform3 cl)
    (hsize : ∀ x,2≤(Q cl x).card) (hb : noBerge cl) :
    ((∃ e₁ e₂ col : C→V,RootRep cl e₁ e₂ col) ↔ ∃ T : V→Bool,exactOne cl T) ∧
    ((∃ e₁ e₂ col : C→V,RootRep cl e₁ e₂ col ∧ Proper e₁ e₂ col) ↔ ∃ T : V→Bool,exactOne cl T) := by
  have h1 : (∃ e₁ e₂ col : C→V,RootRep cl e₁ e₂ col) → ∃ T : V→Bool,exactOne cl T := by
    rintro ⟨e₁,e₂,col,h⟩
    exact ordinary_implies_exact_one cl hl hu hsize hb e₁ e₂ col h
  have h2 : (∃ T : V→Bool,exactOne cl T) → ∃ e₁ e₂ col : C→V,RootRep cl e₁ e₂ col ∧ Proper e₁ e₂ col := by
    rintro ⟨T,h⟩
    exact exact_one_implies_proper cl hl hu T h
  have h3 : (∃ e₁ e₂ col : C→V,RootRep cl e₁ e₂ col ∧ Proper e₁ e₂ col) →
    ∃ e₁ e₂ col : C→V,RootRep cl e₁ e₂ col := by rintro ⟨e₁,e₂,col,h,_⟩; exact ⟨e₁,e₂,col,h⟩
  exact ⟨⟨h1,h3.comp h2⟩,⟨h1.comp h3,h2⟩⟩

theorem exact_degree (cl : C→Finset V) (hl : linear cl) (v : C) :
    (neighbors cl v).card=∑ x∈cl v,((Q cl x).card-1) := by
  classical
  let S := fun x => (Q cl x).erase v
  have he : neighbors cl v=(cl v).biUnion S := by
    ext w
    simp only [neighbors,Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_biUnion,S,Finset.mem_erase,mem_Q,adj]
    constructor
    · rintro ⟨hne,x,hx,hwx⟩
      exact ⟨x,hx,hne.symm,hwx⟩
    · rintro ⟨x,hx,hne,hwx⟩
      exact ⟨hne.symm,x,hx,hwx⟩
  rw [he,Finset.card_biUnion]
  · apply Finset.sum_congr rfl
    intro x hx
    exact Finset.card_erase_of_mem ((mem_Q _ _ _).2 hx)
  · intro x hx y hy hxy
    apply Finset.disjoint_left.mpr
    intro w hw hwy
    exact (Finset.mem_erase.mp hw).1
      (cooccur_unique cl hl x y hxy (Finset.mem_erase.mp hw).2 (Finset.mem_erase.mp hwy).2
        ((mem_Q _ _ _).2 hx) ((mem_Q _ _ _).2 hy))

theorem degree_four_profile (cl : C→Finset V) (hl : linear cl) (hu : uniform3 cl)
    (hocc : ∀ x, (Q cl x).card=2 ∨ (Q cl x).card=3)
    (v : C) (hone : ((cl v).filter (fun x=>(Q cl x).card=3)).card≤1) :
    3≤(neighbors cl v).card ∧ (neighbors cl v).card≤4 := by
  rw [exact_degree cl hl v]
  have he : (∑ x∈cl v,((Q cl x).card-1)) =
      (cl v).card+((cl v).filter (fun x=>(Q cl x).card=3)).card := by
    calc
      _ = ∑ x∈cl v,(1 + if (Q cl x).card=3 then 1 else 0) := by
        apply Finset.sum_congr rfl
        intro x hx
        rcases hocc x with h|h <;> simp [h]
      _ = _ := by simp [Finset.sum_add_distrib,Finset.sum_boole]
  rw [he,hu v]
  omega

-- Literal cube-minus-edge gadget, vertices 000 through 111.
-- Internal edge variable indices 0..10; ports 11,12.
def cube : Fin 8→Finset (Fin 13) :=
  ![{0,1,11},{2,3,12},{0,4,5},{2,4,6},{1,7,8},{3,7,9},{5,8,10},{6,9,10}]

theorem cube_linear : linear cube := by
  have h : ∀ a b : Fin 8, a≠b → (cube a ∩ cube b).card≤1 := by decide +kernel
  intro a b x y hab hxa hya hxb hyb
  exact Finset.card_le_one.mp (h a b hab) x (Finset.mem_inter.mpr ⟨hxa,hxb⟩)
    y (Finset.mem_inter.mpr ⟨hya,hyb⟩)

theorem cube_adjacency : ∀ a b : Fin 8, adj cube a b ↔
    (a.val ^^^ b.val=1 ∨ a.val ^^^ b.val=2 ∨ a.val ^^^ b.val=4) ∧
    ¬((a=0 ∧ b=1) ∨ (a=1 ∧ b=0)) := by
  unfold adj
  decide +kernel

theorem cube_uniform3 : uniform3 cube := by unfold uniform3; decide +kernel

theorem cube_noBerge : noBerge cube := by
  have h : ∀ a b c : Fin 8, a≠b → b≠c → c≠a →
      ¬((cube a ∩ cube b).Nonempty ∧ (cube b ∩ cube c).Nonempty ∧ (cube c ∩ cube a).Nonempty) := by
    decide +kernel
  intro a b c x y z hab hbc hca _ _ _ hxa hxb hyb hyc hzc hza
  exact h a b c hab hbc hca ⟨⟨x,Finset.mem_inter.mpr ⟨hxa,hxb⟩⟩,
    ⟨y,Finset.mem_inter.mpr ⟨hyb,hyc⟩⟩,⟨z,Finset.mem_inter.mpr ⟨hzc,hza⟩⟩⟩

theorem cube_occurrences : ∀ x : Fin 13,(Q cube x).card=if x.val<11 then 2 else 1 := by decide +kernel

theorem cube_forces_equal (T : Fin 13→Bool) (h : exactOne cube T) : T 11=T 12 := by
  classical
  let f : Fin 13→ℕ := fun x=>if T x then 1 else 0
  have hs (v : Fin 8) : (∑ x∈cube v,f x)=1 := by
    obtain ⟨x,hx,huniq⟩ := h v
    rw [Finset.sum_eq_single x]
    · simp [f,hx.2]
    · intro b hb hne
      have hf : T b≠true := fun he=>hne (huniq b ⟨hb,he⟩)
      cases ht : T b <;> simp_all [f]
    · exact fun hn=>(hn hx.1).elim
  have h0 := hs 0
  have h1 := hs 1
  have h2 := hs 2
  have h3 := hs 3
  have h4 := hs 4
  have h5 := hs 5
  have h6 := hs 6
  have h7 := hs 7
  simp [cube, Finset.sum_insert, show (0:Fin 13)≠1 by decide] at h0 h1 h2 h3 h4 h5 h6 h7
  have hports : f 11=f 12 := by omega
  cases h11 : T 11 <;> cases h12 : T 12 <;> simp [f,h11,h12] at hports ⊢

def cubeExtend (b : Bool) (x : Fin 13) : Bool :=
  if b then decide (x∈({4,7,10,11,12} : Finset (Fin 13))) else
  decide (x∈({1,3,5,6} : Finset (Fin 13)))

theorem cube_extension : ∀ b,exactOne cube (cubeExtend b) ∧ cubeExtend b 11=b ∧ cubeExtend b 12=b := by
  unfold exactOne ExistsUnique
  decide +kernel

theorem cube_equality_gadget (x w : Bool) :
    (∃ T : Fin 13→Bool,exactOne cube T ∧ T 11=x ∧ T 12=w) ↔ x=w := by
  constructor
  · rintro ⟨T,h,hx,hw⟩
    rw [←hx,←hw]
    exact cube_forces_equal T h
  · intro h
    subst w
    exact ⟨cubeExtend x,cube_extension x⟩

end Sharp
end LePfender

#print axioms LePfender.Sharp.anticomplete_groups
#print axioms LePfender.Sharp.local_rigidity
#print axioms LePfender.Sharp.Q_injective
#print axioms LePfender.Sharp.global_label_unique
#print axioms LePfender.Sharp.ordinary_implies_exact_one
#print axioms LePfender.Sharp.exact_structural_equivalence
#print axioms LePfender.Sharp.exact_degree
#print axioms LePfender.Sharp.degree_four_profile
#print axioms LePfender.Sharp.cube_linear
#print axioms LePfender.Sharp.cube_adjacency
#print axioms LePfender.Sharp.cube_uniform3
#print axioms LePfender.Sharp.cube_noBerge
#print axioms LePfender.Sharp.cube_occurrences
#print axioms LePfender.Sharp.cube_forces_equal
#print axioms LePfender.Sharp.cube_extension
#print axioms LePfender.Sharp.cube_equality_gadget
