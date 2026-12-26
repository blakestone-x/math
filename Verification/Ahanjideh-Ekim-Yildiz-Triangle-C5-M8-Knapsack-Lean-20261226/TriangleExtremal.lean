import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Combinatorics.SimpleGraph.DegreeSum
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

open scoped BigOperators
namespace TriangleC5
noncomputable section
set_option maxHeartbeats 1000000
set_option maxRecDepth 4096
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
def prev (i : Fin 5) : Fin 5 := ![4,0,1,2,3] i
def next (i : Fin 5) : Fin 5 := ![1,2,3,4,0] i
@[simp] theorem prev0 : prev (0:Fin 5) = 4 := by decide
@[simp] theorem prev1 : prev (1:Fin 5) = 0 := by decide
@[simp] theorem prev2 : prev (2:Fin 5) = 1 := by decide
@[simp] theorem prev3 : prev (3:Fin 5) = 2 := by decide
@[simp] theorem prev4 : prev (4:Fin 5) = 3 := by decide
@[simp] theorem next0 : next (0:Fin 5) = 1 := by decide
@[simp] theorem next1 : next (1:Fin 5) = 2 := by decide
@[simp] theorem next2 : next (2:Fin 5) = 3 := by decide
@[simp] theorem next3 : next (3:Fin 5) = 4 := by decide
@[simp] theorem next4 : next (4:Fin 5) = 0 := by decide
variable (a b : Fin 5 → ℤ) (d : ℤ)
def n : ℤ := ∑ i, a i
def M : ℤ := 3*d-n a
def t (i : Fin 5) : ℤ := d-a (prev i)-a (next i)
def P : ℤ := ∑ i, max 0 (t a d i)
def δ (i : Fin 5) : ℤ := d*a i-b (prev i)-b i
def D : ℤ := ∑ i, δ a b d i
theorem sum5 (f : Fin 5 → ℤ) : ∑ i, f i = f 0+f 1+f 2+f 3+f 4 := by
  simp [Fin.sum_univ_succ]
  ring
theorem t_sum : ∑ i, t a d i = 5*d-2*n a := by
  rw [sum5, n, sum5]
  norm_num [t]
  ring
theorem class_relation (i : Fin 5) : a i=M a d-t a d (prev i)-t a d i-t a d (next i) := by
  fin_cases i <;> simp [M,n,sum5,t] <;> ring
theorem deficiency_total : D a b d=d*n a-2*∑ i,b i := by
  norm_num [D,δ,n,sum5]
  ring
theorem δ_nonnegative (hdeg : ∀ i, b (prev i)+b i≤d*a i) (i : Fin 5) :
    0≤δ a b d i := by unfold δ; linarith [hdeg i]
theorem δ_weighted (ha : ∀ i, 1≤a i) (hcap : ∀ i, b i≤a i*a (next i))
    (hdeg : ∀ i, b (prev i)+b i≤d*a i) (i : Fin 5) :
    a i*max 0 (t a d i)≤δ a b d i := by
  by_cases h : 0≤t a d i
  · rw [max_eq_right h]
    have hh := hcap (prev i)
    have hpred : next (prev i)=i := by fin_cases i <;> decide
    rw [hpred] at hh
    unfold δ t
    nlinarith only [hh,hcap i]
  · rw [max_eq_left (le_of_not_ge h),mul_zero]
    exact δ_nonnegative a b d hdeg i
