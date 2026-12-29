import CycleStates
import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
import Mathlib.Analysis.Complex.Basic
namespace Tutte
open Finset
open scoped BigOperators

def geom (x:ℂ) : ℕ→ℂ
| 0=>0
| k+1=>x*geom x k+1

theorem geom_sum (x:ℂ) (k:ℕ) : geom x k=∑ j∈Finset.range k,x^j := by
  induction k with
  | zero => simp [geom]
  | succ k ih =>
    rw [geom,ih,Finset.mul_sum,Finset.sum_range_succ']
    simp [pow_succ',add_comm]

noncomputable def missingPoly {E:Type*} [DecidableEq E] (x:ℂ) (s:Finset E):ℂ :=
  ∑ F∈s.powerset,if F=s then 0 else (x-1)^(s.card-F.card-1)

theorem missingPoly_geom {E:Type*} [DecidableEq E] (x:ℂ) (s:Finset E):
    missingPoly x s=geom x s.card := by
  classical
  induction s using Finset.induction_on with
  | empty=>simp [missingPoly,geom]
  | insert a s ha ih =>
    unfold missingPoly at *
    rw [Finset.sum_powerset_insert ha,Finset.card_insert_of_notMem ha,geom,←ih]
    have hfirst : (∑ F∈s.powerset,if F=insert a s then 0 else (x-1)^(s.card+1-F.card-1)) =
        ∑ F∈s.powerset, (if F=s then 1 else (x-1)*(x-1)^(s.card-F.card-1)) := by
      apply Finset.sum_congr rfl
      intro F hF
      have hs: F⊆s:=mem_powerset.mp hF
      have hn:F≠insert a s:=by intro he; subst F; exact ha (hs (mem_insert_self _ _))
      rw [if_neg hn]
      by_cases he:F=s
      · subst F; simp
      · have hc:F.card<s.card := card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨hs,he⟩)
        rw [if_neg he,show s.card+1-F.card-1=(s.card-F.card-1)+1 by omega,pow_succ']
    have hsecond : (∑ F∈s.powerset,if insert a F=insert a s then 0 else
          (x-1)^(s.card+1-(insert a F).card-1)) =
        ∑ F∈s.powerset,if F=s then 0 else (x-1)^(s.card-F.card-1) := by
      apply Finset.sum_congr rfl
      intro F hF
      have hs:F⊆s:=mem_powerset.mp hF
      have hna:a∉F:=fun h=>ha (hs h)
      have he:insert a F=insert a s ↔ F=s := by
        constructor
        · intro h
          have hg:=congrArg (fun z:Finset E=>z.erase a) h
          simpa [erase_insert,hna,ha] using hg
        · rintro rfl; rfl
      by_cases hFs:F=s
      · subst F; simp
      rw [if_neg (fun h=>hFs (he.mp h)), if_neg hFs,card_insert_of_notMem hna]
      congr 1
      omega
    rw [hfirst,hsecond]
    rw [←Finset.sum_add_distrib]
    have he : (∑ F∈s.powerset,((if F=s then 1 else (x-1)*(x-1)^(s.card-F.card-1))+
        (if F=s then 0 else (x-1)^(s.card-F.card-1)))) =
        ∑ F∈s.powerset,((if F=s then 1 else 0)+x*(if F=s then 0 else (x-1)^(s.card-F.card-1))) := by
      apply Finset.sum_congr rfl
      intro F _
      split_ifs <;> ring
    rw [he,Finset.sum_add_distrib,←Finset.mul_sum]
    simp; ring

variable {k:ℕ}
def outsideComp (joined:Bool) : ℕ := if joined then 1 else 2

-- Genuine component count of the selected path when its terminals are already
-- joined externally (modeled on the terminal quotient by the extra edge).
noncomputable def localComp (joined:Bool) (F:Finset (Fin k)):ℕ :=
  if joined then Nat.card (cycleState F).ConnectedComponent else Nat.card (pathState F).ConnectedComponent

noncomputable def localRankTerm (x y:ℂ) (joined:Bool) (F:Finset (Fin k)):ℂ :=
  (x-1)^(localComp joined F-1)*(y-1)^(F.card+localComp joined F-(k+1-(if joined then 1 else 0)))

theorem local_rank_nonfull (hk:0 < k) (x y:ℂ) (F:Finset (Fin k)) (hF:F≠Finset.univ) :
    localRankTerm x y false F=(x-1)^(k-F.card) ∧
    localRankTerm x y true F=(x-1)^(k-F.card-1) := by
  have h:F.card<k:=by simpa using card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨subset_univ F,hF⟩)
  simp only [localRankTerm,localComp,Bool.false_eq_true,if_false,if_true,path_component_count,cycle_component_count F hk]
  have hm:max 1 (k-F.card)=k-F.card:=max_eq_right (by omega)
  rw [hm]
  have he1:k+1-F.card-1=k-F.card:=by omega
  have he2:F.card+(k+1-F.card)-(k+1)=0:=by omega
  have he3:F.card+(k-F.card)-k=0:=by omega
  simp [he1,he2,he3]
end Tutte

#print axioms Tutte.geom
#print axioms Tutte.geom_sum
#print axioms Tutte.missingPoly
#print axioms Tutte.missingPoly_geom
#print axioms Tutte.outsideComp
#print axioms Tutte.localComp
#print axioms Tutte.localRankTerm
#print axioms Tutte.local_rank_nonfull
