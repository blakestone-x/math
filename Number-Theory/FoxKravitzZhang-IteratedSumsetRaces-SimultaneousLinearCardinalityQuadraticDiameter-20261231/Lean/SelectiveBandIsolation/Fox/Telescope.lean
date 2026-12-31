import Fox.Isolation
namespace Fox
open scoped BigOperators Pointwise

def gamma (m : ℕ → ℤ) (i : ℕ) := m (i+1)-2*m (i+2)+m (i+3)
def weighted (m : ℕ → ℤ) (N h : ℕ) :=
  ∑ i∈Finset.range N, ((i+2-h:ℕ):ℤ)*gamma m i

theorem weighted_telescope (m : ℕ → ℤ) (N h : ℕ) (hh : 0<h) (hN : h≤N+1) :
    weighted m N h=m h-((N+2-h:ℕ):ℤ)*m (N+1)+((N+1-h:ℕ):ℤ)*m (N+2) := by
  induction N with
  | zero =>
    have he : h=1 := by omega
    subst h
    simp [weighted]
  | succ N ih =>
    by_cases h1 : h≤N+1
    · rw [weighted,Finset.sum_range_succ,←weighted,ih h1]
      have he1 : N+1+2-h=(N+2-h)+1 := by omega
      have he2 : N+1+1-h=N+2-h := by omega
      have he3 : N+2-h=(N+1-h)+1 := by omega
      rw [he1,he2,he3]
      push_cast
      unfold gamma
      ring
    · have he : h=N+2 := by omega
      subst h
      have hz : weighted m (N+1) (N+2)=0 := by
        apply Finset.sum_eq_zero
        intro i hi
        have hi' := Finset.mem_range.mp hi
        have he : i+2-(N+2)=0 := by omega
        simp [he]
      rw [hz]
      have he1 : N+1+2-(N+2)=1 := by omega
      have he2 : N+1+1-(N+2)=0 := by omega
      rw [he1,he2]
      simp

