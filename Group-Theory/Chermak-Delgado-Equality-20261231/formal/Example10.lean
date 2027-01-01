import Census
open CD Subgroup
namespace Spectrum.Census.Example10
set_option maxRecDepth 18000
set_option maxHeartbeats 4000000

def table : Array ℕ := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,1,4,5,6,7,9,10,0,11,12,13,14,
  2,3,15,8,2,11,3,8,9,1,5,15,0,10,14,6,7,12,4,13,3,6,8,0,10,11,1,13,
  2,14,4,5,15,7,9,12,4,7,9,10,0,12,13,1,14,2,3,15,5,6,8,11,5,14,6,11,
  12,4,9,8,1,13,15,10,0,2,7,3,6,10,11,1,13,14,4,3,5,15,7,9,8,0,12,2,
  7,0,12,13,1,2,3,4,15,5,6,8,9,10,11,14,8,5,0,2,14,6,11,12,3,4,9,1,
  13,15,10,7,9,15,10,14,2,7,12,11,4,3,8,13,1,5,0,6,10,13,14,4,3,15,7,6,
  9,8,0,12,11,1,2,5,11,9,1,5,15,10,14,2,6,7,12,4,3,8,13,0,12,8,13,15,
  5,0,2,14,7,6,11,3,4,9,1,10,13,3,15,7,6,8,0,10,12,11,1,2,14,4,5,9,
  14,12,4,9,8,13,15,5,10,0,2,7,6,11,3,1,15,2,7,12,11,3,8,9,13,1,5,0,
  10,14,6,4]
def inverses : Array ℕ := #[0,7,8,3,4,12,13,1,2,14,10,15,5,6,9,11]
local instance structureTable : Group (Letter 16) :=
  Letter.fromTable table inverses (by native_decide) (by native_decide)
    (by native_decide) (by native_decide)

abbrev T := Letter 16
def code (x : T) := x.key.val
def seq : List T := (List.finRange 16).map Letter.mk
def data : Array ℕ := #[1,9,17,147,269,1025,1049,4145,8273,9435,16905,18205,34833,39993,65535]
def row (i : Fin 15) := data[i.val]?.getD 0

theorem certified : Cert code seq row 6 := by
  constructor <;> native_decide

theorem counted : total T = 15 := certified.count

theorem maximizing : good T = 5 :=
  certified.exact_good 64 5 (by native_decide) (by decide) (by native_decide)

theorem deficit : delta T = 10 := by
  have t := partition T
  rw [maximizing,counted] at t
  omega

theorem noncomm : ¬IsMulCommutative T := by
  have e : (⟨1⟩ : T) * ⟨2⟩ ≠ (⟨2⟩ : T) * ⟨1⟩ := by native_decide
  exact fun _ => e (mul_comm _ _)

theorem occurs : Occurs 10 small := by
  refine ⟨T,inferInstance,inferInstance,noncomm,deficit,?_⟩
  intro p hp dv
  rw [show Nat.card T = 2^4 from cardLetter _] at dv
  exact Or.inl ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp (hp.dvd_of_dvd_pow dv))
end Spectrum.Census.Example10
