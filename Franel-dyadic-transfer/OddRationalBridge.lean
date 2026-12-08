import CenteredKernels
import CompletedRing

/-! The odd-denominator part of the rationals maps exactly into the compatible
residues. A graph formulation avoids imposing a quotient representation. -/
namespace WiesnerOddRational
open WiesnerCompletion WiesnerReciprocalSums WiesnerCenteredKernels WiesnerScalarBlock WiesnerBlockIdentity
set_option maxHeartbeats 1000000

def OddDen (b : Int) : Prop := (2:Int)∣1-b

private theorem odd_ne {b : Int} (h : OddDen b) : b≠0 := by
  intro hz
  subst b
  have hn : ¬ OddDen 0 := by unfold OddDen; decide
  exact hn h

private theorem odd_mul {a b : Int} (ha : OddDen a) (hb : OddDen b) : OddDen (a*b) := by
  unfold OddDen at *
  have h : 1-a*b=(1-a)+a*(1-b) := by grind only
  rw [h]
  exact Int.dvd_add ha ((Int.dvd_mul_left _ _ |> fun he => Int.dvd_trans hb he))

/-- A rational and a dyadic integer represent the same value exactly if a
common numerator and an odd denominator recover both. -/
def Linked (r : Rat) (x : Z2) : Prop :=
  ∃ a b : Int, OddDen b ∧ r=Rat.divInt a b ∧ Z2.ofInt b*x=Z2.ofInt a

private theorem cancel {b : Int} (hb : OddDen b) {x y : Z2}
    (h : Z2.ofInt b*x=Z2.ofInt b*y) : x=y := by
  let v := oddInv b hb
  have hv : Z2.ofInt b*v=1 := oddInv_exact _ _
  calc
    x = v*(Z2.ofInt b*x) := by grind only
    _ = v*(Z2.ofInt b*y) := by rw [h]
    _ = y := by grind only

theorem linked_unique {r : Rat} {x y : Z2} (hx : Linked r x) (hy : Linked r y) : x=y := by
  obtain ⟨a,b,ho,hr,hax⟩ := hx
  obtain ⟨c,d,hp,hs,hcy⟩ := hy
  have he := (Rat.divInt_eq_divInt_iff (odd_ne ho) (odd_ne hp)).mp (hr.symm.trans hs)
  have he' := congrArg Z2.ofInt he
  simp only [Z2.cast_mul] at he'
  apply cancel (odd_mul ho hp)
  rw [Z2.cast_mul]
  grind only

theorem linked_int (a : Int) : Linked (a:Rat) (Z2.ofInt a) := by
  refine ⟨a,1,by unfold OddDen; decide,?_,?_⟩
  · rw [Rat.divInt_eq_div]; change (a:Rat) = (a:Rat)/1; rw [Rat.div_def,show (1:Rat)⁻¹=1 by simpa only [Rat.one_mul] using Rat.mul_inv_cancel (1:Rat) (by decide),Rat.mul_one]
  · exact Z2.one_mul _

theorem linked_nat (n : Nat) : Linked (n:Rat) (Z2.ofInt n) := by
  simpa only [Rat.intCast_natCast] using linked_int n

theorem linked_add {r s : Rat} {x y : Z2} (hr : Linked r x) (hs : Linked s y) :
    Linked (r+s) (x+y) := by
  obtain ⟨a,b,hb,rfl,hx⟩ := hr
  obtain ⟨c,d,hd,rfl,hy⟩ := hs
  refine ⟨a*d+c*b,b*d,odd_mul hb hd,Rat.divInt_add_divInt _ _ (odd_ne hb) (odd_ne hd),?_⟩
  simp only [Z2.cast_mul,Z2.cast_add]
  grind only

theorem linked_sub {r s : Rat} {x y : Z2} (hr : Linked r x) (hs : Linked s y) :
    Linked (r-s) (x-y) := by
  obtain ⟨a,b,hb,rfl,hx⟩ := hr
  obtain ⟨c,d,hd,rfl,hy⟩ := hs
  refine ⟨a*d-c*b,b*d,odd_mul hb hd,Rat.divInt_sub_divInt _ _ (odd_ne hb) (odd_ne hd),?_⟩
  simp only [Z2.cast_mul,Z2.cast_sub]
  grind only

theorem linked_mul {r s : Rat} {x y : Z2} (hr : Linked r x) (hs : Linked s y) :
    Linked (r*s) (x*y) := by
  obtain ⟨a,b,hb,rfl,hx⟩ := hr
  obtain ⟨c,d,hd,rfl,hy⟩ := hs
  refine ⟨a*c,b*d,odd_mul hb hd,Rat.divInt_mul_divInt _ _,?_⟩
  simp only [Z2.cast_mul]
  grind only

theorem linked_pow {r : Rat} {x : Z2} (hr : Linked r x) (n : Nat) :
    Linked (r^n) (x^n) := by
  induction n with
  | zero => exact linked_int 1
  | succ n ih => rw [Rat.pow_succ,Lean.Grind.Semiring.pow_succ]; exact linked_mul ih hr

theorem linked_neg {r : Rat} {x : Z2} (hr : Linked r x) : Linked (-r) (-x) := by
  have hh := linked_sub (linked_int 0) hr
  change Linked (0-r) (0-x) at hh
  have hp : (0:Z2)-x= -x := rfl
  have hz : (0:Rat)-r= -r := by grind only
  rw [hz,hp] at hh
  exact hh

theorem linked_inv_int (b : Int) (hb : OddDen b) :
    Linked ((1:Rat)/(b:Rat)) (oddInv b hb) := by
  refine ⟨1,b,hb,?_,oddInv_exact _ _⟩
  rw [Rat.divInt_eq_div]
  rfl

theorem linked_D (q j : Nat) : Linked (WiesnerBlock.D (2^q) j) (blockFactor q j) := by
  have hi := linked_inv_int (2*(j:Int)+1) (odd_affine j)
  have hc : (2*(j:Int)+1)=((2*j+1:Nat):Int) := by
    simp only [Int.natCast_add,Int.natCast_mul]; rfl
  conv at hi => enter [1]; rw [hc,Rat.intCast_natCast]
  have hh := linked_sub (linked_int 1) (linked_mul (linked_nat (2^q)) hi)
  unfold WiesnerBlock.D
  have hr : ((2^q:Nat):Rat)*((1:Rat)/(↑(2*j+1:Nat):Rat))=
      ((2^q:Nat):Rat)/(↑(2*j+1:Nat):Rat) := by
    simp only [Rat.div_def,Rat.one_mul]
  rw [hr] at hh
  have hm : ((2^q:Nat):Int)=modulus q := by rw [modulus,Int.natCast_pow]; rfl
  rw [hm] at hh
  conv at hh => enter [2]; rw [Lean.Grind.Ring.sub_eq_add_neg]
  unfold blockFactor blockIncrement reciprocalValue
  change Linked _ (Z2.add (Z2.ofInt 1) (Z2.neg (Z2.mul (Z2.ofInt (modulus q)) (Z2.mul (Z2.ofInt 1) _))))
  rw [Z2.one_mul]
  exact hh

theorem linked_U (q j : Nat) : Linked (WiesnerBlock.U (2^q) j) (blockProduct q j) := by
  induction j with
  | zero => exact linked_int 1
  | succ j ih => exact linked_mul ih (linked_D q j)

#print axioms linked_unique
#print axioms linked_D
#print axioms linked_U

end WiesnerOddRational
