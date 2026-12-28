import LatinDifference
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic
namespace LatinDifference
open Finset
noncomputable section
variable {Q : Type} [Fintype Q] [DecidableEq Q]

def familySupport (F : Finset (Equiv.Perm Q)) : Finset Q :=
  F.biUnion moved

def directedArcs (F : Finset (Equiv.Perm Q)) : Finset (Q×Q) :=
  F.biUnion (fun σ => (moved σ).image (fun a => (a,σ a)))

def diff (P : Finset (Triple Q)) (σ : Equiv.Perm Q) : Finset (Triple Q) :=
  (P \ permuted P σ) ∪ (permuted P σ \ P)

def unionDiff (P : Finset (Triple Q)) (F : Finset (Equiv.Perm Q)) : Finset (Triple Q) :=
  F.biUnion (diff P)

theorem family_fixed (F : Finset (Equiv.Perm Q)) {σ : Equiv.Perm Q} (hσ : σ∈F)
    {a : Q} (ha : a∉familySupport F) : σ a=a := by
  by_contra h
  exact ha (mem_biUnion.mpr ⟨σ,hσ,(moved_iff σ a).mpr h⟩)

theorem family_fixed_symm (F : Finset (Equiv.Perm Q)) {σ : Equiv.Perm Q} (hσ : σ∈F)
    {a : Q} (ha : a∉familySupport F) : σ.symm a=a := by
  apply σ.injective
  rw [σ.apply_symm_apply,family_fixed F hσ ha]

theorem family_moved_image (F : Finset (Equiv.Perm Q)) {σ : Equiv.Perm Q}
    (hσ : σ∈F) (a : Q) : σ a∈familySupport F ↔ a∈familySupport F := by
  constructor
  · intro h
    by_contra hn
    rw [family_fixed F hσ hn] at h
    contradiction
  · intro h
    by_contra hn
    have he := family_fixed_symm F hσ hn
    rw [σ.symm_apply_apply] at he
    exact hn (he ▸ h)

theorem arc_membership (F : Finset (Equiv.Perm Q)) (a b : Q) :
    (a,b)∈directedArcs F ↔ ∃ σ∈F, σ a=b ∧ a≠b := by
  constructor
  · intro h
    obtain ⟨σ,hσ,h⟩ := mem_biUnion.mp h
    obtain ⟨x,hx,he⟩ := mem_image.mp h
    have ha : x=a := congrArg Prod.fst he
    have hb : σ x=b := congrArg Prod.snd he
    subst x
    exact ⟨σ,hσ,hb,fun h => (moved_iff σ a).mp hx (hb.trans h.symm)⟩
  · rintro ⟨σ,hσ,hb,hn⟩
    exact mem_biUnion.mpr ⟨σ,hσ,mem_image.mpr ⟨a,(moved_iff σ a).mpr (by rw [hb]; exact hn.symm),Prod.ext rfl hb⟩⟩

theorem arc_endpoints (F : Finset (Equiv.Perm Q)) {a b : Q}
    (h : (a,b)∈directedArcs F) : a∈familySupport F ∧ b∈familySupport F ∧ a≠b := by
  obtain ⟨σ,hσ,he,hn⟩ := (arc_membership F a b).mp h
  have ha : a∈familySupport F :=
    mem_biUnion.mpr ⟨σ,hσ,(moved_iff σ a).mpr (by rw [he]; exact hn.symm)⟩
  exact ⟨ha,he ▸ (family_moved_image F hσ a).mpr ha,hn⟩

def rectFiber (P : Finset (Triple Q)) (R S : Finset Q) (i j : Fin 3) : Finset (Triple Q) :=
  P.filter (fun x=>x i∈R ∧ x j∈S)

omit [Fintype Q] in
theorem rect_fiber_card (P : Finset (Triple Q)) (h : PairLatin P)
    (R S : Finset Q) (i j : Fin 3) (hij : i≠j) :
    (rectFiber P R S i j).card=R.card*S.card := by
  classical
  let E := pairEquiv P h i j hij
  let e : ↥(rectFiber P R S i j) ≃ ↥R × ↥S :=
    { toFun := fun x => (⟨x.val i,(mem_filter.mp x.property).2.1⟩,
          ⟨x.val j,(mem_filter.mp x.property).2.2⟩)
      invFun := fun x => ⟨(E.symm (x.1.val,x.2.val)).val,mem_filter.mpr ⟨(E.symm (x.1.val,x.2.val)).property,by
        have he := E.apply_symm_apply (x.1.val,x.2.val)
        have hi := congrArg Prod.fst he
        have hj := congrArg Prod.snd he
        change (E.symm (x.1.val,x.2.val)).val i=x.1.val at hi
        change (E.symm (x.1.val,x.2.val)).val j=x.2.val at hj
        rw [hi,hj]
        exact ⟨x.1.property,x.2.property⟩⟩⟩
      left_inv := by
        intro x
        apply Subtype.ext
        change (E.symm (x.val i,x.val j)).val=x.val
        exact congrArg (fun y : ↥P => y.val) (E.symm_apply_apply ⟨x.val,(mem_filter.mp x.property).1⟩)
      right_inv := by
        intro x
        apply Prod.ext
        · apply Subtype.ext
          exact congrArg Prod.fst (E.apply_symm_apply (x.1.val,x.2.val))
        · apply Subtype.ext
          exact congrArg Prod.snd (E.apply_symm_apply (x.1.val,x.2.val)) }
  simpa only [Fintype.card_coe,Fintype.card_prod] using Fintype.card_congr e

def sourceFiber (P : Finset (Triple Q)) (V : Finset Q) (i : Fin 3) (a : Q) : Finset (Triple Q) :=
  P.filter (fun x=>x i=a ∧ ∀ j : Fin 3, j≠i → x j∉V)

