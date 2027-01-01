import Std
/- Arithmetic model of the sentinel and shifted gamma payload in stream.hpp. -/
namespace Compact.Packed
open List

def width (x : Nat) := 2 * (x+1).log2 + 1
def span : List Nat → Nat
| [] => 0
| x::xs => width x + span xs

def payload : List Nat → Nat
| [] => 0
| x::xs => 2^(span xs) * (x+1) + payload xs

def pack (xs : List Nat) := 2^(span xs) + payload xs

theorem span_append (xs ys : List Nat) : span (xs++ys) = span xs + span ys := by
  induction xs with
  | nil => simp [span]
  | cons x xs ih => simp only [cons_append,span,ih,Nat.add_assoc]

theorem code_append (xs ys : List Nat) :
    payload (xs++ys) = payload xs * 2^(span ys) + payload ys := by
  induction xs with
  | nil => simp [payload]
  | cons x xs ih =>
    rw [cons_append,payload,payload,ih,span_append,Nat.pow_add,Nat.add_mul]
    rw [Nat.mul_right_comm (2^span xs) (2^span ys),Nat.add_assoc]

theorem concatenate (xs ys : List Nat) :
    pack (xs++ys) = pack xs * 2^(span ys) + payload ys := by
  unfold pack
  rw [span_append,code_append,Nat.pow_add,Nat.add_mul,Nat.add_assoc]

theorem data_small (xs : List Nat) : payload xs < 2^span xs := by
  induction xs with
  | nil => simp [payload,span]
  | cons x xs ih =>
    have a : x+1 < 2^width x := by
      rw [←Nat.log2_lt (by omega)]
      unfold width; omega
    have k := Nat.mul_le_mul_left (2^span xs) (show x+1+1 ≤ 2^width x from a)
    rw [Nat.mul_add,Nat.mul_one] at k
    rw [span,payload,Nat.add_comm (width x),Nat.pow_add]
    omega

theorem log_shift (x m r : Nat) (e : r < 2^m) (h : x ≠ 0) :
    (2^m*x + r).log2 = m + x.log2 := by
  have p : 0 < 2^m := Nat.pow_pos (by decide)
  have a := Nat.mul_le_mul_left (2^m) (Nat.log2_self_le h)
  have b := Nat.mul_le_mul_left (2^m) (show x+1 ≤ 2^(x.log2+1) from Nat.lt_log2_self)
  rw [Nat.mul_add (2^m) x,Nat.mul_one] at b
  have z : 2^m*x + r ≠ 0 := by have := Nat.mul_pos p (show x > 0 by omega); omega
  have l : ¬ (2^m*x+r).log2 < m+x.log2 := by
    rw [Nat.log2_lt z,Nat.pow_add]; omega
  have u : (2^m*x+r).log2 < m+x.log2+1 := by
    rw [Nat.log2_lt z,Nat.add_assoc m,Nat.pow_add]; omega
  omega

theorem sentinel (xs : List Nat) : (pack xs).log2 = span xs := by
  have h := log_shift 1 (span xs) (payload xs) (data_small xs) (by decide)
  simpa [pack,show Nat.log2 1 = 0 by have k : Nat.log2 1 < 1 := (Nat.log2_lt (by decide)).mpr (by decide); omega] using h

theorem word_fits (xs : List Nat) (w : Nat) :
    pack xs < 2^w ↔ span xs < w := by
  have z : pack xs ≠ 0 := by
    unfold pack; have : 0 < 2^span xs := Nat.pow_pos (by decide); omega
  rw [←Nat.log2_lt z,sentinel]

def read : Nat → Nat → Nat → List Nat
| 0, _, _ => []
| _+1, 0, _ => []
| fuel+1, k+1, z =>
  let pad := k - z.log2
  let rem := k+1 - (2*pad+1)
  (z / 2^rem - 1) :: read fuel rem (z % 2^rem)

def unpack (w : Nat) := read w.log2 w.log2 (w-2^w.log2)

theorem read_ok (xs : List Nat) (fuel : Nat) (h : span xs ≤ fuel) :
    read fuel (span xs) (payload xs) = xs := by
  induction xs generalizing fuel with
  | nil => cases fuel <;> rfl
  | cons x xs ih =>
    rw [span] at h
    cases fuel with
    | zero => unfold width at h; omega
    | succ f =>
      let m := 2*(x+1).log2+span xs
      have e : span (x::xs) = m + 1 := by unfold m; rw [span,width]; omega
      have g : (payload (x::xs)).log2 = span xs+(x+1).log2 := by
        rw [payload]; exact log_shift _ _ _ (data_small xs) (by omega)
      have rem : m+1-(2*(m-(payload (x::xs)).log2)+1) = span xs := by
        rw [g]; unfold m; omega
      rw [e,read]
      rw [rem,payload,Nat.mul_add_div (Nat.pow_pos (by decide)),Nat.mul_add_mod,
        Nat.div_eq_of_lt (data_small xs),Nat.mod_eq_of_lt (data_small xs)]
      rw [ih f (by unfold width at h; omega)]
      simp

theorem roundtrip (xs : List Nat) : unpack (pack xs) = xs := by
  unfold unpack
  rw [sentinel,show pack xs - 2^span xs = payload xs by unfold pack; omega]
  exact read_ok xs _ (Nat.le_refl _)

theorem injective (xs ys : List Nat) : pack xs = pack ys ↔ xs=ys := by
  constructor
  · intro e; have := congrArg unpack e; simpa only [roundtrip] using this
  · intro e; rw [e]

def decode (s : List Nat) := s.flatMap unpack
def encode (chunks : List (List Nat)) := chunks.map pack
theorem stream_ok (chunks : List (List Nat)) :
    decode (encode chunks) = chunks.flatten := by
  induction chunks with
  | nil => rfl
  | cons x xs ih =>
    unfold decode encode at *
    rw [map_cons,flatMap_cons,roundtrip,ih,flatten_cons]

theorem split_ok (s : List Nat) (i : Nat) :
    unpack (pack (s.take i)) ++ unpack (pack (s.drop i)) = s := by
  rw [roundtrip,roundtrip,take_append_drop]

theorem merged_ok (s t : List Nat) :
    unpack (pack s * 2^(span t) + (pack t - 2^span t)) = s++t := by
  rw [show pack t - 2^span t = payload t by unfold pack; omega,←concatenate,roundtrip]
end Compact.Packed
#print axioms Compact.Packed.word_fits
#print axioms Compact.Packed.roundtrip
#print axioms Compact.Packed.stream_ok
#print axioms Compact.Packed.injective
#print axioms Compact.Packed.merged_ok
