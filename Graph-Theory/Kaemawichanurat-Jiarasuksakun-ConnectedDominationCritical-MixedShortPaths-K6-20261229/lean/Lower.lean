import Base
import Mathlib.Algebra.Order.BigOperators.Group.Finset
namespace DomCrit
open Finset SimpleGraph Kind
open scoped BigOperators

def group {r:ℕ} (D:Finset (V r)) (i:Fin r):Finset (V r):=D.filter (fun v=>v.1=i)

theorem member_group_dom {r:ℕ} {D:Finset (V r)} (h:CD (base r) D) (i:Fin r):
    ∃ v∈D,v.1=i∧(v.2=a∨v.2=b∨v.2=x):=by
  rcases h.2 (i,x) with hx|⟨v,hv,he⟩
  · exact ⟨(i,x),hx,rfl,Or.inr (Or.inr rfl)⟩
  · rcases base_x_neighbors he with he|he <;> subst v
    · exact ⟨(i,a),hv,rfl,Or.inl rfl⟩
    · exact ⟨(i,b),hv,rfl,Or.inr (Or.inl rfl)⟩

theorem group_has_endpoint {r:ℕ} (hr:2≤r) {D:Finset (V r)} (h:CD (base r) D) (i:Fin r):
    ∃ v∈D,v.1=i∧IsC v.2:=by
  letI : Nontrivial (Fin r):=Fin.nontrivial_iff_two_le.mpr hr
  obtain ⟨j,hj⟩:=exists_ne i
  obtain ⟨u,hu,hui,_⟩:=member_group_dom h i
  obtain ⟨v,hv,hvj,_⟩:=member_group_dom h j
  have hvne:v.1≠i:=by simpa [hvj] using hj
  obtain ⟨w,hw,z,hz,hwi,hzne,he⟩:=conn_cross h.1 (fun v=>v.1=i) hu hv hui hvne
  exact ⟨w,hw,hwi,base_between he (by simpa [hwi,eq_comm] using hzne)⟩

theorem card_three {W:Type*} [DecidableEq W] {S:Finset W} {u v w:W}
    (hu:u∈S) (hv:v∈S) (hw:w∈S) (huv:u≠v) (huw:u≠w) (hvw:v≠w) : 3≤S.card:=by
  have hsub:({u,v,w}:Finset W)⊆S:=by
    intro z hz
    simp at hz
    rcases hz with rfl|rfl|rfl <;> assumption
  have hc:=card_le_card hsub
  simpa [huv,huw,hvw] using hc

theorem group_card_lower {r:ℕ} (hr:2≤r) {D:Finset (V r)} (h:CD (base r) D) (i:Fin r):
    3≤(group D i).card:=by
  letI : Nontrivial (Fin r):=Fin.nontrivial_iff_two_le.mpr hr
  obtain ⟨j,hj⟩:=exists_ne i
  obtain ⟨v,hv,hvj,_⟩:=member_group_dom h j
  have hvne:∀ k:Kind,(i,k)≠v:=by
    intro k he
    have hi:=congrArg Prod.fst he
    exact hj (hvj.symm.trans hi.symm)
  have memG (k:Kind) (hk:(i,k)∈D):(i,k)∈group D i:=by simp [group,hk]
  by_cases hx:(i,x)∈D
  · obtain ⟨w,hw,he⟩:=conn_neighbor h.1 hx hv (hvne x)
    have hwk:=base_x_neighbors he
    obtain ⟨u,hu,hui,huc⟩:=group_has_endpoint hr h i
    rcases u with ⟨k,l⟩
    dsimp at hui huc
    subst k
    rcases hwk with rfl|rfl <;> cases l <;> simp [IsC] at huc
    all_goals exact card_three (memG x hx) (memG _ hw) (memG _ hu) (by simp) (by simp) (by simp)
  · rcases h.2 (i,x) with hc|⟨w,hw,he⟩
    · contradiction
    rcases base_x_neighbors he with rfl|rfl
    · obtain ⟨u,hu,hua⟩:=conn_neighbor h.1 hw hv (hvne a)
      rcases base_a_neighbors hua with rfl|rfl
      · rcases h.2 (i,b) with hb|⟨z,hz,hbe⟩
        · exact card_three (memG a hw) (memG c hu) (memG b hb) (by simp) (by simp) (by simp)
        · rcases base_b_neighbors hbe with rfl|rfl
          · exact card_three (memG a hw) (memG c hu) (memG d hz) (by simp) (by simp) (by simp)
          · contradiction
      · contradiction
    · obtain ⟨u,hu,hub⟩:=conn_neighbor h.1 hw hv (hvne b)
      rcases base_b_neighbors hub with rfl|rfl
      · rcases h.2 (i,a) with ha|⟨z,hz,hae⟩
        · exact card_three (memG b hw) (memG d hu) (memG a ha) (by simp) (by simp) (by simp)
        · rcases base_a_neighbors hae with rfl|rfl
          · exact card_three (memG b hw) (memG d hu) (memG c hz) (by simp) (by simp) (by simp)
          · contradiction
      · contradiction

theorem base_CD_lower {r:ℕ} (hr:2≤r) {D:Finset (V r)} (h:CD (base r) D):3*r≤D.card:=by
  calc
    3*r = ∑ i:Fin r, (3:ℕ) := by simp [mul_comm]
    _ ≤ ∑ i:Fin r, (group D i).card := Finset.sum_le_sum (fun i _=>group_card_lower hr h i)
    _ = D.card := (Finset.card_eq_sum_card_fiberwise (f:=Prod.fst) (t:=univ) (fun _ _=>Finset.mem_univ _)).symm

end DomCrit

#print axioms DomCrit.member_group_dom
#print axioms DomCrit.group_has_endpoint
#print axioms DomCrit.card_three
#print axioms DomCrit.group_card_lower
#print axioms DomCrit.base_CD_lower
