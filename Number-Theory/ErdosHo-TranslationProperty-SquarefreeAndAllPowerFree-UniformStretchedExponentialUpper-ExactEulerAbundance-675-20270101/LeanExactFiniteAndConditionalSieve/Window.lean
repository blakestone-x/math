import ProductBonferroni
namespace Translation675
open Finset
open scoped Function
variable {I:Type*} [Fintype I] [DecidableEq I]
variable (b:I→ℕ) [∀ i,NeZero (b i)]
noncomputable def windowEvents (R:∀ i,Finset (ZMod (b i))) (K:ℕ) (i:I) : Finset ℕ := by
  classical
  exact (range K).filter (fun k=>((k+1:ℕ):ZMod (b i))∈R i)
omit [∀ i,NeZero (b i)] in theorem window_intersection_count (R:∀ i,Finset (ZMod (b i))) (K:ℕ) (J:Finset I) :
    (simultaneous (windowEvents b R K) (range K) J).card=
      intersectionCount (fun i:↥J=>b i) (fun i:↥J=>R i) K := by
  classical
  unfold simultaneous windowEvents intersectionCount
  congr 1
  ext k
  simp only [mem_filter,mem_range,Subtype.forall]
  constructor
  · rintro ⟨hk,h⟩; exact ⟨hk,fun i hi=>(h i hi).2⟩
  · rintro ⟨hk,h⟩; exact ⟨hk,fun i hi=>⟨hk,h i hi⟩⟩
theorem window_intersection_rounding (h:Pairwise (Nat.Coprime on b))
    (R:∀ i,Finset (ZMod (b i))) (K:ℕ) (J:Finset I) :
    |((simultaneous (windowEvents b R K) (range K) J).card:ℝ)-
      (K:ℝ)*∏ i∈J,((R i).card:ℝ)/(b i:ℝ)|≤∏ i∈J,((R i).card:ℝ) := by
  rw [window_intersection_count]
  have hJ:Pairwise (Nat.Coprime on (fun i:↥J=>b i)):=fun i j hij=>h (fun he=>hij (Subtype.ext he))
  have hh:=intersectionCount_rounding (fun i:↥J=>b i) hJ (fun i:↥J=>R i) K
  rw [Finset.prod_coe_sort (s:=J) (f:=fun i:I=>((R i).card:ℝ)/(b i:ℝ)),
    Finset.prod_coe_sort (s:=J) (f:=fun i:I=>((R i).card:ℝ))] at hh
  exact hh
theorem window_truncation_error (h:Pairwise (Nat.Coprime on b))
    (R:∀ i,Finset (ZMod (b i))) (K L:ℕ) :
    |(truncation (windowEvents b R K) (range K) L:ℝ)-
      (K:ℝ)*productTruncation (fun i=>((R i).card:ℝ)/(b i:ℝ)) L|≤
      ∑ j∈range (L+1),∑ J∈(univ:Finset I).powersetCard j,∏ i∈J,((R i).card:ℝ) := by
  rw [truncation_real]
  unfold productTruncation
  rw [mul_sum,←sum_sub_distrib]
  calc
    _≤∑ j∈range (L+1),|(-1:ℝ)^j*∑ J∈(univ:Finset I).powersetCard j,((simultaneous (windowEvents b R K) (range K) J).card:ℝ)-
      (K:ℝ)*((-1:ℝ)^j*∑ J∈(univ:Finset I).powersetCard j,∏ i∈J,((R i).card:ℝ)/(b i:ℝ))| := abs_sum_le_sum_abs _ _
    _≤_ := by
      apply sum_le_sum
      intro j _
      rw [←mul_assoc,mul_comm (K:ℝ) ((-1:ℝ)^j),mul_assoc,←mul_sub,abs_mul,abs_pow,abs_neg,abs_one,one_pow,one_mul]
      rw [mul_sum,←sum_sub_distrib]
      exact (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun J _=>window_intersection_rounding b h R K J)
end Translation675

#print axioms Translation675.windowEvents
#print axioms Translation675.window_intersection_count
#print axioms Translation675.window_intersection_rounding
#print axioms Translation675.window_truncation_error
