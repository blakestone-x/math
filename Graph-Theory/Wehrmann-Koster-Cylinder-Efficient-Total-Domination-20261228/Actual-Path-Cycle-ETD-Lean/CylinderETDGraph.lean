import CylinderETD
import Mathlib.Combinatorics.SimpleGraph.Prod
import Mathlib.Combinatorics.SimpleGraph.Circulant

noncomputable section
open scoped BigOperators
namespace CylinderETD
variable {m n : ℕ} [NeZero n]
section ActualGraph

abbrev Site (m n : ℕ) := Fin m × ZMod n

def horizontal (p : Site m n) : Finset (Site m n) :=
  {(p.1,p.2-1),(p.1,p.2+1)}

def north (p : Site m n) : Finset (Site m n) :=
  if hi : 0<p.1.val then {(⟨p.1.val-1,by omega⟩,p.2)} else ∅

def south (p : Site m n) : Finset (Site m n) :=
  if hi : p.1.val+1<m then {(⟨p.1.val+1,hi⟩,p.2)} else ∅

def neighbors (p : Site m n) : Finset (Site m n) :=
  horizontal p ∪ north p ∪ south p

omit [NeZero n] in
theorem horizontal_member (p q : Site m n) :
    q∈horizontal p ↔ q.1=p.1 ∧ (q.2=p.2-1 ∨ q.2=p.2+1) := by
  simp [horizontal,Prod.ext_iff,← and_or_left]

omit [NeZero n] in
theorem north_member (p q : Site m n) :
    q∈north p ↔ q.1.val+1=p.1.val ∧ q.2=p.2 := by
  unfold north
  split_ifs with h
  · simp [Prod.ext_iff,Fin.ext_iff]
    omega
  · simp
    omega

omit [NeZero n] in
theorem south_member (p q : Site m n) :
    q∈south p ↔ p.1.val+1=q.1.val ∧ q.2=p.2 := by
  unfold south
  split_ifs with h
  · simp [Prod.ext_iff,Fin.ext_iff,eq_comm]
  · simp
    omega

omit [NeZero n] in
theorem neighbors_member (p q : Site m n) :
    q∈neighbors p ↔
      (q.1=p.1 ∧ (q.2=p.2-1 ∨ q.2=p.2+1)) ∨
      ((q.1.val+1=p.1.val ∨ p.1.val+1=q.1.val) ∧ q.2=p.2) := by
  simp [neighbors,horizontal_member,north_member,south_member,or_and_right]

omit [NeZero n] in
theorem horizontal_ne (hn : 3≤n) (p : Site m n) :
    (p.1,p.2-1)≠(p.1,p.2+1) := by
  intro h
  have he := congrArg Prod.snd h
  have hz : (2:ZMod n)=0 := by linear_combination -he
  have hd := (ZMod.natCast_eq_zero_iff 2 n).mp hz
  have hle := Nat.le_of_dvd (by decide : 0<2) hd
  omega

omit [NeZero n] in
theorem hori_north_disjoint (p : Site m n) : Disjoint (horizontal p) (north p) := by
  apply Finset.disjoint_left.mpr
  intro q hq1 hq2
  have he := (horizontal_member p q).mp hq1
  have hv := (north_member p q).mp hq2
  have h := congrArg Fin.val he.1
  omega

omit [NeZero n] in
theorem hori_south_disjoint (p : Site m n) : Disjoint (horizontal p) (south p) := by
  apply Finset.disjoint_left.mpr
  intro q hq1 hq2
  have he := (horizontal_member p q).mp hq1
  have hv := (south_member p q).mp hq2
  have h := congrArg Fin.val he.1
  omega

omit [NeZero n] in
theorem north_south_disjoint (p : Site m n) : Disjoint (north p) (south p) := by
  apply Finset.disjoint_left.mpr
  intro q hq1 hq2
  have h1 := (north_member p q).mp hq1
  have h2 := (south_member p q).mp hq2
  omega

def weight (f : ℕ → ZMod n → ℤ) (p : Site m n) : ℤ :=
  f (p.1.val+1) p.2