theorem source_fiber_bounds_aux (P : Finset (Triple Q)) (h : PairLatin P)
    (V : Finset Q) (i j k : Fin 3) (hij : i≠j) (hik : i≠k) (hjk : j≠k) (a : Q) :
    Fintype.card Q ≤ (sourceFiber P V i a).card+2*V.card ∧
    (sourceFiber P V i a).card≤Fintype.card Q := by
  have hsub : fiber P {a} i ⊆ sourceFiber P V i a ∪ (rectFiber P {a} V i j ∪ rectFiber P {a} V i k) := by
    intro x hx
    have hp := (mem_filter.mp hx).1
    have hi := (mem_filter.mp hx).2
    by_cases hj : x j∈V
    · exact mem_union.mpr (Or.inr (mem_union.mpr (Or.inl (mem_filter.mpr ⟨hp,hi,hj⟩))))
    · by_cases hk : x k∈V
      · exact mem_union.mpr (Or.inr (mem_union.mpr (Or.inr (mem_filter.mpr ⟨hp,hi,hk⟩))))
      · apply mem_union.mpr
        left
        refine mem_filter.mpr ⟨hp,mem_singleton.mp hi,?_⟩
        intro l hl
        have he : l=j ∨ l=k := by
          have h1 := i.isLt
          have h2 := j.isLt
          have h3 := k.isLt
          have h4 := l.isLt
          simp only [Fin.ext_iff] at hij hik hjk hl ⊢
          omega
        rcases he with rfl|rfl
        · exact hj
        · exact hk
  have hcard := card_le_card hsub
  have h1 := card_union_le (sourceFiber P V i a) (rectFiber P {a} V i j ∪ rectFiber P {a} V i k)
  have h2 := card_union_le (rectFiber P {a} V i j) (rectFiber P {a} V i k)
  rw [fiber_card P h {a} i j hij,card_singleton,one_mul] at hcard
  rw [rect_fiber_card P h {a} V i j hij,rect_fiber_card P h {a} V i k hik,card_singleton,one_mul] at h2
  refine ⟨by omega,?_⟩
  have hs : sourceFiber P V i a ⊆ fiber P {a} i := by
    intro x hx
    exact mem_filter.mpr ⟨(mem_filter.mp hx).1,mem_singleton.mpr (mem_filter.mp hx).2.1⟩
  have hc := card_le_card hs
  rwa [fiber_card P h {a} i j hij,card_singleton,one_mul] at hc

theorem source_fiber_bounds (P : Finset (Triple Q)) (h : PairLatin P)
    (V : Finset Q) (i : Fin 3) (a : Q) :
    Fintype.card Q ≤ (sourceFiber P V i a).card+2*V.card ∧
    (sourceFiber P V i a).card≤Fintype.card Q := by
  fin_cases i
  · exact source_fiber_bounds_aux P h V 0 1 2 (by decide) (by decide) (by decide) a
  · exact source_fiber_bounds_aux P h V 1 0 2 (by decide) (by decide) (by decide) a
  · exact source_fiber_bounds_aux P h V 2 0 1 (by decide) (by decide) (by decide) a

def arcBlock (P : Finset (Triple Q)) (V : Finset Q) (i : Fin 3) (a b : Q) :
    Finset (Triple Q) :=
  (sourceFiber P V i a).map (coordPerm (Equiv.swap a b)).toEmbedding

omit [Fintype Q] in
theorem arc_block_card (P : Finset (Triple Q)) (V : Finset Q) (i : Fin 3) (a b : Q) :
    (arcBlock P V i a b).card=(sourceFiber P V i a).card := card_map _

theorem arc_block_bounds (P : Finset (Triple Q)) (h : PairLatin P)
    (V : Finset Q) (i : Fin 3) (a b : Q) :
    Fintype.card Q ≤ (arcBlock P V i a b).card+2*V.card ∧
    (arcBlock P V i a b).card≤Fintype.card Q := by
  rw [arc_block_card]
  exact source_fiber_bounds P h V i a

omit [Fintype Q] in
theorem arc_block_iff (P : Finset (Triple Q)) (V : Finset Q) (i : Fin 3) (a b : Q)
    (ha : a∈V) (hb : b∈V) (z : Triple Q) :
    z∈arcBlock P V i a b ↔ ∃ x∈P, x i=a ∧ z i=b ∧
      ∀ j : Fin 3, j≠i → x j∉V ∧ z j=x j := by
  constructor
  · intro hz
    obtain ⟨x,hx,he⟩ := mem_map.mp hz
    obtain ⟨hp,hi,hother⟩ := mem_filter.mp hx
    refine ⟨x,hp,hi,?_,?_⟩
    · have h := congrFun he i
      change Equiv.swap a b (x i)=z i at h
      rw [hi,Equiv.swap_apply_left] at h
      exact h.symm
    · intro j hj
      have hxj := hother j hj
      have h := congrFun he j
      change Equiv.swap a b (x j)=z j at h
      rw [Equiv.swap_apply_of_ne_of_ne (fun e : x j=a => hxj (by rw [e]; exact ha)) (fun e : x j=b => hxj (by rw [e]; exact hb))] at h
      exact ⟨hxj,h.symm⟩
  · rintro ⟨x,hp,hi,hzi,hother⟩
    apply mem_map.mpr
    refine ⟨x,mem_filter.mpr ⟨hp,hi,fun j hj => (hother j hj).1⟩,?_⟩
    funext j
    change Equiv.swap a b (x j)=z j
    by_cases hj : j=i
    · subst j
      rw [hi,Equiv.swap_apply_left,hzi]
    · have hxj := (hother j hj).1
      rw [Equiv.swap_apply_of_ne_of_ne (fun e : x j=a => hxj (by rw [e]; exact ha)) (fun e : x j=b => hxj (by rw [e]; exact hb)),(hother j hj).2]

