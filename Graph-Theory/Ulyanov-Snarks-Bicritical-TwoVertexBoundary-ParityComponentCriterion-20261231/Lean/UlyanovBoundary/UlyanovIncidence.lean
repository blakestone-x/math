import Mathlib.Tactic
import Mathlib.Data.ZMod.Basic
open scoped BigOperators
namespace UlyanovIncidence
noncomputable section
abbrev F2 := ZMod 2
variable {V E:Type*} [Fintype V] [DecidableEq V] [DecidableEq E]
structure Graph (V E:Type*) where
  src : E→V
  dst : E→V
def delta (u v:V) : F2 := if u=v then 1 else 0
def coeff (G:Graph V E) (e:E) (v:V) : F2 := delta (G.src e) v+delta (G.dst e) v
def inc (G:Graph V E) (F:Finset E) (t:E→F2) (v:V) : F2 :=
  ∑ e∈F,coeff G e v*t e
inductive Reach (G:Graph V E) (F:Finset E) : V→V→Prop
  | refl (u:V) : Reach G F u u
  | edge (e:E) (he:e∈F) : Reach G F (G.src e) (G.dst e)
  | symm {u v:V} : Reach G F u v→Reach G F v u
  | trans {u v w:V} : Reach G F u v→Reach G F v w→Reach G F u w
def reachSetoid (G:Graph V E) (F:Finset E) : Setoid V where
  r := Reach G F
  iseqv := ⟨fun x=>Reach.refl x,fun h=>Reach.symm h,fun h h'=>Reach.trans h h'⟩
def component (G:Graph V E) (F:Finset E) (v:V) : Finset V := by classical exact Finset.univ.filter (Reach G F v)
def root (G:Graph V E) (F:Finset E) (v:V) : V := Quotient.out (Quotient.mk (reachSetoid G F) v)
omit [DecidableEq V] [DecidableEq E] in
theorem mem_component (G:Graph V E) (F:Finset E) (u v:V) :
    u∈component G F v↔Reach G F v u := by classical simp [component]
omit [Fintype V] [DecidableEq V] [DecidableEq E] in
theorem reach_root (G:Graph V E) (F:Finset E) (v:V) : Reach G F v (root G F v) := by
  exact Quotient.exact (Quotient.out_eq (Quotient.mk (reachSetoid G F) v)).symm
omit [Fintype V] [DecidableEq V] [DecidableEq E] in
theorem root_eq_of_reach (G:Graph V E) (F:Finset E) {u v:V} (h:Reach G F u v) : root G F u=root G F v :=
  congrArg Quotient.out (Quotient.sound (s:=reachSetoid G F) h)
omit [Fintype V] [DecidableEq V] [DecidableEq E] in
theorem root_eq_iff (G:Graph V E) (F:Finset E) (u v:V) : root G F u=root G F v↔Reach G F u v := by
  constructor
  · intro h
    exact Reach.trans (reach_root G F u) (h ▸ Reach.symm (reach_root G F v))
  · exact root_eq_of_reach G F
omit [Fintype V] [DecidableEq V] [DecidableEq E] in
theorem root_idempotent (G:Graph V E) (F:Finset E) (v:V) : root G F (root G F v)=root G F v :=
  (root_eq_of_reach G F (reach_root G F v)).symm
theorem double_zero (x:F2) : x+x=0 := by
  rw [←two_mul]
  have h:(2:F2)=0:=by decide
  rw [h,zero_mul]
omit [Fintype V] [DecidableEq E] in
theorem inc_add (G:Graph V E) (F:Finset E) (t s:E→F2) (v:V) :
    inc G F (fun e=>t e+s e) v=inc G F t v+inc G F s v := by simp [inc,mul_add,Finset.sum_add_distrib]
