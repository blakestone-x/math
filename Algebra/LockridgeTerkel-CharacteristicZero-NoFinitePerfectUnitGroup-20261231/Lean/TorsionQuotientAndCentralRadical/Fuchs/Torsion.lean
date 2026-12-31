import Fuchs.Lift
import Mathlib.RingTheory.TwoSidedIdeal.Kernel
namespace Fuchs
variable (R : Type*) [Ring R]

def torsionIdeal : TwoSidedIdeal R :=
  TwoSidedIdeal.mk' {x | ∃ n : ℕ,0<n ∧ n•x=0}
  (by exact ⟨1,by decide,by simp⟩)
  (by
    rintro x y ⟨n,hn,hx⟩ ⟨m,hm,hy⟩
    refine ⟨n*m,Nat.mul_pos hn hm,?_⟩
    have hxn : (n*m)•x=0 := by rw [mul_nsmul,hx,nsmul_zero]
    have hym : (n*m)•y=0 := by rw [Nat.mul_comm,mul_nsmul,hy,nsmul_zero]
    rw [nsmul_add,hxn,hym,add_zero])
  (by rintro x ⟨n,hn,hx⟩; exact ⟨n,hn,by rw [smul_neg,hx,neg_zero]⟩)
  (by rintro x y ⟨n,hn,hy⟩; exact ⟨n,hn,by rw [← mul_smul_comm,hy,mul_zero]⟩)
  (by rintro x y ⟨n,hn,hx⟩; exact ⟨n,hn,by rw [← smul_mul_assoc,hx,zero_mul]⟩)

theorem torsion_mem (x : R) : x∈torsionIdeal R ↔ ∃ n : ℕ,0<n ∧ n•x=0 := by
  exact TwoSidedIdeal.mem_mk' _ _ _ _ _ _ _

abbrev TorsionQuotient := (torsionIdeal R).ringCon.Quotient

def torMap : R→+*TorsionQuotient R := (torsionIdeal R).ringCon.mk'

theorem torMap_surj : Function.Surjective (torMap R) := (torsionIdeal R).ringCon.mk'_surjective

theorem torMap_zero (x : R) : torMap R x=0 ↔ x∈torsionIdeal R := by
  have H : TwoSidedIdeal.ker (torMap R)=torsionIdeal R := TwoSidedIdeal.ker_ringCon_mk' _
  calc
    _ ↔ x∈TwoSidedIdeal.ker (torMap R) := (TwoSidedIdeal.mem_ker (torMap R)).symm
    _ ↔ _ := by rw [H]

theorem torsion_quotient_free (m : ℕ) (hm : 0<m) (s : TorsionQuotient R) :
    m•s=0→s=0 := by
  obtain ⟨x,rfl⟩:=torMap_surj R s
  intro h
  rw [← map_nsmul,torMap_zero,torsion_mem] at h
  obtain ⟨n,hn,hx⟩:=h
  apply (torMap_zero R x).2
  apply (torsion_mem R x).2
  exact ⟨m*n,Nat.mul_pos hm hn,by rw [mul_nsmul]; exact hx⟩

theorem torMap_detects_neg_one [CharZero R] :
    torMap R (-1)≠1 := by
  intro h
  have H : torMap R (-1-1)=0 := by rw [map_sub,map_one,h,sub_self]
  obtain ⟨n,hn,hx⟩ := (torsion_mem R _).1 ((torMap_zero R _).1 H)
  have H' : ((n*2:ℕ):R)=0 := by
    have HH : (-1-1:R)= -(2:ℕ) := by norm_num
    rw [HH,smul_neg,neg_eq_zero,nsmul_eq_mul,← Nat.cast_mul] at hx
    exact hx
  exact (Nat.ne_of_gt (Nat.mul_pos hn (by decide : 0<2))) (by exact_mod_cast H')

end Fuchs

#print axioms Fuchs.torsion_mem
#print axioms Fuchs.torMap_surj
#print axioms Fuchs.torMap_zero
#print axioms Fuchs.torsion_quotient_free
#print axioms Fuchs.torMap_detects_neg_one