omit [Fintype Q] in
theorem arc_block_one_target (P : Finset (Triple Q)) (V : Finset Q) (i : Fin 3) (a b : Q)
    (ha : a∈V) (hb : b∈V) {z : Triple Q} (hz : z∈arcBlock P V i a b) :
    z i=b ∧ ∀ j : Fin 3, j≠i → z j∉V := by
  obtain ⟨x,_,_,hzi,hother⟩ := (arc_block_iff P V i a b ha hb z).mp hz
  exact ⟨hzi,fun j hj => by rw [(hother j hj).2]; exact (hother j hj).1⟩

omit [Fintype Q] [DecidableEq Q] in
theorem pair_agreement (P : Finset (Triple Q)) (h : PairLatin P)
    {x y : Triple Q} (hx : x∈P) (hy : y∈P) (i : Fin 3)
    (he : ∀ j : Fin 3, j≠i → x j=y j) : x=y := by
  have hJ : ∃ j k : Fin 3, j≠k ∧ j≠i ∧ k≠i := by
    fin_cases i
    · exact ⟨1,2,by decide,by decide,by decide⟩
    · exact ⟨0,2,by decide,by decide,by decide⟩
    · exact ⟨0,1,by decide,by decide,by decide⟩
  obtain ⟨j,k,hjk,hji,hki⟩ := hJ
  exact congrArg Subtype.val ((h j k hjk).1 (a₁:=⟨x,hx⟩) (a₂:=⟨y,hy⟩)
    (Prod.ext (he j hji) (he k hki)))

omit [Fintype Q] in
theorem arc_block_neg (P : Finset (Triple Q)) (h : PairLatin P)
    (V : Finset Q) (i : Fin 3) (a b : Q) (ha : a∈V) (hb : b∈V) (hab : a≠b)
    {z : Triple Q} (hz : z∈arcBlock P V i a b) : z∉P := by
  obtain ⟨x,hx,hxi,hzi,hother⟩ := (arc_block_iff P V i a b ha hb z).mp hz
  intro hzp
  have he := pair_agreement P h hx hzp i (fun j hj => (hother j hj).2.symm)
  exact hab (hxi.symm.trans ((congrFun he i).trans hzi))

omit [Fintype Q] in
theorem arc_blocks_disjoint (P : Finset (Triple Q)) (h : PairLatin P)
    (V : Finset Q) {i j : Fin 3} {a b c d : Q}
    (ha : a∈V) (hb : b∈V) (hc : c∈V) (hd : d∈V)
    (hne : (i,a,b)≠(j,c,d)) :
    Disjoint (arcBlock P V i a b) (arcBlock P V j c d) := by
  rw [disjoint_left]
  intro z hz hz'
  obtain ⟨hzi,hother⟩ := arc_block_one_target P V i a b ha hb hz
  obtain ⟨hzj,hother'⟩ := arc_block_one_target P V j c d hc hd hz'
  have hij : i=j := by
    by_contra hneq
    exact hother j (fun he => hneq he.symm) (hzj.symm ▸ hd)
  subst j
  have hbd : b=d := hzi.symm.trans hzj
  obtain ⟨x,hx,hxi,_,hxoth⟩ := (arc_block_iff P V i a b ha hb z).mp hz
  obtain ⟨y,hy,hyi,_,hyoth⟩ := (arc_block_iff P V i c d hc hd z).mp hz'
  have he := pair_agreement P h hx hy i (fun j hj => (hxoth j hj).2.symm.trans (hyoth j hj).2)
  have hac : a=c := hxi.symm.trans ((congrFun he i).trans hyi)
  exact hne (Prod.ext rfl (Prod.ext hac hbd))

def negativeBlocks (P : Finset (Triple Q)) (F : Finset (Equiv.Perm Q)) : Finset (Triple Q) :=
  (univ : Finset (Fin 3 × ↥(directedArcs F))).biUnion
    (fun w => arcBlock P (familySupport F) w.1 w.2.val.1 w.2.val.2)

theorem negative_blocks_card (P : Finset (Triple Q)) (h : PairLatin P)
    (F : Finset (Equiv.Perm Q)) :
    (negativeBlocks P F).card =
      ∑ w : Fin 3 × ↥(directedArcs F), (arcBlock P (familySupport F) w.1 w.2.val.1 w.2.val.2).card := by
  unfold negativeBlocks
  apply card_biUnion
  intro x hx y hy hxy
  obtain ⟨ha,hb,_⟩ := arc_endpoints F x.2.property
  obtain ⟨hc,hd,_⟩ := arc_endpoints F y.2.property
  apply arc_blocks_disjoint P h (familySupport F) ha hb hc hd
  intro he
  apply hxy
  apply Prod.ext
  · exact congrArg (fun w : Fin 3 × Q × Q => w.1) he
  · apply Subtype.ext
    exact congrArg (fun w : Fin 3 × Q × Q => w.2) he

