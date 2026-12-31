import Mathlib.Tactic
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.BigOperators
namespace UenoBoundary
open scoped BigOperators
abbrev Boundary := ZMod 5→Fin 4
def full (a:Boundary) : Prop := ∀ c:Fin 4,∃ i:ZMod 5,a i=c
def proper (a:Boundary) : Prop := ∀ i,a i≠a (i+1)
def valid (a b:Boundary) : Prop :=
    ¬full b ∧ ∀ i,b i≠b (i+1)∧b i≠a (i+1)∧(a (i+1)≠b (i-1)→a i≠b i)
instance (a:Boundary) : Decidable (full a) := by unfold full;infer_instance
instance (a:Boundary) : Decidable (proper a) := by unfold proper;infer_instance
instance (a b:Boundary) : Decidable (valid a b) := by unfold valid;infer_instance
def eqCount (a b:Boundary) : ℕ := ∑ i:ZMod 5, if a (i+1)=b (i-1)∧a i=b i then 1 else 0
def neCount (a b:Boundary) : ℕ := ∑ i:ZMod 5, if a (i+1)=b (i-1)∧a i≠b i then 1 else 0
def cost (U V:ℕ) (a b:Boundary) : ℕ :=
    if valid a b then U^(eqCount a b)*V^(neCount a b) else 0
def bound (U V:ℕ) (a:Boundary) : ℕ := ∑ b:Boundary,cost U V a b
def transform (r:ZMod 5) (e:Fin 4≃Fin 4) (a:Boundary) : Boundary := fun i=>e (a (i+r))
def transformEquiv (r:ZMod 5) (e:Fin 4≃Fin 4) : Boundary≃Boundary where
  toFun := transform r e
  invFun := transform (-r) e.symm
  left_inv a := by funext i; simp [transform,add_assoc]
  right_inv a := by funext i; simp [transform,add_assoc]
theorem full_transform (r:ZMod 5) (e:Fin 4≃Fin 4) (a:Boundary) : full (transform r e a)↔full a := by
  constructor
  · intro h c
    obtain ⟨i,hi⟩ := h (e c)
    exact ⟨i+r,e.injective hi⟩
  · intro h c
    obtain ⟨i,hi⟩ := h (e.symm c)
    exact ⟨i-r,by simp [transform,hi]⟩
theorem valid_transform (r:ZMod 5) (e:Fin 4≃Fin 4) (a b:Boundary) :
    valid (transform r e a) (transform r e b)↔valid a b := by
  unfold valid
  rw [full_transform]
  simp only [transform,e.injective.ne_iff]
  constructor
  · rintro ⟨h,h'⟩
    refine ⟨h,?_⟩
    intro i
    have hh := h' (i-r)
    simpa only [sub_add_cancel,show ∀ i:ZMod 5,(i-r+1)+r=i+1 by intro i;ring,
      show ∀ i:ZMod 5,(i-r-1)+r=i-1 by intro i;ring] using hh
  · rintro ⟨h,h'⟩
    refine ⟨h,?_⟩
    intro i
    have hh := h' (i+r)
    simpa only [show ∀ i:ZMod 5,(i+1)+r=(i+r)+1 by intro i;ring,
      show ∀ i:ZMod 5,(i-1)+r=(i+r)-1 by intro i;ring] using hh
def shiftEquiv (r:ZMod 5) : ZMod 5≃ZMod 5 where
  toFun i:=i+r
  invFun i:=i-r
  left_inv i:=add_sub_cancel_right i r
  right_inv i:=sub_add_cancel i r
theorem eqCount_transform (r:ZMod 5) (e:Fin 4≃Fin 4) (a b:Boundary) :
    eqCount (transform r e a) (transform r e b)=eqCount a b := by
  unfold eqCount
  apply Fintype.sum_equiv (shiftEquiv r)
  intro i
  simp [transform,shiftEquiv,show (i+1)+r=(i+r)+1 by ring,show (i-1)+r=(i+r)-1 by ring]
