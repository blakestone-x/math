import Rounding
namespace Translation675
open Finset
open scoped Function
variable {I:Type*} [Fintype I]
noncomputable def intersectionCount (b:I→ℕ) (R:∀ i,Finset (ZMod (b i))) (K:ℕ) : ℕ := by
  classical
  exact ((range K).filter (fun k=>∀ i,((k+1:ℕ):ZMod (b i))∈R i)).card
theorem intersectionCount_crt (b:I→ℕ) (h:Pairwise (Nat.Coprime on b))
    [∀ i,NeZero (b i)] (R:∀ i,Finset (ZMod (b i))) (K:ℕ) :
    intersectionCount b R K=residueCount (∏ i,b i) (crtResidues b h R) K := by
  classical
  unfold intersectionCount residueCount
  congr 1
  ext k
  simp only [mem_filter,mem_crtResidues,crt_cast]
theorem intersectionCount_rounding (b:I→ℕ) (h:Pairwise (Nat.Coprime on b))
    [∀ i,NeZero (b i)] (R:∀ i,Finset (ZMod (b i))) (K:ℕ) :
    |(intersectionCount b R K:ℝ)-(K:ℝ)*∏ i,(R i).card/(b i:ℝ)|≤∏ i,((R i).card:ℝ) := by
  classical
  letI : NeZero (∏ i,b i):=⟨prod_ne_zero_iff.mpr (fun i _=>NeZero.ne _)⟩
  have hh:=residueCount_rounding (∏ i,b i) (crtResidues b h R) K
  rw [←intersectionCount_crt b h R K,crtResidues_card] at hh
  push_cast at hh
  rw [prod_div_distrib]
  simpa [div_eq_mul_inv,mul_assoc,mul_comm,mul_left_comm] using hh
theorem actual_intersection_rounding (b:I→ℕ) (h:Pairwise (Nat.Coprime on b))
    [∀ i,NeZero (b i)] (M:ℕ) (hm:∀ i,Nat.Coprime M (b i)) (S:Finset ℕ)
    (hS:∀ i a,a∈S→a<b i) (K:ℕ) :
    |(intersectionCount b (fun i=>badResidues M (b i) (hm i) S) K:ℝ)-
       (K:ℝ)*∏ i,(S.card:ℝ)/(b i:ℝ)|≤(S.card:ℝ)^Fintype.card I := by
  have hh:=intersectionCount_rounding b h (fun i=>badResidues M (b i) (hm i) S) K
  simp_rw [badResidues_card M _ _ S (hS _)] at hh
  simpa using hh
end Translation675

#print axioms Translation675.intersectionCount
#print axioms Translation675.intersectionCount_crt
#print axioms Translation675.intersectionCount_rounding
#print axioms Translation675.actual_intersection_rounding
