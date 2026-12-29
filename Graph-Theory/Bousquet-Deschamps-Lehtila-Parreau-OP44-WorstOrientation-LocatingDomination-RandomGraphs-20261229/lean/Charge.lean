import Conflict
import Mathlib.Data.Real.Basic
import Mathlib.Data.Finset.Max
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
namespace OP44
open Finset
open scoped BigOperators
variable {V E:Type*} [DecidableEq E] [Fintype E]
variable {G:SimpleGraph V} (D:Orientation G) [DecidableRel D.arc] [DecidableRel G.Adj]
variable (endp:E→Bool→V)

def W (w:E→ℝ):ℝ:=∑ e,w e

def Q (w:E→ℝ):ℝ:=∑ e,∑ f,w e*w f*(ind (conflict (G:=G) endp e f):ℝ)

def charge (w:E→ℝ):ℝ:=∑ e,∑ f,w e*w f*(score D endp e f:ℝ)

def T (w:E→ℝ) (e:E) (i:Bool):ℝ:=
  ∑ f,if e=f then 0 else w f*(ind (separates D endp (endp e i) f):ℝ)

theorem charge_lower (w:E→ℝ) (hw:∀e,0≤w e):
    Q (G:=G) endp w≤2*charge D endp w:=by
  have hh:Q (G:=G) endp w≤∑ e,∑ f,w e*w f*((score D endp e f:ℝ)+(score D endp f e:ℝ)):=by
    unfold Q
    apply sum_le_sum
    intro e _
    apply sum_le_sum
    intro f _
    have hc: ((ind (conflict (G:=G) endp e f):ℕ):ℝ)≤(score D endp e f:ℝ)+(score D endp f e:ℝ):=by exact_mod_cast conflict_score D endp e f
    exact mul_le_mul_of_nonneg_left hc (mul_nonneg (hw e) (hw f))
  have hswap:(∑ e,∑ f,w e*w f*(score D endp f e:ℝ))=charge D endp w:=by
    unfold charge
    rw [sum_comm]
    apply sum_congr rfl
    intro e _
    apply sum_congr rfl
    intro f _
    rw [mul_comm (w f) (w e)]
  have he:(∑ e,∑ f,w e*w f*((score D endp e f:ℝ)+(score D endp f e:ℝ)))=
      2*charge D endp w:=by
    simp only [mul_add,sum_add_distrib,hswap]
    unfold charge
    ring
  rwa [he] at hh

omit [DecidableRel G.Adj] in theorem charge_eq_scores (w:E→ℝ):
    charge D endp w=∑ e,w e*(T D endp w e false+T D endp w e true):=by
  unfold charge T
  apply sum_congr rfl
  intro e _
  rw [←sum_add_distrib,mul_sum]
  apply sum_congr rfl
  intro f _
  by_cases h:e=f
  · simp [score,h]
  · simp [score,h,mul_add,Nat.cast_add]
    ring

theorem exists_large_score (w:E→ℝ) (hw:∀e,0≤w e) (hW:0<W w):
    ∃ e:E,∃ i:Bool,Q (G:=G) endp w≤4*W w*T D endp w e i:=by
  classical
  have hnon:Nonempty E:=by
    by_contra h
    have huniv:(univ:Finset E)=∅:=by
      apply eq_empty_iff_forall_notMem.mpr
      intro e _
      exact h ⟨e⟩
    unfold W at hW
    rw [huniv,sum_empty] at hW
    linarith
  letI := hnon
  obtain ⟨⟨e,i⟩,_,hmax⟩:=Finset.exists_max_image (univ:Finset (E×Bool))
    (fun p=>T D endp w p.1 p.2) univ_nonempty
  have hsum:charge D endp w≤2*W w*T D endp w e i:=by
    rw [charge_eq_scores]
    have hh:(∑ f,w f*(T D endp w f false+T D endp w f true))≤
        ∑ f,w f*(2*T D endp w e i):=by
      apply sum_le_sum
      intro f _
      apply mul_le_mul_of_nonneg_left _ (hw f)
      have h1:=hmax (f,false) (mem_univ _)
      have h2:=hmax (f,true) (mem_univ _)
      linarith
    unfold W
    rw [←sum_mul] at hh
    convert hh using 1; ring
  refine ⟨e,i,?_⟩
  have hc:=charge_lower D endp w hw
  linarith

end OP44

#print axioms OP44.charge_lower
#print axioms OP44.charge_eq_scores
#print axioms OP44.exists_large_score
