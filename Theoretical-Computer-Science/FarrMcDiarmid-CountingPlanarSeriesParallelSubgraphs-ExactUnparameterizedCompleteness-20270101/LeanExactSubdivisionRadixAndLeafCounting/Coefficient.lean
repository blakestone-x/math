import Radix
namespace FarrCounting
open scoped BigOperators
variable {E:Type*} [Fintype E] [DecidableEq E]

def coefficient (D:Finset E) (P:Finset E→Prop) [DecidablePred P] (j:ℕ):ℕ :=
  (Finset.univ.filter (fun A:{A:Finset E // P A}=>D⊆A.val ∧ missingF D A.val=j)).card

theorem coefficient_bound (D:Finset E) (P:Finset E→Prop) [DecidablePred P] (j:ℕ) :
    coefficient D P j≤2^(Fintype.card E) := by
  unfold coefficient
  calc
    _ ≤ Fintype.card {A:Finset E // P A}:=Finset.card_le_univ _
    _ ≤ Fintype.card (Finset E):=Fintype.card_subtype_le _
    _ = _ := Fintype.card_finset

theorem mandatory_polynomial (D:Finset E) (P:Finset E→Prop) [DecidablePred P] (W:ℕ) :
    mandatorySum D W P=∑j∈Finset.range ((Finset.univ\D).card+1),coefficient D P j*W^j := by
  classical
  let S:Finset {A:Finset E // P A}:=Finset.univ.filter (fun A=>D⊆A.val)
  let m:=(Finset.univ\D).card
  have hS:∀A∈S,missingF D A.val∈Finset.range (m+1) := by
    intro A _
    apply Finset.mem_range.mpr
    have H : missingF D A.val≤m:=Finset.card_le_card Finset.sdiff_subset
    omega
  calc
    _ = ∑A∈S,W^(missingF D A.val) := by unfold mandatorySum S; rw [Finset.sum_filter]
    _ = ∑j∈Finset.range (m+1),∑A∈S.filter (fun A=>missingF D A.val=j),W^(missingF D A.val) :=
      (Finset.sum_fiberwise_of_maps_to hS _).symm
    _ = _ := by
      apply Finset.sum_congr rfl
      intro j hj
      have H:S.filter (fun A=>missingF D A.val=j) =
          Finset.univ.filter (fun A:{A:Finset E // P A}=>D⊆A.val∧missingF D A.val=j) := by ext A; simp [S]
      rw [Finset.sum_const_nat (m:=W^j) (fun A hA=>by rw [(Finset.mem_filter.mp hA).2]),H]
      rfl

def radixSum (W n:ℕ) (b:ℕ→ℕ):ℕ := ∑j∈Finset.range n,b j*W^j

theorem radixSum_succ (W n:ℕ) (b:ℕ→ℕ) :
    radixSum W (n+1) b=b 0+W*radixSum W n (fun j=>b (j+1)) := by
  unfold radixSum
  rw [Finset.sum_range_succ']
  simp only [pow_zero,mul_one,pow_succ]
  rw [Finset.mul_sum]
  conv_lhs => rw [add_comm]
  congr 1
  · apply Finset.sum_congr rfl
    intro j _; ring

theorem natural_digit (W n:ℕ) (b:ℕ→ℕ) (hW:0<W) (hb:∀j<n,b j<W)
    (k:ℕ) (hk:k<n) :
    (radixSum W n b / W^k)%W=b k := by
  induction n generalizing k b with
  | zero=>omega
  | succ n ih=>
    rw [radixSum_succ]
    cases k with
    | zero=>
      simp only [pow_zero,Nat.div_one]
      rw [Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (hb 0 (by omega))]
    | succ k=>
      rw [pow_succ',←Nat.div_div_eq_div_mul,Nat.add_mul_div_left _ _ hW,
        Nat.div_eq_of_lt (hb 0 (by omega)),zero_add]
      exact ih (fun j=>b (j+1)) (fun j hj=>hb (j+1) (by omega)) k (by omega)

theorem exact_coefficient_decoding (D:Finset E) (l L:ℕ) (P:Finset E→Prop) [DecidablePred P]
    (hl:Fintype.card E+2≤l) (hL:l*((Finset.univ\D).card)+Fintype.card E+2≤L)
    (j:ℕ) (hj:j≤(Finset.univ\D).card) :
    ((Fintype.card {state:∀e:E,Finset (Fin (classLength D l L e)) // P (fullSet state)} % (2^L-1))
      / (2^l-1)^j)%(2^l-1)=coefficient D P j := by
  rw [mandatory_mask_decoding D l L P hl hL,mandatory_polynomial]
  have hB:2^(Fintype.card E)<2^l-1 := by
    have H:2^(Fintype.card E+2)≤2^l:=Nat.pow_le_pow_right (by decide) hl
    rw [pow_add] at H
    norm_num at H
    have H':0<2^(Fintype.card E):=by positivity
    omega
  have hpos:0<2^(Fintype.card E):=by positivity
  exact natural_digit (2^l-1) ((Finset.univ\D).card+1) (coefficient D P) (by omega)
    (fun i _=>(coefficient_bound D P i).trans_lt hB) j (by omega)

end FarrCounting

#print axioms FarrCounting.coefficient_bound
#print axioms FarrCounting.mandatory_polynomial
#print axioms FarrCounting.radixSum_succ
#print axioms FarrCounting.natural_digit
#print axioms FarrCounting.exact_coefficient_decoding