theorem class_ge_M_sub_P (i : Fin 5) : M a d-P a d≤a i := by
  have h1 : ∀ j, t a d j≤max 0 (t a d j) := fun j=>le_max_right _ _
  have h2 : ∀ j, 0≤max 0 (t a d j) := fun j=>le_max_left _ _
  rw [class_relation a d i,P,sum5]
  fin_cases i
  · change M a d-(max 0 (t a d 0)+max 0 (t a d 1)+max 0 (t a d 2)+max 0 (t a d 3)+max 0 (t a d 4))≤M a d-t a d 4-t a d 0-t a d 1
    linarith [h1 0,h1 1,h1 2,h1 3,h1 4,h2 0,h2 1,h2 2,h2 3,h2 4]
  · change M a d-(max 0 (t a d 0)+max 0 (t a d 1)+max 0 (t a d 2)+max 0 (t a d 3)+max 0 (t a d 4))≤M a d-t a d 0-t a d 1-t a d 2
    linarith [h1 0,h1 1,h1 2,h1 3,h1 4,h2 0,h2 1,h2 2,h2 3,h2 4]
  · change M a d-(max 0 (t a d 0)+max 0 (t a d 1)+max 0 (t a d 2)+max 0 (t a d 3)+max 0 (t a d 4))≤M a d-t a d 1-t a d 2-t a d 3
    linarith [h1 0,h1 1,h1 2,h1 3,h1 4,h2 0,h2 1,h2 2,h2 3,h2 4]
  · change M a d-(max 0 (t a d 0)+max 0 (t a d 1)+max 0 (t a d 2)+max 0 (t a d 3)+max 0 (t a d 4))≤M a d-t a d 2-t a d 3-t a d 4
    linarith [h1 0,h1 1,h1 2,h1 3,h1 4,h2 0,h2 1,h2 2,h2 3,h2 4]
  · change M a d-(max 0 (t a d 0)+max 0 (t a d 1)+max 0 (t a d 2)+max 0 (t a d 3)+max 0 (t a d 4))≤M a d-t a d 3-t a d 4-t a d 0
    linarith [h1 0,h1 1,h1 2,h1 3,h1 4,h2 0,h2 1,h2 2,h2 3,h2 4]
theorem D_ge_pos (ha : ∀ i, 1≤a i) (hcap : ∀ i, b i≤a i*a (next i))
    (hdeg : ∀ i, b (prev i)+b i≤d*a i) (hP : 0<P a d) : M a d-1≤D a b d := by
  have hsum : P a d * max 1 (M a d-P a d) ≤ D a b d := by
    unfold P D
    rw [Finset.sum_mul]
    apply Finset.sum_le_sum
    intro i hi
    rw [mul_comm]
    apply le_trans _ (δ_weighted a b d ha hcap hdeg i)
    exact mul_le_mul_of_nonneg_right (max_le (ha i) (class_ge_M_sub_P a d i)) (le_max_left _ _)
  by_cases h : M a d-1≤P a d
  · have hh : P a d≤P a d*max 1 (M a d-P a d) := by
      have h1 := mul_le_mul_of_nonneg_left (le_max_left 1 (M a d-P a d)) hP.le
      simpa using h1
    exact h.trans (hh.trans hsum)
  · have hp : 1≤P a d := by omega
    have hm : P a d≤M a d-1 := by omega
    have hh : M a d-1 ≤ P a d*(M a d-P a d) := by
      nlinarith [mul_nonneg (show 0≤P a d-1 by omega) (show 0≤M a d-P a d-1 by omega)]
    exact hh.trans ((mul_le_mul_of_nonneg_left (le_max_right 1 (M a d-P a d)) hP.le).trans hsum)

theorem deletion_endpoint (M r0 r1 r2 r3 r4 m0 m1 m2 m3 m4 δ0 δ1 δ2 δ3 δ4 : ℤ)
    (hM : 1≤M) (hr0 : 0≤r0) (hr1 : 0≤r1) (hr2 : 0≤r2) (hr3 : 0≤r3) (hr4 : 0≤r4)
    (hs : r0+r1+r2+r3+r4=1 ∨ r0+r1+r2+r3+r4=3)
    (hm0 : 0≤m0) (hm1 : 0≤m1) (hm2 : 0≤m2) (hm3 : 0≤m3) (hm4 : 0≤m4)
    (hd0 : 0≤δ0) (hd1 : 0≤δ1) (hd2 : 0≤δ2) (hd3 : 0≤δ3) (hd4 : 0≤δ4)
    (he0 : δ0=m4+m0-(M+r4+r0+r1)*r0)
    (he1 : δ1=m0+m1-(M+r0+r1+r2)*r1)
    (he2 : δ2=m1+m2-(M+r1+r2+r3)*r2)
    (he3 : δ3=m2+m3-(M+r2+r3+r4)*r3)
    (he4 : δ4=m3+m4-(M+r3+r4+r0)*r4) :
    M≤δ0+δ1+δ2+δ3+δ4 := by
  have hb0 : r0≤3 := by omega
  have hb1 : r1≤3 := by omega
  have hb2 : r2≤3 := by omega
  have hb3 : r3≤3 := by omega
  have hb4 : r4≤3 := by omega
  interval_cases r0 <;> interval_cases r1 <;> try omega
  all_goals interval_cases r2 <;> try omega
  all_goals interval_cases r3 <;> try omega
  all_goals interval_cases r4 <;> omega


