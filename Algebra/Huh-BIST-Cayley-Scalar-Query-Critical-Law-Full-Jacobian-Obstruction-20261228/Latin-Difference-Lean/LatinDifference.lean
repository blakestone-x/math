import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic

namespace LatinDifference
open Finset
noncomputable section
variable {Q : Type} [Fintype Q] [DecidableEq Q]

abbrev Triple (Q : Type) := Fin 3 → Q

def PairLatin (P : Finset (Triple Q)) : Prop :=
  ∀ i j : Fin 3, i≠j → Function.Bijective (fun x : ↥P => (x.val i,x.val j))

def pairEquiv (P : Finset (Triple Q)) (h : PairLatin P) (i j : Fin 3) (hij : i≠j) :
    ↥P ≃ Q×Q := Equiv.ofBijective _ (h i j hij)

def oneMoved (P : Finset (Triple Q)) (R : Finset Q) (i : Fin 3) : Finset (Triple Q) :=
  P.filter (fun x => x i∈R ∧ ∀ j : Fin 3, j≠i → x j∉R)

def meets (P : Finset (Triple Q)) (R : Finset Q) : Finset (Triple Q) :=
  P.filter (fun x => ∃ i : Fin 3, x i∈R)

def fiber (P : Finset (Triple Q)) (R : Finset Q) (i : Fin 3) : Finset (Triple Q) :=
  P.filter (fun x => x i∈R)

def doubleFiber (P : Finset (Triple Q)) (R : Finset Q) (i j : Fin 3) : Finset (Triple Q) :=
  P.filter (fun x => x i∈R ∧ x j∈R)

theorem fiber_card (P : Finset (Triple Q)) (h : PairLatin P)
    (R : Finset Q) (i j : Fin 3) (hij : i≠j) :
    (fiber P R i).card = R.card * Fintype.card Q := by
  classical
  let E := pairEquiv P h i j hij
  let e : ↥(fiber P R i) ≃ ↥R × Q :=
    { toFun := fun x => (⟨x.val i,(mem_filter.mp x.property).2⟩,x.val j)
      invFun := fun x => ⟨(E.symm (x.1.val,x.2)).val,mem_filter.mpr ⟨(E.symm (x.1.val,x.2)).property,by
        have he := congrArg Prod.fst (E.apply_symm_apply (x.1.val,x.2))
        change (E.symm (x.1.val,x.2)).val i=x.1.val at he
        rw [he]
        exact x.1.property⟩⟩
      left_inv := by
        intro x
        apply Subtype.ext
        change (E.symm (x.val i,x.val j)).val=x.val
        exact congrArg (fun y : ↥P => y.val) (E.symm_apply_apply ⟨x.val,(mem_filter.mp x.property).1⟩)
      right_inv := by
        intro x
        apply Prod.ext
        · apply Subtype.ext
          exact congrArg Prod.fst (E.apply_symm_apply (x.1.val,x.2))
        · change (E.symm (x.1.val,x.2)).val j=x.2
          exact congrArg Prod.snd (E.apply_symm_apply (x.1.val,x.2)) }
  simpa only [Fintype.card_coe,Fintype.card_prod] using Fintype.card_congr e

omit [Fintype Q] in
theorem double_fiber_card (P : Finset (Triple Q)) (h : PairLatin P)
    (R : Finset Q) (i j : Fin 3) (hij : i≠j) :
    (doubleFiber P R i j).card = R.card*R.card := by
  classical
  let E := pairEquiv P h i j hij
  let e : ↥(doubleFiber P R i j) ≃ ↥R × ↥R :=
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