omit [NeZero n] in
theorem neighbor_sum (hn : 3≤n) (p : Site m n) (f : ℕ → ZMod n → ℤ)
    (h0 : ∀ j, f 0 j=0 ∧ f (m+1) j=0) :
    (∑ q∈neighbors p,weight f q) =
      f p.1.val p.2+f (p.1.val+2) p.2+f (p.1.val+1) (p.2-1)+f (p.1.val+1) (p.2+1) := by
  have hdis := Finset.disjoint_union_left.mpr ⟨hori_south_disjoint p,north_south_disjoint p⟩
  rw [neighbors,Finset.sum_union hdis,Finset.sum_union (hori_north_disjoint p)]
  have hh : (∑ q∈horizontal p,weight f q)=
      f (p.1.val+1) (p.2-1)+f (p.1.val+1) (p.2+1) := by
    rw [horizontal,Finset.sum_pair (horizontal_ne hn p)]
    rfl
  have hN : (∑ q∈north p,weight f q)=f p.1.val p.2 := by
    unfold north
    split_ifs with hp
    · simp [weight,show p.1.val-1+1=p.1.val by omega]
    · have hp0 : p.1.val=0 := by omega
      simp [hp0,(h0 p.2).1]
  have hS : (∑ q∈south p,weight f q)=f (p.1.val+2) p.2 := by
    unfold south
    split_ifs with hp
    · simp [weight,show p.1.val+1+1=p.1.val+2 by omega]
    · have hp0 : p.1.val+2=m+1 := by omega
      simp [hp0,(h0 p.2).2]
  rw [hh,hN,hS]
  ring

def extend (x : Site m n → ℤ) (i : ℕ) (j : ZMod n) : ℤ :=
  if hi : 1 ≤ i ∧ i ≤ m then x (⟨i-1,by omega⟩,j) else 0

omit [NeZero n] in
theorem extend_boundary (x : Site m n → ℤ) (j : ZMod n) :
    extend x 0 j=0 ∧ extend x (m+1) j=0 := by simp [extend]

omit [NeZero n] in
theorem weight_extend (x : Site m n → ℤ) (p : Site m n) :
    weight (extend x) p=x p := by
  unfold weight extend
  rw [dif_pos ⟨by omega,by omega⟩]
  congr 1

def selectedWeight (S : Finset (Site m n)) (p : Site m n) : ℤ :=
  if p∈S then 1 else 0

omit [NeZero n] in
theorem selected_sum (S : Finset (Site m n)) (p : Site m n) :
    (∑ q∈neighbors p,selectedWeight S q)=
      (((neighbors p).filter (fun q => q∈S)).card:ℤ) := by
  simp only [selectedWeight,← Finset.sum_filter,Finset.sum_const,nsmul_eq_mul,mul_one]

def GraphETD (m n : ℕ) (k : ℤ) : Prop :=
  ∃ S : Finset (Site m n), ∀ p : Site m n,
    (((neighbors p).filter (fun q => q∈S)).card:ℤ)=k