def r (i : Fin 5) : ℤ := -t a d i
def deleted (i : Fin 5) : ℤ := a i*a (next i)-b i
theorem D_ge_zeroP (hM : 1≤M a d) (hcap : ∀ i, b i≤a i*a (next i))
    (hdeg : ∀ i, b (prev i)+b i≤d*a i) (hP : P a d=0)
    (hT : -3≤5*d-2*n a) (hEven : d%2=0 → 2≤5*d-2*n a) : M a d≤D a b d := by
  have hr : ∀ i, 0≤r a d i := by
    intro i
    have hle : max 0 (t a d i)≤P a d := Finset.single_le_sum (fun j _=>le_max_left 0 (t a d j)) (Finset.mem_univ i)
    unfold r
    rw [hP] at hle
    have ht := le_max_right 0 (t a d i)
    omega
  have hs : ∑ i,r a d i=1 ∨ ∑ i,r a d i=3 := by
    have hh : ∑ i,r a d i= -(5*d-2*n a) := by
      unfold r
      rw [Finset.sum_neg_distrib,t_sum]
    have hnon : 0≤∑ i,r a d i := Finset.sum_nonneg (fun i _=>hr i)
    have hd : d%2≠0 := by
      intro he
      have h := hEven he
      omega
    omega
  have hm : ∀ i,0≤deleted a b i := by intro i; unfold deleted; linarith [hcap i]
  have hd : ∀ i,0≤δ a b d i := δ_nonnegative a b d hdeg
  have he : ∀ i,δ a b d i = deleted a b (prev i)+deleted a b i-
      (M a d+r a d (prev i)+r a d i+r a d (next i))*r a d i := by
    intro i
    have hrel : a i=M a d+r a d (prev i)+r a d i+r a d (next i) := by
      unfold r
      rw [class_relation a d i] at ⊢
      ring
    rw [←hrel]
    have hpn : next (prev i)=i := by fin_cases i <;> decide
    unfold δ deleted r t
    rw [hpn]
    ring
  rw [D,sum5]
  rw [sum5] at hs
  apply deletion_endpoint (M a d) (r a d 0) (r a d 1) (r a d 2) (r a d 3) (r a d 4)
    (deleted a b 0) (deleted a b 1) (deleted a b 2) (deleted a b 3) (deleted a b 4)
  · exact hM
  · exact hr 0
  · exact hr 1
  · exact hr 2
  · exact hr 3
  · exact hr 4
  · exact hs
  · exact hm 0
  · exact hm 1
  · exact hm 2
  · exact hm 3
  · exact hm 4
  · exact hd 0
  · exact hd 1
  · exact hd 2
  · exact hd 3
  · exact hd 4
  · simpa using he 0
  · simpa using he 1
  · simpa using he 2
  · simpa using he 3
  · simpa using he 4

theorem C5_deficiency (ha : ∀ i,1≤a i) (hM : 1≤M a d) (hcap : ∀ i,b i≤a i*a (next i))
    (hdeg : ∀ i,b (prev i)+b i≤d*a i)
    (hT : -3≤5*d-2*n a) (hEven : d%2=0 → 2≤5*d-2*n a) :
    3*d-n a-1≤D a b d := by
  have hP : 0≤P a d := Finset.sum_nonneg (fun i _=>le_max_left _ _)
  rcases hP.eq_or_lt with h|h
  · have hh := D_ge_zeroP a b d hM hcap hdeg h.symm hT hEven
    unfold M at hh
    omega
  · exact D_ge_pos a b d ha hcap hdeg h

theorem C5_edge_bound (ha : ∀ i,1≤a i) (hcap : ∀ i,b i≤a i*a (next i))
    (hdeg : ∀ i,b (prev i)+b i≤d*a i) (hd : 7≤d)
    (hnhi : if d%2=0 then n a ≤ 2*((5*d)/4)-1 else n a ≤ 2*((5*(d+1))/4)-1)
    (hn : 2*d+3≤n a) (hi : ℤ) (horder : n a=2*hi+1) :
    ∑ j,b j≤d*hi+hi-d+1 := by
  have hM : 1≤M a d := by
    unfold M
    by_cases he : d%2=0 <;> simp [he] at hnhi <;> omega
  have hT : -3≤5*d-2*n a := by
    by_cases he : d%2=0 <;> simp [he] at hnhi <;> omega
  have hEven : d%2=0 → 2≤5*d-2*n a := by
    intro he; simp [he] at hnhi; omega
  have h := C5_deficiency a b d ha hM hcap hdeg hT hEven
  rw [deficiency_total,horder] at h
  nlinarith only [h]