theorem negative_blocks_bounds (P : Finset (Triple Q)) (h : PairLatin P)
    (F : Finset (Equiv.Perm Q)) :
    let v := (familySupport F).card
    let e := (directedArcs F).card
    let n := Fintype.card Q
    3*e*n ≤ (negativeBlocks P F).card+6*e*v ∧
      (negativeBlocks P F).card≤3*e*n := by
  dsimp only
  rw [negative_blocks_card P h F]
  let D := directedArcs F
  let V := familySupport F
  have hL := sum_le_sum (s := (univ : Finset (Fin 3 × ↥D)))
    (f := fun _ => Fintype.card Q)
    (g := fun w => (arcBlock P V w.1 w.2.val.1 w.2.val.2).card+2*V.card)
    (fun w _ => (arc_block_bounds P h V w.1 w.2.val.1 w.2.val.2).1)
  have hU := sum_le_sum (s := (univ : Finset (Fin 3 × ↥D)))
    (f := fun w => (arcBlock P V w.1 w.2.val.1 w.2.val.2).card)
    (g := fun _ => Fintype.card Q)
    (fun w _ => (arc_block_bounds P h V w.1 w.2.val.1 w.2.val.2).2)
  simp only [sum_add_distrib,sum_const,card_univ,Fintype.card_prod,Fintype.card_fin,
    Fintype.card_coe,nsmul_eq_mul] at hL hU
  change 3*D.card*Fintype.card Q ≤ _+6*D.card*V.card ∧ _≤3*D.card*Fintype.card Q
  have he : 3*D.card*(2*V.card)=6*D.card*V.card := by ring
  change 3*D.card*Fintype.card Q ≤ (∑ w : Fin 3 × ↥D, (arcBlock P V w.1 w.2.val.1 w.2.val.2).card)+3*D.card*(2*V.card) at hL
  rw [he] at hL
  exact ⟨hL,hU⟩

theorem negative_blocks_notin (P : Finset (Triple Q)) (h : PairLatin P)
    (F : Finset (Equiv.Perm Q)) {z : Triple Q} (hz : z∈negativeBlocks P F) : z∉P := by
  obtain ⟨w,_,hw⟩ := mem_biUnion.mp hz
  obtain ⟨ha,hb,hab⟩ := arc_endpoints F w.2.property
  exact arc_block_neg P h (familySupport F) w.1 _ _ ha hb hab hw

theorem negative_blocks_subset_unionDiff (P : Finset (Triple Q)) (h : PairLatin P)
    (F : Finset (Equiv.Perm Q)) :
    negativeBlocks P F ⊆ unionDiff P F := by
  intro z hz
  obtain ⟨w,_,hw⟩ := mem_biUnion.mp hz
  let a := w.2.val.1
  let b := w.2.val.2
  obtain ⟨ha,hb,hab⟩ := arc_endpoints F w.2.property
  obtain ⟨σ,hσ,hσab,_⟩ := (arc_membership F a b).mp w.2.property
  obtain ⟨x,hx,hxi,hzi,hother⟩ := (arc_block_iff P (familySupport F) w.1 a b ha hb z).mp hw
  have hzp : z∈permuted P σ := by
    apply mem_map.mpr
    refine ⟨x,hx,?_⟩
    funext j
    change σ (x j)=z j
    by_cases hj : j=w.1
    · rw [hj,hxi,hσab,hzi]
    · rw [family_fixed F hσ (hother j hj).1,(hother j hj).2]
  exact mem_biUnion.mpr ⟨σ,hσ,mem_union.mpr (Or.inr (mem_sdiff.mpr ⟨hzp,negative_blocks_notin P h F hz⟩))⟩

theorem exactlyOne_subset_unionDiff (P : Finset (Triple Q)) (h : PairLatin P)
    (F : Finset (Equiv.Perm Q)) :
    exactlyOne P (familySupport F) ⊆ unionDiff P F := by
  intro z hz
  have he : ∃ i : Fin 3, z∈oneMoved P (familySupport F) i := by
    rcases mem_union.mp hz with hz|hz
    · exact ⟨0,hz⟩
    · rcases mem_union.mp hz with hz|hz
      · exact ⟨1,hz⟩
      · exact ⟨2,hz⟩
  obtain ⟨i,hi⟩ := he
  obtain ⟨hp,hm,hother⟩ := mem_filter.mp hi
  obtain ⟨σ,hσ,hmi⟩ := mem_biUnion.mp hm
  have h1 : z∈oneMoved P (moved σ) i := by
    refine mem_filter.mpr ⟨hp,hmi,?_⟩
    intro j hj hmove
    exact hother j hj (mem_biUnion.mpr ⟨σ,hσ,hmove⟩)
  exact mem_biUnion.mpr ⟨σ,hσ,mem_union.mpr
    (Or.inl (one_moved_outside P h σ i h1))⟩

omit [Fintype Q] in
theorem exactlyOne_subset_P (P : Finset (Triple Q)) (V : Finset Q) : exactlyOne P V ⊆ P := by
  intro z hz
  rcases mem_union.mp hz with hz|hz
  · exact (mem_filter.mp hz).1
  · rcases mem_union.mp hz with hz|hz
    · exact (mem_filter.mp hz).1
    · exact (mem_filter.mp hz).1

theorem positive_negative_disjoint (P : Finset (Triple Q)) (h : PairLatin P)
    (F : Finset (Equiv.Perm Q)) :
    Disjoint (exactlyOne P (familySupport F)) (negativeBlocks P F) := by
  rw [disjoint_left]
  intro z hz hz'
  exact negative_blocks_notin P h F hz' (exactlyOne_subset_P P (familySupport F) hz)

theorem union_diff_lower (P : Finset (Triple Q)) (h : PairLatin P)
    (F : Finset (Equiv.Perm Q)) :
    let v := (familySupport F).card
    let e := (directedArcs F).card
    let n := Fintype.card Q
    3*(v+e)*n ≤ (unionDiff P F).card+6*v^2+6*e*v := by
  dsimp only
  have hpos := exactly_one_lower P h (familySupport F)
  have hneg := (negative_blocks_bounds P h F).1
  have hsub := card_le_card (union_subset (exactlyOne_subset_unionDiff P h F)
    (negative_blocks_subset_unionDiff P h F))
  rw [card_union_of_disjoint (positive_negative_disjoint P h F)] at hsub
  rw [Nat.mul_add,add_mul]
  omega

