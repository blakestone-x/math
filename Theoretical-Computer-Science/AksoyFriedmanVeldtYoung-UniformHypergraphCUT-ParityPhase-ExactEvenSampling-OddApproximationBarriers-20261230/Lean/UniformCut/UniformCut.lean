import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.Perm
import Mathlib.Tactic

open scoped BigOperators
open Finset
namespace UniformCut
variable {V I : Type*} [DecidableEq V] [DecidableEq I] [Fintype I]

def unionCells (A : I → Finset V) (J : Finset I) : Finset V := J.biUnion A

def crosses (e S : Finset V) : Prop := (∃ x ∈ e, x ∈ S) ∧ (∃ x ∈ e, x ∉ S)

noncomputable def edgeCut (e S : Finset V) : ℝ := by classical exact if crosses e S then 1 else 0

noncomputable def cut (H : Finset (Finset V)) (w : Finset V → ℝ) (S : Finset V) : ℝ :=
  ∑ e ∈ H, w e * edgeCut e S

def separated (A : I → Finset V) : Prop := ∀ i j, i ≠ j → Disjoint (A i) (A j)

def rainbow (e : Finset V) (A : I → Finset V) : Prop := ∀ i, (e ∩ A i).card = 1

def sign (J : Finset I) : ℝ := (-1) ^ J.card

omit [Fintype I] in
theorem sign_insert (J : Finset I) (i : I) (hi : i ∉ J) : sign (insert i J) = -sign J := by
  simp [sign, Finset.card_insert_of_notMem hi, pow_succ]

theorem alternating_cancel (F : Finset I → ℝ) (i : I)
    (h : ∀ J : Finset I, i ∉ J → F (insert i J) = F J) :
    ∑ J ∈ (univ : Finset I).powerset, sign J * F J = 0 := by
  classical
  have he : insert i (univ.erase i : Finset I) = univ := Finset.insert_erase (mem_univ i)
  rw [← he, sum_powerset_insert (notMem_erase i univ)]
  rw [← sum_add_distrib]
  apply sum_eq_zero
  intro J hJ
  have hi : i ∉ J := fun hh => notMem_erase i univ ((mem_powerset.mp hJ) hh)
  rw [sign_insert _ _ hi, h J hi]
  ring

theorem sign_sum (i : I) : ∑ J ∈ (univ : Finset I).powerset, sign J = 0 := by
  simpa using alternating_cancel (fun _ => (1:ℝ)) i (by intros; rfl)

omit [Fintype I] in
theorem edgeCut_missing (e : Finset V) (A : I → Finset V) (i : I)
    (h : ∀ x ∈ e, x ∉ A i) (J : Finset I) :
    edgeCut e (unionCells A (insert i J)) = edgeCut e (unionCells A J) := by
  classical
  have hm : ∀ x ∈ e, x ∈ unionCells A (insert i J) ↔ x ∈ unionCells A J := by
    intro x hx
    simp only [unionCells, mem_biUnion, mem_insert]
    constructor
    · rintro ⟨a,ha,hxa⟩
      rcases ha with rfl | ha
      · exact (h x hx hxa).elim
      · exact ⟨a,ha,hxa⟩
    · rintro ⟨a,ha,hxa⟩
      exact ⟨a,Or.inr ha,hxa⟩
  have hc : crosses e (unionCells A (insert i J)) ↔ crosses e (unionCells A J) := by
    unfold crosses
    exact and_congr (exists_congr fun x => and_congr_right fun hx => hm x hx)
      (exists_congr fun x => and_congr_right fun hx => not_congr (hm x hx))
  simp [edgeCut,hc]

theorem all_hit_rainbow (e : Finset V) (A : I → Finset V)
    (hsep : separated A) (hcard : e.card = Fintype.card I)
    (hhit : ∀ i, ∃ x ∈ e, x ∈ A i) :
    rainbow e A ∧ e ⊆ unionCells A univ := by
  classical
  choose f hf hfA using hhit
  have hfi : Function.Injective f := by
    intro i j hij
    by_contra hn
    exact Finset.disjoint_left.mp (hsep i j hn) (hfA i) (hij ▸ hfA j)
  have hs : univ.image f ⊆ e := by
    intro x hx
    obtain ⟨i,_,rfl⟩ := mem_image.mp hx
    exact hf i
  have hc : (univ.image f).card = e.card := by
    rw [card_image_of_injective _ hfi,card_univ,hcard]
  have he : univ.image f = e := eq_of_subset_of_card_le hs hc.ge
  have hpart : ∀ i, e ∩ A i = {f i} := by
    intro i
    ext x
    constructor
    · intro hx
      obtain ⟨j,_,rfl⟩ := mem_image.mp (he ▸ (mem_inter.mp hx).1)
      have hji : j=i := by
        by_contra hn
        exact Finset.disjoint_left.mp (hsep j i hn) (hfA j) (mem_inter.mp hx).2
      simp [hji]
    · intro hx
      have hxf : x=f i := mem_singleton.mp hx
      subst x
      exact mem_inter.mpr ⟨hf i,hfA i⟩
  constructor
  · intro i
    rw [hpart i,card_singleton]
  · intro x hx
    obtain ⟨i,_,rfl⟩ := mem_image.mp (he ▸ hx)
    exact mem_biUnion.mpr ⟨i,mem_univ i,hfA i⟩

omit [DecidableEq I] [Fintype I] in
theorem rainbow_hit (e : Finset V) (A : I → Finset V) (h : rainbow e A) :
    ∀ i, ∃ x ∈ e, x ∈ A i := by
  intro i
  have hc := h i
  obtain ⟨x,hx⟩ := card_pos.mp (show 0 < (e ∩ A i).card by omega)
  exact ⟨x,(mem_inter.mp hx).1,(mem_inter.mp hx).2⟩