section Graph
variable {V : Type*} [Fintype V] [DecidableEq V]
variable (G : SimpleGraph V) [DecidableRel G.Adj] (cl : V→Fin 5)
def part (i : Fin 5) : Finset V := Finset.univ.filter fun v=>cl v=i
def arc (i j : Fin 5) : Finset (V×V) :=
  (part cl i ×ˢ part cl j).filter fun p=>G.Adj p.1 p.2
def sizes (i : Fin 5) : ℤ := (part cl i).card
def edges (i : Fin 5) : ℤ := (arc G cl i (next i)).card
theorem part_mem (i : Fin 5) (v : V) : v∈part cl i ↔ cl v=i := by simp [part]
theorem sum_parts : ∑ i, (part cl i).card=Fintype.card V := by
  have h := Finset.sum_fiberwise (Finset.univ : Finset V) cl (fun _=> (1:ℕ))
  simpa [part] using h
theorem n_sizes : n (sizes cl)=Fintype.card V := by
  unfold n sizes
  exact_mod_cast sum_parts cl
theorem arc_cap (i j : Fin 5) :
    (arc G cl i j).card ≤ (part cl i).card*(part cl j).card := by
  rw [←Finset.card_product]
  exact Finset.card_le_card (Finset.filter_subset _ _)
theorem arc_swap (i j : Fin 5) : (arc G cl i j).card = (arc G cl j i).card := by
  refine Finset.card_bij' (fun a _=>a.swap) (fun a _=>a.swap) ?_ ?_ ?_ ?_
  · intro a ha; simp [arc, G.adj_comm] at ha ⊢; tauto
  · intro a ha; simp [arc, G.adj_comm] at ha ⊢; tauto
  · intro a ha; rfl
  · intro a ha; rfl
theorem arc_sum (i j : Fin 5) :
    (arc G cl i j).card=∑ v∈part cl i, (G.neighborFinset v∩part cl j).card := by
  unfold arc
  rw [Finset.card_filter,Finset.sum_product]
  apply Finset.sum_congr rfl
  intro v hv
  rw [←Finset.card_filter]
  congr 1
  ext w
  simp [and_comm,SimpleGraph.mem_neighborFinset]
theorem prev_next (i : Fin 5) : next (prev i)=i := by fin_cases i <;> decide
theorem prev_ne_next (i : Fin 5) : prev i≠next i := by fin_cases i <;> decide

theorem neighbor_partition (hcl : ∀ u v, G.Adj u v → cl v=prev (cl u) ∨ cl v=next (cl u))
    (v : V) (i : Fin 5) (hv : v∈part cl i) :
    (G.neighborFinset v∩part cl (prev i)).card+(G.neighborFinset v∩part cl (next i)).card=G.degree v := by
  have he : (G.neighborFinset v∩part cl (prev i)) ∪ (G.neighborFinset v∩part cl (next i))=G.neighborFinset v := by
    ext w
    simp only [Finset.mem_union,Finset.mem_inter,SimpleGraph.mem_neighborFinset,part_mem]
    constructor
    · tauto
    · intro hw
      have h := hcl v w hw
      rw [(part_mem cl i v).mp hv] at h
      tauto
  have hdis : Disjoint (G.neighborFinset v∩part cl (prev i)) (G.neighborFinset v∩part cl (next i)) := by
    rw [Finset.disjoint_left]
    intro w h1 h2
    exact prev_ne_next i (((part_mem cl _ w).mp (Finset.mem_inter.mp h1).2).symm.trans
      ((part_mem cl _ w).mp (Finset.mem_inter.mp h2).2))
  rw [←Finset.card_union_of_disjoint hdis,he,SimpleGraph.card_neighborFinset_eq_degree]

theorem class_degree_sum (hcl : ∀ u v, G.Adj u v → cl v=prev (cl u) ∨ cl v=next (cl u))
    (i : Fin 5) :
    (arc G cl (prev i) i).card+(arc G cl i (next i)).card=∑ v∈part cl i,G.degree v := by
  rw [arc_swap G cl (prev i) i,arc_sum,arc_sum,←Finset.sum_add_distrib]
  exact Finset.sum_congr rfl (fun v hv=>neighbor_partition G cl hcl v i hv)