def multi (P : Finset (Triple Q)) (V : Finset Q) : Finset (Triple Q) :=
  doubleFiber P V 0 1 ∪ (doubleFiber P V 0 2 ∪ doubleFiber P V 1 2)

omit [Fintype Q] in
theorem multi_mem_iff (P : Finset (Triple Q)) (V : Finset Q) (x : Triple Q) :
    x∈multi P V ↔ x∈P ∧ ∃ i j : Fin 3, i≠j ∧ x i∈V ∧ x j∈V := by
  constructor
  · intro h
    rcases mem_union.mp h with h|h
    · exact ⟨(mem_filter.mp h).1,0,1,by decide,(mem_filter.mp h).2⟩
    · rcases mem_union.mp h with h|h
      · exact ⟨(mem_filter.mp h).1,0,2,by decide,(mem_filter.mp h).2⟩
      · exact ⟨(mem_filter.mp h).1,1,2,by decide,(mem_filter.mp h).2⟩
  · rintro ⟨hp,i,j,hij,hi,hj⟩
    fin_cases i <;> fin_cases j
    · contradiction
    · exact mem_union.mpr (Or.inl (mem_filter.mpr ⟨hp,hi,hj⟩))
    · exact mem_union.mpr (Or.inr (mem_union.mpr (Or.inl (mem_filter.mpr ⟨hp,hi,hj⟩))))
    · exact mem_union.mpr (Or.inl (mem_filter.mpr ⟨hp,hj,hi⟩))
    · contradiction
    · exact mem_union.mpr (Or.inr (mem_union.mpr (Or.inr (mem_filter.mpr ⟨hp,hi,hj⟩))))
    · exact mem_union.mpr (Or.inr (mem_union.mpr (Or.inl (mem_filter.mpr ⟨hp,hj,hi⟩))))
    · exact mem_union.mpr (Or.inr (mem_union.mpr (Or.inr (mem_filter.mpr ⟨hp,hj,hi⟩))))
    · contradiction

omit [Fintype Q] in
theorem multi_card (P : Finset (Triple Q)) (h : PairLatin P) (V : Finset Q) :
    (multi P V).card≤3*V.card^2 := by
  unfold multi
  have h1 := card_union_le (doubleFiber P V 0 1) (doubleFiber P V 0 2∪doubleFiber P V 1 2)
  have h2 := card_union_le (doubleFiber P V 0 2) (doubleFiber P V 1 2)
  rw [double_fiber_card P h V 0 1 (by decide)] at h1
  rw [double_fiber_card P h V 0 2 (by decide),double_fiber_card P h V 1 2 (by decide)] at h2
  rw [pow_two]
  omega

theorem exactly_one_card_upper (P : Finset (Triple Q)) (h : PairLatin P) (V : Finset Q) :
    (exactlyOne P V).card≤3*V.card*Fintype.card Q := by
  have hsub : exactlyOne P V ⊆ meets P V := by
    intro z hz
    rcases mem_union.mp hz with hz|hz
    · exact mem_filter.mpr ⟨(mem_filter.mp hz).1,0,(mem_filter.mp hz).2.1⟩
    · rcases mem_union.mp hz with hz|hz
      · exact mem_filter.mpr ⟨(mem_filter.mp hz).1,1,(mem_filter.mp hz).2.1⟩
      · exact mem_filter.mpr ⟨(mem_filter.mp hz).1,2,(mem_filter.mp hz).2.1⟩
  exact (card_le_card hsub).trans (meets_upper P h V)

omit [Fintype Q] in
theorem one_coord_membership (P : Finset (Triple Q)) (V : Finset Q) {z : Triple Q}
    (hp : z∈P) (i : Fin 3) (hi : z i∈V)
    (hother : ∀ j : Fin 3, j≠i → z j∉V) :
    z∈exactlyOne P V := by
  have h : z∈oneMoved P V i := mem_filter.mpr ⟨hp,hi,hother⟩
  fin_cases i
  · exact mem_union.mpr (Or.inl h)
  · exact mem_union.mpr (Or.inr (mem_union.mpr (Or.inl h)))
  · exact mem_union.mpr (Or.inr (mem_union.mpr (Or.inr h)))

omit [Fintype Q] [DecidableEq Q] in
theorem permuted_pair_latin (P : Finset (Triple Q)) (h : PairLatin P) (σ : Equiv.Perm Q) :
    PairLatin (permuted P σ) := by
  intro i j hij
  constructor
  · intro x y he
    obtain ⟨a,ha,hax⟩ := mem_map.mp x.property
    obtain ⟨b,hb,hby⟩ := mem_map.mp y.property
    have hi := congrArg Prod.fst he
    have hj := congrArg Prod.snd he
    change x.val i=y.val i at hi
    change x.val j=y.val j at hj
    have hai : σ (a i)=x.val i := congrFun hax i
    have haj : σ (a j)=x.val j := congrFun hax j
    have hbi : σ (b i)=y.val i := congrFun hby i
    have hbj : σ (b j)=y.val j := congrFun hby j
    have hpair : (a i,a j)=(b i,b j) :=
      Prod.ext (σ.injective (hai.trans (hi.trans hbi.symm))) (σ.injective (haj.trans (hj.trans hbj.symm)))
    have hab : a=b := congrArg Subtype.val ((h i j hij).1 (a₁:=⟨a,ha⟩) (a₂:=⟨b,hb⟩) hpair)
    apply Subtype.ext
    exact hax.symm.trans (hab ▸ hby)
  · rintro ⟨a,b⟩
    obtain ⟨x,hx⟩ := (h i j hij).2 (σ.symm a,σ.symm b)
    let y := coordPerm σ x.val
    have hy : y∈permuted P σ := mem_map.mpr ⟨x.val,x.property,rfl⟩
    refine ⟨⟨y,hy⟩,Prod.ext ?_ ?_⟩
    · change σ (x.val i)=a
      have hi : x.val i=σ.symm a := congrArg Prod.fst hx
      rw [hi,σ.apply_symm_apply]
    · change σ (x.val j)=b
      have hj : x.val j=σ.symm b := congrArg Prod.snd hx
      rw [hj,σ.apply_symm_apply]

