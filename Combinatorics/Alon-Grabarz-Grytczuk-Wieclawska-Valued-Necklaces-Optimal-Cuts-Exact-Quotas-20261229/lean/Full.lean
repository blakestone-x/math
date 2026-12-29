import Mathlib.Tactic

open scoped BigOperators

namespace NecklaceRoundingFormal

section Degrees
variable {B S : Type*} [Fintype B] [Fintype S] [DecidableEq B] [DecidableEq S]

def ldeg (E : Finset (B×S)) (b : B) := (E.filter (fun x => x.1=b)).card
def rdeg (E : Finset (B×S)) (j : S) := (E.filter (fun x => x.2=j)).card

omit [Fintype S] [DecidableEq S] in
theorem ldeg_sum (E : Finset (B×S)) : ∑ b, ldeg E b = E.card := by
  unfold ldeg
  simp only [Finset.card_eq_sum_ones]
  exact Finset.sum_fiberwise E Prod.fst (fun _ => (1:ℕ))

omit [Fintype B] [DecidableEq B] in
theorem rdeg_sum (E : Finset (B×S)) : ∑ j, rdeg E j = E.card := by
  unfold rdeg
  simp only [Finset.card_eq_sum_ones]
  exact Finset.sum_fiberwise E Prod.snd (fun _ => (1:ℕ))

omit [Fintype S] [DecidableEq S] in
theorem left_count_bound (E : Finset (B×S)) (h : ∀ b, 2 ≤ ldeg E b) :
    2*Fintype.card B ≤ E.card := by
  have hh : ∑ _ : B, (2:ℕ) ≤ ∑ b, ldeg E b := Finset.sum_le_sum (fun b _ => h b)
  rw [ldeg_sum] at hh
  simpa [Nat.mul_comm] using hh

theorem right_node_degree (E : Finset (B×S)) (j : S) (r : ℕ)
    (hL : ∀ b, 2 ≤ ldeg E b) (hR : ∀ k, 2 ≤ rdeg E k)
    (hr : E.card+1=Fintype.card B+Fintype.card S+r) :
    rdeg E j ≤ 2*r := by
  have hl := left_count_bound E hL
  have hRsum := rdeg_sum E
  have hre := Finset.sum_erase_add (Finset.univ : Finset S) (rdeg E) (Finset.mem_univ j)
  have hlow : ∑ _ ∈ (Finset.univ : Finset S).erase j, (2:ℕ) ≤
      ∑ k ∈ (Finset.univ : Finset S).erase j, rdeg E k :=
    Finset.sum_le_sum (fun k _ => hR k)
  have hcnt : ∑ _ ∈ (Finset.univ : Finset S).erase j, (2:ℕ) =
      2*(Fintype.card S-1) := by
    simp [Finset.card_erase_of_mem (Finset.mem_univ j),Nat.mul_comm]
  rw [hcnt] at hlow
  have hpos : 0 < Fintype.card S := Fintype.card_pos_iff.mpr ⟨j⟩
  omega

end Degrees

section Rounding
variable {I : Type*} [DecidableEq I]