theorem neCount_transform (r:ZMod 5) (e:Fin 4≃Fin 4) (a b:Boundary) :
    neCount (transform r e a) (transform r e b)=neCount a b := by
  unfold neCount
  apply Fintype.sum_equiv (shiftEquiv r)
  intro i
  simp [transform,shiftEquiv,show (i+1)+r=(i+r)+1 by ring,show (i-1)+r=(i+r)-1 by ring]
theorem cost_transform (U V:ℕ) (r:ZMod 5) (e:Fin 4≃Fin 4) (a b:Boundary) :
    cost U V (transform r e a) (transform r e b)=cost U V a b := by
  simp only [cost,valid_transform,eqCount_transform,neCount_transform]
theorem bound_transform (U V:ℕ) (r:ZMod 5) (e:Fin 4≃Fin 4) (a:Boundary) :
    bound U V (transform r e a)=bound U V a := by
  unfold bound
  symm
  apply Fintype.sum_equiv (transformEquiv r e)
  intro b
  exact (cost_transform U V r e a b).symm
def base : Boundary := fun i=> (![0,1,0,2,3]:Fin 5→Fin 4) ⟨i.val,ZMod.val_lt i⟩
theorem repeat_position (a:Boundary) (_hf:full a) (hp:proper a) : ∃ r:ZMod 5,a r=a (r+2) := by
  classical
  have hni : ¬Function.Injective a := by
    intro h
    have hh:=Fintype.card_le_of_injective a h
    norm_num at hh
  obtain ⟨i,j,he,hne⟩ := Function.not_injective_iff.1 hni
  have h1 : j≠i+1 := fun hj=>hp i (hj ▸ he)
  have h2 : i≠j+1 := fun hi=>hp j (hi ▸ he.symm)
  have hpent : ∀ i j:ZMod 5,i≠j→j≠i+1→i≠j+1→j=i+2∨i=j+2 := by decide
  rcases hpent i j hne h1 h2 with h|h
  · exact ⟨i,h ▸ he⟩
  · exact ⟨j,h ▸ he.symm⟩
