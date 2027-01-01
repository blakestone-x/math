import Sum
import Mathlib.Logic.Equiv.Fin.Basic
namespace SoukupDiamond
open Vertex Block SoukupBlocks SoukupCancel Equiv
open scoped BigOperators
variable {Q:Type*} [PartialOrder Q] [Fintype Q]

def blockOption : Block Q ≃ Option (Option Q) where
  toFun
  | bottom=>none
  | leaf=>some none
  | core q=>some (some q)
  invFun
  | none=>bottom
  | some none=>leaf
  | some (some q)=>core q
  left_inv x:=by cases x <;> rfl
  right_inv x:=by rcases x with _|(_|q) <;> rfl

omit [PartialOrder Q] in
theorem block_card : Fintype.card (Block Q)=Fintype.card Q+2 := by
  rw [Fintype.card_congr (blockOption (Q:=Q)),Fintype.card_option,Fintype.card_option]


def leafRel (p:Q) : Option Q→Option Q→Prop
| none,some q=>q=p
| some x,some y=>x<y
| _,_=>False

def LeafOrders (p:Q) (m:ℕ) :=
  {τ:Fin m≃Option Q // ∀i j,leafRel p (τ i) (τ j)→i<j}

noncomputable instance leafOrdersFintype {p:Q} {m:ℕ}:Fintype (LeafOrders p m) := by
  classical
  unfold LeafOrders
  infer_instance

def extendLeaf {m:ℕ} (τ:Fin m≃Option Q):Fin (m+1)≃Block Q :=
  (finSuccEquiv m).trans ((optionCongr τ).trans blockOption.symm)

omit [PartialOrder Q] [Fintype Q] in
theorem extend_zero {m:ℕ} (τ:Fin m≃Option Q):extendLeaf τ 0=bottom := by simp [extendLeaf,blockOption]

omit [PartialOrder Q] [Fintype Q] in
theorem extend_succ {m:ℕ} (τ:Fin m≃Option Q) (i:Fin m):
    blockOption (extendLeaf τ i.succ)=some (τ i) := by simp [extendLeaf]

omit [Fintype Q] in
theorem block_some_rel (p:Q) (u v:Option Q):
    expectedLeaf p (blockOption.symm (some u)) (blockOption.symm (some v))↔leafRel p u v := by
  cases u <;> cases v <;> rfl

omit [Fintype Q] in
theorem extend_valid_iff {m:ℕ} (p:Q) (τ:Fin m≃Option Q):
    blockOrderValid p (extendLeaf τ) ↔ ∀i j,leafRel p (τ i) (τ j)→i<j := by
  have hs (i:Fin m):extendLeaf τ i.succ=blockOption.symm (some (τ i)):=by
    apply blockOption.injective
    simp [extend_succ]
  constructor
  · intro H i j h
    have HH:=H i.succ j.succ (by rw [hs,hs,block_some_rel]; exact h)
    exact Fin.succ_lt_succ_iff.mp HH
  · intro H i j
    revert i j
    intro i
    refine Fin.cases ?_ (fun i' => ?_) i
    · intro j
      refine Fin.cases ?_ (fun j' => ?_) j
      · intro h; simp [extend_zero,expectedLeaf] at h
      · intro _; exact Fin.pos_iff_ne_zero.mpr (Fin.succ_ne_zero _)
    · intro j
      refine Fin.cases ?_ (fun j' => ?_) j
      · intro h; rw [hs,extend_zero] at h
        cases τ i' <;> simp [expectedLeaf,blockOption] at h
      · intro h; rw [hs,hs,block_some_rel] at h
        exact Fin.succ_lt_succ_iff.mpr (H _ _ h)

omit [Fintype Q] in
theorem first_bottom {m:ℕ} (p:Q) (σ:Fin (m+1)≃Block Q) (h:blockOrderValid p σ):
    σ 0=bottom := by
  by_contra hn
  have H:expectedLeaf p bottom (σ 0):=by cases hσ:σ 0 <;> simp [expectedLeaf,hσ] at *
  have HH:=h (σ.symm bottom) 0 (by simpa using H)
  exact Fin.not_lt_zero _ HH

noncomputable def leafMap {m:ℕ} (p:Q) (σ:BlockOrders p (m+1)) (i:Fin m):Option Q :=
  (blockOption (σ.val i.succ)).getD none

omit [Fintype Q] in
theorem leafMap_some {m:ℕ} (p:Q) (σ:BlockOrders p (m+1)) (i:Fin m):
    some (leafMap p σ i)=blockOption (σ.val i.succ) := by
  have H:blockOption (σ.val i.succ)≠none := by
    intro hn
    have H₀:σ.val 0=bottom:=first_bottom p σ.val σ.property
    have HH:σ.val i.succ=bottom:=blockOption.injective hn
    exact Fin.succ_ne_zero i (σ.val.injective (HH.trans H₀.symm))
  unfold leafMap
  cases he:blockOption (σ.val i.succ) <;> simp [he] at *

noncomputable def recoverLeaf {m:ℕ} (p:Q) (σ:BlockOrders p (m+1))
    (hm:m=Fintype.card (Option Q)):Fin m≃Option Q := by
  apply Equiv.ofBijective (leafMap p σ)
  apply (Fintype.bijective_iff_injective_and_card _).2
  refine ⟨?_,by simpa using hm⟩
  intro i j h
  have H:=congrArg some h
  rw [leafMap_some,leafMap_some] at H
  exact Fin.succ_injective _ (σ.val.injective (blockOption.injective H))

theorem recover_leaf_eq {m:ℕ} (p:Q) (σ:BlockOrders p (m+1))
    (hm:m=Fintype.card (Option Q)):
    extendLeaf (recoverLeaf p σ hm)=σ.val := by
  apply Equiv.ext
  intro i
  refine Fin.cases ?_ (fun j=>?_) i
  · exact (extend_zero _).trans (first_bottom p σ.val σ.property).symm
  · apply blockOption.injective
    rw [extend_succ]
    exact leafMap_some p σ j

noncomputable def leafEquiv {m:ℕ} (p:Q) (hm:m=Fintype.card (Option Q)):
    LeafOrders p m≃BlockOrders p (m+1) := by
  apply Equiv.ofBijective (fun τ=>⟨extendLeaf τ.val,(extend_valid_iff p τ.val).2 τ.property⟩)
  constructor
  · intro x y h
    apply Subtype.ext
    apply Equiv.ext
    intro i
    have H:=congrArg (fun (σ:BlockOrders p (m+1))=>blockOption (σ.val i.succ)) h
    change blockOption (extendLeaf x.val i.succ)=blockOption (extendLeaf y.val i.succ) at H
    rw [extend_succ,extend_succ] at H
    exact Option.some.inj H
  · intro σ
    let τ:=recoverLeaf p σ hm
    have H:extendLeaf τ=σ.val:=recover_leaf_eq p σ hm
    refine ⟨⟨τ,(extend_valid_iff p τ).1 (H.symm ▸ σ.property)⟩,?_⟩
    exact Subtype.ext H

theorem signed_leaf_difference (p₀ p₁:Q) (m:ℕ)
    (hm:m=Fintype.card (Option Q)) (σ₀:Fin (m+1)≃Block Q)
    [LocallyFiniteOrder Q]
    (hm₀:∀q,p₀≤q→q=p₀) (hm₁:∀q,p₁≤q→q=p₁):
    (∑π∈validSet (labelRel p₀ p₁ σ₀),signInt π)=
      (Fintype.card (LeafOrders p₁ m):ℤ)-(Fintype.card (LeafOrders p₀ m):ℤ) := by
  have hn:m+1=Fintype.card (Block Q):=by rw [hm,Fintype.card_option,block_card]
  rw [signed_block_difference p₀ p₁ σ₀ hn hm₀ hm₁,
    ←Fintype.card_congr (leafEquiv p₁ hm),←Fintype.card_congr (leafEquiv p₀ hm)]

end SoukupDiamond
#print axioms SoukupDiamond.block_card
#print axioms SoukupDiamond.extend_zero
#print axioms SoukupDiamond.extend_succ
#print axioms SoukupDiamond.block_some_rel
#print axioms SoukupDiamond.extend_valid_iff
#print axioms SoukupDiamond.first_bottom
#print axioms SoukupDiamond.leafMap_some
#print axioms SoukupDiamond.recover_leaf_eq
#print axioms SoukupDiamond.signed_leaf_difference
