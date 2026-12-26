import Mathlib.Tactic
import Mathlib.Data.Nat.Choose.Multinomial
namespace LabelledTreeDeletion
variable (n : ℕ)
abbrev V (n : ℕ) := Fin (n+1)
def TreeValid (p : V n → V n) : Prop :=
  p 0=0 ∧ ∀ i, i ≠ 0 → p i < i
abbrev Tree (n : ℕ) := {p : V n→V n // TreeValid n p}

def RepValid (r : V n→V n) : Prop :=
  r 0=0 ∧ (∀ i, i ≠ 0 → r i ≠ 0) ∧ (∀ i, r i ≤ i) ∧ ∀ i, r (r i)=r i
abbrev Rep (n : ℕ) := {r : V n→V n // RepValid n r}

def InnerValid (r : V n→V n) (i j : V n) : Prop :=
  if r i=i then j=i else j < i ∧ r j=r i
def ForestValid (f : (V n→V n) × (V n→V n)) : Prop :=
  RepValid n f.1 ∧ ∀ i, InnerValid n f.1 i (f.2 i)
abbrev Forest (n : ℕ) := {f : (V n→V n) × (V n→V n) // ForestValid n f}

variable {n}
def branch (p : Tree n) (i : V n) : V n :=
  if _h : i=0 then 0
  else if p.1 i=0 then i
  else branch p (p.1 i)
termination_by i.val
decreasing_by exact p.2.2 i _h

theorem branch_zero (p : Tree n) : branch p 0=0 := by rw [branch]; simp
theorem branch_nonzero (p : Tree n) (i : V n) (hi : i ≠ 0) : branch p i ≠ 0 := by
  induction hi' : i.val using Nat.strong_induction_on generalizing i with
  | h k ih =>
    rw [branch,dif_neg hi]
    split
    · exact hi
    · exact ih (p.1 i).val (by have hp:=p.2.2 i hi; change (p.1 i).val < i.val at hp; omega) (p.1 i) ‹p.1 i ≠ 0› rfl

theorem branch_le (p : Tree n) (i : V n) : branch p i ≤ i := by
  induction hi' : i.val using Nat.strong_induction_on generalizing i with
  | h k ih =>
    by_cases h : i=0
    · subst i; rw [branch_zero]
    · rw [branch,dif_neg h]
      split
      · exact le_rfl
      · have hp := p.2.2 i h
        exact le_trans (ih (p.1 i).val (by change (p.1 i).val < i.val at hp; omega) (p.1 i) rfl) (le_of_lt hp)

theorem branch_parent_root (p : Tree n) (i : V n) : p.1 (branch p i)=0 := by
  induction hi' : i.val using Nat.strong_induction_on generalizing i with
  | h k ih =>
    by_cases h : i=0
    · subst i; rw [branch_zero]; exact p.2.1
    · rw [branch,dif_neg h]
      split
      · assumption
      · exact ih (p.1 i).val (by have hp:=p.2.2 i h; change (p.1 i).val < i.val at hp; omega) (p.1 i) rfl

theorem branch_fixed (p : Tree n) (i : V n) (hi : p.1 i=0) : branch p i=i := by
  rw [branch]
  by_cases hz : i=0 <;> simp [hz,hi]

theorem branch_idem (p : Tree n) (i : V n) : branch p (branch p i)=branch p i :=
  branch_fixed p _ (branch_parent_root p i)

theorem branch_valid (p : Tree n) : RepValid n (branch p) :=
  ⟨branch_zero p,branch_nonzero p,branch_le p,branch_idem p⟩

theorem branch_eq_iff_parent_root (p : Tree n) (i : V n) :
  branch p i=i ↔ p.1 i=0 := by
  constructor
  · intro h; rw [← h]; exact branch_parent_root p i
  · exact branch_fixed p i

theorem branch_along_parent (p : Tree n) (i : V n) (hi : p.1 i ≠ 0) :
    branch p (p.1 i)=branch p i := by
  symm
  rw [branch]
  have hz : i ≠ 0 := by intro h; subst i; exact hi p.2.1
  simp [hz,hi]

def splitTree (p : Tree n) : Forest n :=
  ⟨⟨branch p,fun i=>if p.1 i=0 then i else p.1 i⟩,⟨branch_valid p,by
       intro i
       unfold InnerValid
       by_cases h : p.1 i=0
       · simp [h,branch_fixed p i h]
       · have hneq : branch p i≠i := fun he => h ((branch_eq_iff_parent_root p i).mp he)
         have hz : i ≠ 0 := by intro he; subst i; exact h p.2.1
         simp [h,hneq,p.2.2 i hz,branch_along_parent p i h]⟩⟩

def attachForest (f : Forest n) : Tree n :=
  ⟨fun i => if f.1.1 i=i then 0 else f.1.2 i,by
    constructor
    · simp [f.2.1.1]
    · intro i hi
      by_cases h : f.1.1 i=i
      · simp [h,Fin.pos_iff_ne_zero.mpr hi]
      · have hh := f.2.2 i
        unfold InnerValid at hh
        simp [h] at hh
        simp [h,hh.1]⟩

theorem attach_split (p : Tree n) : attachForest (splitTree p)=p := by
  apply Subtype.ext
  funext i
  change (if branch p i=i then 0 else if p.1 i=0 then i else p.1 i)=p.1 i
  by_cases h : p.1 i=0
  · simp [branch_fixed p i h,h]
  · have hh : branch p i≠i := fun he=>h ((branch_eq_iff_parent_root p i).mp he)
    simp [hh,h]

theorem attach_branch (f : Forest n) (i : V n) :
    branch (attachForest f) i=f.1.1 i := by
  induction hi' : i.val using Nat.strong_induction_on generalizing i with
  | h k ih =>
    by_cases h : i=0
    · subst i; rw [branch_zero]; exact f.2.1.1.symm
    · by_cases hr : f.1.1 i=i
      · rw [hr]
        apply branch_fixed
        simp [attachForest,hr]
      · have hchild := f.2.2 i
        unfold InnerValid at hchild
        simp [hr] at hchild
        have hn : f.1.2 i≠0 := by
          intro hh
          have he := hchild.2
          rw [hh,f.2.1.1] at he
          exact (f.2.1.2.1 i h) he.symm
        have hp : (attachForest f).1 i=f.1.2 i := by simp [attachForest,hr]
        have hb : branch (attachForest f) i=branch (attachForest f) (f.1.2 i) := by
          rw [← hp]
          exact (branch_along_parent (attachForest f) i (by rw [hp]; exact hn)).symm
        rw [hb,ih (f.1.2 i).val (by have hl:=hchild.1; change (f.1.2 i).val < i.val at hl; omega) (f.1.2 i) rfl,hchild.2]

theorem split_attach (f : Forest n) : splitTree (attachForest f)=f := by
  apply Subtype.ext
  apply Prod.ext
  · funext i
    exact attach_branch f i
  · funext i
    change (if (attachForest f).1 i=0 then i else (attachForest f).1 i)=f.1.2 i
    by_cases hr : f.1.1 i=i
    · have hq := f.2.2 i
      unfold InnerValid at hq
      simp [hr] at hq
      simp [attachForest,hr,hq]
    · have hq := f.2.2 i
      unfold InnerValid at hq
      simp [hr] at hq
      have hi : i≠0 := by intro h; subst i; exact hr f.2.1.1
      have hn : f.1.2 i≠0 := by
        intro h
        have he := hq.2
        rw [h,f.2.1.1] at he
        exact f.2.1.2.1 i hi he.symm
      simp [attachForest,hr,hn]
def deletionEquiv (n : ℕ) : Tree n ≃ Forest n where
  toFun := splitTree
  invFun := attachForest
  left_inv := attach_split
  right_inv := split_attach

def block (r : Rep n) (j : V n) : Finset (V n) :=
  Finset.univ.filter (fun i=>r.1 i=j)

theorem rep_blocks_partition (r : Rep n) (i : V n) (hi : i≠0) :
    i∈block r (r.1 i) ∧ r.1 (r.1 i)=r.1 i ∧
    r.1 i≠0 ∧ ∀ j, i∈block r j → j=r.1 i := by
  refine ⟨by simp [block],r.2.2.2.2 i,r.2.2.1 i hi,?_⟩
  intro j hj
  simpa [block,eq_comm] using hj

theorem rep_block_minimum (r : Rep n) (j : V n) (hj : r.1 j=j) :
    j∈block r j ∧ ∀ i∈block r j, j ≤ i := by
  refine ⟨by simp [block,hj],?_⟩
  intro i hi
  have h : r.1 i=j := by simpa [block] using hi
  rw [← h]
  exact r.2.2.2.1 i

theorem inner_parent_in_block (f : Forest n) (i : V n) (hi : f.1.1 i≠i) :
    f.1.2 i < i ∧ f.1.1 (f.1.2 i)=f.1.1 i := by
  have h := f.2.2 i
  simpa [InnerValid,hi] using h

abbrev Choices (r : Rep n) (i : V n) := {j : V n // InnerValid n r.1 i j}
abbrev ForestChoices (r : Rep n) := (i : V n) → Choices r i

def forestChoiceEquiv (n : ℕ) : Forest n ≃ Σ r : Rep n, ForestChoices r where
  toFun f := ⟨⟨f.1.1,f.2.1⟩,fun i=>⟨f.1.2 i,f.2.2 i⟩⟩
  invFun f := ⟨⟨f.1.1,fun i=>(f.2 i).1⟩,⟨f.1.2,fun i=>(f.2 i).2⟩⟩
  left_inv := by intro f; rfl
  right_inv := by intro f; cases f; rfl

noncomputable instance treeFintype (n : ℕ) : Fintype (Tree n) := Fintype.ofFinite _
noncomputable instance forestFintype (n : ℕ) : Fintype (Forest n) := Fintype.ofFinite _
noncomputable instance repFintype (n : ℕ) : Fintype (Rep n) := Fintype.ofFinite _
noncomputable instance choicesFintype (r : Rep n) (i : V n) : Fintype (Choices r i) :=
  Fintype.ofFinite _

open scoped BigOperators
theorem labelled_root_deletion_count (n : ℕ) :
    Fintype.card (Tree n)= ∑ r : Rep n, ∏ i : V n, Fintype.card (Choices r i) := by
  classical
  rw [Fintype.card_congr (deletionEquiv n), Fintype.card_congr (forestChoiceEquiv n),
      Fintype.card_sigma]
  apply Finset.sum_congr rfl
  intro r hr
  exact Fintype.card_pi

abbrev ParentChoices (n : ℕ) := (i : Fin n) → Fin (i.val+1)
def parentOfChoices (f : ParentChoices n) : V n→V n :=
  Fin.cases 0 (fun i=>Fin.castLE (by omega) (f i))
@[simp] theorem parentOfChoices_zero (f : ParentChoices n) : parentOfChoices f 0=0 := by
  simp [parentOfChoices]
@[simp] theorem parentOfChoices_succ (f : ParentChoices n) (i : Fin n) :
    (parentOfChoices f i.succ).val=(f i).val := by simp [parentOfChoices]

theorem parentOfChoices_valid (f : ParentChoices n) : TreeValid n (parentOfChoices f) := by
  refine ⟨parentOfChoices_zero f,?_⟩
  intro i
  refine Fin.cases (by simp) (fun j _=> ?_) i
  change (parentOfChoices f j.succ).val < j.succ.val
  rw [parentOfChoices_succ]
  exact (f j).isLt

def choicesOfParent (p : Tree n) : ParentChoices n :=
  fun i=>⟨(p.1 i.succ).val,p.2.2 i.succ i.succ_ne_zero⟩

def parentChoicesEquiv (n : ℕ) : Tree n ≃ ParentChoices n where
  toFun := choicesOfParent
  invFun f := ⟨parentOfChoices f,parentOfChoices_valid f⟩
  left_inv := by
    intro p
    apply Subtype.ext
    change parentOfChoices (choicesOfParent p)=p.1
    funext i
    refine Fin.cases (by simp [p.2.1]) (fun j=> ?_) i
    apply Fin.ext
    simp [choicesOfParent]
  right_inv := by
    intro f
    funext i
    apply Fin.ext
    change (parentOfChoices f i.succ).val=(f i).val
    simp

theorem factorial_product (n : ℕ) : ∏ i∈Finset.range n,(i+1)=n.factorial := by
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.prod_range_succ,ih,Nat.factorial_succ,mul_comm]

theorem recursive_tree_card (n : ℕ) : Fintype.card (Tree n)=n.factorial := by
  classical
  rw [Fintype.card_congr (parentChoicesEquiv n), Fintype.card_pi]
  simp only [Fintype.card_fin]
  rw [Fin.prod_univ_eq_prod_range (fun i : ℕ => i+1) n, factorial_product]

theorem labelled_root_deletion_factorial (n : ℕ) :
    (∑ r : Rep n, ∏ i : V n, Fintype.card (Choices r i)) = n.factorial := by
  rw [← labelled_root_deletion_count,recursive_tree_card]

abbrev BlockChoices (r : Rep n) (j : V n) := (i : block r j) → Choices r i.1
noncomputable def blockOrder (r : Rep n) (j : V n) (hj : r.1 j=j) :
    V ((block r j).card-1) ≃o block r j :=
  Finset.orderIsoOfFin _ (by have hpos := Finset.card_pos.mpr ⟨j,(rep_block_minimum r j hj).1⟩; omega)

theorem blockOrder_zero (r : Rep n) (j : V n) (hj : r.1 j=j) :
    (blockOrder r j hj 0).1=j := by
  let e := blockOrder r j hj
  have hmem : j∈block r j := (rep_block_minimum r j hj).1
  have h1 : j ≤ (e 0).1 := (rep_block_minimum r j hj).2 _ (e 0).2
  have h2 : (e 0).1≤j := by
    have hz : 0≤e.symm ⟨j,hmem⟩ := Fin.zero_le _
    have h := e.monotone hz
    rw [e.apply_symm_apply] at h
    exact h
  exact le_antisymm h2 h1

theorem blockOrder_root_iff (r : Rep n) (j : V n) (hj : r.1 j=j)
    (k : V ((block r j).card-1)) :
    r.1 (blockOrder r j hj k).1=(blockOrder r j hj k).1 ↔ k=0 := by
  let e := blockOrder r j hj
  have hk : r.1 (e k).1=j := (Finset.mem_filter.mp (e k).2).2
  change r.1 (e k).1=(e k).1 ↔ k=0
  rw [hk]
  constructor
  · intro h
    apply e.injective
    apply Subtype.ext
    rw [blockOrder_zero r j hj]
    exact h.symm
  · intro h
    subst k
    exact (blockOrder_zero r j hj).symm

theorem chosen_member (r : Rep n) (j : V n) (i : block r j) (v : Choices r i.1) :
    v.1∈block r j := by
  have hi : r.1 i.1=j := (Finset.mem_filter.mp i.2).2
  have hv := v.2
  unfold InnerValid at hv
  by_cases h : r.1 i.1=i.1
  · simp [h] at hv
    simp [block,hv]
  · simp [h] at hv
    simp [block,hv.2,hi]

noncomputable def blockToTree (r : Rep n) (j : V n) (hj : r.1 j=j)
    (f : BlockChoices r j) : Tree ((block r j).card-1) :=
  let e := blockOrder r j hj
  ⟨fun k=>e.symm ⟨(f (e k)).1,chosen_member r j (e k) (f (e k))⟩,by
    constructor
    · apply e.injective
      rw [e.apply_symm_apply]
      apply Subtype.ext
      have h := (f (e 0)).2
      unfold InnerValid at h
      have hr := (blockOrder_root_iff r j hj 0).mpr rfl
      change r.1 (e 0).1=(e 0).1 at hr
      simpa [hr] using h
    · intro k hk
      have hr : r.1 (e k).1≠(e k).1 := fun h=>hk ((blockOrder_root_iff r j hj k).mp h)
      have h := (f (e k)).2
      unfold InnerValid at h
      simp [hr] at h
      apply e.lt_iff_lt.mp
      rw [e.apply_symm_apply]
      exact h.1⟩

noncomputable def treeToBlock (r : Rep n) (j : V n) (hj : r.1 j=j)
    (p : Tree ((block r j).card-1)) : BlockChoices r j :=
  let e := blockOrder r j hj
  fun i=> ⟨(e (p.1 (e.symm i))).1,by
    unfold InnerValid
    have hi : r.1 i.1=j := (Finset.mem_filter.mp i.2).2
    have hroot : r.1 i.1=i.1 ↔ e.symm i=0 := by
      have h := blockOrder_root_iff r j hj (e.symm i)
      change r.1 (e (e.symm i)).1=(e (e.symm i)).1 ↔ _ at h
      rwa [e.apply_symm_apply] at h
    by_cases h : r.1 i.1=i.1
    · have hz := hroot.mp h
      rw [if_pos h,hz,p.2.1]
      have he := e.apply_symm_apply i
      rw [hz] at he
      exact congrArg Subtype.val he
    · rw [if_neg h]
      have hz : e.symm i≠0 := fun h0=>h (hroot.mpr h0)
      constructor
      · have hh := e.lt_iff_lt.mpr (p.2.2 (e.symm i) hz)
        rw [e.apply_symm_apply] at hh
        exact hh
      · have hj' : r.1 (e (p.1 (e.symm i))).1=j := (Finset.mem_filter.mp (e (p.1 (e.symm i))).2).2
        rw [hj',hi]⟩

noncomputable def blockChoicesEquiv (r : Rep n) (j : V n) (hj : r.1 j=j) :
   BlockChoices r j ≃ Tree ((block r j).card-1) where
  toFun := blockToTree r j hj
  invFun := treeToBlock r j hj
  left_inv := by
    intro f
    funext i
    apply Subtype.ext
    simp [treeToBlock,blockToTree]
    rw [(blockOrder r j hj).apply_symm_apply]
  right_inv := by
    intro p
    apply Subtype.ext
    funext k
    simp [treeToBlock,blockToTree]

theorem labelled_block_count (r : Rep n) (j : V n) (hj : r.1 j=j) :
    Fintype.card (BlockChoices r j)=((block r j).card-1).factorial := by
  classical
  rw [Fintype.card_congr (blockChoicesEquiv r j hj),recursive_tree_card]

theorem block_empty_of_not_fixed (r : Rep n) (j : V n) (hj : r.1 j≠j) :
    block r j=∅ := by
  apply Finset.filter_eq_empty_iff.mpr
  intro i hi he
  exact hj (he ▸ r.2.2.2.2 i)

theorem block_zero_singleton (r : Rep n) : block r 0={0} := by
  ext i
  simp [block]
  constructor
  · intro h
    by_contra hn
    exact r.2.2.1 i hn h
  · intro h
    subst i
    exact r.2.1

theorem block_factorial_product (r : Rep n) (j : V n) :
    (∏ i∈block r j,Fintype.card (Choices r i))=((block r j).card-1).factorial := by
  classical
  by_cases hj : r.1 j=j
  · have hh := labelled_block_count r j hj
    rw [Fintype.card_pi] at hh
    calc
      _ = ∏ i : block r j, Fintype.card (Choices r i.1) := (Finset.prod_coe_sort (block r j) (fun i=>Fintype.card (Choices r i))).symm
      _ = _ := hh
  · rw [block_empty_of_not_fixed r j hj]
    simp

theorem partition_factorial_weights (r : Rep n) :
    (∏ i : V n,Fintype.card (Choices r i)) =
      ∏ j : V n, ((block r j).card-1).factorial := by
  classical
  rw [← Finset.prod_fiberwise Finset.univ r.1 (fun i=>Fintype.card (Choices r i))]
  apply Finset.prod_congr rfl
  intro j _
  exact block_factorial_product r j

theorem labelled_root_deletion_partition_count (n : ℕ) :
    Fintype.card (Tree n)=∑ r : Rep n, ∏ j : V n, ((block r j).card-1).factorial := by
  classical
  rw [labelled_root_deletion_count]
  exact Finset.sum_congr rfl (fun r _=>partition_factorial_weights r)

theorem labelled_root_deletion_partition_factorial (n : ℕ) :
    (∑ r : Rep n, ∏ j : V n, ((block r j).card-1).factorial)=n.factorial := by
  rw [← labelled_root_deletion_partition_count,recursive_tree_card]

def blockCurry (r : Rep n) : ForestChoices r ≃ ((j : V n) → BlockChoices r j) where
  toFun f j i := f i.1
  invFun g i := g (r.1 i) ⟨i,by simp [block]⟩
  left_inv := by intro f; rfl
  right_inv := by
    intro g
    funext j i
    rcases i with ⟨v,hv⟩
    have he : r.1 v=j := (Finset.mem_filter.mp hv).2
    subst j
    rfl

noncomputable def treeBlockEquiv (n : ℕ) :
    Tree n ≃ Σ r : Rep n, (j : V n) → BlockChoices r j :=
  (deletionEquiv n).trans ((forestChoiceEquiv n).trans (Equiv.sigmaCongrRight blockCurry))

theorem weighted_labelled_root_deletion (n : ℕ) {R : Type*} [CommSemiring R]
    (weight : (r : Rep n) → (j : V n) → BlockChoices r j → R) :
    (∑ t : Tree n, ∏ j : V n, weight (treeBlockEquiv n t).1 j ((treeBlockEquiv n t).2 j)) =
      ∑ r : Rep n, ∏ j : V n, ∑ f : BlockChoices r j,weight r j f := by
  classical
  calc
    _ = ∑ a : (Σ r : Rep n, (j : V n) → BlockChoices r j), ∏ j : V n, weight a.1 j (a.2 j) :=
      Equiv.sum_comp (treeBlockEquiv n) (fun a=>∏ j : V n,weight a.1 j (a.2 j))
    _ = _ := by
      rw [Fintype.sum_sigma]
      apply Finset.sum_congr rfl
      intro r hr
      exact (Fintype.prod_sum (weight r)).symm

open MvPolynomial
theorem product_variable_powers {I J : Type*} [DecidableEq I] [DecidableEq J]
    (s : Finset I) (f : I→J) (e : I→ℕ) :
    (∏ i∈s,(X (f i) : MvPolynomial J ℕ)^e i) =
      monomial (∑ i∈s,Finsupp.single (f i) (e i)) 1 := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [Finset.prod_insert ha,Finset.sum_insert ha,ih,X_pow_eq_monomial,monomial_mul,mul_one]

noncomputable def carMultiplicities {J : Type*} [DecidableEq J] (m : ℕ) (f : Fin m→J) : J→₀ℕ :=
  ∑ i : Fin m,Finsupp.single (f i) 1

theorem carMultiplicity_count {J : Type*} [DecidableEq J] (m : ℕ) (f : Fin m→J) (j : J) :
    carMultiplicities m f j = (Finset.univ.filter (fun i=>f i=j)).card := by
  classical
  rw [carMultiplicities,Finsupp.finset_sum_apply]
  simp only [Finsupp.single_apply,Finset.card_filter]

noncomputable def countVector {J : Type*} [Fintype J] (k : J→ℕ) : J→₀ℕ :=
  Finsupp.equivFunOnFinite.symm k

theorem countVector_apply {J : Type*} [Fintype J] (k : J→ℕ) (j : J) :
    countVector k j=k j := by
  exact congrFun (Finsupp.equivFunOnFinite.apply_symm_apply k) j

theorem countVector_as_sum {J : Type*} [Fintype J] [DecidableEq J] (k : J→ℕ) :
    (∑ j : J,Finsupp.single j (k j))=countVector k := by
  apply Finsupp.ext
  intro j
  rw [Finsupp.finset_sum_apply,countVector_apply]
  simp [Finsupp.single_apply]

theorem preference_multinomial {J : Type*} [Fintype J] [DecidableEq J] (m : ℕ)
    (k : J→ℕ) (hk : ∑ j,k j=m) :
    ((Finset.univ : Finset (Fin m→J)).filter (fun f=>carMultiplicities m f=countVector k)).card =
      Nat.multinomial Finset.univ k := by
  classical
  have hpoly :
      (∑ f : Fin m→J, ∏ i : Fin m,(X (f i) : MvPolynomial J ℕ)) =
        ∑ q ∈ (Finset.univ : Finset J).piAntidiag m,
          (Nat.multinomial Finset.univ q : MvPolynomial J ℕ)*∏ j : J, X j ^ q j := by
    calc
      _ = ∏ i : Fin m, ∑ j : J,(X j : MvPolynomial J ℕ) :=
        (Fintype.prod_sum (fun (_ : Fin m) j=>(X j : MvPolynomial J ℕ))).symm
      _ = (∑ j : J,(X j : MvPolynomial J ℕ))^m := by simp
      _ = _ := Finset.sum_pow_eq_sum_piAntidiag Finset.univ X m
  have he := congrArg (MvPolynomial.coeff (R:=ℕ) (countVector k)) hpoly
  rw [MvPolynomial.coeff_sum,MvPolynomial.coeff_sum] at he
  have hleft (f : Fin m→J) :
      MvPolynomial.coeff (countVector k) (∏ i : Fin m,(X (f i) : MvPolynomial J ℕ)) =
        if carMultiplicities m f=countVector k then 1 else 0 := by
    rw [← show (∏ i : Fin m,(X (f i) : MvPolynomial J ℕ)^ (1:ℕ)) =
      (∏ i : Fin m,(X (f i) : MvPolynomial J ℕ)) by simp,
      product_variable_powers]
    rw [MvPolynomial.coeff_monomial]
    rfl
  have hright (q : J→ℕ) :
      MvPolynomial.coeff (countVector k) ((Nat.multinomial Finset.univ q : MvPolynomial J ℕ)*
        ∏ j : J, X j ^ q j) = if q=k then Nat.multinomial Finset.univ q else 0 := by
    rw [product_variable_powers, countVector_as_sum]
    rw [← map_natCast (MvPolynomial.C : ℕ→+* MvPolynomial J ℕ), MvPolynomial.coeff_C_mul,MvPolynomial.coeff_monomial]
    have heq : countVector q=countVector k ↔ q=k := Finsupp.equivFunOnFinite.symm.injective.eq_iff
    simp [heq]
  simp_rw [hleft,hright] at he
  have hkmem : k∈(Finset.univ : Finset J).piAntidiag m := Finset.mem_piAntidiag.mpr ⟨hk,by simp⟩
  rw [Finset.sum_eq_single k (by intro q _ hq; simp [hq]) (by intro hn; exact False.elim (hn hkmem))] at he
  simp [Finset.card_filter,he]

theorem preference_countVector_iff {J : Type*} [Fintype J] [DecidableEq J]
    (m : ℕ) (f : Fin m→J) (k : J→ℕ) :
    carMultiplicities m f=countVector k ↔
      ∀ j, (Finset.univ.filter (fun i=>f i=j)).card=k j := by
  constructor
  · intro h j
    rw [← carMultiplicity_count m f j,h,countVector_apply]
  · intro h
    apply Finsupp.ext
    intro j
    rw [carMultiplicity_count,countVector_apply,h]

theorem labelled_car_count_factorial {J : Type*} [Fintype J] [DecidableEq J]
    (m : ℕ) (k : J→ℕ) (hk : ∑ j,k j=m) :
    (∏ j : J,(k j).factorial) *
      ((Finset.univ : Finset (Fin m→J)).filter
        (fun f=>∀ j, (Finset.univ.filter (fun i=>f i=j)).card=k j)).card = m.factorial := by
  classical
  have he :
    (Finset.univ : Finset (Fin m→J)).filter
      (fun f=>∀ j, (Finset.univ.filter (fun i=>f i=j)).card=k j) =
    (Finset.univ : Finset (Fin m→J)).filter (fun f=>carMultiplicities m f=countVector k) := by
      ext f
      simp [preference_countVector_iff]
  rw [he,preference_multinomial m k hk,Nat.multinomial_spec,hk]

end LabelledTreeDeletion
#print axioms LabelledTreeDeletion.branch_zero
#print axioms LabelledTreeDeletion.branch_nonzero
#print axioms LabelledTreeDeletion.branch_le
#print axioms LabelledTreeDeletion.branch_parent_root
#print axioms LabelledTreeDeletion.branch_fixed
#print axioms LabelledTreeDeletion.branch_idem
#print axioms LabelledTreeDeletion.branch_valid
#print axioms LabelledTreeDeletion.branch_eq_iff_parent_root
#print axioms LabelledTreeDeletion.branch_along_parent
#print axioms LabelledTreeDeletion.attach_split
#print axioms LabelledTreeDeletion.attach_branch
#print axioms LabelledTreeDeletion.split_attach
#print axioms LabelledTreeDeletion.rep_blocks_partition
#print axioms LabelledTreeDeletion.rep_block_minimum
#print axioms LabelledTreeDeletion.inner_parent_in_block
#print axioms LabelledTreeDeletion.labelled_root_deletion_count
#print axioms LabelledTreeDeletion.recursive_tree_card
#print axioms LabelledTreeDeletion.labelled_root_deletion_factorial
#print axioms LabelledTreeDeletion.blockOrder_zero
#print axioms LabelledTreeDeletion.blockOrder_root_iff
#print axioms LabelledTreeDeletion.chosen_member
#print axioms LabelledTreeDeletion.labelled_block_count
#print axioms LabelledTreeDeletion.block_empty_of_not_fixed
#print axioms LabelledTreeDeletion.block_zero_singleton
#print axioms LabelledTreeDeletion.block_factorial_product
#print axioms LabelledTreeDeletion.partition_factorial_weights
#print axioms LabelledTreeDeletion.labelled_root_deletion_partition_count
#print axioms LabelledTreeDeletion.labelled_root_deletion_partition_factorial
#print axioms LabelledTreeDeletion.weighted_labelled_root_deletion
#print axioms LabelledTreeDeletion.product_variable_powers
#print axioms LabelledTreeDeletion.carMultiplicity_count
#print axioms LabelledTreeDeletion.countVector_apply
#print axioms LabelledTreeDeletion.countVector_as_sum
#print axioms LabelledTreeDeletion.preference_multinomial
#print axioms LabelledTreeDeletion.preference_countVector_iff
#print axioms LabelledTreeDeletion.labelled_car_count_factorial