theorem quota_rounding (S A : Finset I) (hA : A ⊆ S)
    (z v : I → ℝ) (M : ℝ) (hM : 0 ≤ M)
    (hz : ∀ i ∈ S, 0 ≤ z i ∧ z i ≤ 1)
    (hv : ∀ i ∈ S, 0 ≤ v i ∧ v i ≤ M)
    (hquota : ∑ i ∈ S, z i = (A.card : ℝ)) :
    |(∑ i ∈ A, v i) - ∑ i ∈ S, v i*z i| ≤ M*(S.card:ℝ)/2 := by
  let T : ℝ := ∑ i ∈ A, (1-z i)
  let Z : ℝ := ∑ i ∈ S \ A, z i
  have hsum := Finset.sum_sdiff (f := z) hA
  have hT : T=Z := by
    dsimp [T,Z]
    rw [Finset.sum_sub_distrib,Finset.sum_const]
    simp only [nsmul_eq_mul,mul_one]
    linarith
  have hboundA : T ≤ (A.card:ℝ) := by
    have hh : ∑ i ∈ A, (1-z i) ≤ ∑ _ ∈ A, (1:ℝ) :=
      Finset.sum_le_sum (fun i hi => sub_le_self _ (hz i (hA hi)).1)
    simpa [T] using hh
  have hboundB : Z ≤ ((S\A).card:ℝ) := by
    have hh : ∑ i ∈ S\A,z i ≤ ∑ _ ∈ S\A,(1:ℝ) :=
      Finset.sum_le_sum (fun i hi => (hz i (Finset.mem_sdiff.mp hi).1).2)
    simpa [Z] using hh
  have hc : ((S\A).card:ℝ)+(A.card:ℝ)=(S.card:ℝ) := by
    have hh := Finset.card_sdiff_of_subset hA
    have hh' := Finset.card_le_card hA
    exact_mod_cast (show (S\A).card+A.card=S.card by omega)
  have hTbound : T ≤ (S.card:ℝ)/2 := by linarith
  let P : ℝ := ∑ i ∈ A, v i*(1-z i)
  let N : ℝ := ∑ i ∈ S\A, v i*z i
  have hp0 : 0 ≤ P := Finset.sum_nonneg (fun i hi =>
    mul_nonneg (hv i (hA hi)).1 (sub_nonneg.mpr (hz i (hA hi)).2))
  have hn0 : 0 ≤ N := Finset.sum_nonneg (fun i hi =>
    mul_nonneg (hv i (Finset.mem_sdiff.mp hi).1).1 (hz i (Finset.mem_sdiff.mp hi).1).1)
  have hp : P ≤ M*T := by
    dsimp [P,T]
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum (fun i hi => mul_le_mul_of_nonneg_right (hv i (hA hi)).2
      (sub_nonneg.mpr (hz i (hA hi)).2))
  have hn : N ≤ M*Z := by
    dsimp [N,Z]
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum (fun i hi => mul_le_mul_of_nonneg_right
      (hv i (Finset.mem_sdiff.mp hi).1).2 (hz i (Finset.mem_sdiff.mp hi).1).1)
  have hdiff : (∑ i ∈ A, v i) - ∑ i ∈ S, v i*z i=P-N := by
    have hsplit := Finset.sum_sdiff (f := fun i => v i*z i) hA
    have hP : P=(∑ i ∈ A,v i)-∑ i ∈ A,v i*z i := by
      dsimp [P]
      simp only [mul_sub,mul_one,Finset.sum_sub_distrib]
    dsimp [N]
    linarith
  have hMT : M*T ≤ M*(S.card:ℝ)/2 := by
    have hh := mul_le_mul_of_nonneg_left hTbound hM
    linarith
  rw [hdiff,abs_le]
  rw [←hT] at hn
  constructor <;> linarith

omit [DecidableEq I] in
theorem components_bound (J : Finset I) (change : I → ℝ) (rank : I → ℕ)
    (M : ℝ) (R : ℕ) (hM : 0 ≤ M)
    (h : ∀ j ∈ J, |change j| ≤ M*(rank j:ℝ))
    (hr : ∑ j ∈ J,rank j ≤ R) :
    |∑ j ∈ J, change j| ≤ M*(R:ℝ) := by
  have h1 := Finset.abs_sum_le_sum_abs (f := change) J
  have h2 := Finset.sum_le_sum h
  rw [←Finset.mul_sum] at h2
  have hr' : ∑ j ∈ J,(rank j:ℝ) ≤ (R:ℝ) := by exact_mod_cast hr
  exact h1.trans (h2.trans (mul_le_mul_of_nonneg_left hr' hM))


variable {J : Type*}

theorem thief_rounding_bound (C : Finset J) (S A : J → Finset I)
    (z v : J → I → ℝ) (M : ℝ) (rank : J → ℕ) (R : ℕ) (hM : 0 ≤ M)
    (hA : ∀ j ∈ C, A j ⊆ S j)
    (hz : ∀ j ∈ C, ∀ i ∈ S j, 0 ≤ z j i ∧ z j i ≤ 1)
    (hv : ∀ j ∈ C, ∀ i ∈ S j, 0 ≤ v j i ∧ v j i ≤ M)
    (hq : ∀ j ∈ C, ∑ i ∈ S j,z j i=(A j).card)
    (hd : ∀ j ∈ C, (S j).card≤2*rank j)
    (hr : ∑ j ∈ C,rank j≤R) :
    |∑ j ∈ C, ((∑ i ∈ A j,v j i) - ∑ i ∈ S j,v j i*z j i)|≤M*(R:ℝ) := by
  apply components_bound C _ rank M R hM _ hr
  intro j hj
  have hc := quota_rounding (S j) (A j) (hA j hj) (z j) (v j) M hM
    (hz j hj) (hv j hj) (hq j hj)
  have hdd : ((S j).card:ℝ)≤2*(rank j:ℝ) := by exact_mod_cast hd j hj
  have hmul := mul_le_mul_of_nonneg_left hdd hM
  exact hc.trans (by linarith)

theorem pair_discrepancy (M V a b : ℝ) (R : ℕ)
    (ha : |a-V|≤M*(R:ℝ)) (hb : |b-V|≤M*(R:ℝ)) :
    |a-b|≤2*M*(R:ℝ) := by
  have h := abs_add_le (a-V) (-(b-V))
  rw [abs_neg] at h
  have he : a-V+ -(b-V)=a-b := by ring
  rw [he] at h
  linarith

end Rounding

#print axioms thief_rounding_bound
#print axioms pair_discrepancy
#print axioms ldeg_sum
#print axioms rdeg_sum
#print axioms left_count_bound
#print axioms right_node_degree
#print axioms quota_rounding
#print axioms components_bound
end NecklaceRoundingFormal