def manyBlocks (P : Finset (Triple Q)) (F : Finset (Equiv.Perm Q)) : Finset (Triple Q) :=
  multi P (familySupport F) ∪ F.biUnion (fun σ=>multi (permuted P σ) (familySupport F))

theorem many_blocks_upper (P : Finset (Triple Q)) (h : PairLatin P)
    (F : Finset (Equiv.Perm Q)) :
    (manyBlocks P F).card≤3*(F.card+1)*(familySupport F).card^2 := by
  have h1 := multi_card P h (familySupport F)
  have h2 : (F.biUnion (fun σ=>multi (permuted P σ) (familySupport F))).card≤
      F.card*(3*(familySupport F).card^2) := by
    calc
      _ ≤ ∑ σ∈F,(multi (permuted P σ) (familySupport F)).card := card_biUnion_le
      _ ≤ ∑ _σ∈F,3*(familySupport F).card^2 := sum_le_sum fun σ _ =>
        multi_card _ (permuted_pair_latin P h σ) _
      _ = _ := by simp
  calc
    _ ≤ (multi P (familySupport F)).card+
      (F.biUnion (fun σ=>multi (permuted P σ) (familySupport F))).card := card_union_le _ _
    _ ≤ 3*(familySupport F).card^2+F.card*(3*(familySupport F).card^2) := Nat.add_le_add h1 h2
    _ = _ := by ring

