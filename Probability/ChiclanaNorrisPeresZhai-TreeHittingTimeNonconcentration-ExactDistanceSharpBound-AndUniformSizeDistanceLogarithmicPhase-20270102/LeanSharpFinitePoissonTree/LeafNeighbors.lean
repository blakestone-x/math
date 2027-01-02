import LeafSpine
noncomputable section
open scoped BigOperators
namespace TreeHit
open SimpleGraph
open Finset
variable {n : Nat} {b : Fin n→Nat}

def spineVertex (j : Nat) (hj:j≤n) : LeafSpineVertex n b := Sum.inl ⟨j,by omega⟩

def privateVertex (j : Fin n) (t : Fin (b j)) : LeafSpineVertex n b := Sum.inr ⟨j,t⟩

noncomputable instance leafSpineDecidableAdj (n : Nat) (b : Fin n→Nat) : DecidableRel (leafSpineGraph n b).Adj := Classical.decRel _

noncomputable def leafWeight (n : Nat) (b : Fin n→Nat) :=
  graphWeight (leafSpineGraph n b)

theorem leafWeight_spine_spine (i j : Fin (n+1)) :
    leafWeight n b (Sum.inl i) (Sum.inl j)=if i.val+1=j.val ∨ j.val+1=i.val then 1 else 0 := by simp [leafWeight,graphWeight,leafSpineGraph,leafSpineAdj]

theorem leafWeight_spine_leaf (i : Fin (n+1)) (j : Fin n) (t : Fin (b j)) :
    leafWeight n b (Sum.inl i) (privateVertex j t)=if i.val=j.val+1 then 1 else 0 := by simp [leafWeight,graphWeight,leafSpineGraph,leafSpineAdj,privateVertex]

theorem leafWeight_leaf_spine (j : Fin n) (t : Fin (b j)) (i : Fin (n+1)) :
    leafWeight n b (privateVertex j t) (Sum.inl i)=if i.val=j.val+1 then 1 else 0 := by simp [leafWeight,graphWeight,leafSpineGraph,leafSpineAdj,privateVertex]

