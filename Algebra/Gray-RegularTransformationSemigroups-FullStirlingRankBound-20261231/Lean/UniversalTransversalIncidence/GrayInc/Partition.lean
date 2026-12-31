import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Prod
import Mathlib.Tactic
namespace GrayInc
open Finset
open scoped BigOperators
variable {α : Type*} [Fintype α] [DecidableEq α]

def valid (P : Finset (Finset α)) : Prop :=
  (∀ B∈P, B.Nonempty) ∧ ∀ x : α, ∃! B : Finset α, B∈P ∧ x∈B

def transversal (P : Finset (Finset α)) (Y : Finset α) : Prop :=
  ∀ B∈P,∃! x : α,x∈B∧x∈Y

noncomputable section
def block (P : Finset (Finset α)) (hP : valid P) (x : α) : P :=
  ⟨Classical.choose (hP.2 x), (Classical.choose_spec (hP.2 x)).1.1⟩

omit [Fintype α] [DecidableEq α] in
theorem mem_block (P : Finset (Finset α)) (hP : valid P) (x : α) :
  x∈(block P hP x).val := (Classical.choose_spec (hP.2 x)).1.2

omit [Fintype α] [DecidableEq α] in
theorem block_unique {P : Finset (Finset α)} (hP : valid P) {x : α} {B : P} (hx : x∈B.val) :
  block P hP x=B := by
  apply Subtype.ext
  exact ((Classical.choose_spec (hP.2 x)).2 B.val ⟨B.property,hx⟩).symm

omit [Fintype α] [DecidableEq α] in
theorem block_surj (P : Finset (Finset α)) (hP : valid P) : Function.Surjective (block P hP) := by
  intro B
  obtain ⟨x,hx⟩ := hP.1 B.val B.property
  exact ⟨x,block_unique hP hx⟩

omit [DecidableEq α] in
theorem block_card_sum (P : Finset (Finset α)) (hP : valid P) :
    (∑ B : P, B.val.card)=Fintype.card α := by
  let e : α ≃ Σ B : P, ↥B.val :=
    ⟨fun x=>⟨block P hP x,⟨x,mem_block P hP x⟩⟩,
      fun a=>a.2.val,fun _=>rfl,fun ⟨B,x⟩=>by
        have he := block_unique hP x.property
        apply Sigma.ext he
        apply (Subtype.heq_iff_coe_eq (fun z=>by change z∈(block P hP x.val).val ↔ z∈B.val; rw [he])).2
        rfl⟩
  rw [Fintype.card_congr e,Fintype.card_sigma]
  simp

def choiceImage {P : Finset (Finset α)} (f : ∀ B : P, ↥B.val) : Finset α :=
    univ.image (fun B=> (f B).val)

omit [Fintype α] in
theorem choiceImage_injective {P : Finset (Finset α)} (hP : valid P) :
    Function.Injective (choiceImage (P:=P)) := by
  intro f g he
  funext B
  apply Subtype.ext
  have hm : (f B).val∈choiceImage f := mem_image_of_mem _ (mem_univ _)
  rw [he] at hm
  obtain ⟨C,_,hc⟩ := mem_image.mp hm
  have hC : (f B).val∈C.val := hc ▸ (g C).property
  have hBC : B=C := (block_unique hP (f B).property).symm.trans (block_unique hP hC)
  subst C
  exact hc.symm

omit [Fintype α] in
theorem choiceImage_transversal {P : Finset (Finset α)} (hP : valid P) (f : ∀ B : P, ↥B.val) :
    transversal P (choiceImage f) := by
  intro B hB
  let b : P := ⟨B,hB⟩
  refine ⟨(f b).val,⟨(f b).property,mem_image_of_mem _ (mem_univ _)⟩,?_⟩
  intro y hy
  obtain ⟨C,_,hc⟩ := mem_image.mp hy.2
  have hyC : y∈C.val := hc ▸ (f C).property
  have he : C=b := (block_unique hP hyC).symm.trans (block_unique hP hy.1)
  subst C
  exact hc.symm

