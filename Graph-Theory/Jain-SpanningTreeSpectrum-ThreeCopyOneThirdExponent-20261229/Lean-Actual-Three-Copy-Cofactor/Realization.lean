import Graph
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
namespace Jain
open Matrix
open scoped BigOperators
variable {n:ℕ}

def pathDegree (i:P n):ℕ := (Finset.univ.filter (pathAdj i)).card

theorem degree_le_two (i:P n) : pathDegree i≤2 := by
  let s:=Finset.univ.filter (fun j:P n=>i.val+1=j.val)
  let t:=Finset.univ.filter (fun j:P n=>j.val+1=i.val)
  have hs:s.card≤1 := Finset.card_le_one.mpr (by
    intro x hx y hy
    have hx':i.val+1=x.val := (Finset.mem_filter.mp hx).2
    have hy':i.val+1=y.val := (Finset.mem_filter.mp hy).2
    exact Fin.ext (by omega))
  have ht:t.card≤1 := Finset.card_le_one.mpr (by
    intro x hx y hy
    have hx':x.val+1=i.val := (Finset.mem_filter.mp hx).2
    have hy':y.val+1=i.val := (Finset.mem_filter.mp hy).2
    exact Fin.ext (by omega))
  have he:Finset.univ.filter (pathAdj i)=s∪t := by ext j; simp [s,t,pathAdj]
  unfold pathDegree
  rw [he]
  exact (Finset.card_union_le s t).trans (by omega)

theorem degree_pos (hn:0<n) (i:P n) : 0<pathDegree i := by
  apply Finset.card_pos.mpr
  by_cases hz:i.val=0
  · refine ⟨⟨1,by omega⟩,?_⟩
    simp [pathAdj,hz]
  · refine ⟨⟨i.val-1,by omega⟩,?_⟩
    simp [pathAdj]
    omega

theorem degree_zero_one (hn:0<n) : pathDegree (0:P n)=1 := by
  have he : Finset.univ.filter (pathAdj (0:P n))={⟨1,by omega⟩} := by
    ext j
    simp only [Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_singleton,pathAdj,Fin.val_zero]
    constructor
    · intro h; apply Fin.ext; change j.val=1; omega
    · rintro rfl; exact Or.inl rfl
  simp [pathDegree,he]

theorem path_degree_sum (i:P n) :
    (∑ j:P n,if pathAdj i j then (1:ℤ) else 0)=pathDegree i := by
  exact Finset.sum_boole _ _

theorem card_initial (r k:ℕ) (hk:k≤r) :
    (Finset.univ.filter (fun i:Fin r=>i.val<k)).card=k := by
  let S:Finset (Fin r):=Finset.univ.filter (fun i:Fin r=>i.val<k)
  let e:S ≃ Fin k := {
    toFun := fun i=>⟨i.val.val,(Finset.mem_filter.mp i.property).2⟩
    invFun := fun i=>⟨⟨i.val,i.isLt.trans_le hk⟩,by simp [S]⟩
    left_inv := fun i=>Subtype.ext (Fin.ext rfl)
    right_inv := fun i=>Fin.ext rfl }
  have he:=Fintype.card_congr e
  rw [Fintype.card_coe,Fintype.card_fin] at he
  exact he

theorem anchor_count (r k:ℕ) (hk:k≤r+1) :
    (if 0<k then (1:ℤ) else 0)+(∑ a:Fin r,if a.val+1<k then (1:ℤ) else 0)=k := by
  have he : Finset.univ.filter (fun a:Fin r=>a.val+1<k)=Finset.univ.filter (fun a:Fin r=>a.val<k-1) := by
    ext a
    simp only [Finset.mem_filter,Finset.mem_univ,true_and]
    omega
  rw [Finset.sum_boole,he,card_initial r (k-1) (by omega)]
  split_ifs <;> omega

