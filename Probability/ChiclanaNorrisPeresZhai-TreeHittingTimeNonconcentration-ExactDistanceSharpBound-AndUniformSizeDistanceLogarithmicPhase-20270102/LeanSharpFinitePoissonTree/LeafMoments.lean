import LeafNeighbors
noncomputable section
open scoped BigOperators
namespace TreeHit
open SimpleGraph
open Finset

def spineH (n k j : Nat) : ℝ := ∑ i∈Finset.range j,(2*(sharpSize n k i:ℝ)-1)

theorem spineH_step (n k j : Nat) :
    spineH n k (j+1)=spineH n k j+2*(sharpSize n k j:ℝ)-1 := by
  unfold spineH
  rw [Finset.sum_range_succ]
  ring

abbrev leafProfile (n k : Nat) (j : Fin n) : Nat := sharpLeaves n k j.val

def sharpH (n k : Nat) : LeafSpineVertex n (leafProfile n k)→ℝ
  | Sum.inl j=>spineH n k j.val
  | Sum.inr j=>spineH n k (j.1.val+1)+1

def sharpG (n k : Nat) (v : LeafSpineVertex n (leafProfile n k)) : ℝ := level v

theorem lap_eq_deg_sub (w : V→V→ℝ) [Fintype V] (f : V→ℝ) (a : V) :
    lap w f a=f a*deg w a-∑ v,w a v*f v := by
  unfold lap deg
  simp_rw [mul_sub,Finset.sum_sub_distrib]
  rw [← Finset.sum_mul]
  ring

theorem sharp_leaf_deg (n k : Nat) (j : Fin n) (t : Fin (leafProfile n k j)) :
    deg (leafWeight n (leafProfile n k)) (privateVertex j t)=1 := by
  simpa [deg] using sum_neighbors_leaf (b:=leafProfile n k) j t (fun _=> (1:ℝ))

theorem sharp_spine_deg (n k : Nat) (j : Fin n) :
    deg (leafWeight n (leafProfile n k)) (spineVertex (j.val+1) (by omega))=
      1+(if j.val+1<n then 1 else 0)+(sharpLeaves n k j.val:ℝ) := by
  simpa [deg,leafProfile] using sum_neighbors_spine (b:=leafProfile n k) j (fun _=>(1:ℝ))

theorem sharpH_leaf_poisson (n k : Nat) (j : Fin n) (t : Fin (leafProfile n k j)) :
    lap (leafWeight n (leafProfile n k)) (sharpH n k) (privateVertex j t)=
      deg (leafWeight n (leafProfile n k)) (privateVertex j t) := by
  rw [lap_eq_deg_sub,sharp_leaf_deg,sum_neighbors_leaf]
  simp [sharpH,spineVertex,privateVertex]

theorem sharpG_leaf_poisson (n k : Nat) (j : Fin n) (t : Fin (leafProfile n k j)) :
    lap (leafWeight n (leafProfile n k)) (sharpG n k) (privateVertex j t)=0 := by
  rw [lap_eq_deg_sub,sharp_leaf_deg,sum_neighbors_leaf]
  simp [sharpG,level,spineVertex,privateVertex]

theorem sharpH_spine_poisson (n k : Nat) (hk:0<k) (j : Fin n) :
    lap (leafWeight n (leafProfile n k)) (sharpH n k) (spineVertex (j.val+1) (by omega))=
      deg (leafWeight n (leafProfile n k)) (spineVertex (j.val+1) (by omega)) := by
  rw [lap_eq_deg_sub,sharp_spine_deg,sum_neighbors_spine]
  have hB : (sharpLeaves n k j.val:ℝ)+(sharpSize n k (j.val+1):ℝ)+1=sharpSize n k j.val := by
    exact_mod_cast sharpLeaves_identity n k j.val hk j.isLt
  by_cases hj:j.val+1<n
  · simp [sharpH,spineVertex,privateVertex,hj,leafProfile,nsmul_eq_mul]
    rw [spineH_step n k (j.val+1),spineH_step n k j.val]
    nlinarith
  · have hz : sharpSize n k (j.val+1)=0 := by simp [sharpSize,hj]
    simp [sharpH,spineVertex,privateVertex,hj,leafProfile,nsmul_eq_mul]
    rw [spineH_step n k j.val]
    rw [hz,Nat.cast_zero] at hB
    nlinarith

theorem sharpG_spine_poisson (n k : Nat) (j : Fin n) :
    lap (leafWeight n (leafProfile n k)) (sharpG n k) (spineVertex (j.val+1) (by omega))=
      if j.val+1=n then 1 else 0 := by
  rw [lap_eq_deg_sub,sharp_spine_deg,sum_neighbors_spine]
  by_cases hj:j.val+1<n
  · have hne:j.val+1≠n := by omega
    simp [sharpG,level,spineVertex,privateVertex,hj,hne,leafProfile,nsmul_eq_mul,Nat.cast_add]
    ring
  · have he:j.val+1=n := by omega
    simp [sharpG,level,spineVertex,privateVertex,he,leafProfile,nsmul_eq_mul]
    have he' : (j.val:ℝ)+1=n := by exact_mod_cast he
    nlinarith

theorem sharpH_boundary (n k : Nat) : sharpH n k (spineVertex 0 (by omega))=0 := by
  simp [sharpH,spineVertex,spineH]

theorem sharpG_boundary (n k : Nat) : sharpG n k (spineVertex 0 (by omega))=0 := by simp [sharpG,spineVertex,level]

theorem sharpH_mean (n k : Nat) : sharpH n k (spineVertex n le_rfl)=sharpMean n k := rfl

theorem sharpG_nonneg (n k : Nat) (a : LeafSpineVertex n (leafProfile n k)) : 0≤sharpG n k a := by unfold sharpG; positivity

end TreeHit

#print axioms TreeHit.spineH
#print axioms TreeHit.spineH_step
#print axioms TreeHit.leafProfile
#print axioms TreeHit.sharpH
#print axioms TreeHit.sharpG
#print axioms TreeHit.lap_eq_deg_sub
#print axioms TreeHit.sharp_leaf_deg
#print axioms TreeHit.sharp_spine_deg
#print axioms TreeHit.sharpH_leaf_poisson
#print axioms TreeHit.sharpG_leaf_poisson
#print axioms TreeHit.sharpH_spine_poisson
#print axioms TreeHit.sharpG_spine_poisson
#print axioms TreeHit.sharpH_boundary
#print axioms TreeHit.sharpG_boundary
#print axioms TreeHit.sharpH_mean
#print axioms TreeHit.sharpG_nonneg