omit [Fintype V] [DecidableEq E] in
theorem inc_zero (G:Graph V E) (F:Finset E) (v:V) : inc G F (fun _=>0) v=0 := by simp [inc]
omit [Fintype V] in
theorem inc_single (G:Graph V E) (F:Finset E) (e:E) (he:e∈F) (v:V) :
    inc G F (fun f=>if f=e then 1 else 0) v=coeff G e v := by
  unfold inc
  simp only [mul_ite,mul_one,mul_zero]
  rw [Finset.sum_ite_eq']
  simp [he]
omit [Fintype V] in
theorem reach_inc (G:Graph V E) (F:Finset E) {u v:V} (h:Reach G F u v) :
    ∃ t:E→F2,∀ a,inc G F t a=delta u a+delta v a := by
  induction h with
  | refl u =>
    exact ⟨fun _=>0,fun a=>by rw [inc_zero,double_zero]⟩
  | edge e he =>
    exact ⟨fun f=>if f=e then 1 else 0,fun a=>inc_single G F e he a⟩
  | symm h ih =>
    obtain ⟨t,ht⟩:=ih
    exact ⟨t,fun a=>by rw [ht,add_comm]⟩
  | @trans u v w h h' ih ih' =>
    obtain ⟨t,ht⟩:=ih
    obtain ⟨s,hs⟩:=ih'
    refine ⟨fun e=>t e+s e,fun a=>?_⟩
    rw [inc_add,ht,hs]
    calc _=delta u a+(delta v a+delta v a)+delta w a := by ac_rfl
      _=_ := by rw [double_zero,add_zero]
omit [DecidableEq V] [DecidableEq E] in
theorem edge_same_component (G:Graph V E) (F:Finset E) (v:V) (e:E) (he:e∈F) :
    G.src e∈component G F v↔G.dst e∈component G F v := by
  rw [mem_component,mem_component]
  exact ⟨fun h=>Reach.trans h (Reach.edge _ he),fun h=>Reach.trans h (Reach.symm (Reach.edge _ he))⟩
omit [DecidableEq E] in
theorem sum_coeff_component (G:Graph V E) (F:Finset E) (v:V) (e:E) (he:e∈F) :
    ∑ a∈component G F v,coeff G e a=0 := by
  unfold coeff delta
  rw [Finset.sum_add_distrib,Finset.sum_ite_eq,Finset.sum_ite_eq]
  by_cases h:G.src e∈component G F v
  · simp [h,(edge_same_component G F v e he).1 h]
    decide
  · have hh:G.dst e∉component G F v:=fun h'=>h ((edge_same_component G F v e he).2 h')
    simp [h,hh]
omit [DecidableEq E] in
theorem inc_component_zero (G:Graph V E) (F:Finset E) (t:E→F2) (v:V) :
    ∑ a∈component G F v,inc G F t a=0 := by
  unfold inc
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero
  intro e he
  rw [←Finset.sum_mul,sum_coeff_component G F v e he,zero_mul]
omit [DecidableEq E] in
theorem fiber_root (G:Graph V E) (F:Finset E) (a:V) :
    (Finset.univ.filter (fun v=>root G F v=a))=
      if root G F a=a then component G F a else ∅ := by
  classical
  by_cases h:root G F a=a
  · rw [if_pos h]
    ext v
    simp only [Finset.mem_filter,Finset.mem_univ,true_and,mem_component]
    constructor
    · intro he
      exact Reach.symm ((root_eq_iff G F v a).1 (he.trans h.symm))
    · intro hv
      exact (root_eq_of_reach G F (Reach.symm hv)).trans h
  · rw [if_neg h]
    ext v
    simp only [Finset.mem_filter,Finset.mem_univ,true_and,Finset.notMem_empty,iff_false]
    intro he
    apply h
    rw [←he,root_idempotent]
omit [DecidableEq E] in
theorem inc_sum_scaled (G:Graph V E) (F:Finset E) (r:V→F2) (T:V→E→F2) (a:V) :
    inc G F (fun e=>∑ v:V,r v*T v e) a=∑ v:V,r v*inc G F (T v) a := by
  unfold inc
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro v _
  apply Finset.sum_congr rfl
  intro e _
  ring
theorem inc_surjective_components (G:Graph V E) (F:Finset E) (r:V→F2) :
    (∃ t:E→F2,∀ a,inc G F t a=r a)↔∀ v,∑ a∈component G F v,r a=0 := by
  classical
  constructor
  · rintro ⟨t,ht⟩ v
    simp only [←ht]
    exact inc_component_zero G F t v
  · intro h
    choose T hT using fun v=>reach_inc G F (reach_root G F v)
    refine ⟨fun e=>∑ v:V,r v*T v e,?_⟩
    intro a
    rw [inc_sum_scaled]
    simp only [hT,mul_add,Finset.sum_add_distrib]
    unfold delta
    simp only [mul_ite,mul_one,mul_zero]
    rw [Finset.sum_ite_eq']
    simp only [Finset.mem_univ,if_true]
    rw [←Finset.sum_filter,fiber_root]
    split_ifs with he
    · rw [h a,add_zero]
    · simp
end
end UlyanovIncidence

#print axioms UlyanovIncidence.mem_component
#print axioms UlyanovIncidence.reach_root
#print axioms UlyanovIncidence.root_eq_of_reach
#print axioms UlyanovIncidence.root_eq_iff
#print axioms UlyanovIncidence.root_idempotent
#print axioms UlyanovIncidence.double_zero
#print axioms UlyanovIncidence.inc_add
#print axioms UlyanovIncidence.inc_zero
#print axioms UlyanovIncidence.inc_single
#print axioms UlyanovIncidence.reach_inc
#print axioms UlyanovIncidence.edge_same_component
#print axioms UlyanovIncidence.sum_coeff_component
#print axioms UlyanovIncidence.inc_component_zero
#print axioms UlyanovIncidence.fiber_root
#print axioms UlyanovIncidence.inc_sum_scaled
#print axioms UlyanovIncidence.inc_surjective_components
