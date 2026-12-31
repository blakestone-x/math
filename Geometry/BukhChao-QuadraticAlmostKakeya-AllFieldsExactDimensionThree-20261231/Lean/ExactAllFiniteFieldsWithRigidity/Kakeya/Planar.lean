import Kakeya.Tuples
open scoped BigOperators
namespace Kakeya
universe u
variable (F : Type u) [Field F] [Fintype F] [DecidableEq F]

def lineImage (f : F→F) (s : F) : Finset F := Finset.univ.image (line F f s)

def M (f : F→F) (s : F) : ℕ := (lineImage F f s).card
def P (f : F→F) (s : F) : ℚ := ∑ z ∈ lineImage F f s, ((fibre F f s z).card:ℚ)*((fibre F f s z).card-1)/2
def E (f : F→F) (s : F) : ℚ := ∑ z ∈ lineImage F f s, (((fibre F f s z).card:ℚ)-1)*((fibre F f s z).card-2)/2

theorem fibre_sum_card (f : F→F) (s : F) : ∑ z ∈ lineImage F f s, (fibre F f s z).card=Fintype.card F := by
  symm
  exact Finset.card_eq_sum_card_image (line F f s) Finset.univ

theorem fibre_sum_card_rat (f : F→F) (s : F) : ∑ z ∈ lineImage F f s, ((fibre F f s z).card:ℚ)=Fintype.card F := by
  exact_mod_cast fibre_sum_card F f s

theorem fibre_pos_of_mem (f : F→F) (s z : F) (hz : z∈lineImage F f s) : 0<(fibre F f s z).card := by
  obtain ⟨x,_,he⟩ := Finset.mem_image.mp hz
  exact Finset.card_pos.mpr ⟨x,by simp [fibre,he]⟩

theorem M_le (f : F→F) (s : F) : M F f s≤Fintype.card F := Finset.card_le_univ _

theorem collision_square_sum (f : F→F) (s : F) :
    ∑ x : F, (fibreSize F f s x:ℚ)=∑ z ∈ lineImage F f s, ((fibre F f s z).card:ℚ)^2 := by
  rw [←Finset.sum_fiberwise_of_maps_to (s:=Finset.univ) (t:=lineImage F f s) (g:=line F f s)
    (fun x _=>Finset.mem_image.mpr ⟨x,Finset.mem_univ _,rfl⟩) (fun x=>(fibreSize F f s x:ℚ))]
  apply Finset.sum_congr rfl
  intro z _
  calc _=∑ _x∈fibre F f s z, ((fibre F f s z).card:ℚ) := by
        apply Finset.sum_congr rfl
        intro x hx
        have h := (Finset.mem_filter.mp hx).2
        rw [fibreSize,h]
    _=_:=by simp [pow_two]

theorem E_nonneg (f : F→F) (s : F) : 0≤E F f s := by
  unfold E
  apply Finset.sum_nonneg
  intro z hz
  have hp := fibre_pos_of_mem F f s z hz
  by_cases h1 : (fibre F f s z).card=1
  · simp [h1]
  · have h : (2:ℚ)≤(fibre F f s z).card := by exact_mod_cast (show 2≤(fibre F f s z).card by omega)
    exact div_nonneg (mul_nonneg (by linarith) (by linarith)) (by norm_num)

theorem M_identity (f : F→F) (s : F) :
    (M F f s:ℚ)=(Fintype.card F:ℚ)-P F f s+E F f s := by
  unfold P E
  have h : (∑ z∈lineImage F f s, (((fibre F f s z).card:ℚ)*((fibre F f s z).card-1)/2 -
      (((fibre F f s z).card:ℚ)-1)*((fibre F f s z).card-2)/2)) =
      ∑ z∈lineImage F f s, (((fibre F f s z).card:ℚ)-1) := by
    apply Finset.sum_congr rfl
    intro z _
    ring
  rw [Finset.sum_sub_distrib] at h
  rw [Finset.sum_sub_distrib,fibre_sum_card_rat] at h
  simp [M] at h ⊢
  linarith

theorem P_total (f : F→F) :
    ∑ s : F, P F f s=(Fintype.card F:ℚ)*((Fintype.card F:ℚ)-1)/2 := by
  have hq : 0<Fintype.card F := Fintype.card_pos
  have h := congrArg (fun n : ℕ=>(n:ℚ)) (collision_total F f)
  change (↑(∑ s : F,∑ x : F,fibreSize F f s x):ℚ)=_ at h
  simp only [Nat.cast_sum,Nat.cast_mul,Nat.cast_sub (by omega : 1≤2*Fintype.card F),Nat.cast_ofNat,Nat.cast_one] at h
  simp_rw [collision_square_sum F f] at h
  unfold P
  have he (s : F) : (∑ z∈lineImage F f s, ((fibre F f s z).card:ℚ)*((fibre F f s z).card-1)/2) =
      ((∑ z∈lineImage F f s, ((fibre F f s z).card:ℚ)^2)-Fintype.card F)/2 := by
    rw [←fibre_sum_card_rat F f s,←Finset.sum_sub_distrib,div_eq_mul_inv,Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro z _
    ring
  simp_rw [he,div_eq_mul_inv,←Finset.sum_mul,Finset.sum_sub_distrib,Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
  rw [h]
  ring

theorem E_ge_excess (f : F→F) (s : F) :
    ∑ z∈lineImage F f s, max 0 (((fibre F f s z).card:ℚ)-2) ≤ E F f s := by
  unfold E
  apply Finset.sum_le_sum
  intro z hz
  have hp := fibre_pos_of_mem F f s z hz
  by_cases h1 : (fibre F f s z).card≤2
  · have hh : ((fibre F f s z).card:ℚ)≤2 := by exact_mod_cast h1
    rw [max_eq_left (by linarith)]
    have he : (fibre F f s z).card=1 ∨ (fibre F f s z).card=2 := by omega
    rcases he with he|he <;> simp [he]
  · have h : (3:ℚ)≤(fibre F f s z).card := by exact_mod_cast (show 3≤(fibre F f s z).card by omega)
    rw [max_eq_right (by linarith)]
    nlinarith [mul_nonneg (show (0:ℚ)≤(fibre F f s z).card-2 by linarith) (show (0:ℚ)≤(fibre F f s z).card-3 by linarith)]

theorem E_ge_q_sub_two_M (f : F→F) (s : F) :
    (Fintype.card F:ℚ)-2*(M F f s:ℚ)≤E F f s := by
  calc _=∑ z∈lineImage F f s, (((fibre F f s z).card:ℚ)-2) := by
        simp [Finset.sum_sub_distrib,fibre_sum_card_rat,M]
        ring
    _≤∑ z∈lineImage F f s, max 0 (((fibre F f s z).card:ℚ)-2) := Finset.sum_le_sum (fun z _=>le_max_right _ _)
    _≤_:=E_ge_excess F f s

end Kakeya

#print axioms Kakeya.lineImage
#print axioms Kakeya.M
#print axioms Kakeya.P
#print axioms Kakeya.E
#print axioms Kakeya.fibre_sum_card
#print axioms Kakeya.fibre_sum_card_rat
#print axioms Kakeya.fibre_pos_of_mem
#print axioms Kakeya.M_le
#print axioms Kakeya.collision_square_sum
#print axioms Kakeya.E_nonneg
#print axioms Kakeya.M_identity
#print axioms Kakeya.P_total
#print axioms Kakeya.E_ge_excess
#print axioms Kakeya.E_ge_q_sub_two_M
