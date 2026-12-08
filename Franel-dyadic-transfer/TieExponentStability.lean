import TieFiniteArithmetic

/-! Stabilization in the exponent of the level-six normalized trace. -/
namespace WiesnerTie
open WiesnerCompletion WiesnerReciprocalSums WiesnerCompletedTrace WiesnerPairPropagation
     WiesnerSmallRows WiesnerBlock WiesnerScalarBlock
set_option maxHeartbeats 1500000
set_option maxRecDepth 6000
local notation "M2" => WiesnerCompletion.modulus

def signedWeight (q k : Nat) (g : Int→Z2) : Z2 :=
  zsum (fun j=>
    let b := (fastFull q).getD j 0
    Z2.ofInt ((-1:Int)^j*(b:Int)*(doub k (coord b):Int))*g (center (2^q) j)) (2^q)

abbrev weight6 (k : Nat) (g : Int→Z2) : Z2 := signedWeight 6 k g

private theorem six_square (j : Nat) (hj : j<64) :
    choose 63 j^2=1+8*coord (choose 63 j) :=
  binomial_square_of_fast 6 j hj (by decide)

private theorem sum_congr (f g : Nat→Z2) (n : Nat) (h : ∀ j<n,f j=g j) :
    zsum f n=zsum g n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [zsum,zsum,ih (fun j hj=>h j (by omega)),h n (by omega)]

private theorem sum_res_congr (f g : Nat→Z2) (n p : Nat) (h : ∀ j<n,(f j).res p=(g j).res p) :
    (zsum f n).res p=(zsum g n).res p := by
  induction n with
  | zero => rfl
  | succ n ih => rw [zsum,zsum,Z2.add_res,Z2.add_res,ih (fun j hj=>h j (by omega)),h n (by omega)]

private theorem sum_sub (f g : Nat→Z2) (n : Nat) :
    zsum (fun j=>f j-g j) n=zsum f n-zsum g n := by
  induction n with
  | zero => change (0:Z2)=0-0; grind only
  | succ n ih =>
    change zsum (fun j=>f j-g j) n+(f n-g n)=(zsum f n+f n)-(zsum g n+g n)
    rw [ih]
    grind only

private theorem sum_scale (f : Nat→Z2) (a : Z2) (n : Nat) :
    zsum (fun j=>a*f j) n=a*zsum f n := by
  induction n with
  | zero => change (0:Z2)=a*0; grind only
  | succ n ih =>
    change zsum (fun j=>a*f j) n+a*f n=a*(zsum f n+f n)
    rw [ih]
    grind only

private theorem coefficient_power (a k : Nat) (ha : a^2=1+8*coord a) :
    a^(exponent (k+1)) = a+2^k*(a*doub k (coord a)) := by
  have h : exponent (k+1)=2*(2^k)+1 := by unfold exponent; rw [Nat.pow_succ]; omega
  rw [h,Nat.pow_succ,Nat.pow_mul,ha,doub_correct]
  grind only

private theorem sign_asInt (j : Nat) : (-1:Z2)^j=Z2.ofInt ((-1:Int)^j) := by
  change zpow (Z2.neg (Z2.ofInt 1)) j=_
  rw [← Z2.ofInt_neg]
  exact zpow_ofInt _ _

theorem pair6_weight (k : Nat) (g : Int→Z2) :
    pairQ 6 (exponent (k+1)) 1 g=Z2.ofInt (M2 k)*weight6 k g := by
  unfold pairQ traceQ trace weight6 signedWeight
  rw [← sum_sub,← sum_scale]
  apply sum_congr
  intro j hj
  rw [fastFull_correct]
  change (-1:Z2)^j*(Z2.ofInt (choose 63 j))^(exponent (k+1))*g (center 64 j)-
      (-1:Z2)^j*(Z2.ofInt (choose 63 j))^1*g (center 64 j)=
      Z2.ofInt (M2 k)*(Z2.ofInt ((-1:Int)^j*((full 6).getD j 0:Int)*
        (doub k (coord ((full 6).getD j 0)):Int))*g (center 64 j))
  have he : (full 6).getD j 0=choose 63 j := (choose_eq_pascal 63 j).symm
  rw [he,sign_asInt]
  have h1 (a : Z2) : a^1=a := Z2.one_mul _
  rw [h1]
  have hp : (Z2.ofInt (choose 63 j))^(exponent (k+1))=
      Z2.ofInt (choose 63 j)+Z2.ofInt (M2 k)*
        (Z2.ofInt (choose 63 j)*Z2.ofInt (doub k (coord (choose 63 j)))) := by
    change zpow (Z2.ofInt (choose 63 j)) _=_
    rw [zpow_ofInt,← Int.natCast_pow,coefficient_power _ _ (six_square j hj)]
    simp only [Int.natCast_add,Int.natCast_mul,Int.natCast_pow,Z2.cast_add,Z2.cast_mul,WiesnerCompletion.modulus]
    rfl
  rw [hp,Z2.cast_mul,Z2.cast_mul]
  clear hp
  grind only

