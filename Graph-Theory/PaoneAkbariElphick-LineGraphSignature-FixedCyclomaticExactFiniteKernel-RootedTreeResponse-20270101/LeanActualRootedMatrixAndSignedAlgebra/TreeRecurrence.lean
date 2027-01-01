import Parity
namespace Paone
mutual
inductive RootedTree where
  | node : Forest → RootedTree
inductive Forest where
  | nil : Forest
  | cons : RootedTree → Forest → Forest
end
structure Response where
  sig : ℤ
  rho : ℚ
structure ChildResponse where
  count : ℕ
  sig : ℤ
  rho : ℚ
def pivot (f:ChildResponse) : ℚ := (f.count:ℚ)-1-f.rho
def signRat (a:ℚ) : ℤ := if 0<a then 1 else if a<0 then -1 else 0
def combine (f:ChildResponse) : Response :=
  ⟨f.sig+signRat (pivot f),(pivot f)⁻¹⟩
def appendResponse (t:Response) (f:ChildResponse) : ChildResponse :=
  ⟨f.count+1,t.sig+f.sig,t.rho+f.rho⟩
mutual
def treeResponse : RootedTree→Response
  | .node f=>combine (forestResponse f)
def forestResponse : Forest→ChildResponse
  | .nil=>⟨0,0,0⟩
  | .cons t f=>appendResponse (treeResponse t) (forestResponse f)
end
def TreeGood (t:Response) : Prop :=
  HasParity t.rho 1 ∧ t.sig≤0 ∧ (t.sig=0→t.rho=1) ∧
    (t.sig= -1→t.rho<0→t.rho= -1)
def ForestGood (f:ChildResponse) : Prop :=
  HasParity f.rho (f.count:ZMod 2) ∧ f.sig≤0 ∧ (f.sig=0→f.rho=f.count) ∧
    (f.sig= -1→f.rho<(f.count:ℚ)-1→f.rho=(f.count:ℚ)-2)
theorem append_good (t:Response) (f:ChildResponse) (ht:TreeGood t) (hf:ForestGood f) :
    ForestGood (appendResponse t f) := by
  obtain ⟨hpt,hst,hzt,hmt⟩:=ht
  obtain ⟨hpf,hsf,hzf,hmf⟩:=hf
  refine ⟨?_,?_,?_,?_⟩
  · have hh:=parity_add hpt hpf
    simpa [appendResponse,add_comm] using hh
  · simp only [appendResponse]
    omega
  · intro hh
    simp only [appendResponse] at hh ⊢
    rw [hzt (by omega),hzf (by omega)]
    push_cast
    ring
  · intro hh hneg
    simp only [appendResponse] at hh hneg ⊢
    push_cast at hneg ⊢
    by_cases hz:t.sig=0
    · have hf':f.sig= -1:=by omega
      rw [hzt hz] at hneg ⊢
      have hfr:=hmf hf' (by linarith)
      rw [hfr]
      ring
    · have ht':t.sig= -1:=by omega
      have hf':f.sig=0:=by omega
      rw [hzf hf'] at hneg ⊢
      rw [hmt ht' (by linarith)]
      ring
theorem combine_good (f:ChildResponse) (hf:ForestGood f) : TreeGood (combine f) := by
  have hp:HasParity (pivot f) 1:=parity_pivot f.count f.rho hf.1
  have hpne: pivot f≠0:=parity_one_nonzero hp
  obtain ⟨hpf,hsf,hzf,hmf⟩:=hf
  refine ⟨parity_one_inv hp,?_,?_,?_⟩
  · simp only [combine,signRat]
    split
    · have hn:f.sig≠0:=by
        intro he
        have hr:=hzf he
        have hf':pivot f= -1:=by simp [pivot,hr]
        linarith
      omega
    · split <;> omega
  · intro hh
    simp only [combine,signRat] at hh ⊢
    split at hh
    · have hf':f.sig= -1:=by omega
      have hn:f.rho<(f.count:ℚ)-1:=by unfold pivot at *; linarith
      have hr:=hmf hf' hn
      rw [show pivot f=1 by unfold pivot; rw [hr]; ring]
      norm_num
    · split at hh
      · omega
      · exfalso
        apply hpne
        linarith
  · intro hh hn
    simp only [combine] at hh hn ⊢
    have hneg: pivot f<0:=inv_lt_zero'.mp hn
    rw [signRat,if_neg (by linarith : ¬0<pivot f),if_pos hneg] at hh
    have hf':f.sig=0:=by omega
    have hr:=hzf hf'
    rw [show pivot f= -1 by simp [pivot,hr]]
    norm_num
mutual
theorem all_tree_good (t:RootedTree) : TreeGood (treeResponse t) := by
  cases t with
  | node f=>exact combine_good _ (all_forest_good f)
theorem all_forest_good (f:Forest) : ForestGood (forestResponse f) := by
  cases f with
  | nil=>
    change ForestGood ⟨0,0,0⟩
    exact ⟨parity_int 0,by norm_num,by norm_num,by norm_num⟩
  | cons t f=>exact append_good _ _ (all_tree_good t) (all_forest_good f)
end
theorem root_pivot_nonzero (f:Forest) : pivot (forestResponse f)≠0 :=
  parity_one_nonzero (parity_pivot _ _ (all_forest_good f).1)
theorem rooted_response_theorem (t:RootedTree) :
    HasParity (treeResponse t).rho 1 ∧ (treeResponse t).sig≤0 ∧
    ((treeResponse t).sig=0→(treeResponse t).rho=1) ∧
    ((treeResponse t).sig= -1→(treeResponse t).rho<0→(treeResponse t).rho= -1) :=
  all_tree_good t
theorem singleton_response : treeResponse (.node .nil)=⟨-1,-1⟩ := by
  norm_num [treeResponse,forestResponse,combine,pivot,signRat]
end Paone

#print axioms Paone.RootedTree
#print axioms Paone.Forest
#print axioms Paone.Response
#print axioms Paone.ChildResponse
#print axioms Paone.pivot
#print axioms Paone.signRat
#print axioms Paone.combine
#print axioms Paone.appendResponse
#print axioms Paone.treeResponse
#print axioms Paone.forestResponse
#print axioms Paone.TreeGood
#print axioms Paone.ForestGood
#print axioms Paone.append_good
#print axioms Paone.combine_good
#print axioms Paone.all_tree_good
#print axioms Paone.all_forest_good
#print axioms Paone.root_pivot_nonzero
#print axioms Paone.rooted_response_theorem
#print axioms Paone.singleton_response