theorem full_cells_crosses (e : Finset V) (A : I → Finset V)
    (hsep : separated A) (hcard : e.card = Fintype.card I)
    (hhit : ∀ i, ∃ x ∈ e, x ∈ A i) (J : Finset I) :
    crosses e (unionCells A J) ↔ J ≠ ∅ ∧ J ≠ univ := by
  classical
  have hcover := (all_hit_rainbow e A hsep hcard hhit).2
  constructor
  · rintro ⟨⟨x,hxe,hxJ⟩,⟨y,hye,hyJ⟩⟩
    refine ⟨?_,?_⟩
    · intro he
      subst J
      simp [unionCells] at hxJ
    · intro he
      subst J
      exact hyJ (hcover hye)
  · rintro ⟨hn,hnu⟩
    obtain ⟨i,hi⟩ := nonempty_iff_ne_empty.mpr hn
    have hx : ∃ j : I, j ∉ J := by
      by_contra! h
      exact hnu (eq_univ_of_forall h)
    obtain ⟨j,hj⟩ := hx
    obtain ⟨x,hxe,hxi⟩ := hhit i
    obtain ⟨y,hye,hyj⟩ := hhit j
    refine ⟨⟨x,hxe,mem_biUnion.mpr ⟨i,hi,hxi⟩⟩,⟨y,hye,?_⟩⟩
    intro hy
    obtain ⟨k,hk,hyk⟩ := mem_biUnion.mp hy
    exact disjoint_left.mp (hsep j k (by intro h; exact hj (h ▸ hk))) hyj hyk

omit [DecidableEq I] in
theorem sign_univ_even (heven : Even (Fintype.card I)) : sign (univ : Finset I)=1 := by
  obtain ⟨k,hk⟩ := heven
  simp [sign,card_univ,hk,pow_add,←mul_pow]

noncomputable def alternatingEdge (e : Finset V) (A : I → Finset V) : ℝ :=
    ∑ J ∈ (univ:Finset I).powerset, sign J * edgeCut e (unionCells A J)

open Classical in
theorem alternating_edge (e : Finset V) (A : I → Finset V)
    (hsep : separated A) (hcard : e.card = Fintype.card I)
    (hpos : 0 < Fintype.card I) (heven : Even (Fintype.card I)) :
    alternatingEdge e A = (if rainbow e A then -2 else 0) := by
  classical
  by_cases hh : ∀ i, ∃ x ∈ e, x ∈ A i
  · have hr := (all_hit_rainbow e A hsep hcard hh).1
    rw [if_pos hr]
    unfold alternatingEdge
    have hne : (univ : Finset I) ≠ ∅ := by
      intro h
      have hc := congrArg Finset.card h
      simp at hc
      omega
    have hpoint : ∀ J : Finset I, edgeCut e (unionCells A J) =
        1 - (if J=∅ then 1 else 0) - (if J=univ then 1 else 0) := by
      intro J
      unfold edgeCut
      rw [if_congr (full_cells_crosses e A hsep hcard hh J) rfl rfl]
      by_cases h0 : J=∅
      · subst J
        simp [Ne.symm hne]
      · by_cases h1 : J=univ
        · subst J
          simp [hne]
        · simp [h0,h1]
    simp_rw [hpoint,mul_sub,mul_one]
    rw [sum_sub_distrib,sum_sub_distrib]
    obtain ⟨i⟩ := Fintype.card_pos_iff.mp hpos
    rw [sign_sum i]
    have h0 : (∑ J ∈ (univ : Finset I).powerset, sign J * (if J=∅ then 1 else 0))=1 := by
      simp [mul_ite,sign]
    have h1 : (∑ J ∈ (univ : Finset I).powerset, sign J * (if J=univ then 1 else 0))=1 := by
      simp [mul_ite,sign_univ_even heven]
    rw [h0,h1]
    norm_num
  · push Not at hh
    obtain ⟨i,hi⟩ := hh
    have hn : ¬ rainbow e A := by
      intro hr
      obtain ⟨x,hxe,hxi⟩ := rainbow_hit e A hr i
      exact hi x hxe hxi
    rw [if_neg hn]
    exact alternating_cancel (fun J => edgeCut e (unionCells A J)) i (fun J _ => edgeCut_missing e A i hi J)

noncomputable def rainbowMass (H : Finset (Finset V)) (w : Finset V → ℝ) (A : I → Finset V) : ℝ := by
  classical
  exact ∑ e ∈ H.filter (fun e => rainbow e A), w e

/-- Exact weighted rainbow mass from at most 2^r cut values, without any edge queries. -/
theorem even_uniform_cut_mass (H : Finset (Finset V)) (w : Finset V → ℝ)
    (A : I → Finset V) (hsep : separated A)
    (hcard : ∀ e ∈ H, e.card = Fintype.card I)
    (hpos : 0 < Fintype.card I) (heven : Even (Fintype.card I)) :
    -(1/2:ℝ) * (∑ J ∈ (univ:Finset I).powerset, sign J * cut H w (unionCells A J))
      = rainbowMass H w A := by
  classical
  unfold cut rainbowMass
  have hx : (∑ J ∈ (univ:Finset I).powerset, sign J * ∑ e ∈ H, w e * edgeCut e (unionCells A J)) =
      ∑ e ∈ H, w e * alternatingEdge e A := by
    unfold alternatingEdge
    simp only [mul_sum]
    rw [sum_comm]
    apply sum_congr rfl
    intro e he
    apply sum_congr rfl
    intro J hJ
    ring
  rw [hx,mul_sum,sum_filter]
  apply sum_congr rfl
  intro e he
  have hh := alternating_edge e A hsep (hcard e he) hpos heven
  rw [hh]
  by_cases hr : rainbow e A <;> simp [hr]; ring

