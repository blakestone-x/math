import RopeRun
namespace Compact.Inside
open Engine Jump Machine Packed List

structure BlockW (w : Nat) where
  bits : BitVec w
  len : Nat

variable {w b : Nat}
def concatW (a d : BlockW w) : BlockW w :=
  ⟨(a.bits <<< d.len)+d.bits,a.len+d.len⟩

def block (w : Nat) (s : List Nat) : BlockW w :=
  ⟨BitVec.ofNat w (payload s),span s⟩

theorem shiftW (w x n : Nat) :
    (BitVec.ofNat w x <<< n) = BitVec.ofNat w (x*2^n) := by
  apply BitVec.eq_of_toNat_eq
  rw [BitVec.toNat_shiftLeft,BitVec.toNat_ofNat,Nat.shiftLeft_eq,
    Nat.mod_mul_mod,BitVec.toNat_ofNat]

theorem catW (s t : List Nat) :
    concatW (block w s) (block w t) = block w (s++t) := by
  simp only [concatW,block,shiftW,←BitVec.ofNat_add,code_append,span_append]

def field (w n : Nat) : BlockW w := ⟨BitVec.ofNat w (n+1),2*(n+1).log2+1⟩
def atomW (w : Nat) (a : Micro) :=
  concatW (field w a.join.toNat) (concatW (field w a.size)
    (concatW (field w a.component) (field w a.closed)))

theorem oneW (a : Micro) : atomW w a = block w (digits [a]) := by
  have f (n : Nat) : field w n = block w [n] := by simp [field,block,width,payload,Packed.span]
  simp only [atomW,f,catW];rfl

def bodyW (w : Nat) : List Micro → BlockW w
| [] => ⟨0,0⟩
| a::s => concatW (atomW w a) (bodyW w s)

theorem body_ok (s : List Micro) : bodyW w s = block w (digits s) := by
  induction s with
  | nil => rfl
  | cons a s i => rw [bodyW,oneW,i,catW];rfl

theorem splice (a d : List Micro) :
    concatW (bodyW w a) (bodyW w d)=bodyW w (a++d) := by
  have u : digits (a++d)=digits a++digits d := by
    induction a <;> simp [digits, *]
  rw [body_ok,body_ok,catW,body_ok,u]

def fieldsW (w : Nat) : List Nat → BlockW w
| [] => ⟨0,0⟩
| x::s => concatW (field w x) (fieldsW w s)

theorem header_ok (s : List Nat) : fieldsW w s=block w s := by
  induction s with
  | nil => rfl
  | cons a s i =>
    have h : field w a = block w [a] := by simp [field,block,width,payload,Packed.span]
    rw [fieldsW,h,i,catW];rfl

def sentinelW (s : BlockW w) := (BitVec.ofNat w 1 <<< s.len) + s.bits
theorem sentinelW_ok (s : List Nat) : sentinelW (block w s)=BitVec.ofNat w (pack s) := by
  simp only [sentinelW,block,shiftW,Nat.one_mul,←BitVec.ofNat_add,pack]

def indexW (b : Nat) (args : List Nat) (code : BlockW w) :=
  (sentinelW (fieldsW w args) <<< (12*b+1)) + sentinelW code

def keyW (w : Nat) (p : Packet b) := indexW b p.params (bodyW w p.code)

theorem index_ok (p : Packet b) : keyW w p=addrWord w (location p) := by
  rw [keyW,indexW,body_ok,header_ok,sentinelW_ok,sentinelW_ok,shiftW,←BitVec.ofNat_add,Nat.mul_comm]
  rfl

theorem precise (p : Packet b) (h : 58*b+209≤w) :
    (bodyW w p.code).len < w ∧ (fieldsW w p.params).len < w ∧
      (keyW w p).toNat = addrNum (location p) := by
  have e := (digit_cost p.code p.legal).1
  have r := p.fits
  have a := meta_cost _ _ p.small p.clips
  rw [index_ok,addrWord,BitVec.toNat_ofNat,Nat.mod_eq_of_lt
    (Nat.lt_of_lt_of_le (addrBound _) (Nat.pow_le_pow_right (by decide) h)),body_ok,header_ok]
  simp only [block];exact ⟨by omega,by omega,trivial⟩
end Compact.Inside
#print axioms Compact.Inside.splice
#print axioms Compact.Inside.precise
