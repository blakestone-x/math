import RootBill
namespace Compact.Jump
open List Engine Machine
variable {b w : Nat}

def addrNum (p : PageKey b) := leaves b * p.1.val+p.2.val
def addrWord (w : Nat) (p : PageKey b) := BitVec.ofNat w (addrNum p)

theorem addrBound (p : PageKey b) :
    addrNum p < 2^(58*b+209) := by
  have h := Nat.mul_le_mul_left (leaves b) (show p.1.val+1 ≤ roots b from p.1.isLt)
  rw [Nat.mul_add,Nat.mul_one] at h
  have a : leaves b * roots b = 2^(58*b+209) := by
    unfold leaves roots;rw [←Nat.pow_add];exact congrArg (fun t : Nat => (2:Nat)^t) (by omega)
  rw [←a]
  have := p.2.isLt;unfold addrNum;omega

theorem addrEq (h : 58*b+209 ≤ w) (x y : PageKey b) :
    addrWord w x=addrWord w y ↔ x=y := by
  refine ⟨fun e => ?_,by rintro rfl;rfl⟩
  have fits (v : PageKey b) : (addrWord w v).toNat=addrNum v := by
    rw [addrWord,BitVec.toNat_ofNat,Nat.mod_eq_of_lt
      (Nat.lt_of_lt_of_le (addrBound v) (Nat.pow_le_pow_right (by decide) h))]
  have q := congrArg BitVec.toNat e
  rw [fits,fits] at q
  have pos : 0<leaves b := Nat.pow_pos (by decide)
  have d (p : PageKey b) : addrNum p/leaves b=p.1.val := by
    rw [addrNum,Nat.mul_add_div pos,Nat.div_eq_of_lt p.2.isLt,Nat.add_zero]
  have f : x.1.val=y.1.val := by rw [←d x,←d y,q]
  rw [addrNum,addrNum,f] at q
  exact Prod.ext (Fin.ext f) (Fin.ext (Nat.add_left_cancel q))

def narrowProbe (k : BitVec w) : List (BitVec w × Answer) → Option Answer × Nat
| [] => (none,0)
| (i,x)::s =>
  if k=i then (some x,1)
  else let z := narrowProbe k s; (z.1,z.2+1)

theorem narrowProbe_eq (h : 58*b+209 ≤ w) (k : PageKey b) (s : List (PageKey b × Answer)) :
    narrowProbe (addrWord w k) (s.map fun i => (addrWord w i.1,i.2)) = probeKey k s := by
  induction s with
  | nil => rfl
  | cons a s ih =>
    obtain ⟨i,x⟩ := a
    simp only [map_cons,narrowProbe,addrEq h,ih,probeKey]

theorem packed_address (h : 58*b+209 ≤ w) (p q : Packet b) :
    addrWord w (location p)=addrWord w (location q) ↔ p=q := by
  rw [addrEq h]
  exact ⟨location_inj _ _,by rintro rfl;rfl⟩

theorem footprint (x : Input) (ok : ConnectedRoot x) (h : 512 ≤ bitsR x) (multi : Bool) :
    let b := bitsR x/512
    let m := (memoSearch x b multi).2
    58*b+209 ≤ bitsR x ∧ m.requests*bitsR x ≤ 15*vertices x ∧
      m.comparisons + m.requests*bitsR x ≤ 90*vertices x := by
  obtain ⟨_,_,_,p,q⟩ := actual_prices x ok (bitsR x/512) multi
  have u := Nat.mul_le_mul_right (bitsR x) p
  rw [Nat.mul_assoc] at u
  have z : bitsR x * bitsR x ≤ 3*vertices x :=
    Nat.le_trans (square (firstLevel x)) (Nat.mul_le_mul_left _ (Nat.log2_self_le
      (Nat.ne_of_gt (order_pos x))))
  dsimp only
  refine ⟨by omega,by omega,by omega⟩
end Compact.Jump
#print axioms Compact.Jump.packed_address
#print axioms Compact.Jump.narrowProbe_eq
#print axioms Compact.Jump.footprint