theorem one_moved_lower_aux (P : Finset (Triple Q)) (h : PairLatin P) (R : Finset Q)
    (i j k : Fin 3) (hij : i≠j) (hik : i≠k) (hjk : j≠k) :
    R.card*Fintype.card Q ≤ (oneMoved P R i).card+2*R.card^2 := by
  have hsub : fiber P R i ⊆ oneMoved P R i ∪ (doubleFiber P R i j ∪ doubleFiber P R i k) := by
    intro x hx
    have hp := (mem_filter.mp hx).1
    have hi := (mem_filter.mp hx).2
    by_cases hj : x j∈R
    · exact mem_union.mpr (Or.inr (mem_union.mpr (Or.inl (mem_filter.mpr ⟨hp,hi,hj⟩))))
    · by_cases hk : x k∈R
      · exact mem_union.mpr (Or.inr (mem_union.mpr (Or.inr (mem_filter.mpr ⟨hp,hi,hk⟩))))
      · apply mem_union.mpr
        left
        refine mem_filter.mpr ⟨hp,hi,?_⟩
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
  have h1 := card_union_le (oneMoved P R i) (doubleFiber P R i j ∪ doubleFiber P R i k)
  have h2 := card_union_le (doubleFiber P R i j) (doubleFiber P R i k)
  rw [fiber_card P h R i j hij] at hcard
  rw [double_fiber_card P h R i j hij,double_fiber_card P h R i k hik] at h2
  rw [pow_two,two_mul]
  omega

theorem one_moved_lower (P : Finset (Triple Q)) (h : PairLatin P) (R : Finset Q)
    (i : Fin 3) :
    R.card*Fintype.card Q ≤ (oneMoved P R i).card+2*R.card^2 := by
  fin_cases i
  · exact one_moved_lower_aux P h R 0 1 2 (by decide) (by decide) (by decide)
  · exact one_moved_lower_aux P h R 1 0 2 (by decide) (by decide) (by decide)
  · exact one_moved_lower_aux P h R 2 0 1 (by decide) (by decide) (by decide)

omit [Fintype Q] in
theorem one_moved_disjoint (P : Finset (Triple Q)) (R : Finset Q) {i j : Fin 3} (hij : i≠j) :
    Disjoint (oneMoved P R i) (oneMoved P R j) := by
  rw [disjoint_left]
  intro x hi hj
  exact (mem_filter.mp hi).2.2 j hij.symm (mem_filter.mp hj).2.1

def exactlyOne (P : Finset (Triple Q)) (R : Finset Q) : Finset (Triple Q) :=
  oneMoved P R 0 ∪ (oneMoved P R 1 ∪ oneMoved P R 2)

theorem exactly_one_lower (P : Finset (Triple Q)) (h : PairLatin P) (R : Finset Q) :
    3*R.card*Fintype.card Q ≤ (exactlyOne P R).card+6*R.card^2 := by
  rw [exactlyOne,card_union_of_disjoint,card_union_of_disjoint]
  · have h0 := one_moved_lower P h R 0
    have h1 := one_moved_lower P h R 1
    have h2 := one_moved_lower P h R 2
    rw [Nat.mul_assoc]
    omega
  · exact one_moved_disjoint P R (by decide)
  · rw [disjoint_union_right]
    exact ⟨one_moved_disjoint P R (by decide),one_moved_disjoint P R (by decide)⟩

theorem meets_upper (P : Finset (Triple Q)) (h : PairLatin P) (R : Finset Q) :
    (meets P R).card ≤ 3*R.card*Fintype.card Q := by
  have hsub : meets P R ⊆ fiber P R 0 ∪ (fiber P R 1 ∪ fiber P R 2) := by
    intro x hx
    obtain ⟨hp,i,hi⟩ := mem_filter.mp hx
    fin_cases i
    · exact mem_union.mpr (Or.inl (mem_filter.mpr ⟨hp,hi⟩))
    · exact mem_union.mpr (Or.inr (mem_union.mpr (Or.inl (mem_filter.mpr ⟨hp,hi⟩))))
    · exact mem_union.mpr (Or.inr (mem_union.mpr (Or.inr (mem_filter.mpr ⟨hp,hi⟩))))
  have hc := card_le_card hsub
  have h1 := card_union_le (fiber P R 0) (fiber P R 1∪fiber P R 2)
  have h2 := card_union_le (fiber P R 1) (fiber P R 2)
  rw [fiber_card P h R 0 1 (by decide)] at h1
  rw [fiber_card P h R 1 2 (by decide),fiber_card P h R 2 0 (by decide)] at h2
  rw [Nat.mul_assoc]
  omega

