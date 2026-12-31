import Kakeya.Weighted
open scoped BigOperators
namespace Kakeya
universe u
variable (F : Type u) [Field F] [Fintype F] [DecidableEq F]

def firstWeight (f : F→F) (s x : F) : ℚ := 1/(fibreSize F f s x:ℚ)

theorem firstWeight_bounds (f : F→F) (s x : F) : 0≤firstWeight F f s x ∧ firstWeight F f s x≤1 := by
  have h : (1:ℚ)≤fibreSize F f s x := by exact_mod_cast (fibreSize_pos F f s x)
  unfold firstWeight
  exact ⟨div_nonneg zero_le_one (by linarith),(div_le_iff₀ (by linarith)).mpr (by linarith)⟩

theorem fibre_weight_eq (f : F→F) (s z : F) (hz : z∈lineImage F f s) :
    ∑ x∈fibre F f s z, firstWeight F f s x=1 := by
  have hp : (0:ℚ)<(fibre F f s z).card := by exact_mod_cast fibre_pos_of_mem F f s z hz
  calc _=∑ _x∈fibre F f s z, (1:ℚ)/(fibre F f s z).card := by
        apply Finset.sum_congr rfl
        intro x hx
        rw [firstWeight,fibreSize,(Finset.mem_filter.mp hx).2]
    _=_:=by simp [hp.ne']

theorem firstWeight_sum_slice (f : F→F) (s : F) :
    ∑ x : F, firstWeight F f s x=(M F f s:ℚ) := by
  rw [←Finset.sum_fiberwise_of_maps_to (s:=Finset.univ) (t:=lineImage F f s) (g:=line F f s)
    (fun x _=>Finset.mem_image.mpr ⟨x,Finset.mem_univ _,rfl⟩) (firstWeight F f s)]
  calc _=∑ z∈lineImage F f s,(1:ℚ) := Finset.sum_congr rfl (fun z hz=>fibre_weight_eq F f s z hz)
    _=_:=by simp [M]

theorem firstWeight_sum (f : F→F) (hodd : Fintype.card F%2=1) :
    ∑ s : F,∑ x : F,firstWeight F f s x=(Fintype.card F:ℚ)*(b F:ℚ)+∑ s : F,E F f s := by
  simp_rw [firstWeight_sum_slice,M_identity]
  rw [Finset.sum_add_distrib,Finset.sum_sub_distrib,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,P_total,b_formula F hodd]
  ring

theorem loss_scalar (r : ℕ) (hr : 0<r) :
    (r:ℚ)*max 0 (1/2-(1:ℚ)/(r:ℚ))≤(((r:ℚ)-1)*((r:ℚ)-2)/2)/2 := by
  have hrq : (0:ℚ)<r := by exact_mod_cast hr
  by_cases h : r≤2
  · have hh : (r:ℚ)≤2 := by exact_mod_cast h
    have h2 : (1/2:ℚ)≤1/(r:ℚ) := (le_div_iff₀ hrq).mpr (by linarith)
    rw [max_eq_left (by linarith)]
    have he : r=1 ∨ r=2 := by omega
    rcases he with he|he <;> simp [he]
  · have hh : (3:ℚ)≤r := by exact_mod_cast (show 3≤r by omega)
    have h2 : (1:ℚ)/(r:ℚ)≤1/2 := (div_le_iff₀ hrq).mpr (by linarith)
    rw [max_eq_right (by linarith)]
    field_simp [hrq.ne']
    nlinarith [mul_nonneg hrq.le (mul_nonneg (show (0:ℚ)≤(r:ℚ)-2 by linarith) (show (0:ℚ)≤(r:ℚ)-3 by linarith))]

theorem firstWeight_loss_slice (f : F→F) (s : F) :
    ∑ x : F, max 0 (1/2-firstWeight F f s x)≤E F f s/2 := by
  rw [←Finset.sum_fiberwise_of_maps_to (s:=Finset.univ) (t:=lineImage F f s) (g:=line F f s)
      (fun x _=>Finset.mem_image.mpr ⟨x,Finset.mem_univ _,rfl⟩) (fun x=>max 0 (1/2-firstWeight F f s x))]
  have he : E F f s/2=∑ z∈lineImage F f s, ((((fibre F f s z).card:ℚ)-1)*((fibre F f s z).card-2)/2)/2 := by
    unfold E
    simp only [div_eq_mul_inv,Finset.sum_mul]
  rw [he]
  apply Finset.sum_le_sum
  intro z hz
  calc _=∑ _x∈fibre F f s z,max 0 (1/2-(1:ℚ)/(fibre F f s z).card) := by
        apply Finset.sum_congr rfl
        intro x hx
        rw [firstWeight,fibreSize,(Finset.mem_filter.mp hx).2]
    _=((fibre F f s z).card:ℚ)*max 0 (1/2-(1:ℚ)/(fibre F f s z).card) := by simp
    _≤_:=loss_scalar _ (fibre_pos_of_mem F f s z hz)

theorem firstWeight_loss (f : F→F) :
    ∑ s : F,∑ x : F,max 0 (1/2-firstWeight F f s x) ≤ (∑ s : F,E F f s)/2 := by
  have he : (∑ s : F,E F f s)/2=∑ s : F,E F f s/2 := by simp only [div_eq_mul_inv,Finset.sum_mul]
  rw [he]
  exact Finset.sum_le_sum (fun s _=>firstWeight_loss_slice F f s)

end Kakeya

#print axioms Kakeya.firstWeight
#print axioms Kakeya.firstWeight_bounds
#print axioms Kakeya.fibre_weight_eq
#print axioms Kakeya.firstWeight_sum_slice
#print axioms Kakeya.firstWeight_sum
#print axioms Kakeya.loss_scalar
#print axioms Kakeya.firstWeight_loss_slice
#print axioms Kakeya.firstWeight_loss