section Colorings
variable [Fintype V]

def colorCells (c : V → I) (i:I) : Finset V := univ.filter fun x => c x=i

omit [DecidableEq V] [Fintype I] in
theorem colorCells_separated (c : V → I) : separated (colorCells c) := by
  intro i j hij
  apply disjoint_left.mpr
  intro x hi hj
  simp [colorCells] at hi hj
  exact hij (hi.symm.trans hj)

omit [Fintype I] in
theorem rainbow_color_iff (e : Finset V) (c : V → I) :
    rainbow e (colorCells c) ↔ Function.Bijective (fun x:e => c x.1) := by
  classical
  constructor
  · intro hr
    constructor
    · intro x y hxy
      have hx : x.1 ∈ e ∩ colorCells c (c x.1) := mem_inter.mpr ⟨x.2,by simp [colorCells]⟩
      have hy : y.1 ∈ e ∩ colorCells c (c x.1) := mem_inter.mpr ⟨y.2,by simp [colorCells,hxy]⟩
      obtain ⟨z,hz⟩ := card_eq_one.mp (hr (c x.1))
      rw [hz,mem_singleton] at hx hy
      exact Subtype.ext (hx.trans hy.symm)
    · intro i
      obtain ⟨x,hx⟩ := card_pos.mp (show 0<(e∩colorCells c i).card by rw [hr i]; decide)
      exact ⟨⟨x,(mem_inter.mp hx).1⟩,by simpa [colorCells] using (mem_inter.mp hx).2⟩
  · intro hb i
    obtain ⟨x,hx⟩ := hb.2 i
    have he : e ∩ colorCells c i = {x.1} := by
      ext y
      simp only [mem_inter, colorCells, mem_filter, mem_univ,true_and,mem_singleton]
      constructor
      · rintro ⟨hy,hyc⟩
        have heq : (⟨y,hy⟩ : e) = x := hb.1 (show c y=c x.1 from hyc.trans hx.symm)
        exact congrArg Subtype.val heq
      · intro h
        subst y
        exact ⟨x.2,hx⟩
    rw [he,card_singleton]