theorem negative_single_in_blocks (P : Finset (Triple Q)) (F : Finset (Equiv.Perm Q))
    {σ : Equiv.Perm Q} (hσ : σ∈F) {z : Triple Q} (hz : z∈permuted P σ) (hn : z∉P)
    (i : Fin 3) (_hi : z i∈familySupport F)
    (hother : ∀ j : Fin 3, j≠i → z j∉familySupport F) :
    z∈negativeBlocks P F := by
  obtain ⟨x,hx,he⟩ := mem_map.mp hz
  have he' (j : Fin 3) : σ (x j)=z j := congrFun he j
  have hfix (j : Fin 3) (hj : j≠i) : z j=x j := by
    apply σ.injective
    rw [family_fixed F hσ (hother j hj),he' j]
  have hh : x i≠z i := by
    intro h
    apply hn
    have heq : x=z := by
      funext j
      by_cases hj : j=i
      · rwa [hj]
      · exact (hfix j hj).symm
    rwa [←heq]
  have harc : (x i,z i)∈directedArcs F :=
    (arc_membership F (x i) (z i)).mpr ⟨σ,hσ,he' i,hh⟩
  obtain ⟨ha,hb,_⟩ := arc_endpoints F harc
  apply mem_biUnion.mpr
  refine ⟨(i,⟨(x i,z i),harc⟩),mem_univ _,?_⟩
  exact (arc_block_iff P (familySupport F) i (x i) (z i) ha hb z).mpr
    ⟨x,hx,rfl,rfl,fun j hj => ⟨by rw [←hfix j hj]; exact hother j hj,hfix j hj⟩⟩

theorem union_diff_cover (P : Finset (Triple Q)) (F : Finset (Equiv.Perm Q)) :
    unionDiff P F ⊆ exactlyOne P (familySupport F) ∪ (negativeBlocks P F ∪ manyBlocks P F) := by
  intro z hz
  obtain ⟨σ,hσ,hz⟩ := mem_biUnion.mp hz
  have hsome : ∃ i : Fin 3, z i∈familySupport F := by
    by_contra! hn
    have hfix : ∀ i, σ (z i)=z i := fun i => family_fixed F hσ (hn i)
    rcases mem_union.mp hz with hp|hp
    · obtain ⟨hp,hn'⟩ := mem_sdiff.mp hp
      apply hn'
      exact mem_map.mpr ⟨z,hp,funext hfix⟩
    · obtain ⟨hp,hn'⟩ := mem_sdiff.mp hp
      obtain ⟨x,hx,he⟩ := mem_map.mp hp
      have heq : x=z := by
        funext i
        apply σ.injective
        exact (congrFun he i).trans (hfix i).symm
      exact hn' (heq ▸ hx)
  obtain ⟨i,hi⟩ := hsome
  by_cases hm : ∃ j : Fin 3, j≠i ∧ z j∈familySupport F
  · obtain ⟨j,hji,hj⟩ := hm
    apply mem_union.mpr; right
    apply mem_union.mpr; right
    rcases mem_union.mp hz with hp|hp
    · exact mem_union.mpr (Or.inl ((multi_mem_iff P _ z).mpr ⟨(mem_sdiff.mp hp).1,i,j,hji.symm,hi,hj⟩))
    · exact mem_union.mpr (Or.inr (mem_biUnion.mpr ⟨σ,hσ,
        (multi_mem_iff (permuted P σ) _ z).mpr ⟨(mem_sdiff.mp hp).1,i,j,hji.symm,hi,hj⟩⟩))
  · have hother : ∀ j : Fin 3, j≠i → z j∉familySupport F :=
      fun j hj hjV => hm ⟨j,hj,hjV⟩
    rcases mem_union.mp hz with hp|hp
    · exact mem_union.mpr (Or.inl (one_coord_membership P _ (mem_sdiff.mp hp).1 i hi hother))
    · obtain ⟨hp,hn⟩ := mem_sdiff.mp hp
      exact mem_union.mpr (Or.inr (mem_union.mpr (Or.inl
        (negative_single_in_blocks P F hσ hp hn i hi hother))))

theorem union_diff_upper (P : Finset (Triple Q)) (h : PairLatin P) (F : Finset (Equiv.Perm Q)) :
    let v := (familySupport F).card
    let e := (directedArcs F).card
    let n := Fintype.card Q
    (unionDiff P F).card≤3*(v+e)*n+3*(F.card+1)*v^2 := by
  dsimp only
  have hp := exactly_one_card_upper P h (familySupport F)
  have hn := (negative_blocks_bounds P h F).2
  have hm := many_blocks_upper P h F
  have hsub := card_le_card (union_diff_cover P F)
  have h1 := card_union_le (exactlyOne P (familySupport F)) (negativeBlocks P F ∪ manyBlocks P F)
  have h2 := card_union_le (negativeBlocks P F) (manyBlocks P F)
  rw [Nat.mul_add,add_mul]
  omega

theorem operation_union_difference_bounds (op : Q→Q→Q)
    (hrow : ∀ a,Function.Bijective (op a)) (hcol : ∀ b,Function.Bijective (fun a=>op a b))
    (F : Finset (Equiv.Perm Q)) :
    let v := (familySupport F).card
    let e := (directedArcs F).card
    let n := Fintype.card Q
    let D := unionDiff (support op) F
    3*(v+e)*n ≤ D.card+6*v^2+6*e*v ∧ D.card≤3*(v+e)*n+3*(F.card+1)*v^2 :=
  ⟨union_diff_lower _ (support_pair_latin op hrow hcol) F,
    union_diff_upper _ (support_pair_latin op hrow hcol) F⟩

theorem group_union_difference_bounds [Group Q] (F : Finset (Equiv.Perm Q)) :
    let v := (familySupport F).card
    let e := (directedArcs F).card
    let n := Fintype.card Q
    let D := unionDiff (support (fun a b : Q=>a*b)) F
    3*(v+e)*n ≤ D.card+6*v^2+6*e*v ∧ D.card≤3*(v+e)*n+3*(F.card+1)*v^2 :=
  operation_union_difference_bounds _ (fun a => (Equiv.mulLeft a).bijective)
    (fun b => (Equiv.mulRight b).bijective) F

def arcSource (F : Finset (Equiv.Perm Q)) : ↥(directedArcs F) → ↥(familySupport F) :=
  fun a => ⟨a.val.1,(arc_endpoints F a.property).1⟩

theorem arc_source_surjective (F : Finset (Equiv.Perm Q)) :
    Function.Surjective (arcSource F) := by
  intro a
  obtain ⟨σ,hσ,ha⟩ := mem_biUnion.mp a.property
  have hmove := (moved_iff σ a.val).mp ha
  have harc : (a.val,σ a.val)∈directedArcs F :=
    (arc_membership F a.val (σ a.val)).mpr ⟨σ,hσ,rfl,Ne.symm hmove⟩
  exact ⟨⟨(a.val,σ a.val),harc⟩,Subtype.ext rfl⟩

theorem vertex_le_arc_count (F : Finset (Equiv.Perm Q)) :
    (familySupport F).card≤(directedArcs F).card := by
  simpa only [Fintype.card_coe] using Fintype.card_le_of_surjective _ (arc_source_surjective F)

theorem unique_arc_at_equal_count (F : Finset (Equiv.Perm Q))
    (heq : (familySupport F).card=(directedArcs F).card)
    {a b c : Q} (hb : (a,b)∈directedArcs F) (hc : (a,c)∈directedArcs F) : b=c := by
  have hcard : Fintype.card ↥(directedArcs F)=Fintype.card ↥(familySupport F) := by
    simpa only [Fintype.card_coe] using heq.symm
  have hinj := ((Fintype.bijective_iff_surjective_and_card (arcSource F)).mpr
    ⟨arc_source_surjective F,hcard⟩).1
  have he : (⟨(a,b),hb⟩ : ↥(directedArcs F))=⟨(a,c),hc⟩ := hinj (Subtype.ext rfl)
  exact congrArg (fun x : ↥(directedArcs F) => x.val.2) he

def SingleOrbit (σ : Equiv.Perm Q) : Prop :=
  ∀ a b : Q, a∈moved σ → b∈moved σ → ∃ k : ℕ, (σ^k) a=b

theorem moved_step (σ : Equiv.Perm Q) {a : Q} (ha : a∈moved σ) : σ a∈moved σ :=
  (moved_iff σ (σ a)).mpr (fun e => (moved_iff σ a).mp ha (σ.injective e))

theorem moved_iterate (σ : Equiv.Perm Q) {a : Q} (ha : a∈moved σ) :
    ∀ k : ℕ, (σ^k) a∈moved σ := by
  intro k
  induction k with
  | zero => simpa using ha
  | succ k ih =>
    rw [pow_succ',Equiv.Perm.mul_apply]
    exact moved_step σ ih

theorem equal_count_moves_agree (F : Finset (Equiv.Perm Q))
    (heq : (familySupport F).card=(directedArcs F).card)
    {σ τ : Equiv.Perm Q} (hσ : σ∈F) (hτ : τ∈F) {a : Q}
    (ha : a∈moved σ) (ha' : a∈moved τ) : σ a=τ a := by
  apply unique_arc_at_equal_count F heq (a := a)
  · exact (arc_membership F a (σ a)).mpr ⟨σ,hσ,rfl,Ne.symm ((moved_iff σ a).mp ha)⟩
  · exact (arc_membership F a (τ a)).mpr ⟨τ,hτ,rfl,Ne.symm ((moved_iff τ a).mp ha')⟩

theorem equal_count_iterates_agree (F : Finset (Equiv.Perm Q))
    (heq : (familySupport F).card=(directedArcs F).card)
    {σ τ : Equiv.Perm Q} (hσ : σ∈F) (hτ : τ∈F) {a : Q}
    (ha : a∈moved σ) (ha' : a∈moved τ) :
    ∀ k : ℕ, (σ^k) a=(τ^k) a := by
  intro k
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ',pow_succ',Equiv.Perm.mul_apply,Equiv.Perm.mul_apply,←ih]
    exact equal_count_moves_agree F heq hσ hτ (moved_iterate σ ha k) (by rw [ih]; exact moved_iterate τ ha' k)

theorem equal_count_overlapping_cycles_equal (F : Finset (Equiv.Perm Q))
    (heq : (familySupport F).card=(directedArcs F).card)
    {σ τ : Equiv.Perm Q} (hσ : σ∈F) (hτ : τ∈F)
    (hs : SingleOrbit σ) (ht : SingleOrbit τ)
    {a : Q} (ha : a∈moved σ) (ha' : a∈moved τ) : σ=τ := by
  have hi := equal_count_iterates_agree F heq hσ hτ ha ha'
  have hmem : ∀ b, b∈moved σ ↔ b∈moved τ := by
    intro b
    constructor
    · intro hb
      obtain ⟨k,hk⟩ := hs a b ha hb
      rw [←hk,hi k]
      exact moved_iterate τ ha' k
    · intro hb
      obtain ⟨k,hk⟩ := ht a b ha' hb
      rw [←hk,←hi k]
      exact moved_iterate σ ha k
  ext b
  by_cases hb : b∈moved σ
  · exact equal_count_moves_agree F heq hσ hτ hb ((hmem b).mp hb)
  · have hb' : b∉moved τ := fun ht => hb ((hmem b).mpr ht)
    have hs0 : σ b=b := not_not.mp (fun h => hb ((moved_iff σ b).mpr h))
    have ht0 : τ b=b := not_not.mp (fun h => hb' ((moved_iff τ b).mpr h))
    exact hs0.trans ht0.symm

theorem overlapping_distinct_cycles_arc_excess (F : Finset (Equiv.Perm Q))
    {σ τ : Equiv.Perm Q} (hσ : σ∈F) (hτ : τ∈F)
    (hs : SingleOrbit σ) (ht : SingleOrbit τ) (hne : σ≠τ)
    {a : Q} (ha : a∈moved σ) (ha' : a∈moved τ) :
    (familySupport F).card+1≤(directedArcs F).card := by
  have hle := vertex_le_arc_count F
  by_contra! h
  have heq : (familySupport F).card=(directedArcs F).card := by omega
  exact hne (equal_count_overlapping_cycles_equal F heq hσ hτ hs ht ha ha')

theorem disjoint_support_arc_count (F : Finset (Equiv.Perm Q))
    (h : ∀ σ∈F,∀ τ∈F,σ≠τ → Disjoint (moved σ) (moved τ)) :
    (familySupport F).card=(directedArcs F).card := by
  have hinj : Function.Injective (arcSource F) := by
    intro x y he
    have ha : x.val.1=y.val.1 := congrArg Subtype.val he
    obtain ⟨σ,hσ,hx,hxn⟩ := (arc_membership F x.val.1 x.val.2).mp x.property
    obtain ⟨τ,hτ,hy,hyn⟩ := (arc_membership F y.val.1 y.val.2).mp y.property
    have hs : x.val.1∈moved σ := (moved_iff σ x.val.1).mpr (by rw [hx]; exact hxn.symm)
    have ht : x.val.1∈moved τ := by rw [ha]; exact (moved_iff τ y.val.1).mpr (by rw [hy]; exact hyn.symm)
    have hστ : σ=τ := by
      by_contra hn
      exact (disjoint_left.mp (h σ hσ τ hτ hn)) hs ht
    apply Subtype.ext
    exact Prod.ext ha (by rw [←hx,←hy,hστ,ha])
  have hb : Function.Bijective (arcSource F) := ⟨hinj,arc_source_surjective F⟩
  have hcard := Fintype.card_congr (Equiv.ofBijective _ hb)
  simpa only [Fintype.card_coe] using hcard.symm

#print axioms family_fixed
#print axioms family_fixed_symm
#print axioms family_moved_image
#print axioms arc_membership
#print axioms arc_endpoints
#print axioms rect_fiber_card
#print axioms source_fiber_bounds_aux
#print axioms source_fiber_bounds
#print axioms arc_block_card
#print axioms arc_block_bounds
#print axioms arc_block_iff
#print axioms arc_block_one_target
#print axioms pair_agreement
#print axioms arc_block_neg
#print axioms arc_blocks_disjoint
#print axioms negative_blocks_card
#print axioms negative_blocks_bounds
#print axioms negative_blocks_notin
#print axioms negative_blocks_subset_unionDiff
#print axioms exactlyOne_subset_unionDiff
#print axioms exactlyOne_subset_P
#print axioms positive_negative_disjoint
#print axioms union_diff_lower
#print axioms multi_mem_iff
#print axioms multi_card
#print axioms exactly_one_card_upper
#print axioms one_coord_membership
#print axioms permuted_pair_latin
#print axioms many_blocks_upper
#print axioms negative_single_in_blocks
#print axioms union_diff_cover
#print axioms union_diff_upper
#print axioms operation_union_difference_bounds
#print axioms group_union_difference_bounds
#print axioms arc_source_surjective
#print axioms vertex_le_arc_count
#print axioms unique_arc_at_equal_count
#print axioms moved_step
#print axioms moved_iterate
#print axioms equal_count_moves_agree
#print axioms equal_count_iterates_agree
#print axioms equal_count_overlapping_cycles_equal
#print axioms overlapping_distinct_cycles_arc_excess
#print axioms disjoint_support_arc_count

end
end LatinDifference