omit [Fintype α] in
theorem choiceImage_surj {P : Finset (Finset α)} (Y : Finset α) (hP : valid P) (hY : transversal P Y) :
    ∃ f : ∀ B : P, ↥B.val, choiceImage f=Y := by
  let f : ∀ B : P, ↥B.val := fun B=>⟨Classical.choose (hY B.val B.property),(Classical.choose_spec (hY B.val B.property)).1.1⟩
  refine ⟨f,?_⟩
  ext x
  constructor
  · intro hx
    obtain ⟨B,_,hb⟩ := mem_image.mp hx
    rw [←hb]
    exact (Classical.choose_spec (hY B.val B.property)).1.2
  · intro hx
    let B := block P hP x
    apply mem_image.mpr
    refine ⟨B,mem_univ _,?_⟩
    exact ((Classical.choose_spec (hY B.val B.property)).2 x ⟨mem_block P hP x,hx⟩).symm

noncomputable def transversalEquiv {P : Finset (Finset α)} (hP : valid P) :
    (∀ B : P, ↥B.val) ≃ {Y : Finset α // transversal P Y} :=
  Equiv.ofBijective (fun f=>⟨choiceImage f,choiceImage_transversal hP f⟩)
    ⟨fun _ _ h=>choiceImage_injective hP (congrArg Subtype.val h),
      fun Y=>by obtain ⟨f,hf⟩ := choiceImage_surj Y.val hP Y.property;exact ⟨f,Subtype.ext hf⟩⟩

theorem transversal_count {P : Finset (Finset α)} (hP : valid P) :
    Nat.card {Y : Finset α // transversal P Y}=∏ B : P,B.val.card := by
  classical
  letI : Fintype {Y : Finset α // transversal P Y} := Fintype.ofFinite _
  rw [Nat.card_eq_fintype_card,Fintype.card_congr (transversalEquiv hP).symm,Fintype.card_pi]
  simp

theorem card_le_power (n : ℕ) (hn : 0<n) : n≤2^(n-1) := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hz : n=0
    · subst n; decide
    · have h := ih (by omega)
      have he : n=(n-1)+1 := by omega
      rw [show n+1-1=n by omega,he,pow_succ]
      omega

theorem transversal_degree_bound {P : Finset (Finset α)} (hP : valid P) :
    Nat.card {Y : Finset α // transversal P Y}≤2^(Fintype.card α-P.card) := by
  rw [transversal_count hP]
  have hprod : ∏ B : P,B.val.card≤∏ B : P,2^(B.val.card-1) := by
    exact Finset.prod_le_prod' (fun B _=>card_le_power _ (card_pos.mpr (hP.1 B.val B.property)))
  rw [Finset.prod_pow_eq_pow_sum] at hprod
  have hs : (∑ B : P,(B.val.card-1)) + P.card=Fintype.card α := by
    have hh := block_card_sum P hP
    have hsum : (∑ B : P,(B.val.card-1))+∑ _B : P,1=(∑ B : P,B.val.card) := by
      rw [←Finset.sum_add_distrib]
      apply sum_congr rfl
      intro B _
      exact Nat.sub_add_cancel (card_pos.mpr (hP.1 B.val B.property))
    simpa using hsum.trans hh
  have he : (∑ B : P,(B.val.card-1))=Fintype.card α-P.card := by omega
  rwa [he] at hprod
end
end GrayInc

#print axioms GrayInc.valid
#print axioms GrayInc.transversal
#print axioms GrayInc.block
#print axioms GrayInc.mem_block
#print axioms GrayInc.block_unique
#print axioms GrayInc.block_surj
#print axioms GrayInc.block_card_sum
#print axioms GrayInc.choiceImage
#print axioms GrayInc.choiceImage_injective
#print axioms GrayInc.choiceImage_transversal
#print axioms GrayInc.choiceImage_surj
#print axioms GrayInc.transversalEquiv
#print axioms GrayInc.transversal_count
#print axioms GrayInc.card_le_power
#print axioms GrayInc.transversal_degree_bound