def coordPerm (σ : Equiv.Perm Q) : Equiv.Perm (Triple Q) where
  toFun := fun x i=>σ (x i)
  invFun := fun x i=>σ.symm (x i)
  left_inv := fun x=>funext (fun i=>σ.symm_apply_apply (x i))
  right_inv := fun x=>funext (fun i=>σ.apply_symm_apply (x i))

def moved (σ : Equiv.Perm Q) : Finset Q := univ.filter (fun x=>σ x≠x)

def permuted (P : Finset (Triple Q)) (σ : Equiv.Perm Q) : Finset (Triple Q) :=
  P.map (coordPerm σ).toEmbedding

theorem moved_iff (σ : Equiv.Perm Q) (x : Q) : x∈moved σ ↔ σ x≠x := by simp [moved]

omit [Fintype Q] [DecidableEq Q] in
theorem permuted_card (P : Finset (Triple Q)) (σ : Equiv.Perm Q) :
    (permuted P σ).card=P.card := card_map _

theorem one_moved_outside (P : Finset (Triple Q)) (h : PairLatin P)
    (σ : Equiv.Perm Q) (i : Fin 3) :
    oneMoved P (moved σ) i ⊆ P \ permuted P σ := by
  intro x hx
  obtain ⟨hp,hi,hfix⟩ := mem_filter.mp hx
  apply mem_sdiff.mpr
  refine ⟨hp,?_⟩
  intro hmem
  obtain ⟨y,hy,he⟩ := mem_map.mp hmem
  have he' (l : Fin 3) : σ (y l)=x l := congrFun he l
  have hfixed (l : Fin 3) (hl : l≠i) : y l=x l := by
    apply σ.injective
    have hf : σ (x l)=x l := not_not.mp (by simpa [moved_iff] using hfix l hl)
    rw [he' l,hf]
  have hxy : x=y := by
    have hJ : ∃ j k : Fin 3, j≠k ∧ j≠i ∧ k≠i := by
      fin_cases i
      · exact ⟨1,2,by decide,by decide,by decide⟩
      · exact ⟨0,2,by decide,by decide,by decide⟩
      · exact ⟨0,1,by decide,by decide,by decide⟩
    obtain ⟨j,k,hjk,hji,hki⟩ := hJ
    have hsub := (h j k hjk).1 (a₁:=⟨x,hp⟩) (a₂:=⟨y,hy⟩)
      (Prod.ext (hfixed j hji).symm (hfixed k hki).symm)
    exact congrArg Subtype.val hsub
  exact (moved_iff σ (x i)).mp hi (by simpa [hxy] using he' i)

theorem exactly_one_outside (P : Finset (Triple Q)) (h : PairLatin P)
    (σ : Equiv.Perm Q) :
    exactlyOne P (moved σ) ⊆ P \ permuted P σ := by
  unfold exactlyOne
  exact union_subset (one_moved_outside P h σ 0)
    (union_subset (one_moved_outside P h σ 1) (one_moved_outside P h σ 2))

theorem difference_inside_meets (P : Finset (Triple Q)) (σ : Equiv.Perm Q) :
    P \ permuted P σ ⊆ meets P (moved σ) := by
  intro x hx
  obtain ⟨hp,hnot⟩ := mem_sdiff.mp hx
  apply mem_filter.mpr
  refine ⟨hp,?_⟩
  by_contra! hfix
  apply hnot
  apply mem_map.mpr
  refine ⟨x,hp,?_⟩
  funext i
  exact not_not.mp (by simpa [moved_iff] using hfix i)

theorem difference_half_bounds (P : Finset (Triple Q)) (h : PairLatin P) (σ : Equiv.Perm Q) :
    let k := (moved σ).card
    let n := Fintype.card Q
    3*k*n ≤ (P \ permuted P σ).card+6*k^2 ∧
      (P \ permuted P σ).card≤3*k*n := by
  dsimp only
  have hlo := exactly_one_lower P h (moved σ)
  have hsub := card_le_card (exactly_one_outside P h σ)
  exact ⟨hlo.trans (Nat.add_le_add_right hsub _),
    (card_le_card (difference_inside_meets P σ)).trans (meets_upper P h (moved σ))⟩

omit [Fintype Q] in
theorem difference_card_equal (P : Finset (Triple Q)) (σ : Equiv.Perm Q) :
    (P \ permuted P σ).card=(permuted P σ \ P).card := by
  rw [card_sdiff,card_sdiff,permuted_card,inter_comm]

theorem difference_bounds (P : Finset (Triple Q)) (h : PairLatin P) (σ : Equiv.Perm Q) :
    let k := (moved σ).card
    let n := Fintype.card Q
    let D := (P \ permuted P σ) ∪ (permuted P σ \ P)
    6*k*(n-2*k) ≤ D.card ∧ D.card≤6*k*n := by
  dsimp only
  have he := difference_card_equal P σ
  have hd : Disjoint (P \ permuted P σ) (permuted P σ \ P) := by
    rw [disjoint_left]
    intro x hx hy
    exact (mem_sdiff.mp hx).2 (mem_sdiff.mp hy).1
  rw [card_union_of_disjoint hd,←he]
  obtain ⟨hlo,hhi⟩ := difference_half_bounds P h σ
  let k := (moved σ).card
  let n := Fintype.card Q
  change 3*k*n ≤ (P \ permuted P σ).card+6*k^2 at hlo
  change (P \ permuted P σ).card≤3*k*n at hhi
  change 6*k*(n-2*k) ≤ _ ∧ _≤6*k*n
  constructor
  · by_cases hn : 2*k≤n
    · rw [Nat.mul_sub_left_distrib]
      have h1 : 6*k*n=2*(3*k*n) := by ring
      have h2 : 6*k*(2*k)=2*(6*k^2) := by ring
      rw [h1,h2]
      omega
    · have hz : n-2*k=0 := by omega
      simp [hz]
  · have h1 : 6*k*n=2*(3*k*n) := by ring
    rw [h1]
    omega

def support (op : Q→Q→Q) : Finset (Triple Q) :=
  univ.filter (fun x=>op (x 0) (x 1)=x 2)

def triple (a b c : Q) : Triple Q :=
  fun i=>if i=0 then a else if i=1 then b else c

omit [Fintype Q] [DecidableEq Q] in
@[simp] theorem triple_zero (a b c : Q) : triple a b c 0=a := by simp [triple]
omit [Fintype Q] [DecidableEq Q] in
@[simp] theorem triple_one (a b c : Q) : triple a b c 1=b := by simp [triple]
omit [Fintype Q] [DecidableEq Q] in
@[simp] theorem triple_two (a b c : Q) : triple a b c 2=c := by simp [triple]

theorem support_mem (op : Q→Q→Q) (x : Triple Q) : x∈support op ↔ op (x 0) (x 1)=x 2 := by
  simp [support]

theorem support_pair01 (op : Q→Q→Q) :
    Function.Bijective (fun x : ↥(support op) => (x.val 0,x.val 1)) := by
  constructor
  · intro x y h
    have h0 := congrArg Prod.fst h
    have h1 := congrArg Prod.snd h
    change x.val 0=y.val 0 at h0
    change x.val 1=y.val 1 at h1
    have hx := (support_mem op x.val).mp x.property
    have hy := (support_mem op y.val).mp y.property
    have h2 : x.val 2=y.val 2 := by rw [←hx,←hy,h0,h1]
    apply Subtype.ext
    funext i
    fin_cases i
    · exact h0
    · exact h1
    · exact h2
  · rintro ⟨a,b⟩
    let x : Triple Q := triple a b (op a b)
    exact ⟨⟨x,(support_mem op x).mpr (by simp [x])⟩,by simp [x]⟩

theorem support_pair02 (op : Q→Q→Q) (hrow : ∀ a, Function.Bijective (op a)) :
    Function.Bijective (fun x : ↥(support op) => (x.val 0,x.val 2)) := by
  constructor
  · intro x y h
    have h0 := congrArg Prod.fst h
    have h2 := congrArg Prod.snd h
    change x.val 0=y.val 0 at h0
    change x.val 2=y.val 2 at h2
    have hx := (support_mem op x.val).mp x.property
    have hy := (support_mem op y.val).mp y.property
    have h1 : x.val 1=y.val 1 := (hrow (x.val 0)).1 (by rw [hx,h0,hy,h2])
    apply Subtype.ext
    funext i
    fin_cases i
    · exact h0
    · exact h1
    · exact h2
  · rintro ⟨a,c⟩
    obtain ⟨b,hb⟩ := (hrow a).2 c
    let x : Triple Q := triple a b c
    exact ⟨⟨x,(support_mem op x).mpr (by simpa [x] using hb)⟩,by simp [x]⟩

theorem support_pair12 (op : Q→Q→Q) (hcol : ∀ b, Function.Bijective (fun a=>op a b)) :
    Function.Bijective (fun x : ↥(support op) => (x.val 1,x.val 2)) := by
  constructor
  · intro x y h
    have h1 := congrArg Prod.fst h
    have h2 := congrArg Prod.snd h
    change x.val 1=y.val 1 at h1
    change x.val 2=y.val 2 at h2
    have hx := (support_mem op x.val).mp x.property
    have hy := (support_mem op y.val).mp y.property
    have h0 : x.val 0=y.val 0 := (hcol (x.val 1)).1 (by change op (x.val 0) (x.val 1)=op (y.val 0) (x.val 1); rw [hx,h1,hy,h2])
    apply Subtype.ext
    funext i
    fin_cases i
    · exact h0
    · exact h1
    · exact h2
  · rintro ⟨b,c⟩
    obtain ⟨a,ha⟩ := (hcol b).2 c
    let x : Triple Q := triple a b c
    exact ⟨⟨x,(support_mem op x).mpr (by simpa [x] using ha)⟩,by simp [x]⟩

theorem support_pair_latin (op : Q→Q→Q) (hrow : ∀ a, Function.Bijective (op a))
    (hcol : ∀ b, Function.Bijective (fun a=>op a b)) : PairLatin (support op) := by
  intro i j hij
  fin_cases i <;> fin_cases j
  · contradiction
  · exact support_pair01 op
  · exact support_pair02 op hrow
  · exact (Equiv.prodComm Q Q).bijective.comp (support_pair01 op)
  · contradiction
  · exact support_pair12 op hcol
  · exact (Equiv.prodComm Q Q).bijective.comp (support_pair02 op hrow)
  · exact (Equiv.prodComm Q Q).bijective.comp (support_pair12 op hcol)
  · contradiction

theorem operation_difference_bounds (op : Q→Q→Q) (hrow : ∀ a, Function.Bijective (op a))
    (hcol : ∀ b, Function.Bijective (fun a=>op a b)) (σ : Equiv.Perm Q) :
    let k := (moved σ).card
    let n := Fintype.card Q
    let P := support op
    let D := (P \ permuted P σ) ∪ (permuted P σ \ P)
    6*k*(n-2*k) ≤ D.card ∧ D.card≤6*k*n :=
  difference_bounds (support op) (support_pair_latin op hrow hcol) σ

theorem group_difference_bounds [Group Q] (σ : Equiv.Perm Q) :
    let k := (moved σ).card
    let n := Fintype.card Q
    let P := support (fun a b : Q=>a*b)
    let D := (P \ permuted P σ) ∪ (permuted P σ \ P)
    6*k*(n-2*k) ≤ D.card ∧ D.card≤6*k*n := by
  apply operation_difference_bounds
  · intro a
    exact (Equiv.mulLeft a).bijective
  · intro b
    exact (Equiv.mulRight b).bijective

#print axioms fiber_card
#print axioms double_fiber_card
#print axioms one_moved_lower_aux
#print axioms one_moved_lower
#print axioms one_moved_disjoint
#print axioms exactly_one_lower
#print axioms meets_upper
#print axioms moved_iff
#print axioms permuted_card
#print axioms one_moved_outside
#print axioms exactly_one_outside
#print axioms difference_inside_meets
#print axioms difference_half_bounds
#print axioms difference_card_equal
#print axioms difference_bounds
#print axioms triple_zero
#print axioms triple_one
#print axioms triple_two
#print axioms support_mem
#print axioms support_pair01
#print axioms support_pair02
#print axioms support_pair12
#print axioms support_pair_latin
#print axioms operation_difference_bounds
#print axioms group_difference_bounds

end
end LatinDifference