theorem pattern_iff_graphETD (hn : 3≤n) (k : ℤ) :
    HasPattern m n k ↔ GraphETD m n k := by
  constructor
  · rintro ⟨f,hf⟩
    let S := Finset.univ.filter (fun p : Site m n => weight f p=1)
    have hs (p : Site m n) : selectedWeight S p=weight f p := by
      have h := hf.1 (p.1.val+1) (by omega) p.2
      rcases h with h|h
      · simp [selectedWeight,S,weight,h]
      · simp [selectedWeight,S,weight,h]
    refine ⟨S,?_⟩
    intro p
    rw [← selected_sum S p]
    simp_rw [hs]
    rw [neighbor_sum hn p f hf.2.1]
    have he := hf.2.2 (p.1.val+1) (by omega) (by omega) p.2
    rw [show p.1.val+1-1=p.1.val by omega,show p.1.val+1+1=p.1.val+2 by omega] at he
    exact he
  · rintro ⟨S,hS⟩
    let f := extend (selectedWeight S)
    have h0 : ∀ j, f 0 j=0 ∧ f (m+1) j=0 := extend_boundary _
    refine ⟨f,?_,h0,?_⟩
    · intro i hi j
      dsimp [f,extend]
      split_ifs with h
      · unfold selectedWeight
        split_ifs <;> simp
      · simp
    · intro i hi hi' j
      let p : Site m n := (⟨i-1,by omega⟩,j)
      have h := neighbor_sum hn p f h0
      have h1 : (∑ q∈neighbors p,weight f q)=k := by
        change (∑ q∈neighbors p,weight (extend (selectedWeight S)) q)=k
        simp_rw [weight_extend]
        rw [selected_sum]
        exact hS p
      rw [h1] at h
      have he : p.1.val+1=i := by dsimp [p]; omega
      have he' : p.1.val+2=i+1 := by dsimp [p]; omega
      rw [he,he'] at h
      change f (i-1) j+f (i+1) j+f i (j-1)+f i (j+1)=k
      exact h.symm

theorem graphETD_complete (hm : 2≤m) (hn : 3≤n) (k : ℤ) (hk : 1≤k) :
    GraphETD m n k ↔
      (m%2=1 ∧ ((k=1 ∧ 4∣n) ∨ k=2)) ∨
      (m%2=0 ∧ (((k=1 ∨ k=2) ∧ m+1∣n) ∨ (m=2 ∧ k=3))) := by
  rw [← pattern_iff_graphETD hn,complete_classification hm hn k hk]

def cycleZmod (n : ℕ) [NeZero n] : SimpleGraph (ZMod n) :=
  (SimpleGraph.cycleGraph n).comap (ZMod.finEquiv n).symm

theorem cycleZmod_adj (hn : 3≤n) (u v : ZMod n) :
    (cycleZmod n).Adj u v ↔ v=u-1 ∨ v=u+1 := by
  obtain ⟨t,ht⟩ := Nat.exists_eq_add_of_le (show 2≤n by omega)
  have hn' : n=t+2 := by omega
  clear ht
  subst n
  change (SimpleGraph.cycleGraph (t+2)).Adj ((ZMod.finEquiv (t+2)).symm u) ((ZMod.finEquiv (t+2)).symm v) ↔ _
  rw [SimpleGraph.cycleGraph_adj]
  have he (a b : Fin (t+2)) : a=b ↔ ZMod.finEquiv (t+2) a=ZMod.finEquiv (t+2) b :=
    (ZMod.finEquiv _).injective.eq_iff.symm
  rw [he,he]
  simp only [map_sub,map_one,RingEquiv.apply_symm_apply]
  constructor
  · rintro (h|h)
    · left
      linear_combination -h
    · right
      linear_combination h
  · rintro (h|h)
    · left
      linear_combination -h
    · right
      linear_combination h

def actualCylinder (m n : ℕ) [NeZero n] : SimpleGraph (Site m n) :=
  (SimpleGraph.pathGraph m).boxProd (cycleZmod n)

theorem actualCylinder_adj (hn : 3≤n) (p q : Site m n) :
    (actualCylinder m n).Adj p q ↔ q∈neighbors p := by
  rw [actualCylinder,SimpleGraph.boxProd_adj,SimpleGraph.pathGraph_adj,cycleZmod_adj hn,neighbors_member]
  aesop

noncomputable instance cylinderDecidableAdj : DecidableRel (actualCylinder m n).Adj := Classical.decRel _

theorem actualCylinder_neighbors (hn : 3≤n) (p : Site m n) :
    (actualCylinder m n).neighborFinset p = neighbors p := by
  ext q
  rw [SimpleGraph.mem_neighborFinset,actualCylinder_adj hn]

theorem actualCylinder_ETD_classification (hm : 2≤m) (hn : 3≤n) (k : ℤ) (hk : 1≤k) :
    (∃ S : Finset (Site m n), ∀ p : Site m n,
      (((actualCylinder m n).neighborFinset p ∩ S).card:ℤ)=k) ↔
      (m%2=1 ∧ ((k=1 ∧ 4∣n) ∨ k=2)) ∨
      (m%2=0 ∧ (((k=1 ∨ k=2) ∧ m+1∣n) ∨ (m=2 ∧ k=3))) := by
  simp_rw [actualCylinder_neighbors hn,← Finset.filter_mem_eq_inter]
  exact graphETD_complete hm hn k hk

end ActualGraph
end CylinderETD

#print axioms CylinderETD.horizontal_member
#print axioms CylinderETD.north_member
#print axioms CylinderETD.south_member
#print axioms CylinderETD.neighbors_member
#print axioms CylinderETD.horizontal_ne
#print axioms CylinderETD.hori_north_disjoint
#print axioms CylinderETD.hori_south_disjoint
#print axioms CylinderETD.north_south_disjoint
#print axioms CylinderETD.neighbor_sum
#print axioms CylinderETD.extend_boundary
#print axioms CylinderETD.weight_extend
#print axioms CylinderETD.selected_sum
#print axioms CylinderETD.pattern_iff_graphETD
#print axioms CylinderETD.graphETD_complete
#print axioms CylinderETD.cycleZmod_adj
#print axioms CylinderETD.actualCylinder_adj
#print axioms CylinderETD.actualCylinder_neighbors
#print axioms CylinderETD.actualCylinder_ETD_classification