theorem weighted_zero (m : ℕ → ℤ) (N : ℕ) :
    weighted m N 0=2*weighted m N 1-weighted m N 2 := by
  unfold weighted
  rw [Finset.mul_sum,←Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro i hi
  have h1 : i+2-1=i+1 := by omega
  have h2 : i+2-2=i := by omega
  rw [Nat.sub_zero,h1,h2]
  push_cast
  ring

def mass (m : ℕ → ℤ) (H : ℕ) := ∑ i∈Finset.range H,(m (i+1)).natAbs

theorem shifted_mass (m : ℕ → ℤ) (H : ℕ) (hm : ∀ h>H,m h=0) :
    (∑ i∈Finset.range H,(m (i+2)).natAbs)≤mass m H ∧
    (∑ i∈Finset.range H,(m (i+3)).natAbs)≤mass m H := by
  let f := fun i : ℕ => (m (i+1)).natAbs
  have hz1 : f H=0 := by simp [f,hm (H+1) (by omega)]
  have hz2 : f (H+1)=0 := by simp [f,hm (H+2) (by omega)]
  have hA : ∑ i∈Finset.range (H+1),f i = mass m H := by rw [Finset.sum_range_succ,hz1,Nat.add_zero]; rfl
  have hB : ∑ i∈Finset.range (H+2),f i = mass m H := by rw [Finset.sum_range_succ,hz2,Nat.add_zero,hA]
  have hC := Finset.sum_range_succ' f H
  have hD := Finset.sum_range_succ' f (H+1)
  have hE := Finset.sum_range_succ' (fun i => f (i+1)) H
  change (∑ i∈Finset.range H,f (i+1))≤mass m H ∧ (∑ i∈Finset.range H,f (i+1+1))≤mass m H
  rw [hA] at hC
  rw [hB] at hD
  rw [hE] at hD
  omega

theorem gamma_mass (m : ℕ → ℤ) (H : ℕ) (hm : ∀ h>H,m h=0) :
    (∑ i∈Finset.range H,(gamma m i).natAbs)≤4*mass m H := by
  have hg (i : ℕ) : (gamma m i).natAbs ≤ (m (i+1)).natAbs + 2*(m (i+2)).natAbs +(m (i+3)).natAbs := by
    unfold gamma
    have h1 := Int.natAbs_add_le (m (i+1)-2*m (i+2)) (m (i+3))
    have h2 := Int.natAbs_sub_le (m (i+1)) (2*m (i+2))
    rw [Int.natAbs_mul] at h2
    norm_num at h2
    omega
  have hsum := Finset.sum_le_sum (s := Finset.range H) (fun i _ => hg i)
  rw [Finset.sum_add_distrib,Finset.sum_add_distrib,←Finset.mul_sum] at hsum
  obtain ⟨h1,h2⟩ := shifted_mass m H hm
  change _≤mass m H+2*(∑ i∈Finset.range H,(m (i+2)).natAbs)+(∑ i∈Finset.range H,(m (i+3)).natAbs) at hsum
  omega

def gapList (a : ℕ → ℕ) (N : ℕ) : List ℕ :=
  (List.range N).flatMap (fun i => List.replicate (a i) (i+2))

theorem gapList_map_sum (a : ℕ → ℕ) (N : ℕ) (f : ℕ → ℕ) :
    ((gapList a N).map f).sum=∑ i∈Finset.range N,a i*f (i+2) := by
  induction N with
  | zero => simp [gapList]
  | succ N ih =>
    rw [gapList,List.range_succ,List.flatMap_append,List.map_append,List.sum_append]
    rw [←gapList,ih,Finset.sum_range_succ]
    simp [List.map_replicate,List.sum_replicate]

theorem gapList_length (a : ℕ → ℕ) (N : ℕ) :
    (gapList a N).length=∑ i∈Finset.range N,a i := by
  induction N with
  | zero => simp [gapList]
  | succ N ih =>
    rw [gapList,List.range_succ,List.flatMap_append,List.length_append,←gapList,ih,Finset.sum_range_succ]
    simp

theorem gapList_bound (a : ℕ → ℕ) (N d : ℕ) (hd : d∈gapList a N) : d≤N+1 := by
  obtain ⟨i,hi,hd'⟩ := List.mem_flatMap.mp hd
  have hi' := List.mem_range.mp hi
  have he := (List.mem_replicate.mp hd').2
  omega

theorem gapList_sum (a : ℕ → ℕ) (N : ℕ) :
    (gapList a N).sum=∑ i∈Finset.range N,a i*(i+2) := by
  simpa using gapList_map_sum a N id

def alpha (m : ℕ → ℤ) (i : ℕ) := (-gamma m i).toNat
def beta (m : ℕ → ℤ) (i : ℕ) := (gamma m i).toNat

theorem beta_sub_alpha (m : ℕ → ℤ) (i : ℕ) :
    (beta m i : ℤ)-alpha m i=gamma m i := Int.toNat_sub_toNat_neg _
theorem alpha_beta_total (m : ℕ → ℤ) (H : ℕ) (hm : ∀ h>H,m h=0) :
    (gapList (alpha m) H).length+(gapList (beta m) H).length≤4*mass m H := by
  rw [gapList_length,gapList_length,←Finset.sum_add_distrib]
  have he : (∑ i∈Finset.range H,(alpha m i+beta m i))=∑ i∈Finset.range H,(gamma m i).natAbs := by
    apply Finset.sum_congr rfl
    intro i hi
    unfold alpha beta
    rw [add_comm,Int.toNat_add_toNat_neg_eq_natAbs]
  rw [he]
  exact gamma_mass m H hm

theorem gapList_sum_le (a : ℕ → ℕ) (H : ℕ) :
    (gapList a H).sum≤(H+1)*(gapList a H).length := by
  rw [gapList_sum,gapList_length,Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i hi
  have hi' := Finset.mem_range.mp hi
  exact Nat.mul_le_mul_left (a i) (by omega) |>.trans_eq (Nat.mul_comm _ _)

theorem gapList_deficit_diff (m : ℕ → ℤ) (H h : ℕ) :
    (((gapList (beta m) H).map (fun d=>d-h)).sum : ℤ)-
      ((gapList (alpha m) H).map (fun d=>d-h)).sum=weighted m H h := by
  rw [gapList_map_sum,gapList_map_sum]
  push_cast
  rw [←Finset.sum_sub_distrib]
  unfold weighted
  apply Finset.sum_congr rfl
  intro i hi
  rw [←beta_sub_alpha]
  ring

theorem gapList_diameter_diff (m : ℕ → ℤ) (H : ℕ) (hH : 0<H) (hm : ∀ h>H,m h=0) :
    ((gapList (beta m) H).sum : ℤ)-(gapList (alpha m) H).sum=2*m 1-m 2 := by
  have ha := gapList_deficit_diff m H 0
  simp only [Nat.sub_zero,List.map_id'] at ha
  rw [ha,weighted_zero,weighted_telescope m H 1 (by omega) (by omega),
    weighted_telescope m H 2 (by omega) (by omega)]
  simp [hm _ (by omega : H<H+1), hm _ (by omega : H<H+2)]


#print axioms Fox.weighted_telescope
#print axioms Fox.weighted_zero
#print axioms Fox.shifted_mass
#print axioms Fox.gamma_mass
#print axioms Fox.gapList_map_sum
#print axioms Fox.gapList_length
#print axioms Fox.gapList_bound
#print axioms Fox.gapList_sum
#print axioms Fox.beta_sub_alpha
#print axioms Fox.alpha_beta_total
#print axioms Fox.gapList_sum_le
#print axioms Fox.gapList_deficit_diff
#print axioms Fox.gapList_diameter_diff

end Fox
