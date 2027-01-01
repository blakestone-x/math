import ConditionalCRT
namespace Translation675
open Finset
open scoped Function
variable {I:Type*} [Fintype I] [DecidableEq I]
variable (b:I→ℕ) [∀ i,NeZero (b i)]
theorem conditional_truncation_error (h:Pairwise (Nat.Coprime on b))
    (R:∀ i,Finset (ZMod (b i))) (m:ℕ) [NeZero m] (hm:∀ i,Nat.Coprime m (b i))
    (S:Finset (ZMod m)) (K L:ℕ) :
    |(truncation (windowEvents b R K) (extraWindow m S K) L:ℝ)-
      ((K:ℝ)*((S.card:ℝ)/m))*productTruncation (fun i=>((R i).card:ℝ)/(b i:ℝ)) L|≤
      (S.card:ℝ)*truncationError b R L := by
  let c:ℝ:=(K:ℝ)*((S.card:ℝ)/m)
  change |(truncation (windowEvents b R K) (extraWindow m S K) L:ℝ)-
      c*productTruncation (fun i=>((R i).card:ℝ)/(b i:ℝ)) L|≤_
  rw [truncation_real]
  unfold productTruncation truncationError
  rw [mul_sum,←sum_sub_distrib,mul_sum]
  calc
    _≤∑ j∈range (L+1),|(-1:ℝ)^j*∑ J∈(univ:Finset I).powersetCard j,((simultaneous (windowEvents b R K) (extraWindow m S K) J).card:ℝ)-
      c*((-1:ℝ)^j*∑ J∈(univ:Finset I).powersetCard j,∏ i∈J,((R i).card:ℝ)/(b i:ℝ))| := abs_sum_le_sum_abs _ _
    _≤_ := by
      apply sum_le_sum
      intro j _
      rw [←mul_assoc,mul_comm c ((-1:ℝ)^j),mul_assoc,←mul_sub,abs_mul,abs_pow,abs_neg,abs_one,one_pow,one_mul]
      rw [mul_sum,←sum_sub_distrib,mul_sum]
      exact (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun J _=>conditional_intersection_rounding b h R m hm S K J)
theorem conditional_sieve_upper (h:Pairwise (Nat.Coprime on b))
    (R:∀ i,Finset (ZMod (b i))) (m:ℕ) [NeZero m] (hm:∀ i,Nat.Coprime m (b i))
    (S:Finset (ZMod m)) (K L:ℕ) (he:Even (L+1)) (ho:Odd L) :
    ((avoiding (windowEvents b R K) (extraWindow m S K)).card:ℝ)≤
      (K:ℝ)*((S.card:ℝ)/m)*((∏ i,(1-((R i).card:ℝ)/(b i:ℝ)))+
        (∑ J∈(univ:Finset I).powersetCard (L+1),∏ i∈J,((R i).card:ℝ)/(b i:ℝ)))+
      (S.card:ℝ)*truncationError b R (L+1) := by
  let w:=fun i=>((R i).card:ℝ)/(b i:ℝ)
  let V:=∏ i,(1-w i)
  let D:=∑ J∈(univ:Finset I).powersetCard (L+1),∏ i∈J,w i
  let c:ℝ:=(K:ℝ)*((S.card:ℝ)/m)
  let Q:=productTruncation w (L+1)
  have hQ : Q≤V+D := by
    unfold Q D
    rw [productTruncation_succ,he.neg_one_pow,one_mul]
    exact add_le_add (product_bonferroni_lower b R L ho) le_rfl
  have ha:((avoiding (windowEvents b R K) (extraWindow m S K)).card:ℝ)≤
      (truncation (windowEvents b R K) (extraWindow m S K) (L+1):ℝ) := by
    exact_mod_cast bonferroni_upper (windowEvents b R K) (extraWindow m S K) (L+1) he
  have hE:|(truncation (windowEvents b R K) (extraWindow m S K) (L+1):ℝ)-c*Q|≤
      (S.card:ℝ)*truncationError b R (L+1):=conditional_truncation_error b h R m hm S K (L+1)
  have hc:0≤c:=by dsimp [c]; positivity
  have hh:=mul_le_mul_of_nonneg_left hQ hc
  change ((avoiding (windowEvents b R K) (extraWindow m S K)).card:ℝ)≤c*(V+D)+(S.card:ℝ)*truncationError b R (L+1)
  linarith [(abs_le.mp hE).2]
end Translation675

#print axioms Translation675.conditional_truncation_error
#print axioms Translation675.conditional_sieve_upper
