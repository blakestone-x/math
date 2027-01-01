import State
namespace FarrCounting
open scoped BigOperators
variable {E:Type*} [Fintype E] [DecidableEq E]

def classLength (D:Finset E) (l L:ℕ) (e:E) := if e∈D then L else l
def missingD (D A:Finset E):ℕ := (D\A).card
def missingF (D A:Finset E):ℕ := ((Finset.univ\D)\A).card

theorem two_class_count (D:Finset E) (l L:ℕ) (P:Finset E→Prop) [DecidablePred P] :
    Fintype.card {state:∀e:E,Finset (Fin (classLength D l L e)) // P (fullSet state)} =
      ∑A:{A:Finset E // P A},(2^L-1)^(missingD D A.val)*(2^l-1)^(missingF D A.val) := by
  classical
  rw [exact_state_count]
  apply Finset.sum_congr rfl
  intro A _
  simp only [classLength,apply_ite (fun n:ℕ=>2^n-1)]
  rw [Finset.prod_ite,Finset.prod_const,Finset.prod_const]
  have hD:(Finset.univ\A.val).filter (fun e=>e∈D)=D\A.val := by ext e; simp [and_comm]
  have hF:(Finset.univ\A.val).filter (fun e=>e∉D)=(Finset.univ\D)\A.val := by ext e; simp [and_comm]
  rw [hD,hF]
  rfl

def mandatorySum (D:Finset E) (W:ℕ) (P:Finset E→Prop) [DecidablePred P] :ℕ :=
  ∑A:{A:Finset E // P A},if D⊆A.val then W^(missingF D A.val) else 0

theorem two_radix_split (D:Finset E) (W Z:ℕ) (P:Finset E→Prop) [DecidablePred P] :
    ∃K:ℕ,(∑A:{A:Finset E // P A},Z^(missingD D A.val)*W^(missingF D A.val))=
      mandatorySum D W P+Z*K := by
  classical
  refine ⟨∑A:{A:Finset E // P A},if D⊆A.val then 0 else
    Z^(missingD D A.val-1)*W^(missingF D A.val),?_⟩
  unfold mandatorySum
  rw [Finset.mul_sum,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro A _
  by_cases h:D⊆A.val
  · have H:missingD D A.val=0:=by simp [missingD,Finset.sdiff_eq_empty_iff_subset.mpr h]
    simp [h,H]
  · have H:0<missingD D A.val := by
      apply Nat.pos_of_ne_zero
      intro he
      have H':D\A.val=∅:=Finset.card_eq_zero.mp he
      exact h (Finset.sdiff_eq_empty_iff_subset.mp H')
    rw [if_neg h,if_neg h,zero_add,show missingD D A.val=missingD D A.val-1+1 by omega,pow_succ]
    rw [Nat.add_sub_cancel]
    ring

theorem mandatory_bound (D:Finset E) (W:ℕ) (P:Finset E→Prop) [DecidablePred P] (hW:1≤W) :
    mandatorySum D W P≤2^(Fintype.card E)*W^((Finset.univ\D).card) := by
  classical
  unfold mandatorySum
  calc
    _ ≤ ∑A:{A:Finset E // P A},W^((Finset.univ\D).card) := by
      apply Finset.sum_le_sum
      intro A _
      split_ifs
      · apply Nat.pow_le_pow_right (by omega)
        exact Finset.card_le_card Finset.sdiff_subset
      · omega
    _ = Fintype.card {A:Finset E // P A}*W^((Finset.univ\D).card) := by simp
    _ ≤ _ := by
      apply Nat.mul_le_mul_right
      calc
        Fintype.card {A:Finset E // P A} ≤ Fintype.card (Finset E) := Fintype.card_subtype_le _
        _ = 2^(Fintype.card E) := Fintype.card_finset

theorem radix_size (D:Finset E) (l L:ℕ)
    (_hl:Fintype.card E+2≤l) (hL:l*((Finset.univ\D).card)+Fintype.card E+2≤L) :
    2^(Fintype.card E)*(2^l-1)^((Finset.univ\D).card)<2^L-1 := by
  let m:=(Finset.univ\D).card
  let M:=Fintype.card E
  change l*m+M+2≤L at hL
  change 2^M*(2^l-1)^m<2^L-1
  have H1:(2^l-1)^m≤(2^l)^m:=Nat.pow_le_pow_left (Nat.sub_le _ _) _
  have H2:2^M*(2^l-1)^m≤2^(M+l*m):=by rw [pow_add,pow_mul]; exact Nat.mul_le_mul_left _ H1
  have H3:2^(M+l*m+2)≤2^L:=Nat.pow_le_pow_right (by decide) (by omega)
  rw [pow_add] at H3
  norm_num at H3
  have H4:0<2^(M+l*m):=by positivity
  omega

theorem mandatory_mask_decoding (D:Finset E) (l L:ℕ) (P:Finset E→Prop) [DecidablePred P]
    (hl:Fintype.card E+2≤l) (hL:l*((Finset.univ\D).card)+Fintype.card E+2≤L) :
    Fintype.card {state:∀e:E,Finset (Fin (classLength D l L e)) // P (fullSet state)} % (2^L-1)
      = mandatorySum D (2^l-1) P := by
  have hW:1≤2^l-1:=by
    have H:2^1≤2^l:=Nat.pow_le_pow_right (by decide) (by omega)
    omega
  have H:mandatorySum D (2^l-1) P<2^L-1 :=
    (mandatory_bound D (2^l-1) P hW).trans_lt (radix_size D l L hl hL)
  rw [two_class_count]
  obtain ⟨K,hK⟩:=two_radix_split D (2^l-1) (2^L-1) P
  rw [hK,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt H]

end FarrCounting

#print axioms FarrCounting.two_class_count
#print axioms FarrCounting.two_radix_split
#print axioms FarrCounting.mandatory_bound
#print axioms FarrCounting.radix_size
#print axioms FarrCounting.mandatory_mask_decoding
