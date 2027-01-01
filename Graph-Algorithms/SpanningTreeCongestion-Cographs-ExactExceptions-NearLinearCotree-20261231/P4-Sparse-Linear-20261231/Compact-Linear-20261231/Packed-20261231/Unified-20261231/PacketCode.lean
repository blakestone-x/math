import RadixRAM
namespace Compact.Machine
open List Packed
structure Micro where
  join : Bool
  size : Nat
  component : Nat
  closed : Nat
deriving Repr, DecidableEq

def LegalStep (x : Micro) :=
  0 < x.size ∧ x.component ≤ x.size ∧ x.closed ≤ x.size
def volume (s : List Micro) := (s.map Micro.size).sum
def digits : List Micro → List Nat
| [] => []
| a::t => a.join.toNat :: a.size :: a.component :: a.closed :: digits t

theorem digits_inj (s t : List Micro) (e : digits s = digits t) : s=t := by
  induction s generalizing t with
  | nil => cases t <;> simp_all [digits]
  | cons x s ih =>
    cases t with
    | nil => contradiction
    | cons y t =>
      cases x with
      | mk j a b c =>
        cases y with
        | mk k d f g =>
          cases j <;> cases k <;> simp [digits] at e
          all_goals obtain ⟨rfl,rfl,rfl,h⟩ := e;rw [ih _ h]

theorem digit_cost (s : List Micro) (p : ∀ a ∈ s, LegalStep a) :
    Packed.span (digits s) ≤ 12*volume s ∧ s.length ≤ volume s := by
  have b (x : Nat) : width x ≤ 2*x+1 := by
    have h : (x+1).log2 < x+1 := (Nat.log2_lt (by omega)).mpr (Nat.lt_two_pow_self)
    unfold width;omega
  induction s with
  | nil => simp [volume,digits,Packed.span]
  | cons a s ih =>
    have := ih (fun x m => p x (mem_cons_of_mem _ m))
    obtain ⟨k,l,r⟩ := p a (by simp)
    have j : width a.join.toNat ≤ 3 := by cases a.join <;> exact Nat.le_trans (b _) (by decide)
    have := b a.size
    have := b a.closed
    have := b a.component
    simp only [digits,volume,Packed.span,map_cons,sum_cons,length_cons] at *
    constructor <;> omega

theorem meta_cost (b : Nat) (s : List Nat) (n : s.length ≤ 23)
    (p : ∀ a ∈ s, a ≤ 8*b+15) : Packed.span s ≤ 46*b+207 := by
  have lo : 8*b+15 < 2^(b+4) := by
    have := Nat.lt_two_pow_self (n:=b)
    rw [Nat.pow_add];omega
  have k (x : Nat) (v : x ≤ 8*b+15) : width x ≤ 2*b+9 := by
    have l := (Nat.log2_lt (by omega : x+1 ≠ 0)).mpr
      (show x+1 < 2^(b+4+1) by rw [Nat.pow_succ];omega)
    unfold width;omega
  have h (t : List Nat) (u : ∀ a ∈ t, a ≤ 8*b+15) :
      Packed.span t ≤ t.length*(2*b+9) := by
    induction t with
    | nil => simp [Packed.span]
    | cons x t ih =>
      rw [Packed.span,length_cons,Nat.succ_mul]
      have := k x (u x (by simp))
      have := ih (fun y m => u y (mem_cons_of_mem _ m))
      omega
  have := Nat.le_trans (h s p) (Nat.mul_le_mul_right _ n)
  omega

structure Packet (b : Nat) where
  code : List Micro
  params : List Nat
  legal : ∀ a ∈ code, LegalStep a
  fits : volume code ≤ b
  small : params.length ≤ 23
  clips : ∀ v ∈ params, v ≤ 8*b+15

def roots (b : Nat) := 2^(46*b+208)
def leaves (b : Nat) := 2^(12*b+1)
def location {b : Nat} (p : Packet b) : Address (roots b) (leaves b) :=
  (⟨pack p.params,(word_fits _ _).mpr (Nat.lt_succ_of_le (meta_cost b p.params p.small p.clips))⟩,
   ⟨pack (digits p.code),(word_fits _ _).mpr (Nat.lt_succ_of_le
     (Nat.le_trans (digit_cost p.code p.legal).1 (Nat.mul_le_mul_left 12 p.fits)))⟩)

theorem location_inj {b : Nat} (p r : Packet b) (e : location p = location r) : p=r := by
  have u : pack p.params=pack r.params := congrArg (fun t => t.1.val) e
  have v : pack (digits p.code)=pack (digits r.code) := congrArg (fun t => t.2.val) e
  have := (Packed.injective _ _).mp u
  have := digits_inj _ _ ((Packed.injective _ _).mp v)
  cases p;cases r;congr

theorem table_size {b N : Nat} (h : 2^(512*b) ≤ 2*N) (pos : 0 < b) :
    roots b + roots b * leaves b * (leaves b+b) ≤ 4*N := by
  have a : b ≤ leaves b := Nat.le_trans (Nat.le_of_lt Nat.lt_two_pow_self)
    (Nat.pow_le_pow_right (by decide) (by omega : b ≤ 12*b+1))
  have k := Nat.mul_le_mul_left (roots b*leaves b) (show leaves b+b ≤ leaves b*2 by omega)
  have m : roots b*leaves b*(leaves b*2) ≤ 2*N := by
    unfold roots leaves
    rw [←Nat.mul_assoc,←Nat.pow_add,←Nat.pow_add,←Nat.pow_succ]
    exact Nat.le_trans (Nat.pow_le_pow_right (by decide) (by omega)) h
  have r : roots b ≤ 2*N := Nat.le_trans (Nat.pow_le_pow_right (by decide)
      (by omega : 46*b+208 ≤ 512*b)) h
  omega

theorem packet_cache {b N : Nat} (h : 2^(512*b) ≤ 2*N) (pos : 0 < b)
    (fn : Packet b → α) (s : List (Packet b)) :
    let t := batch location fn s
    t.out = s.map fn ∧
    roots b + s.length*4 + t.misses*(leaves b+b) ≤ s.length*4 + 4*N := by
  obtain ⟨e,_,p⟩ := cache_price _ fn location_inj s b
  have := table_size h pos
  exact ⟨e,by omega⟩
end Compact.Machine
#print axioms Compact.Machine.packet_cache