noncomputable def rainbowColorEquiv (e : Finset V) :
    {c : V → I // rainbow e (colorCells c)} ≃ (e ≃ I) × ({x:V // x∉e} → I) := by
  classical
  refine
    { toFun := fun c => (Equiv.ofBijective (fun x:e => c.1 x.1) ((rainbow_color_iff e c.1).mp c.2),
        fun x => c.1 x.1)
      invFun := fun p => ⟨fun x => if h:x∈e then p.1 ⟨x,h⟩ else p.2 ⟨x,h⟩,?_⟩
      left_inv := ?_
      right_inv := ?_ }
  · apply (rainbow_color_iff _ _).mpr
    have hf : (fun x:e => if h:x.1∈e then p.1 ⟨x.1,h⟩ else p.2 ⟨x.1,h⟩)=p.1 := by
      funext x
      simp [x.2]
    rw [hf]
    exact p.1.bijective
  · intro c
    apply Subtype.ext
    funext x
    by_cases hx : x∈e <;> simp [hx]
  · intro p
    apply Prod.ext
    · ext x
      simp
    · funext x
      simp [x.2]

theorem rainbow_color_count (e:Finset V) (hcard:e.card=Fintype.card I) :
    Nat.card {c:V→I // rainbow e (colorCells c)} =
      (Fintype.card I).factorial * (Fintype.card I)^(Fintype.card V-Fintype.card I) := by
  classical
  rw [Nat.card_congr (rainbowColorEquiv e),Nat.card_prod]
  have he : Fintype.card e=Fintype.card I := by rw [Fintype.card_coe,hcard]
  let E := Fintype.equivOfCardEq he
  rw [Nat.card_congr (Equiv.equivCongr E (Equiv.refl I))]
  simp only [Nat.card_eq_fintype_card,Fintype.card_perm,Fintype.card_fun,Fintype.card_subtype_compl]
  rw [Fintype.card_coe,hcard]


noncomputable def coloringAverage (f : (V→I)→ℝ) : ℝ := (∑ c, f c) / (Fintype.card I : ℝ)^(Fintype.card V)
noncomputable def rainbowProb : ℝ := ((Fintype.card I).factorial : ℝ)/(Fintype.card I:ℝ)^(Fintype.card I)

open Classical in
theorem average_rainbow_indicator (e : Finset V) (hcard : e.card=Fintype.card I)
    (hpos : 0<Fintype.card I) :
    coloringAverage (fun c : V→I => if rainbow e (colorCells c) then 1 else 0) =
    rainbowProb (I:=I) := by
  classical
  unfold coloringAverage rainbowProb
  rw [sum_boole,←Fintype.card_subtype,←Nat.card_eq_fintype_card,rainbow_color_count e hcard]
  push_cast
  have hc : Fintype.card I ≤ Fintype.card V := hcard ▸ card_le_univ e
  have hp : (Fintype.card I:ℝ)≠0 := by exact_mod_cast (ne_of_gt hpos)
  have he : Fintype.card V = Fintype.card V - Fintype.card I + Fintype.card I :=
    (Nat.sub_add_cancel hc).symm
  conv_lhs => rw [he,pow_add]
  field_simp
  simp

noncomputable def totalWeight (H : Finset (Finset V)) (w:Finset V→ℝ) := ∑ e∈H,w e

omit [DecidableEq I] [Fintype I] [Fintype V] in
theorem rainbowMass_nonneg (H : Finset (Finset V)) (w:Finset V→ℝ) (A:I→Finset V)
    (hw : ∀ e∈H,0≤w e) : 0≤rainbowMass H w A := by
  classical
  unfold rainbowMass
  exact sum_nonneg fun e he => hw e (mem_filter.mp he).1

omit [DecidableEq I] [Fintype I] [Fintype V] in
theorem rainbowMass_le_total (H : Finset (Finset V)) (w:Finset V→ℝ) (A:I→Finset V)
    (hw : ∀ e∈H,0≤w e) : rainbowMass H w A≤totalWeight H w := by
  classical
  unfold rainbowMass totalWeight
  exact sum_le_sum_of_subset_of_nonneg (filter_subset _ _) (by intro e he _; exact hw e he)

omit [DecidableEq I] [Fintype I] [Fintype V] in
theorem rainbow_edge_le_mass (H : Finset (Finset V)) (w:Finset V→ℝ) (A:I→Finset V)
    (hw : ∀ e∈H,0≤w e) (e:Finset V) (he:e∈H) (hr:rainbow e A) : w e≤rainbowMass H w A := by
  classical
  unfold rainbowMass
  exact single_le_sum (fun x hx=>hw x (mem_filter.mp hx).1) (mem_filter.mpr ⟨he,hr⟩)

noncomputable def trialEdge (H : Finset (Finset V)) (w:Finset V→ℝ) (e:Finset V) (c:V→I) : ℝ := by
  classical
  exact rainbowMass H w (colorCells c) / totalWeight H w *
    (if rainbow e (colorCells c) then w e / rainbowMass H w (colorCells c) else 0)

omit [Fintype I] in
open Classical in
theorem trial_edge_pointwise (H : Finset (Finset V)) (w:Finset V→ℝ)
    (hw : ∀ e∈H,0≤w e) (e:Finset V) (he:e∈H) (c:V→I) :
    trialEdge H w e c = (if rainbow e (colorCells c) then 1 else 0) * (w e/totalWeight H w) := by
  classical
  unfold trialEdge
  by_cases hr : rainbow e (colorCells c)
  · rw [if_pos hr,if_pos hr,one_mul]
    by_cases hz : rainbowMass H w (colorCells c)=0
    · have h := rainbow_edge_le_mass H w (colorCells c) hw e he hr
      have hwz : w e=0 := le_antisymm (hz ▸ h) (hw e he)
      simp [hwz,hz]
    · field_simp
  · simp [hr]

theorem average_trial_edge (H : Finset (Finset V)) (w:Finset V→ℝ)
    (hw : ∀ e∈H,0≤w e) (e:Finset V) (he:e∈H) (hcard:e.card=Fintype.card I)
    (hpos:0<Fintype.card I) :
    coloringAverage (trialEdge (I:=I) H w e) = rainbowProb (I:=I) * (w e/totalWeight H w) := by
  classical
  have hh := average_rainbow_indicator e hcard hpos
  unfold coloringAverage at *
  simp_rw [trial_edge_pointwise H w hw e he,←sum_mul]
  rw [mul_div_right_comm,hh]

theorem rainbowMass_sum (H : Finset (Finset V)) (w:Finset V→ℝ)
    (hcard:∀ e∈H,e.card=Fintype.card I) (hpos:0<Fintype.card I) :
    coloringAverage (fun c : V→I => rainbowMass H w (colorCells c)) =
      rainbowProb (I:=I)*totalWeight H w := by
  classical
  unfold coloringAverage
  have hx : (∑ c : V→I, rainbowMass H w (colorCells c)) =
      ∑ e∈H, (∑ c : V→I, if rainbow e (colorCells c) then (1:ℝ) else 0)*w e := by
    unfold rainbowMass
    simp only [sum_filter, sum_mul]
    rw [sum_comm]
    apply sum_congr rfl
    intro e he
    apply sum_congr rfl
    intro c hc
    by_cases h : rainbow e (colorCells c) <;> simp [h]
  rw [hx,sum_div]
  unfold totalWeight
  rw [mul_sum]
  apply sum_congr rfl
  intro e he
  rw [mul_div_right_comm]
  have hh := average_rainbow_indicator e (hcard e he) hpos
  unfold coloringAverage at hh
  rw [hh]

theorem average_acceptance (H : Finset (Finset V)) (w:Finset V→ℝ)
    (hcard:∀ e∈H,e.card=Fintype.card I) (hpos:0<Fintype.card I)
    (hW:totalWeight H w≠0):
    coloringAverage (fun c : V→I => rainbowMass H w (colorCells c)/totalWeight H w) =
      rainbowProb (I:=I) := by
  unfold coloringAverage
  rw [←sum_div,div_right_comm]
  have hh := rainbowMass_sum H w hcard hpos
  unfold coloringAverage at hh
  rw [hh]
  field_simp

/-- Exact output distribution conditional on accepting one uniformly random coloring. -/
theorem conditional_edge_law (H : Finset (Finset V)) (w:Finset V→ℝ)
    (hw:∀ e∈H,0≤w e) (hcard:∀ e∈H,e.card=Fintype.card I)
    (hpos:0<Fintype.card I) (hW:totalWeight H w≠0) (e:Finset V) (he:e∈H) :
    coloringAverage (trialEdge (I:=I) H w e) /
      coloringAverage (fun c:V→I => rainbowMass H w (colorCells c)/totalWeight H w) =
      w e/totalWeight H w := by
  rw [average_trial_edge H w hw e he (hcard e he) hpos,average_acceptance H w hcard hpos hW]
  have hp : rainbowProb (I:=I)≠0 := by
    unfold rainbowProb
    positivity
  field_simp

end Colorings

theorem rainbow_split (e : Finset V) (A : I→Finset V) (i:I) (B C:Finset V)
    (hd:Disjoint B C) (hu:B∪C=A i) (hsep:separated A) (hcard:e.card=Fintype.card I) :
    (rainbow e A ↔ rainbow e (Function.update A i B) ∨ rainbow e (Function.update A i C)) ∧
      ¬(rainbow e (Function.update A i B) ∧ rainbow e (Function.update A i C)) := by
  classical
  have hi : (e∩A i).card=(e∩B).card+(e∩C).card := by
    rw [←hu,inter_union_distrib_left,card_union_of_disjoint]
    exact hd.mono inter_subset_right inter_subset_right
  have hupdate : ∀ D:Finset V, rainbow e (Function.update A i D) ↔
      (e∩D).card=1 ∧ ∀ j, j≠i → (e∩A j).card=1 := by
    intro D
    unfold rainbow
    constructor
    · intro h
      refine ⟨by simpa using h i,?_⟩
      intro j hj
      simpa [Function.update_of_ne hj] using h j
    · rintro ⟨h0,h1⟩ j
      by_cases hj:j=i
      · subst j
        simpa using h0
      · simpa [Function.update_of_ne hj] using h1 j hj
  have hback : ∀ D:Finset V, D⊆A i → rainbow e (Function.update A i D) → rainbow e A := by
    intro D hs hr
    apply (all_hit_rainbow e A hsep hcard ?_).1
    intro j
    obtain ⟨x,hxe,hx⟩ := rainbow_hit e _ hr j
    refine ⟨x,hxe,?_⟩
    by_cases hj:j=i
    · subst j
      exact hs (by simpa using hx)
    · simpa [Function.update_of_ne hj] using hx
  have hb:B⊆A i:=by rw [←hu]; exact subset_union_left
  have hc:C⊆A i:=by rw [←hu]; exact subset_union_right
  constructor
  · constructor
    · intro hr
      have h := hr i
      have h0 : (e∩B).card=1 ∨ (e∩C).card=1 := by omega
      rcases h0 with hB|hC
      · exact Or.inl ((hupdate B).mpr ⟨hB,fun j _=>hr j⟩)
      · exact Or.inr ((hupdate C).mpr ⟨hC,fun j _=>hr j⟩)
    · rintro (hr|hr)
      · exact hback B hb hr
      · exact hback C hc hr
  · rintro ⟨hB,hC⟩
    have hr:=hback B hb hB
    have h0:=hr i
    have h1:=((hupdate B).mp hB).1
    have h2:=((hupdate C).mp hC).1
    omega

theorem rainbow_mass_split (H : Finset (Finset V)) (w:Finset V→ℝ) (A:I→Finset V)
    (i:I) (B C:Finset V) (hd:Disjoint B C) (hu:B∪C=A i) (hsep:separated A)
    (hcard:∀ e∈H,e.card=Fintype.card I) :
    rainbowMass H w A = rainbowMass H w (Function.update A i B) + rainbowMass H w (Function.update A i C) := by
  classical
  unfold rainbowMass
  simp only [sum_filter,←sum_add_distrib]
  apply sum_congr rfl
  intro e he
  obtain ⟨hh,hn⟩ := rainbow_split e A i B C hd hu hsep (hcard e he)
  by_cases hB:rainbow e (Function.update A i B)
  · have hC:¬rainbow e (Function.update A i C):=fun h=>hn ⟨hB,h⟩
    simp [hB,hC,hh]
  · by_cases hC:rainbow e (Function.update A i C)
    · simp [hB,hC,hh]
    · simp [hB,hC,hh]

omit [DecidableEq V] [Fintype I] in
theorem separated_update_subset (A:I→Finset V) (i:I) (D:Finset V)
    (hsep:separated A) (hD:D⊆A i) : separated (Function.update A i D) := by
  intro j k hjk
  by_cases hj:j=i
  · subst j
    have hk:k≠i:=Ne.symm hjk
    simpa [Function.update_of_ne hk] using (hsep i k hjk).mono_left hD
  · by_cases hk:k=i
    · subst k
      simpa [Function.update_of_ne hj] using (hsep j i hj).mono_right hD
    · simpa [Function.update_of_ne hj,Function.update_of_ne hk] using hsep j k hjk

omit [DecidableEq I] in
theorem rainbow_singleton_iff (e:Finset V) (f:I→V) (hf:Function.Injective f)
    (hc:e.card=Fintype.card I) :
    rainbow e (fun i=>{f i}) ↔ e=univ.image f := by
  classical
  constructor
  · intro hr
    have hs:univ.image f⊆e:=by
      intro x hx
      obtain ⟨i,_,rfl⟩:=mem_image.mp hx
      obtain ⟨x,hxe,hxi⟩:=rainbow_hit e _ hr i
      simpa [mem_singleton.mp hxi] using hxe
    exact (eq_of_subset_of_card_le hs (by rw [card_image_of_injective _ hf,card_univ,hc])).symm
  · rintro rfl
    intro i
    have he : univ.image f ∩ {f i} = {f i} := by
      ext x
      simp only [mem_inter,mem_image,mem_univ,true_and,mem_singleton]
      constructor
      · exact And.right
      · intro h
        exact ⟨⟨i,h.symm⟩,h⟩
    rw [he,card_singleton]


inductive Refinement : (I → Finset V) → Type _
  | singleton (f : I → V) (hf:Function.Injective f) : Refinement (fun i=>{f i})
  | empty (A : I→Finset V) (i:I) (hi:A i=∅) : Refinement A
  | branch (A : I→Finset V) (i:I) (B C:Finset V)
      (hd:Disjoint B C) (hu:B∪C=A i) (hbal:B.card=(A i).card/2) :
      Refinement (Function.update A i B) → Refinement (Function.update A i C) → Refinement A

noncomputable def runRefinement (H:Finset (Finset V)) (w:Finset V→ℝ) (e:Finset V) :
    {A:I→Finset V}→Refinement A→ℝ
  | _, .singleton f _ => if e=univ.image f ∧ e∈H ∧ w e≠0 then 1 else 0
  | _, .empty _ _ _ => 0
  | A, .branch _ i B C _ _ _ tB tC =>
    rainbowMass H w (Function.update A i B)/rainbowMass H w A * runRefinement H w e tB +
    rainbowMass H w (Function.update A i C)/rainbowMass H w A * runRefinement H w e tC

open Classical in
theorem runRefinement_exact (H:Finset (Finset V)) (w:Finset V→ℝ)
    (hw:∀ e∈H,0≤w e) (hcard:∀ e∈H,e.card=Fintype.card I) (e:Finset V) (he:e∈H)
    {A:I→Finset V} (t:Refinement A) (hsep:separated A) :
    runRefinement H w e t = if rainbow e A then w e/rainbowMass H w A else 0 := by
  classical
  induction t with
  | singleton f hf =>
    rw [runRefinement,rainbow_singleton_iff e f hf (hcard e he)]
    by_cases h:e=univ.image f
    · have hm:rainbowMass H w (fun i=>{f i})=w e:=by
        unfold rainbowMass
        rw [sum_eq_single e]
        · intro b hb hbe
          have hr:rainbow b (fun i=>{f i}):=(mem_filter.mp hb).2
          have heq: b=univ.image f:=(rainbow_singleton_iff b f hf (hcard b (mem_filter.mp hb).1)).mp hr
          exact (hbe (heq.trans h.symm)).elim
        · intro hn
          exact (hn (mem_filter.mpr ⟨he,(rainbow_singleton_iff e f hf (hcard e he)).mpr h⟩)).elim
      subst e
      rw [hm,if_pos rfl]
      by_cases hz:w (univ.image f)=0 <;> simp [he,hz]
    · simp [h]
  | empty A i hi =>
    have hn:¬rainbow e A:=by
      intro hr
      have hh:=hr i
      simp [hi] at hh
    simp [runRefinement,hn]
  | branch A i B C hd hu hbal tB tC ihB ihC =>
    have hB:B⊆A i:=by rw [←hu]; exact subset_union_left
    have hC:C⊆A i:=by rw [←hu]; exact subset_union_right
    rw [runRefinement,ihB (separated_update_subset A i B hsep hB),
      ihC (separated_update_subset A i C hsep hC)]
    obtain ⟨hh,hn⟩:=rainbow_split e A i B C hd hu hsep (hcard e he)
    by_cases hrB:rainbow e (Function.update A i B)
    · have hrC:¬rainbow e (Function.update A i C):=fun h=>hn ⟨hrB,h⟩
      rw [if_pos hrB,if_neg hrC,if_pos (hh.mpr (Or.inl hrB)),mul_zero,add_zero]
      by_cases hz:rainbowMass H w (Function.update A i B)=0
      · have hwz:w e=0:=le_antisymm (hz ▸ rainbow_edge_le_mass H w _ hw e he hrB) (hw e he)
        simp [hwz]
      · field_simp
    · by_cases hrC:rainbow e (Function.update A i C)
      · rw [if_neg hrB,if_pos hrC,if_pos (hh.mpr (Or.inr hrC)),mul_zero,zero_add]
        by_cases hz:rainbowMass H w (Function.update A i C)=0
        · have hwz:w e=0:=le_antisymm (hz ▸ rainbow_edge_le_mass H w _ hw e he hrC) (hw e he)
          simp [hwz]
        · field_simp
      · have hr:¬rainbow e A:=fun h=>(hh.mp h).elim hrB hrC
        simp [hr,hrB,hrC]

omit [DecidableEq V] in
theorem refinement_measure_lt (A:I→Finset V) (i:I) (D:Finset V) (hc:D.card<(A i).card) :
    (∑ j, (Function.update A i D j).card) < ∑ j, (A j).card := by
  classical
  rw [←sum_erase_add _ _ (mem_univ i),←sum_erase_add _ _ (mem_univ i)]
  have ht:(∑ j ∈ univ.erase i,(Function.update A i D j).card) =
      ∑ j ∈ univ.erase i,(A j).card := by
    apply sum_congr rfl
    intro j hj
    rw [Function.update_of_ne (mem_erase.mp hj).1]
  rw [ht,Function.update_self]
  omega

theorem exists_refinement (A:I→Finset V) (hsep:separated A) : Nonempty (Refinement A) := by
  classical
  let m:=∑ j,(A j).card
  have haux:∀ n:ℕ,∀ A:I→Finset V,(∑ j,(A j).card)=n→separated A→Nonempty (Refinement A):=by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro A hm hsep
      by_cases h0:∃ i,A i=∅
      · obtain ⟨i,hi⟩:=h0
        exact ⟨.empty A i hi⟩
      by_cases h1:∀ i,(A i).card=1
      · choose f hf using fun i=>card_eq_one.mp (h1 i)
        have hfi:Function.Injective f:=by
          intro i j hij
          by_contra hn
          have hi:f i∈A i:=by rw [hf i]; simp
          have hj:f i∈A j:=by rw [hf j,hij]; simp
          exact disjoint_left.mp (hsep i j hn) hi hj
        have he:A=(fun i=>{f i}):=funext hf
        rw [he]
        exact ⟨.singleton f hfi⟩
      · push Not at h1
        obtain ⟨i,hi⟩:=h1
        have hp:0<(A i).card:=card_pos.mpr (nonempty_iff_ne_empty.mpr (fun hh=>h0 ⟨i,hh⟩))
        have ht:1<(A i).card:=by omega
        obtain ⟨B,hb,hbal⟩:=exists_subset_card_eq (show (A i).card/2≤(A i).card by omega)
        let C:Finset V:=A i \ B
        have hd:Disjoint B C:=disjoint_sdiff
        have hu:B∪C=A i:=union_sdiff_of_subset hb
        have hc:C⊆A i:=sdiff_subset
        have hbcard:B.card<(A i).card:=by omega
        have hccard:C.card<(A i).card:=by
          change (A i \ B).card<(A i).card
          rw [card_sdiff_of_subset hb]
          omega
        obtain ⟨tB⟩:=ih _ (hm ▸ refinement_measure_lt A i B hbcard) _ rfl (separated_update_subset A i B hsep hb)
        obtain ⟨tC⟩:=ih _ (hm ▸ refinement_measure_lt A i C hccard) _ rfl (separated_update_subset A i C hsep hc)
        exact ⟨.branch A i B C hd hu hbal tB tC⟩
  exact haux m A rfl hsep

noncomputable def oracleMass (H:Finset (Finset V)) (w:Finset V→ℝ) (A:I→Finset V) : ℝ :=
  -(1/2:ℝ) * ∑ J ∈ (univ:Finset I).powerset, sign J * cut H w (unionCells A J)

theorem oracleMass_eq (H:Finset (Finset V)) (w:Finset V→ℝ) (A:I→Finset V)
    (hsep:separated A) (hcard:∀ e∈H,e.card=Fintype.card I)
    (hpos:0<Fintype.card I) (heven:Even (Fintype.card I)) :
    oracleMass H w A=rainbowMass H w A:=even_uniform_cut_mass H w A hsep hcard hpos heven

noncomputable def oracleRefinement (H:Finset (Finset V)) (w:Finset V→ℝ) (e:Finset V) :
    {A:I→Finset V}→Refinement A→ℝ
  | _, .singleton f _ => if e=univ.image f ∧ oracleMass H w (fun i=>{f i})≠0 then 1 else 0
  | _, .empty _ _ _ => 0
  | A, .branch _ i B C _ _ _ tB tC =>
    oracleMass H w (Function.update A i B)/oracleMass H w A * oracleRefinement H w e tB +
    oracleMass H w (Function.update A i C)/oracleMass H w A * oracleRefinement H w e tC

theorem oracleRefinement_eq (H:Finset (Finset V)) (w:Finset V→ℝ) (e:Finset V) (he:e∈H)
    (hcard:∀ e∈H,e.card=Fintype.card I) (hpos:0<Fintype.card I) (heven:Even (Fintype.card I))
    {A:I→Finset V} (t:Refinement A) (hsep:separated A) :
    oracleRefinement H w e t=runRefinement H w e t := by
  classical
  induction t with
  | singleton f hf =>
    rw [oracleRefinement,runRefinement,oracleMass_eq H w _ hsep hcard hpos heven]
    by_cases h:e=univ.image f
    · have hm:rainbowMass H w (fun i=>{f i})=w e:=by
        unfold rainbowMass
        rw [sum_eq_single e]
        · intro b hb hbe
          have hr:rainbow b (fun i=>{f i}):=(mem_filter.mp hb).2
          have heq: b=univ.image f:=(rainbow_singleton_iff b f hf (hcard b (mem_filter.mp hb).1)).mp hr
          exact (hbe (heq.trans h.symm)).elim
        · intro hn
          exact (hn (mem_filter.mpr ⟨he,(rainbow_singleton_iff e f hf (hcard e he)).mpr h⟩)).elim
      rw [hm]
      subst e
      simp [he]
    · simp [h]
  | empty A i hi => rfl
  | branch A i B C hd hu hbal tB tC ihB ihC =>
    have hB:B⊆A i:=by rw [←hu]; exact subset_union_left
    have hC:C⊆A i:=by rw [←hu]; exact subset_union_right
    have hsB:=separated_update_subset A i B hsep hB
    have hsC:=separated_update_subset A i C hsep hC
    rw [oracleRefinement,runRefinement,ihB hsB,ihC hsC,
      oracleMass_eq H w _ hsep hcard hpos heven,
      oracleMass_eq H w _ hsB hcard hpos heven,
      oracleMass_eq H w _ hsC hcard hpos heven]

section OracleSampler
variable [Fintype V]

noncomputable def chooseRefinement (c:V→I) : Refinement (colorCells c) :=
  Classical.choice (exists_refinement (colorCells c) (colorCells_separated c))

/-- Actual finite conditional edge law of the balanced binary tree using only
    alternating sums of weighted CUT values for acceptance and branches. -/
theorem cut_only_sampler (H:Finset (Finset V)) (w:Finset V→ℝ)
    (hw:∀ e∈H,0≤w e) (hcard:∀ e∈H,e.card=Fintype.card I)
    (hpos:0<Fintype.card I) (heven:Even (Fintype.card I)) (hW:totalWeight H w≠0)
    (e:Finset V) (he:e∈H) :
    coloringAverage (fun c:V→I => oracleMass H w (colorCells c)/totalWeight H w *
      oracleRefinement H w e (chooseRefinement c)) /
    coloringAverage (fun c:V→I => oracleMass H w (colorCells c)/totalWeight H w)
      = w e/totalWeight H w := by
  classical
  have hm:∀ c:V→I,oracleMass H w (colorCells c)=rainbowMass H w (colorCells c):=
    fun c=>oracleMass_eq H w _ (colorCells_separated c) hcard hpos heven
  have hr:∀ c:V→I,oracleRefinement H w e (chooseRefinement c)=
      if rainbow e (colorCells c) then w e/rainbowMass H w (colorCells c) else 0:=by
    intro c
    rw [oracleRefinement_eq H w e he hcard hpos heven _ (colorCells_separated c)]
    exact runRefinement_exact H w hw hcard e he _ (colorCells_separated c)
  simp_rw [hm,hr]
  exact conditional_edge_law H w hw hcard hpos hW e he

omit [Fintype V] in
theorem singleton_edge_cut (e:Finset V) (v:V) (hc:2≤e.card) :
    edgeCut e {v}=(if v∈e then 1 else 0) := by
  classical
  unfold edgeCut
  by_cases hv:v∈e
  · rw [if_pos hv,if_pos]
    refine ⟨⟨v,hv,mem_singleton_self _⟩,?_⟩
    have hn:0<(e.erase v).card:=by rw [card_erase_of_mem hv]; omega
    obtain ⟨x,hx⟩:=card_pos.mp hn
    exact ⟨x,(mem_erase.mp hx).2,by simpa using (mem_erase.mp hx).1⟩
  · rw [if_neg hv,if_neg]
    rintro ⟨⟨x,hxe,hxv⟩,_⟩
    exact hv (mem_singleton.mp hxv ▸ hxe)

omit [DecidableEq I] in
theorem singleton_cut_total (H:Finset (Finset V)) (w:Finset V→ℝ)
    (hcard:∀ e∈H,e.card=Fintype.card I) (hsize:2≤Fintype.card I) :
    (∑ v:V, cut H w {v})/(Fintype.card I:ℝ)=totalWeight H w := by
  classical
  unfold cut
  rw [sum_comm]
  have hh : (∑ e∈H,∑ v:V,w e*edgeCut e {v}) =
      ∑ e∈H,w e*(Fintype.card I:ℝ) := by
    apply sum_congr rfl
    intro e he
    rw [←mul_sum]
    congr 1
    simp_rw [singleton_edge_cut e _ ((hcard e he).symm ▸ hsize)]
    rw [sum_boole]
    have hf:univ.filter (fun v:V=>v∈e)=e:=by ext x; simp
    rw [hf,hcard e he]
  rw [hh,←sum_mul]
  have hne:(Fintype.card I:ℝ)≠0:=by exact_mod_cast (show Fintype.card I≠0 by omega)
  unfold totalWeight
  field_simp

noncomputable def oracleTotal (H:Finset (Finset V)) (w:Finset V→ℝ) : ℝ :=
  (∑ v:V,cut H w {v})/(Fintype.card I:ℝ)

/-- Every finite weighted positive even-rank hypergraph admits the exact
    CUT-only finite acceptance/refinement scheme using singleton preprocessing. -/
theorem exact_even_cut_sampling (H:Finset (Finset V)) (w:Finset V→ℝ)
    (hw:∀ e∈H,0≤w e) (hcard:∀ e∈H,e.card=Fintype.card I)
    (hsize:2≤Fintype.card I) (heven:Even (Fintype.card I)) (hW:0<totalWeight H w) :
    coloringAverage (fun c:V→I=>oracleMass H w (colorCells c)/oracleTotal (I:=I) H w)=rainbowProb (I:=I) ∧
    ∀ e∈H,
      coloringAverage (fun c:V→I=>oracleMass H w (colorCells c)/oracleTotal (I:=I) H w *
        oracleRefinement H w e (chooseRefinement c)) /
      coloringAverage (fun c:V→I=>oracleMass H w (colorCells c)/oracleTotal (I:=I) H w)
      = w e/totalWeight H w := by
  have hpos:0<Fintype.card I:=by omega
  have hT:oracleTotal (I:=I) H w=totalWeight H w:=singleton_cut_total H w hcard hsize
  have hm:∀ c:V→I,oracleMass H w (colorCells c)=rainbowMass H w (colorCells c):=
    fun c=>oracleMass_eq H w _ (colorCells_separated c) hcard hpos heven
  simp_rw [hT]
  constructor
  · simp_rw [hm]
    exact average_acceptance H w hcard hpos (ne_of_gt hW)
  · intro e he
    exact cut_only_sampler H w hw hcard hpos heven (ne_of_gt hW) e he

end OracleSampler
end UniformCut

#print axioms UniformCut.sign_insert
#print axioms UniformCut.alternating_cancel
#print axioms UniformCut.sign_sum
#print axioms UniformCut.edgeCut_missing
#print axioms UniformCut.all_hit_rainbow
#print axioms UniformCut.rainbow_hit
#print axioms UniformCut.full_cells_crosses
#print axioms UniformCut.sign_univ_even
#print axioms UniformCut.alternating_edge
#print axioms UniformCut.even_uniform_cut_mass
#print axioms UniformCut.colorCells_separated
#print axioms UniformCut.rainbow_color_iff
#print axioms UniformCut.rainbow_color_count
#print axioms UniformCut.average_rainbow_indicator
#print axioms UniformCut.rainbowMass_nonneg
#print axioms UniformCut.rainbowMass_le_total
#print axioms UniformCut.rainbow_edge_le_mass
#print axioms UniformCut.trial_edge_pointwise
#print axioms UniformCut.average_trial_edge
#print axioms UniformCut.rainbowMass_sum
#print axioms UniformCut.average_acceptance
#print axioms UniformCut.conditional_edge_law
#print axioms UniformCut.rainbow_split
#print axioms UniformCut.rainbow_mass_split
#print axioms UniformCut.separated_update_subset
#print axioms UniformCut.rainbow_singleton_iff
#print axioms UniformCut.runRefinement_exact
#print axioms UniformCut.refinement_measure_lt
#print axioms UniformCut.exists_refinement
#print axioms UniformCut.oracleMass_eq
#print axioms UniformCut.oracleRefinement_eq
#print axioms UniformCut.cut_only_sampler
#print axioms UniformCut.singleton_edge_cut
#print axioms UniformCut.singleton_cut_total
#print axioms UniformCut.exact_even_cut_sampling