variable (w:P n→ℕ)
def need (i:P n):ℕ:=w i-pathDegree i
def rootAttach (i:P n):Bool:=decide (0<need w i)
def anchorAttach (r:ℕ) (i:P n) (a:Fin r):Bool:=decide (a.val+1<need w i)

theorem realization_weight (r:ℕ) (hn:0<n) (hw:∀ i,2≤w i ∧ w i≤r+2) :
    pathWeight (rootAttach w) (anchorAttach w r)=(fun i=>(w i:ℤ)) := by
  funext i
  have h1:=degree_le_two i
  have h2:=degree_pos hn i
  have hh:=hw i
  have hc:=anchor_count r (need w i) (by unfold need; omega)
  unfold pathWeight rootAttach anchorAttach
  simp only [decide_eq_true_eq]
  rw [path_degree_sum]
  have hneed : (need w i:ℤ)+(pathDegree i:ℤ)=w i := by unfold need; omega
  linarith [hc,hneed]

theorem root_attach_zero (hn:0<n) (hw:∀ i,2≤w i) : rootAttach w 0=true := by
  simp [rootAttach,need,degree_zero_one hn]
  have h:=hw 0
  omega

theorem graph_reachable_root (h:P n→Bool) (b:P n→A→Bool) (h0:h 0=true) (k:Fin 3) (i:P n) :
    (threeGraph h b).Reachable (some (.inl (k,i))) none := by
  induction hi:i.val using Nat.strongRecOn generalizing i with
  | ind d ih =>
    by_cases hz:i.val=0
    · have hzero:i=0:=Fin.ext hz
      subst i
      exact SimpleGraph.Adj.reachable h0
    · let j:P n:=⟨i.val-1,by omega⟩
      have hj:j.val<d:=by dsimp [j]; omega
      have hr:=ih j.val hj j rfl
      have ha:(threeGraph h b).Adj (some (.inl (k,i))) (some (.inl (k,j))) := by
        change (k=k ∧ pathAdj i j) ∨ extra (k,i) (k,j)
        left; refine ⟨rfl,Or.inr ?_⟩
        dsimp [j]
        omega
      exact ha.reachable.trans hr

theorem graph_connected (h:P n→Bool) (b:P n→A→Bool) (h0:h 0=true) :
    (threeGraph h b).Connected := by
  rw [SimpleGraph.connected_iff_exists_forall_reachable]
  refine ⟨none,?_⟩
  intro v
  rcases v with _|v
  · exact SimpleGraph.Reachable.rfl
  · rcases v with ⟨k,i⟩|a
    · exact (graph_reachable_root h b h0 k i).symm
    · exact SimpleGraph.Adj.reachable (show (threeGraph h b).Adj none (some (.inr a)) from trivial)

theorem literal_realization (r:ℕ) (hn:0<n) (hw:∀ i,2≤w i ∧ w i≤r+2) :
    (threeGraph (rootAttach w) (anchorAttach w r)).Connected ∧
    ((K (n+1) (fun i=>(w i:ℤ))+2*K n (tail (fun i=>(w i:ℤ))))*K (n+1) (fun i=>(w i:ℤ))) ∣
      (reduced (rootAttach w) (anchorAttach w r)).det := by
  refine ⟨graph_connected _ _ (root_attach_zero w hn (fun i=>(hw i).1)),?_⟩
  have he:=actual_cofactor_divisibility (rootAttach w) (anchorAttach w r)
  rwa [realization_weight w r hn hw] at he

end Jain

#print axioms Jain.pathDegree
#print axioms Jain.degree_le_two
#print axioms Jain.degree_pos
#print axioms Jain.degree_zero_one
#print axioms Jain.path_degree_sum
#print axioms Jain.card_initial
#print axioms Jain.anchor_count
#print axioms Jain.need
#print axioms Jain.rootAttach
#print axioms Jain.anchorAttach
#print axioms Jain.realization_weight
#print axioms Jain.root_attach_zero
#print axioms Jain.graph_reachable_root
#print axioms Jain.graph_connected
#print axioms Jain.literal_realization