theorem C6_weight (m : Nat) (hm : 1≤m) (g : OddTest) :
    Z2.ofInt (M2 12)*C 6 m (by decide) hm g=weight6 (m-1) g.eval := by
  apply Z2.mul_power_cancel (m-1)
  change Z2.ofInt (M2 (m-1))*(Z2.ofInt (M2 12)*C 6 m (by decide) hm g)=
    Z2.ofInt (M2 (m-1))*weight6 (m-1) g.eval
  rw [← Lean.Grind.Semiring.mul_assoc,← Z2.cast_mul,← modulus_add,
    show m-1+12=tracePrec 6 m by unfold tracePrec; omega,C_mul]
  have h := pair6_weight (m-1) g.eval
  rw [show m-1+1=m by omega] at h
  exact h

private theorem signedWeight_res_congr (q k l p : Nat) (g : Int→Z2)
    (H : ∀ t, doub k t % 2^p=doub l t % 2^p) :
    (signedWeight q k g).res p=(signedWeight q l g).res p := by
  unfold signedWeight
  apply sum_res_congr
  intro j hj
  let b := (fastFull q).getD j 0
  have hi := congrArg (fun a : Nat=>(a:Int)) (H (coord b))
  simp only [Int.natCast_emod,Int.natCast_pow] at hi
  change (Z2.mul (Z2.ofInt ((-1:Int)^j*(b:Int)*(doub k (coord b):Int))) (g (center (2^q) j))).res p =
    (Z2.mul (Z2.ofInt ((-1:Int)^j*(b:Int)*(doub l (coord b):Int))) (g (center (2^q) j))).res p
  rw [Z2.mul_res,Z2.mul_res,Z2.ofInt_res,Z2.ofInt_res]
  congr 2
  rw [Int.mul_emod ((-1:Int)^j*b) (doub k (coord b):Int),
    Int.mul_emod ((-1:Int)^j*b) (doub l (coord b):Int)]
  exact congrArg (fun z=>(((-1:Int)^j*b)%M2 p*z)%M2 p) hi

theorem weight6_stable (m : Nat) (hm : 11≤m) (g : Int→Z2) :
    (weight6 (m-1) g).res 15=(weight6 10 g).res 15 :=
  signedWeight_res_congr 6 (m-1) 10 15 g (fun t=>
    doub_mod_stable 15 10 (m-1) t (by omega) (by omega) (by decide))

private theorem C6_weight_scaled_res (m : Nat) (hm : 1≤m) (g : OddTest) (p : Nat) :
    (weight6 (m-1) g.eval).res (12+p)=M2 12*(C 6 m (by decide) hm g).res p := by
  have H : (Z2.mul (Z2.ofInt (M2 12)) (C 6 m (by decide) hm g)).res (12+p)=_ :=
    Z2.mul_power_res 12 _ p
  have He := C6_weight m hm g
  change Z2.mul (Z2.ofInt (M2 12)) (C 6 m (by decide) hm g) = weight6 (m-1) g.eval at He
  rw [He] at H
  exact H

/-- The stabilized q=6 unit functional is independent of every m≥11.
This is stronger than the m≥15 cutoff used in the manuscript. -/
theorem C6_stable (m : Nat) (hm : 11≤m) (g : OddTest) :
    (C 6 m (by decide) (by omega) g).res 3=(C 6 11 (by decide) (by decide) g).res 3 := by
  have hl := C6_weight_scaled_res m (by omega) g 3
  have hr := C6_weight_scaled_res 11 (by decide) g 3
  have h := weight6_stable m hm g.eval
  change (weight6 (m-1) g.eval).res (12+3)=(weight6 (11-1) g.eval).res (12+3) at h
  rw [hl,hr] at h
  exact Int.eq_of_mul_eq_mul_left (modulus_ne _) h

#print axioms pair6_weight
#print axioms C6_stable

end WiesnerTie
