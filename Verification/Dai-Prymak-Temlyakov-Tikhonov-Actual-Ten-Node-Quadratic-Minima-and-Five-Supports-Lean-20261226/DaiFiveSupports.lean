import DaiActual
open Finset
namespace DaiNodes
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def good (S : Finset (Fin 10)) : Prop := mask S∈([31,47,79,143,271,316,527,602,905] : List ℕ)
instance (S : Finset (Fin 10)) : Decidable (good S) := inferInstanceAs (Decidable (mask S∈([31,47,79,143,271,316,527,602,905] : List ℕ)))
def consistentSupports : List (Finset (Fin 10)) :=
  [{0,1,2,3,4},{0,1,2,3,5},{0,1,2,3,6},{0,1,2,3,7},{0,1,2,3,8},{0,1,2,3,9},
   {0,3,7,8,9},{1,3,4,6,9},{2,3,4,5,8}]
theorem good_iff_explicit : ∀ S : Finset (Fin 10),good S↔S∈consistentSupports := by decide
def solutionDen : ℕ→ℤ
| 31 => 14580
| 47 => 10530
| 79 => 486
| 143 => 19440
| 271 => 9720
| 316 => 205800
| 527 => 24624
| 602 => 705894
| 905 => 823200
| _=>1
def solutionNum : ℕ→Fin 10→ℤ
| 31 => ![1620,1620,1620,-14580,0,0,0,0,0,0]
| 47 => ![1170,1170,1170,-10530,0,0,0,0,0,0]
| 79 => ![54,54,54,-486,0,0,0,0,0,0]
| 143 => ![2160,2160,2160,-19440,0,0,0,0,0,0]
| 271 => ![1080,1080,1080,-9720,0,0,0,0,0,0]
| 316 => ![0,0,-24010,96040,3150,1260,0,0,3360,0]
| 527 => ![2736,2736,2736,-24624,0,0,0,0,0,0]
| 602 => ![0,235298,0,1176490,15582,0,-65268,0,0,-7938]
| 905 => ![-96040,0,0,384160,0,0,0,13440,5040,12600]
| _=>0
theorem bad_five_verified : ∀ S : Finset (Fin 10),S.card=5→¬good S→∀ i∈S,dot (cert5 S) i=0 := by decide
theorem good_five_verified : ∀ S : Finset (Fin 10),S.card=5→ good S→
    0<solutionDen (mask S) ∧ ∀ k:Fin 6,∑ i∈S,solutionNum (mask S) i*column i k=solutionDen (mask S)*target k := by decide
theorem exact_five_iff_good (S : Finset (Fin 10)) (hS : S.card=5) : (∃ w,Exact S w) ↔ good S := by
  constructor
  · rintro ⟨w,hw⟩
    by_contra hn
    have hz := bad_five_verified S hS hn
    have ht := (cert5_verified S hS).1
    have he := dual_exact S w hw (cert5 S)
    have hh : (∑ i∈S,w i*(dot (cert5 S) i:ℝ))=0 := Finset.sum_eq_zero (fun i hi=>by rw [hz i hi];simp)
    have hneg : (td (cert5 S):ℝ)<0 := by exact_mod_cast ht
    linarith
  · intro hg
    obtain ⟨hd,he⟩ := good_five_verified S hS hg
    let w : Fin 10→ℝ := fun i=>(solutionNum (mask S) i:ℝ)/(solutionDen (mask S):ℝ)
    refine ⟨w,?_⟩
    intro k
    have hd' : (0:ℝ)<(solutionDen (mask S):ℝ) := by exact_mod_cast hd
    have he' : (∑ i∈S,(solutionNum (mask S) i:ℝ)*(column i k:ℝ))=(solutionDen (mask S):ℝ)*(target k:ℝ) := by exact_mod_cast he k
    unfold w
    simp_rw [div_mul_eq_mul_div,←Finset.sum_div]
    rw [he']
    field_simp [hd'.ne']
theorem true_five_solution_has_negative (S : Finset (Fin 10)) (hS : S.card=5) (w : Fin 10→ℝ)
    (h : Exact S w) : ∃ i∈S,w i<0 := by
  by_contra! hn
  exact no_positive_five S w hS hn h
#print axioms good_iff_explicit
#print axioms bad_five_verified
#print axioms good_five_verified
#print axioms exact_five_iff_good
#print axioms true_five_solution_has_negative
end DaiNodes
