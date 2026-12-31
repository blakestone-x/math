import WordReduction
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.VecNotation
noncomputable section
namespace MegreCounterexample
open FreeGroup
open scoped BigOperators
abbrev Two := Letter × Letter

def A : Fin 6 → Two := ![((true,true),(true,true)),((false,true),(true,true)),((false,false),(true,true)),((true,false),(true,false)),((false,true),(true,false)),((false,false),(true,false))]
def B : Fin 6 → Two := ![((false,true),(false,true)),((true,true),(false,true)),((true,false),(false,true)),((false,false),(false,false)),((true,true),(false,false)),((true,false),(false,false))]
def twoWord (p:Two) : G := mk [p.1,p.2]
lemma A_reduced (i:Fin 6) : (A i).2≠flip (A i).1 := by fin_cases i <;> decide
lemma B_reduced (i:Fin 6) : (B i).2≠flip (B i).1 := by fin_cases i <;> decide

def signedSum (f : Two → ℝ) : ℝ := (∑ i:Fin 6,f (A i))-(∑ i:Fin 6,f (B i))
def signedDist (g:G) : ℝ := signedSum fun p=>groupDist g (twoWord p)

def cost0 (p:Two) : ℝ := 1+(letterWeight p.1+letterWeight p.2)/2

def cost1 (c:Letter) (p:Two) : ℝ := if p.1=c then 1+letterWeight p.2 else 1+(letterWeight c+letterWeight p.2)/2

def cost2 (c d:Letter) (u v:ℝ) (p:Two) : ℝ := if p.1=c ∧ p.2=d then v else 1+(u+letterWeight p.2)/2

lemma signed_cost0 : signedSum cost0=2 := by norm_num [signedSum,cost0,A,B,Fin.sum_univ_succ,letterWeight]
#print axioms signed_cost0
lemma signed_cost1 (c:Letter) : 1≤signedSum (cost1 c) := by
  rcases c with ⟨x,s⟩
  cases x <;> cases s <;> norm_num [signedSum,cost1,A,B,Fin.sum_univ_succ,letterWeight]
#print axioms signed_cost1
lemma signed_cost2 (c d:Letter) {u v:ℝ} (hu0:0≤u) (hu1:u≤1) (hv0:0≤v) (hv2:v≤2) :
    1≤signedSum (cost2 c d u v) := by
  rcases c with ⟨c,s⟩
  rcases d with ⟨d,t⟩
  cases c <;> cases s <;> cases d <;> cases t <;>
    norm_num [signedSum,cost2,A,B,Fin.sum_univ_succ,letterWeight] <;> linarith
#print axioms signed_cost2

lemma dist_cost0 (p:Two) (hp:p.2≠flip p.1) : groupDist (mk []) (twoWord p)=cost0 p := by
  rw [twoWord, word_group_distance,invRev_empty,List.nil_append,(reduced_pair hp).reduce_eq,cost_pair,cost0]
lemma dist_cost1 (c:Letter) (p:Two) (hp:p.2≠flip p.1) : groupDist (mk [c]) (twoWord p)=cost1 c p := by
  rw [twoWord,word_group_distance]
  by_cases h:p.1=c
  · rcases p with ⟨a,b⟩; dsimp at h; subst a
    rw [reduce_match_one,cost_single]
    simp [cost1]
  · rw [reduce_nomatch IsReduced.singleton h hp,cost_append_pair (by simp)]
    simp [cost1,h,lastWeight,endpointWeight]
lemma dist_cost2 (c d:Letter) (w:List Letter) (hw:IsReduced (c::d::w)) (p:Two) (hp:p.2≠flip p.1) :
    groupDist (mk (c::d::w)) (twoWord p)=cost2 c d (lastWeight (c::d::w)) (wordCost w) p := by
  rw [twoWord,word_group_distance]
  by_cases h:p.1=c
  · rcases p with ⟨a,b⟩; dsimp at h; subst a
    by_cases h₂:b=d
    · subst b
      rw [reduce_match_both hw,wordCost_invRev]
      simp [cost2]
    · rw [reduce_match_first hw h₂,cost_append_single (by simp)]
      simp [cost2,h₂,lastWeight_cons_nonempty]
  · rw [reduce_nomatch hw h hp,cost_append_pair (by simp)]
    simp [cost2,h]
#print axioms dist_cost0
#print axioms dist_cost1
#print axioms dist_cost2

lemma signedDist_mk (w:List Letter) (hw:IsReduced w) : 1≤signedDist (mk w) := by
  cases w with
  | nil =>
    have h:signedDist (mk [])=signedSum cost0 := by
      unfold signedDist signedSum
      simp only [dist_cost0 _ (A_reduced _),dist_cost0 _ (B_reduced _)]
    rw [h,signed_cost0]; norm_num
  | cons c w =>
    cases w with
    | nil =>
      have h:signedDist (mk [c])=signedSum (cost1 c) := by
        unfold signedDist signedSum
        simp only [dist_cost1 _ _ (A_reduced _),dist_cost1 _ _ (B_reduced _)]
      rw [h]; exact signed_cost1 _
    | cons d w =>
      have h:signedDist (mk (c::d::w))=signedSum (cost2 c d (lastWeight (c::d::w)) (wordCost w)) := by
        unfold signedDist signedSum
        simp only [dist_cost2 _ _ _ hw _ (A_reduced _),dist_cost2 _ _ _ hw _ (B_reduced _)]
      rw [h]
      exact signed_cost2 _ _ (endpoint_bounds _).1 (endpoint_bounds _).2 (wordCost_bounds _).1 (wordCost_bounds _).2

theorem signedDist_positive (g:G) : 1≤signedDist g := by
  rw [←mk_toWord (x:=g)]
  exact signedDist_mk _ isReduced_toWord
#print axioms signedDist_positive
end MegreCounterexample