theorem base_cases : ∀ i:ZMod 5,(i=0∨i=2)∧base i=0∨i=1∧base i=1∨i=3∧base i=2∨i=4∧base i=3 := by decide
theorem base_normalization (a:Boundary) (hf:full a) (hp:proper a) :
    ∃ r:ZMod 5,∃ e:Fin 4≃Fin 4,transform r e base=a := by
  obtain ⟨r,hr⟩ := repeat_position a hf hp
  let p : Fin 4→Fin 4 := ![a r,a (r+1),a (r+3),a (r+4)]
  have hp' : ∀ i:ZMod 5,p (base i)=a (i+r) := by
    intro i
    rcases base_cases i with ⟨h,hb⟩|⟨he,hb⟩|⟨he,hb⟩|⟨he,hb⟩
    · rcases h with rfl|rfl
      · simp [p,hb]
      · rw [hb]
        change a r=a (2+r)
        simpa [add_comm] using hr
    · subst i
      rw [hb]
      change a (r+1)=a (1+r)
      rw [add_comm]
    · subst i
      rw [hb]
      change a (r+3)=a (3+r)
      rw [add_comm]
    · subst i
      rw [hb]
      change a (r+4)=a (4+r)
      rw [add_comm]
  have hsur : Function.Surjective p := by
    intro c
    obtain ⟨i,hi⟩:=hf c
    exact ⟨base (i-r),by rw [hp',sub_add_cancel,hi]⟩
  let e := Equiv.ofBijective p (Finite.surjective_iff_bijective.1 hsur)
  exact ⟨-r,e,by funext i;change p (base (i+(-r)))=a i;rw [hp'];simp [add_assoc]⟩
theorem bound_uniform (U V:ℕ) (a:Boundary) (hf:full a) (hp:proper a) :
    bound U V a=bound U V base := by
  obtain ⟨r,e,he⟩ := base_normalization a hf hp
  rw [←he,bound_transform]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 8000000 in
theorem base_bound9 : bound 170 171 base=1710072162 := by decide
theorem all_bound9 (a:Boundary) (hf:full a) (hp:proper a) : bound 170 171 a=1710072162 := by
  rw [bound_uniform _ _ _ hf hp,base_bound9]
theorem nonfull_total_bound {I:Type*} [Fintype I] (a:I→Boundary)
    (hf:∀ i,full (a i)) (hp:∀ i,proper (a i)) (hc:Fintype.card I≤480) :
    (∑ i,bound 170 171 (a i))≤820834637760 := by
  have h : ∀ i,bound 170 171 (a i)=1710072162 := fun i=>all_bound9 _ (hf i) (hp i)
  simp only [h,Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
  exact Nat.mul_le_mul_right 1710072162 hc
theorem exact111_ratio {F B:ℕ} (hF:24*170*171^4≤F) (hB:B≤820834637760) :
    3*(F+B)<4*F ∧ (17:ℕ)*(F+B)≤21*F := by
  norm_num at hF
  omega
def mkBoundary (v:Fin 5→Fin 4) : Boundary := fun i=>v ⟨i.val,ZMod.val_lt i⟩
def b0 : Boundary := mkBoundary ![0,1,3,0,1]
def b1 : Boundary := mkBoundary ![0,2,1,0,1]
def b2 : Boundary := mkBoundary ![0,3,1,0,1]
def b3 : Boundary := mkBoundary ![3,2,3,0,2]
def b4 : Boundary := mkBoundary ![3,2,3,1,2]
def b5 : Boundary := mkBoundary ![3,2,3,2,1]
def boundaryTypes : Finset Boundary := {b0,b1,b2,b3,b4,b5}
set_option maxRecDepth 100000 in
set_option maxHeartbeats 16000000 in
theorem boundaryTypes_exact : ∀ b:Boundary,valid base b↔b∈boundaryTypes := by decide
theorem boundaryTypes_counts :
    eqCount base b0=2∧neCount base b0=2∧
    eqCount base b1=1∧neCount base b1=3∧
    eqCount base b2=1∧neCount base b2=2∧
    eqCount base b3=0∧neCount base b3=3∧
    eqCount base b4=0∧neCount base b4=2∧
    eqCount base b5=1∧neCount base b5=2 := by decide
theorem base_bound_formula (U V:ℕ) :
    bound U V base=U^2*V^2+U*V^3+2*U*V^2+V^3+V^2 := by
  have he : (Finset.univ.filter (valid base))=boundaryTypes := by ext b;simp [boundaryTypes_exact]
  unfold bound cost
  rw [←Finset.sum_filter,he]
  unfold boundaryTypes
  rw [Finset.sum_insert (by decide),Finset.sum_insert (by decide),Finset.sum_insert (by decide),
     Finset.sum_insert (by decide),Finset.sum_insert (by decide),Finset.sum_singleton]
  rcases boundaryTypes_counts with ⟨h0,h0',h1,h1',h2,h2',h3,h3',h4,h4',h5,h5'⟩
  rw [h0,h0',h1,h1',h2,h2',h3,h3',h4,h4',h5,h5']
  ring
theorem uniform_bound_formula (U V:ℕ) (a:Boundary) (hf:full a) (hp:proper a) :
    bound U V a=U^2*V^2+U*V^3+2*U*V^2+V^3+V^2 := by rw [bound_uniform U V a hf hp,base_bound_formula]
end UenoBoundary

#print axioms UenoBoundary.full_transform
#print axioms UenoBoundary.valid_transform
#print axioms UenoBoundary.eqCount_transform
#print axioms UenoBoundary.neCount_transform
#print axioms UenoBoundary.cost_transform
#print axioms UenoBoundary.bound_transform
#print axioms UenoBoundary.repeat_position
#print axioms UenoBoundary.base_cases
#print axioms UenoBoundary.base_normalization
#print axioms UenoBoundary.bound_uniform
#print axioms UenoBoundary.base_bound9
#print axioms UenoBoundary.all_bound9
#print axioms UenoBoundary.nonfull_total_bound
#print axioms UenoBoundary.exact111_ratio
#print axioms UenoBoundary.boundaryTypes_exact
#print axioms UenoBoundary.boundaryTypes_counts
#print axioms UenoBoundary.base_bound_formula
#print axioms UenoBoundary.uniform_bound_formula
