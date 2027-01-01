import ActualSieve
namespace Translation675
open Finset
open scoped Function
variable {I:Type*} [Fintype I] [DecidableEq I]
variable (b:I→ℕ) [∀ i,NeZero (b i)]
def extendModuli (m:ℕ) : Option I→ℕ
  | none=>m
  | some i=>b i
def extendResidues (R:∀ i,Finset (ZMod (b i))) (m:ℕ) (S:Finset (ZMod m)) :
    ∀ i:Option I,Finset (ZMod (extendModuli b m i))
  | none=>S
  | some i=>R i
omit [Fintype I] [DecidableEq I] [∀ i,NeZero (b i)] in theorem extendModuli_pairwise
    (h:Pairwise (Nat.Coprime on b)) (m:ℕ) (hm:∀ i,Nat.Coprime m (b i)) :
    Pairwise (Nat.Coprime on extendModuli b m) := by
  intro i j hij
  cases i <;> cases j
  · exact False.elim (hij rfl)
  · exact hm _
  · exact (hm _).symm
  · exact h (fun e=>hij (congrArg some e))
noncomputable def extraWindow (m:ℕ) (S:Finset (ZMod m)) (K:ℕ) : Finset ℕ := by
  classical
  exact (range K).filter (fun k=>((k+1:ℕ):ZMod m)∈S)
omit [∀ i,NeZero (b i)] in theorem conditional_intersection_count (R:∀ i,Finset (ZMod (b i))) (m:ℕ) (S:Finset (ZMod m)) (K:ℕ) (J:Finset I) :
    (simultaneous (windowEvents b R K) (extraWindow m S K) J).card=
      intersectionCount (extendModuli (fun i:↥J=>b i) m)
        (extendResidues (fun i:↥J=>b i) (fun i:↥J=>R i) m S) K := by
  classical
  unfold simultaneous windowEvents extraWindow intersectionCount
  congr 1
  ext k
  simp only [mem_filter,mem_range]
  constructor
  · rintro ⟨⟨hk,hs⟩,h⟩
    refine ⟨hk,?_⟩
    intro i
    cases i with
    | none=>exact hs
    | some i=>exact (h i i.prop).2
  · rintro ⟨hk,h⟩
    exact ⟨⟨hk,h none⟩,fun i hi=>⟨hk,h (some ⟨i,hi⟩)⟩⟩
theorem conditional_intersection_rounding (h:Pairwise (Nat.Coprime on b))
    (R:∀ i,Finset (ZMod (b i))) (m:ℕ) [NeZero m] (hm:∀ i,Nat.Coprime m (b i))
    (S:Finset (ZMod m)) (K:ℕ) (J:Finset I) :
    |((simultaneous (windowEvents b R K) (extraWindow m S K) J).card:ℝ)-
      (K:ℝ)*((S.card:ℝ)/m)*(∏ i∈J,((R i).card:ℝ)/(b i:ℝ))|≤(S.card:ℝ)*(∏ i∈J,((R i).card:ℝ)) := by
  rw [conditional_intersection_count]
  have hJ:Pairwise (Nat.Coprime on (fun i:↥J=>b i)):=fun i j hij=>h (fun he=>hij (Subtype.ext he))
  letI : ∀ i,NeZero (extendModuli (fun i:↥J=>b i) m i):=fun i=>by
    cases i with
    | none=>change NeZero m; infer_instance
    | some i=>change NeZero (b i); infer_instance
  have hh:=intersectionCount_rounding (extendModuli (fun i:↥J=>b i) m)
    (extendModuli_pairwise (fun i:↥J=>b i) hJ m (fun i=>hm i))
    (extendResidues (fun i:↥J=>b i) (fun i:↥J=>R i) m S) K
  simp only [Fintype.prod_option,extendModuli,extendResidues] at hh
  rw [Finset.prod_coe_sort (s:=J) (f:=fun i:I=>((R i).card:ℝ)/(b i:ℝ)),
      Finset.prod_coe_sort (s:=J) (f:=fun i:I=>((R i).card:ℝ))] at hh
  simpa [mul_assoc] using hh
end Translation675

#print axioms Translation675.extendModuli
#print axioms Translation675.extendResidues
#print axioms Translation675.extendModuli_pairwise
#print axioms Translation675.extraWindow
#print axioms Translation675.conditional_intersection_count
#print axioms Translation675.conditional_intersection_rounding
