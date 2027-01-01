import ProductModel
namespace Translation675
open Finset
variable {I X:Type*} [Fintype I] [DecidableEq I] [DecidableEq X]
noncomputable def productTruncation (w:I→ℝ) (R:ℕ) : ℝ :=
    ∑ j∈range (R+1),(-1:ℝ)^j*∑ J∈(univ:Finset I).powersetCard j,∏ i∈J,w i
theorem truncation_real (E:I→Finset X) (A:Finset X) (R:ℕ) :
    (truncation E A R:ℝ)=
      ∑ j∈range (R+1),(-1:ℝ)^j*∑ J∈(univ:Finset I).powersetCard j,((simultaneous E A J).card:ℝ) := by
  unfold truncation
  push_cast
  rfl
omit [DecidableEq I] in theorem productTruncation_succ (w:I→ℝ) (R:ℕ) :
    productTruncation w (R+1)=productTruncation w R+
      (-1:ℝ)^(R+1)*∑ J∈(univ:Finset I).powersetCard (R+1),∏ i∈J,w i := by
  simp only [productTruncation,sum_range_succ]
variable (b:I→ℕ) [∀ i,NeZero (b i)]
theorem productTruncation_relation (R:∀ i,Finset (ZMod (b i))) (L:ℕ) :
    (truncation (productEvents b R) univ L:ℝ)=
      (∏ i,(b i:ℝ))*productTruncation (fun i=>((R i).card:ℝ)/(b i:ℝ)) L := by
  classical
  rw [truncation_real]
  simp_rw [product_simultaneous_ratio,←mul_sum]
  unfold productTruncation
  rw [mul_sum]
  apply sum_congr rfl
  intro j _
  ring
theorem product_bonferroni_upper (R:∀ i,Finset (ZMod (b i))) (L:ℕ) (he:Even L) :
    (∏ i,(1-((R i).card:ℝ)/(b i:ℝ)))≤productTruncation (fun i=>((R i).card:ℝ)/(b i:ℝ)) L := by
  classical
  have hb:0<∏ i,(b i:ℝ):=prod_pos fun i _=>by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne (b i))
  have hh:(avoiding (productEvents b R) univ).card≤truncation (productEvents b R) univ L:=bonferroni_upper _ _ L he
  have hh':((avoiding (productEvents b R) univ).card:ℝ)≤(truncation (productEvents b R) univ L:ℝ):=by exact_mod_cast hh
  rw [product_avoiding_ratio,productTruncation_relation] at hh'
  exact le_of_mul_le_mul_left hh' hb
theorem product_bonferroni_lower (R:∀ i,Finset (ZMod (b i))) (L:ℕ) (ho:Odd L) :
    productTruncation (fun i=>((R i).card:ℝ)/(b i:ℝ)) L≤∏ i,(1-((R i).card:ℝ)/(b i:ℝ)) := by
  classical
  have hb:0<∏ i,(b i:ℝ):=prod_pos fun i _=>by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne (b i))
  have hh:truncation (productEvents b R) univ L≤((avoiding (productEvents b R) univ).card:ℤ):=bonferroni_lower _ _ L ho
  have hh':(truncation (productEvents b R) univ L:ℝ)≤((avoiding (productEvents b R) univ).card:ℝ):=by exact_mod_cast hh
  rw [product_avoiding_ratio,productTruncation_relation] at hh'
  exact le_of_mul_le_mul_left hh' hb
end Translation675

#print axioms Translation675.productTruncation
#print axioms Translation675.truncation_real
#print axioms Translation675.productTruncation_succ
#print axioms Translation675.productTruncation_relation
#print axioms Translation675.product_bonferroni_upper
#print axioms Translation675.product_bonferroni_lower