theorem leafWeight_leaf_leaf (j j' : Fin n) (t : Fin (b j)) (t' : Fin (b j')) :
    leafWeight n b (privateVertex j t) (privateVertex j' t')=0 := by simp [leafWeight,graphWeight,leafSpineGraph,leafSpineAdj,privateVertex]

theorem sum_neighbors_leaf (j : Fin n) (t : Fin (b j)) (f : LeafSpineVertex n b→ℝ) :
    (∑ v,leafWeight n b (privateVertex j t) v*f v)=f (spineVertex (j.val+1) (by omega)) := by
  classical
  rw [Fintype.sum_sum_type]
  have h0 : (∑ v : Σ j:Fin n,Fin (b j),leafWeight n b (privateVertex j t) (Sum.inr v)*f (Sum.inr v))=0 := by
    apply Finset.sum_eq_zero
    rintro ⟨j',t'⟩ _
    rw [show Sum.inr ⟨j',t'⟩=privateVertex j' t' by rfl,leafWeight_leaf_leaf,zero_mul]
  rw [h0,add_zero]
  have he (v : Fin (n+1)) : leafWeight n b (privateVertex j t) (Sum.inl v)*f (Sum.inl v)=
      if v=(⟨j.val+1,by omega⟩:Fin (n+1)) then f (spineVertex (j.val+1) (by omega)) else 0 := by
    rw [leafWeight_leaf_spine]
    by_cases hv:v.val=j.val+1
    · have hh : v=(⟨j.val+1,by omega⟩:Fin (n+1)) := Fin.ext hv
      simp [hh,spineVertex]
    · have hh : v≠(⟨j.val+1,by omega⟩:Fin (n+1)) := fun h=>hv (congrArg Fin.val h)
      simp [hv,hh]
  simp_rw [he]
  simp

theorem sum_neighbors_spine (j : Fin n) (f : LeafSpineVertex n b→ℝ) :
    (∑ v,leafWeight n b (spineVertex (j.val+1) (by omega)) v*f v)=
      f (spineVertex j.val (by omega))+
      (if hj:j.val+1<n then f (spineVertex (j.val+2) (by omega)) else 0)+
      ∑ t:Fin (b j),f (privateVertex j t) := by
  classical
  rw [Fintype.sum_sum_type]
  have hleaf : (∑ v : Σ j':Fin n,Fin (b j'),leafWeight n b (spineVertex (j.val+1) (by omega)) (Sum.inr v)*f (Sum.inr v))=
      ∑ t:Fin (b j),f (privateVertex j t) := by
    rw [Fintype.sum_sigma]
    have he (j' : Fin n) :
        (∑ t : Fin (b j'),leafWeight n b (spineVertex (j.val+1) (by omega)) (Sum.inr ⟨j',t⟩)*f (Sum.inr ⟨j',t⟩))=
          if j'=j then (∑ t:Fin (b j),f (privateVertex j t)) else 0 := by
      by_cases hh:j'=j
      · subst j'
        change (∑ t:Fin (b j),leafWeight n b (Sum.inl (⟨j.val+1,by omega⟩:Fin (n+1))) (privateVertex j t)*f (privateVertex j t)) = _
        simp [leafWeight_spine_leaf]
      · have hne : j.val≠j'.val := fun h=>hh (Fin.ext h.symm)
        change (∑ t:Fin (b j'),leafWeight n b (Sum.inl (⟨j.val+1,by omega⟩:Fin (n+1))) (privateVertex j' t)*f (privateVertex j' t)) = _
        simp [leafWeight_spine_leaf,hne,hh]
    simp_rw [he]
    simp
  rw [hleaf]
  congr 1
  have hback (i : Fin (n+1)) :
      leafWeight n b (spineVertex (j.val+1) (by omega)) (Sum.inl i)*f (Sum.inl i)=
      (if i.val=j.val then f (spineVertex j.val (by omega)) else 0)+(if i.val=j.val+2 then f (Sum.inl i) else 0) := by
    rw [show spineVertex (j.val+1) (by omega)=Sum.inl (⟨j.val+1,by omega⟩:Fin (n+1)) by rfl,leafWeight_spine_spine]
    by_cases h1:i.val=j.val <;> by_cases h2:i.val=j.val+2
    · omega
    · have he : i=(⟨j.val,by omega⟩:Fin (n+1)) := Fin.ext h1
      simp [he,spineVertex]
    · simp [h2]
    · have hn : ¬(j.val+1+1=i.val ∨ i.val+1=j.val+1) := by omega
      rw [if_neg hn,if_neg h1,if_neg h2,zero_mul,add_zero]
  simp_rw [hback,Finset.sum_add_distrib]
  have hleft : (∑ i:Fin (n+1),if i.val=j.val then f (spineVertex j.val (by omega)) else 0)=
      f (spineVertex j.val (by omega)) := by
    have he (i:Fin (n+1)) : i.val=j.val↔i=(⟨j.val,by omega⟩:Fin (n+1)) := ⟨fun h=>Fin.ext h,congrArg Fin.val⟩
    simp_rw [he]; simp
  rw [hleft]
  congr 1
  split
  · rename_i hj
    let jj : Fin (n+1):=⟨j.val+2,by omega⟩
    have he (i:Fin (n+1)) : i.val=j.val+2↔i=jj := ⟨fun h=>Fin.ext h,congrArg Fin.val⟩
    simp_rw [he]; simp [spineVertex,jj]
  · rename_i hj
    apply Finset.sum_eq_zero
    intro i _
    have hne : i.val≠j.val+2 := by omega
    simp [hne]

end TreeHit

#print axioms TreeHit.spineVertex
#print axioms TreeHit.privateVertex
#print axioms TreeHit.leafSpineDecidableAdj
#print axioms TreeHit.leafWeight
#print axioms TreeHit.leafWeight_spine_spine
#print axioms TreeHit.leafWeight_spine_leaf
#print axioms TreeHit.leafWeight_leaf_spine
#print axioms TreeHit.leafWeight_leaf_leaf
#print axioms TreeHit.sum_neighbors_leaf
#print axioms TreeHit.sum_neighbors_spine