theorem next_sum (f : Fin 5 → ℕ) : ∑ i,f (prev i)=∑ i,f i := by
  simp [Fin.sum_univ_succ]
  omega
theorem sum_arcs_edges (hcl : ∀ u v, G.Adj u v → cl v=prev (cl u) ∨ cl v=next (cl u)) :
    ∑ i,(arc G cl i (next i)).card=G.edgeFinset.card := by
  have h : ∑ i,((arc G cl (prev i) i).card+(arc G cl i (next i)).card)=∑ i,∑ v∈part cl i,G.degree v :=
    Finset.sum_congr rfl (fun i _=>class_degree_sum G cl hcl i)
  have hh := Finset.sum_fiberwise (Finset.univ : Finset V) cl (fun v=>G.degree v)
  change ∑ i,∑ v∈part cl i,G.degree v = ∑ v,G.degree v at hh
  rw [hh,G.sum_degrees_eq_twice_card_edges,Finset.sum_add_distrib] at h
  have hp : ∑ i,(arc G cl (prev i) i).card=∑ i,(arc G cl i (next i)).card := by
    have hq : ∑ i,(arc G cl (prev i) i).card=∑ i,(arc G cl (prev i) (next (prev i))).card := by
      simp only [prev_next]
    rw [hq,next_sum (fun i=>(arc G cl i (next i)).card)]
  rw [hp] at h
  omega

theorem graph_C5_edge_bound (hcl : ∀ u v, G.Adj u v → cl v=prev (cl u) ∨ cl v=next (cl u))
    (hsurj : Function.Surjective cl) (d i : ℕ) (hdeg : ∀ v,G.degree v≤d)
    (hd : 7≤d) (horder : Fintype.card V=2*i+1) (hn : 2*d+3≤Fintype.card V)
    (hnhi : if d%2=0 then (Fintype.card V:ℤ) ≤ 2*((5*(d:ℤ))/4)-1
           else (Fintype.card V:ℤ) ≤ 2*((5*((d:ℤ)+1))/4)-1) :
    (G.edgeFinset.card:ℤ)≤(d:ℤ)*i+i-d+1 := by
  have ha : ∀ j,1≤sizes cl j := by
    intro j
    obtain ⟨v,hv⟩ := hsurj j
    unfold sizes
    exact_mod_cast (Nat.succ_le_of_lt (Finset.card_pos.mpr ⟨v,(part_mem cl j v).mpr hv⟩))
  have hcap : ∀ j,edges G cl j≤sizes cl j*sizes cl (next j) := by
    intro j
    unfold edges sizes
    exact_mod_cast arc_cap G cl j (next j)
  have hde : ∀ j,edges G cl (prev j)+edges G cl j≤(d:ℤ)*sizes cl j := by
    intro j
    have h := class_degree_sum G cl hcl j
    have hle : ∑ v∈part cl j,G.degree v≤(part cl j).card*d := by
      calc
        _ ≤ ∑ _v∈part cl j,d := Finset.sum_le_sum fun v _=>hdeg v
        _ = _ := by simp
    unfold edges sizes
    rw [prev_next]
    exact_mod_cast (h.trans_le (by simpa [Nat.mul_comm] using hle))
  have hhi : if (d:ℤ)%2=0 then n (sizes cl)≤2*((5*(d:ℤ))/4)-1
    else n (sizes cl)≤2*((5*((d:ℤ)+1))/4)-1 := by
    rw [n_sizes]
    exact_mod_cast hnhi
  have hb := C5_edge_bound (sizes cl) (edges G cl) d ha hcap hde (by exact_mod_cast hd)
    hhi (by rw [n_sizes]; exact_mod_cast hn) i (by rw [n_sizes]; exact_mod_cast horder)
  unfold edges at hb
  have h : (∑ j,(↑(arc G cl j (next j)).card:ℤ))=G.edgeFinset.card := by exact_mod_cast sum_arcs_edges G cl hcl
  rwa [h] at hb
