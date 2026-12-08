import TieFiniteArithmetic

/-! Kernel-checked finite residues for the equality exponents q=3,…,10. -/
namespace WiesnerTie
open WiesnerCompletion WiesnerSmallRows
set_option maxHeartbeats 3000000
set_option maxRecDepth 6000
local notation "M2" => WiesnerCompletion.modulus

/-- The tie exponent, when positive, is 2^q−3q+2. This order of
parentheses is exact in Nat also at the small boundary q=3. -/
def tieIndex (q : Nat) : Nat := 2^q+2-3*q

def fastMoment (q p k : Nat) : Nat :=
  ((fastFull q).map (fun b=>(b%2^p)*cappedDoub p k (coord b))).sum%2^p

private theorem list_sum_mod (l : List Nat) (f g : Nat→Nat) (M : Nat)
    (hf : ∀ j∈l,f j%M=g j%M) : (l.map f).sum%M=(l.map g).sum%M := by
  induction l with
  | nil => rfl
  | cons b l ih =>
    simp only [List.map_cons,List.sum_cons]
    rw [Nat.add_mod (f b),Nat.add_mod (g b),hf b (by simp),ih (fun j hj=>hf j (by simp [hj]))]

theorem fastMoment_correct (q p k : Nat) :
    fastMoment q p k=weight (full q) (doub k)%2^p := by
  rw [fastMoment,fastFull_correct,weight]
  apply list_sum_mod
  intro j _
  rw [cappedDoub_correct]
  exact (Nat.mul_mod _ _ _).symm

private theorem shifted_single (k t : Nat) : shifted k 1 0 t = doub k t := by
  simp [shifted,mult]

theorem increment_finite (q k : Nat)
    (h : (fastFull q).all (fun a=>decide (a^2=1+8*coord a))=true) :
    increment q (k+1)=Z2.ofInt (M2 k)*Z2.ofInt (weight (full q) (doub k)) := by
  have hh := sum_each_power (full q) k 1 0 (full_all_square_of_fast q h)
  have he : exponent (k+1)=2*(0+2^k*1)+1 := by
    rw [exponent,Nat.pow_succ]
    omega
  unfold increment franel
  rw [he,hh]
  have hW : weight (full q) (shifted k 1 0)=weight (full q) (doub k) := by
    congr 1
    exact funext (shifted_single k)
  rw [hW,Int.natCast_add,Int.natCast_mul,Int.natCast_pow,Z2.cast_add,Z2.cast_mul]
  change Z2.ofInt ((List.map (fun a=>a^(2*0+1)) (full q)).sum:Nat)+
      Z2.ofInt (M2 k)*Z2.ofInt (weight (full q) (doub k))-
      Z2.ofInt ((List.map (fun a=>a^1) (full q)).sum:Nat)=_
  grind only

/-- Convert an exact finite sum check into the required unit residue.
The quotient stripped by fastMoment is precisely the exponent normalization. -/
theorem unit_of_finite_certificate (q k : Nat) (hq : 2≤q)
    (h : (fastFull q).all (fun a=>decide (a^2=1+8*coord a))=true)
    (hres : fastMoment q (3*q+1) k=3*2^(3*q-2)) :
    (incrementUnit q (k+1) hq (by omega)).res 3=3 := by
  have hp : unitPrec q (k+1)=k+(3*q-2) := by unfold unitPrec; omega
  have hf := increment_finite q k h
  have hu := incrementUnit_mul q (k+1) hq (by omega)
  rw [hf,hp,modulus_add,Z2.cast_mul] at hu
  have hh : Z2.ofInt (M2 (3*q-2))*incrementUnit q (k+1) hq (by omega)=
      Z2.ofInt (weight (full q) (doub k)) := by
    apply Z2.mul_power_cancel k
    change Z2.ofInt (M2 k)*(Z2.ofInt (M2 (3*q-2))*incrementUnit q (k+1) hq (by omega))=
      Z2.ofInt (M2 k)*Z2.ofInt (weight (full q) (doub k))
    rw [← Lean.Grind.Semiring.mul_assoc,hu]
  have hz := congrArg (fun x : Z2=>x.res (3*q+1)) hh
  have hpp : 3*q+1=3*q-2+3 := by omega
  rw [hpp] at hz
  change (Z2.mul (Z2.ofInt (M2 (3*q-2))) _).res (3*q-2+3)=
    (Z2.ofInt (weight (full q) (doub k))).res (3*q-2+3) at hz
  rw [Z2.mul_power_res,Z2.ofInt_res,← hpp] at hz
  have hv : M2 (3*q+1)=((2^(3*q+1):Nat):Int) := by rw [Int.natCast_pow]; rfl
  rw [hv,← Int.natCast_emod,← fastMoment_correct,hres,Int.natCast_mul,Int.natCast_pow] at hz
  change M2 (3*q-2)*(incrementUnit q (k+1) hq (by omega)).res 3=3*M2 (3*q-2) at hz
  rw [Int.mul_comm 3] at hz
  exact Int.eq_of_mul_eq_mul_left (modulus_ne _) hz

/-- This certificate evaluates bounded natural modular arithmetic and an
exact row generator; no full power b^(2^m+1) is evaluated by the kernel. -/
def finiteCheck (q : Nat) : Bool :=
  ((fastFull q).all (fun a=>decide (a^2=1+8*coord a))) &&
    decide (fastMoment q (3*q+1) (tieIndex q-1)=3*2^(3*q-2))

set_option maxHeartbeats 12000000 in
theorem finite3 : finiteCheck 3=true := by decide
set_option maxHeartbeats 12000000 in
theorem finite4 : finiteCheck 4=true := by decide
set_option maxHeartbeats 12000000 in
theorem finite5 : finiteCheck 5=true := by decide
set_option maxHeartbeats 12000000 in
theorem finite6 : finiteCheck 6=true := by decide
set_option maxHeartbeats 12000000 in
theorem finite7 : finiteCheck 7=true := by decide
set_option maxHeartbeats 12000000 in
theorem finite8 : finiteCheck 8=true := by decide
set_option maxHeartbeats 18000000 in
theorem finite9 : finiteCheck 9=true := by decide
set_option maxHeartbeats 36000000 in
theorem finite10 : finiteCheck 10=true := by decide

theorem tie_unit_finite (q : Nat) (hq : 3≤q) (hq' : q≤10) (hm : 1≤tieIndex q) :
    (incrementUnit q (tieIndex q) (by omega) hm).res 3=3 := by
  have hc : finiteCheck q=true := by
    have he : q=3 ∨ q=4 ∨ q=5 ∨ q=6 ∨ q=7 ∨ q=8 ∨ q=9 ∨ q=10 := by omega
    rcases he with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    exact finite3
    exact finite4
    exact finite5
    exact finite6
    exact finite7
    exact finite8
    exact finite9
    exact finite10
  have h := Bool.and_eq_true_iff.mp hc
  have H (m : Nat) (hp : 1≤m) (hm0 : m=tieIndex q) :
      (incrementUnit q m (by omega) hp).res 3=3 := by
    cases m with
    | zero => omega
    | succ k =>
      have hk : k=tieIndex q-1 := by omega
      exact unit_of_finite_certificate q k (by omega) h.1
        (by rw [hk]; exact of_decide_eq_true h.2)
  exact H _ hm rfl

#print axioms tie_unit_finite

end WiesnerTie
