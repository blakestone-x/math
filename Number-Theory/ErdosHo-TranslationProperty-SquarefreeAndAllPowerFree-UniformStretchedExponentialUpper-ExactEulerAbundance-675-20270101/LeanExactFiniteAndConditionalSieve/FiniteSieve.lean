import Window
namespace Translation675
open Finset
open scoped Function
variable {I:Type*} [Fintype I] [DecidableEq I]
variable (b:I→ℕ) [∀ i,NeZero (b i)]
noncomputable def truncationError (R:∀ i,Finset (ZMod (b i))) (L:ℕ) : ℝ :=
    ∑ j∈range (L+1),∑ J∈(univ:Finset I).powersetCard j,∏ i∈J,((R i).card:ℝ)
omit [DecidableEq I] [∀ i,NeZero (b i)] in theorem truncationError_mono (R:∀ i,Finset (ZMod (b i))) : Monotone (truncationError b R) := by
  intro L M h
  apply sum_le_sum_of_subset_of_nonneg (range_mono (by omega))
  intro j _ _
  exact sum_nonneg fun J _=>prod_nonneg fun i _=>Nat.cast_nonneg _
theorem finite_sieve_relative_error (h:Pairwise (Nat.Coprime on b))
    (R:∀ i,Finset (ZMod (b i))) (K L:ℕ) (he:Even (L+1)) (ho:Odd L) :
    |((avoiding (windowEvents b R K) (range K)).card:ℝ)-
      (K:ℝ)*∏ i,(1-((R i).card:ℝ)/(b i:ℝ))|≤
      (K:ℝ)*(∑ J∈(univ:Finset I).powersetCard (L+1),∏ i∈J,((R i).card:ℝ)/(b i:ℝ))+
      truncationError b R (L+1) := by
  let w:=fun i=>((R i).card:ℝ)/(b i:ℝ)
  let V:=∏ i,(1-w i)
  let D:=∑ J∈(univ:Finset I).powersetCard (L+1),∏ i∈J,w i
  let A:=((avoiding (windowEvents b R K) (range K)).card:ℝ)
  let P:=productTruncation w L
  let Q:=productTruncation w (L+1)
  have hPQ:Q=P+D:=by
    unfold Q P D
    rw [productTruncation_succ,he.neg_one_pow,one_mul]
  have hPV:P≤V:=product_bonferroni_lower b R L ho
  have hVQ:V≤Q:=product_bonferroni_upper b R (L+1) he
  have hlow : (truncation (windowEvents b R K) (range K) L:ℝ)≤A := by
    dsimp [A]
    exact_mod_cast bonferroni_lower (windowEvents b R K) (range K) L ho
  have hupp : A≤(truncation (windowEvents b R K) (range K) (L+1):ℝ) := by
    dsimp [A]
    exact_mod_cast bonferroni_upper (windowEvents b R K) (range K) (L+1) he
  have hEL:|(truncation (windowEvents b R K) (range K) L:ℝ)-(K:ℝ)*P|≤truncationError b R L:=
    window_truncation_error b h R K L
  have hEM:|(truncation (windowEvents b R K) (range K) (L+1):ℝ)-(K:ℝ)*Q|≤truncationError b R (L+1):=
    window_truncation_error b h R K (L+1)
  have hE:=truncationError_mono b R (show L≤L+1 by omega)
  have hK:0≤(K:ℝ):=Nat.cast_nonneg _
  have hP:=mul_le_mul_of_nonneg_left hPV hK
  have hQ:=mul_le_mul_of_nonneg_left hVQ hK
  have hsum:=congrArg (fun x:ℝ=>(K:ℝ)*x) hPQ
  change (K:ℝ)*Q=(K:ℝ)*(P+D) at hsum
  obtain ⟨hEL1,hEL2⟩:=abs_le.mp hEL
  obtain ⟨hEM1,hEM2⟩:=abs_le.mp hEM
  change |A-(K:ℝ)*V|≤(K:ℝ)*D+truncationError b R (L+1)
  rw [abs_le]
  constructor <;> nlinarith
omit [DecidableEq I] [∀ i,NeZero (b i)] in theorem equal_card_truncationError (R:∀ i,Finset (ZMod (b i))) (s L:ℕ) (hr:∀ i,(R i).card=s) :
    truncationError b R L=∑ j∈range (L+1),((Fintype.card I).choose j:ℝ)*(s:ℝ)^j := by
  unfold truncationError
  apply sum_congr rfl
  intro j _
  have h : ∀ J∈(univ:Finset I).powersetCard j,∏ i∈J,((R i).card:ℝ)=(s:ℝ)^j := by
    intro J hJ
    simp [hr,(mem_powersetCard.mp hJ).2]
  rw [sum_congr rfl h,sum_const,nsmul_eq_mul,card_powersetCard,card_univ]
end Translation675

#print axioms Translation675.truncationError
#print axioms Translation675.truncationError_mono
#print axioms Translation675.finite_sieve_relative_error
#print axioms Translation675.equal_card_truncationError