end Graph
#print axioms sum5
#print axioms t_sum
#print axioms class_relation
#print axioms deficiency_total
#print axioms δ_nonnegative
#print axioms δ_weighted
#print axioms class_ge_M_sub_P
#print axioms D_ge_pos
#print axioms deletion_endpoint
#print axioms D_ge_zeroP
#print axioms C5_deficiency
#print axioms C5_edge_bound
#print axioms sum_parts
#print axioms n_sizes
#print axioms arc_cap
#print axioms arc_swap
#print axioms arc_sum
#print axioms neighbor_partition
#print axioms class_degree_sum
#print axioms sum_arcs_edges
#print axioms graph_C5_edge_bound
end
end TriangleC5

namespace TriangleM8
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 1000000
set_option maxRecDepth 4096
def prev (i : Fin 8) : Fin 8 := ![7,0,1,2,3,4,5,6] i
def next (i : Fin 8) : Fin 8 := ![1,2,3,4,5,6,7,0] i
def opp (i : Fin 8) : Fin 8 := ![4,5,6,7,0,1,2,3] i
@[simp] theorem prev0 : prev (0:Fin 8)=7 := by decide
@[simp] theorem prev1 : prev (1:Fin 8)=0 := by decide
@[simp] theorem prev2 : prev (2:Fin 8)=1 := by decide
@[simp] theorem prev3 : prev (3:Fin 8)=2 := by decide
@[simp] theorem prev4 : prev (4:Fin 8)=3 := by decide
@[simp] theorem prev5 : prev (5:Fin 8)=4 := by decide
@[simp] theorem prev6 : prev (6:Fin 8)=5 := by decide
@[simp] theorem prev7 : prev (7:Fin 8)=6 := by decide
@[simp] theorem next0 : next (0:Fin 8)=1 := by decide
@[simp] theorem next1 : next (1:Fin 8)=2 := by decide
@[simp] theorem next2 : next (2:Fin 8)=3 := by decide
@[simp] theorem next3 : next (3:Fin 8)=4 := by decide
@[simp] theorem next4 : next (4:Fin 8)=5 := by decide
@[simp] theorem next5 : next (5:Fin 8)=6 := by decide
@[simp] theorem next6 : next (6:Fin 8)=7 := by decide
@[simp] theorem next7 : next (7:Fin 8)=0 := by decide
@[simp] theorem opp0 : opp (0:Fin 8)=4 := by decide
@[simp] theorem opp1 : opp (1:Fin 8)=5 := by decide
@[simp] theorem opp2 : opp (2:Fin 8)=6 := by decide
@[simp] theorem opp3 : opp (3:Fin 8)=7 := by decide
@[simp] theorem opp4 : opp (4:Fin 8)=0 := by decide
@[simp] theorem opp5 : opp (5:Fin 8)=1 := by decide
@[simp] theorem opp6 : opp (6:Fin 8)=2 := by decide
@[simp] theorem opp7 : opp (7:Fin 8)=3 := by decide
theorem sum8 (f : Fin 8→ℤ) : ∑ i,f i = f 0+f 1+f 2+f 3+f 4+f 5+f 6+f 7 := by simp [Fin.sum_univ_succ]; ring
theorem inverse_lower (A δ : Fin 8→ℤ) (d D : ℤ)
    (hδ : ∀ i,0≤δ i) (hs : ∑ i,δ i=D)
    (he : ∀ i,A (prev i)+A (next i)+A (opp i)=d-δ i) (i : Fin 8) :
    d-2*D≤3*A i := by
  rw [sum8] at hs
  have h0 : A 7+A 1+A 4=d-δ 0 := by simpa using he 0
  have h1 : A 0+A 2+A 5=d-δ 1 := by simpa using he 1
  have h2 : A 1+A 3+A 6=d-δ 2 := by simpa using he 2
  have h3 : A 2+A 4+A 7=d-δ 3 := by simpa using he 3
  have h4 : A 3+A 5+A 0=d-δ 4 := by simpa using he 4
  have h5 : A 4+A 6+A 1=d-δ 5 := by simpa using he 5
  have h6 : A 5+A 7+A 2=d-δ 6 := by simpa using he 6
  have h7 : A 6+A 0+A 3=d-δ 7 := by simpa using he 7
  fin_cases i
  · change d-2*D≤3*A 0
    linarith only [hs,h0,h1,h2,h3,h4,h5,h6,h7,hδ 0,hδ 1,hδ 2,hδ 3,hδ 4,hδ 5,hδ 6,hδ 7]
  · change d-2*D≤3*A 1
    linarith only [hs,h0,h1,h2,h3,h4,h5,h6,h7,hδ 0,hδ 1,hδ 2,hδ 3,hδ 4,hδ 5,hδ 6,hδ 7]
  · change d-2*D≤3*A 2
    linarith only [hs,h0,h1,h2,h3,h4,h5,h6,h7,hδ 0,hδ 1,hδ 2,hδ 3,hδ 4,hδ 5,hδ 6,hδ 7]
  · change d-2*D≤3*A 3
    linarith only [hs,h0,h1,h2,h3,h4,h5,h6,h7,hδ 0,hδ 1,hδ 2,hδ 3,hδ 4,hδ 5,hδ 6,hδ 7]
  · change d-2*D≤3*A 4
    linarith only [hs,h0,h1,h2,h3,h4,h5,h6,h7,hδ 0,hδ 1,hδ 2,hδ 3,hδ 4,hδ 5,hδ 6,hδ 7]
  · change d-2*D≤3*A 5
    linarith only [hs,h0,h1,h2,h3,h4,h5,h6,h7,hδ 0,hδ 1,hδ 2,hδ 3,hδ 4,hδ 5,hδ 6,hδ 7]
  · change d-2*D≤3*A 6
    linarith only [hs,h0,h1,h2,h3,h4,h5,h6,h7,hδ 0,hδ 1,hδ 2,hδ 3,hδ 4,hδ 5,hδ 6,hδ 7]
  · change d-2*D≤3*A 7
    linarith only [hs,h0,h1,h2,h3,h4,h5,h6,h7,hδ 0,hδ 1,hδ 2,hδ 3,hδ 4,hδ 5,hδ 6,hδ 7]

