import WeightedExponential

/-! The stock Lean ring interface on compatible dyadic residues, together
with additive and distributive laws for weighted completed convolution. -/
namespace WiesnerCompletion
open WiesnerReciprocalSums WiesnerConvolution WiesnerExponential
set_option maxHeartbeats 1000000

namespace Z2

theorem ofInt_neg (a : Int) : ofInt (-a)=neg (ofInt a) := by
  apply ext
  intro k
  rw [ofInt_res,neg_res,ofInt_res]
  simpa only [Int.zero_emod,Int.zero_sub] using (Int.sub_emod 0 a (modulus k))

theorem sub_add_neg (a b : Z2) : sub a b=add a (neg b) := by
  apply ext
  intro k
  rw [sub_res,add_res,neg_res,Int.add_emod_emod]
  congr 1

theorem ofInt_sub (a b : Int) : ofInt (a-b)=sub (ofInt a) (ofInt b) := by
  rw [sub_add_neg,← ofInt_neg,ofInt_add,Int.sub_eq_add_neg]

instance completeCommRing : Lean.Grind.CommRing Z2 where
  add := add
  mul := mul
  neg := neg
  sub := sub
  natCast := ⟨fun n=>ofInt n⟩
  ofNat n := ⟨ofInt n⟩
  intCast := ⟨ofInt⟩
  nsmul := ⟨fun n a=>mul (ofInt n) a⟩
  zsmul := ⟨fun z a=>mul (ofInt z) a⟩
  npow := ⟨zpow⟩
  add_zero := add_zero
  add_comm := add_comm
  add_assoc := add_assoc
  mul_assoc := mul_assoc
  mul_comm := mul_comm
  mul_one a := (mul_comm _ _).trans (one_mul a)
  one_mul := one_mul
  left_distrib := mul_add
  right_distrib := add_mul
  zero_mul a := (mul_comm _ _).trans (mul_zero a)
  mul_zero := mul_zero
  pow_zero _ := rfl
  pow_succ _ _ := rfl
  ofNat_succ n := by change ofInt ((n+1:Nat):Int)=add (ofInt n) (ofInt 1); rw [Int.natCast_succ,ofInt_add]
  neg_add_cancel a := (add_comm _ _).trans (add_neg_self a)
  sub_eq_add_neg := sub_add_neg
  neg_zsmul z a := by change mul (ofInt (-z)) a=neg (mul (ofInt z) a); rw [ofInt_neg,mul_comm,mul_neg,mul_comm]
  intCast_neg := ofInt_neg

theorem cast_add (a b : Int) : ofInt (a+b) = ofInt a+ofInt b := (ofInt_add a b).symm
theorem cast_mul (a b : Int) : ofInt (a*b) = ofInt a*ofInt b := (mul_ofInt a b).symm
theorem cast_sub (a b : Int) : ofInt (a-b) = ofInt a-ofInt b := ofInt_sub a b

end Z2

namespace WSeries

def weaken {h k : Nat} (hk : k≤h) (a : WSeries h) : WSeries k where
  coeff := a.coeff
  weighted d := Z2.vanishes_lower (by omega : WiesnerAveraging.weight d+k≤WiesnerAveraging.weight d+h)
    (a.weighted d)

theorem evaluate_weaken {h k : Nat} (hk : k≤h) (a : WSeries h) (t : Int) :
    evaluate (weaken hk a) t=evaluate a t := by
  apply Z2.ext
  intro j
  rfl

theorem evaluate_addRing {h : Nat} (a b : WSeries h) (t : Int) :
    evaluate (add h a b) t=evaluate a t+evaluate b t :=
  evaluate_completed_add a b t

theorem evaluate_subRing {h : Nat} (a b : WSeries h) (t : Int) :
    evaluate (sub h a b) t=evaluate a t-evaluate b t := by
  have he : sub h a b=add h a (smul h (-1) b) := by
    apply ext
    intro d
    change a.coeff d-b.coeff d=a.coeff d+(-1)*b.coeff d
    grind only
  rw [he,evaluate_addRing,evaluate_smul]
  change evaluate a t+(-1)*evaluate b t=evaluate a t-evaluate b t
  grind only

end WSeries

private theorem zsum_distrib (f g : Nat→Z2) (n : Nat) :
    zsum (fun j=>f j+g j) n=zsum f n+zsum g n := by
  induction n with
  | zero => change (0:Z2)=0+0; grind only
  | succ n ih =>
    change zsum (fun j=>f j+g j) n+(f n+g n)=
      (zsum f n+f n)+(zsum g n+g n)
    rw [ih]
    grind only

/-- Completed convolution distributes in the first operand. -/
theorem convolve_add_left {h k : Nat} (a b : WSeries h) (c : WSeries k) :
    convolve (WSeries.add h a b) c=WSeries.add (h+k) (convolve a c) (convolve b c) := by
  apply WSeries.ext
  intro d
  simp only [convolve_coeff]
  change zsum (fun i=>(a.coeff i+b.coeff i)*c.coeff (d-i)) (d+1)=
    zsum (fun i=>a.coeff i*c.coeff (d-i)) (d+1)+
    zsum (fun i=>b.coeff i*c.coeff (d-i)) (d+1)
  simp only [Lean.Grind.Semiring.right_distrib]
  exact zsum_distrib _ _ _

/-- Completed convolution distributes in the second operand. -/
theorem convolve_add_right {h k : Nat} (a : WSeries h) (b c : WSeries k) :
    convolve a (WSeries.add k b c)=WSeries.add (h+k) (convolve a b) (convolve a c) := by
  apply WSeries.ext
  intro d
  simp only [convolve_coeff]
  change zsum (fun i=>a.coeff i*(b.coeff (d-i)+c.coeff (d-i))) (d+1)=
    zsum (fun i=>a.coeff i*b.coeff (d-i)) (d+1)+
    zsum (fun i=>a.coeff i*c.coeff (d-i)) (d+1)
  simp only [Lean.Grind.Semiring.left_distrib]
  exact zsum_distrib _ _ _

#print axioms Z2.completeCommRing
#print axioms WSeries.evaluate_subRing
#print axioms convolve_add_left
#print axioms convolve_add_right

end WiesnerCompletion