theorem endpoint_impossible (A δ : Fin 8→ℤ) (d n D : ℤ)
    (hδ : ∀ i,0≤δ i) (hs : ∑ i,δ i=D) (hw : ∑ i,A i*δ i=D)
    (he : ∀ i,A (prev i)+A (next i)+A (opp i)=d-δ i)
    (hT : 5*d-2*n= -3) (hD : D=8*d-3*n) (hDpos : 0<D) : False := by
  have ha : ∀ i,3≤A i := by
    intro i
    have h := inverse_lower A δ d D hδ hs he i
    linarith
  have hsum : ∑ i,(3:ℤ)*δ i≤∑ i,A i*δ i := Finset.sum_le_sum (fun i _=>mul_le_mul_of_nonneg_right (ha i) (hδ i))
  rw [←Finset.mul_sum,hs,hw] at hsum
  omega
#print axioms sum8
#print axioms inverse_lower
#print axioms endpoint_impossible
end
end TriangleM8

namespace TriangleKnapsack
open scoped BigOperators
noncomputable section
def profit (d Z R j : ℕ) : ℕ := if j=Z then R else j+1-d
def F (d Z R m : ℕ) : ℕ := (m/Z)*R+(m%Z+1-d)
theorem superadd (d Z R a b : ℕ) (hd : 1≤d) (hZ : d≤Z) (hR : Z-d+1≤R) :
    F d Z R a+F d Z R b≤F d Z R (a+b) := by
  have hZ0 : 0<Z := by omega
  have ha := Nat.mod_lt a hZ0
  have hb := Nat.mod_lt b hZ0
  unfold F
  rw [Nat.add_div hZ0,Nat.add_mod]
  by_cases h : Z≤a%Z+b%Z
  · rw [if_pos h,Nat.mod_eq_sub_mod h]
    rw [Nat.mod_eq_of_lt (by omega : a%Z+b%Z-Z<Z)]
    have hrem : (a%Z+1-d)+(b%Z+1-d) ≤ R+(a%Z+b%Z-Z+1-d) := by omega
    rw [Nat.add_mul,Nat.add_mul,one_mul]
    omega
  · rw [if_neg h,Nat.mod_eq_of_lt (by omega : a%Z+b%Z<Z)]
    have hrem : (a%Z+1-d)+(b%Z+1-d) ≤ (a%Z+b%Z+1-d) := by omega
    simp only [Nat.add_zero,Nat.add_mul]
    omega
theorem F_mono (d Z R a b : ℕ) (hd : 1≤d) (hZ : d≤Z) (hR : Z-d+1≤R) (hab : a≤b) :
    F d Z R a≤F d Z R b := by
  have h := superadd d Z R a (b-a) hd hZ hR
  rw [Nat.add_sub_of_le hab] at h
  omega
theorem item_exact (d Z R j : ℕ) (hd : 1≤d) (hj : d≤j) (hjZ : j≤Z) :
    profit d Z R j=F d Z R j := by
  unfold profit F
  by_cases he : j=Z
  · subst j
    simp [Nat.div_self (by omega : 0<Z),show 1-d=0 by omega]
  · simp [he,Nat.div_eq_of_lt (by omega : j<Z),Nat.mod_eq_of_lt (by omega : j<Z)]
theorem list_bound (d Z R : ℕ) (L : List ℕ) (hd : 1≤d) (hZ : d≤Z) (hR : Z-d+1≤R)
    (hL : ∀ j∈L,d≤j ∧ j≤Z) :
    (L.map (profit d Z R)).sum≤F d Z R L.sum := by
  induction L with
  | nil => simp [F]
  | cons j L ih =>
    have hj := hL j (by simp)
    have htail := ih (fun j hj=>hL j (by simp [hj]))
    have hh := item_exact d Z R j hd hj.1 hj.2
    simp only [List.map_cons,List.sum_cons,hh]
    exact (Nat.add_le_add_left htail _).trans (superadd d Z R j L.sum hd hZ hR)
theorem feasible_bound (d Z R m : ℕ) (L : List ℕ) (hd : 1≤d) (hZ : d≤Z) (hR : Z-d+1≤R)
    (hL : ∀ j∈L,d≤j ∧ j≤Z) (hcap : L.sum≤m) :
    (L.map (profit d Z R)).sum≤F d Z R m :=
  (list_bound d Z R L hd hZ hR hL).trans (F_mono d Z R _ _ hd hZ hR hcap)

def optimalItems (d Z m : ℕ) : List ℕ :=
  List.replicate (m/Z) Z ++ (if d≤m%Z then [m%Z] else [])
theorem optimal_valid (d Z m : ℕ) (hd : 1≤d) (hZ : d≤Z) :
    ∀ j∈optimalItems d Z m,d≤j ∧ j≤Z := by
  intro j hj
  simp only [optimalItems,List.mem_append] at hj
  rcases hj with hh|hh
  · have he : j=Z := List.eq_of_mem_replicate hh
    subst j
    exact ⟨hZ,le_rfl⟩
  · by_cases h : d≤m%Z
    · simp [h] at hh
      subst j
      exact ⟨h,(Nat.mod_lt _ (by omega : 0<Z)).le⟩
    · simp [h] at hh
theorem optimal_capacity (d Z m : ℕ) : (optimalItems d Z m).sum≤m := by
  unfold optimalItems
  rw [List.sum_append,List.sum_replicate]
  by_cases h : d≤m%Z
  · simp [h,Nat.mul_comm]
    exact (Nat.div_add_mod m Z).le
  · simp [h,Nat.div_mul_le_self]
theorem optimal_profit (d Z R m : ℕ) (hd : 1≤d) (hZ : d≤Z) :
    ((optimalItems d Z m).map (profit d Z R)).sum=F d Z R m := by
  unfold optimalItems F
  rw [List.map_append,List.sum_append,List.map_replicate,List.sum_replicate]
  by_cases h : d≤m%Z
  · have hr : m%Z<Z := Nat.mod_lt _ (by omega)
    simp [h,profit,show m%Z≠Z by omega]
  · simp [h,profit,show m%Z+1-d=0 by omega]
theorem knapsack_exact (d Z R m : ℕ) (hd : 1≤d) (hZ : d≤Z) (hR : Z-d+1≤R) :
    (∀ L : List ℕ, (∀ j∈L,d≤j ∧ j≤Z) → L.sum≤m → (L.map (profit d Z R)).sum≤F d Z R m) ∧
    ∃ L : List ℕ, (∀ j∈L,d≤j ∧ j≤Z) ∧ L.sum≤m ∧ (L.map (profit d Z R)).sum=F d Z R m :=
  ⟨fun L hL hcap=>feasible_bound d Z R m L hd hZ hR hL hcap,
    ⟨optimalItems d Z m,optimal_valid d Z m hd hZ,optimal_capacity d Z m,optimal_profit d Z R m hd hZ⟩⟩
#print axioms superadd
#print axioms F_mono
#print axioms item_exact
#print axioms list_bound
#print axioms feasible_bound
#print axioms optimal_valid
#print axioms optimal_capacity
#print axioms optimal_profit
#print axioms knapsack_exact
end
end TriangleKnapsack
