import Codec
namespace Compact.Packed
open List
abbrev Chunks := List (List Nat)
-- Canonical grouping. Building from the right mirrors building from the
-- left. The only property used for the cost is adjacent maximality.
def emit (q x : Nat) : Chunks → Chunks
| [] => [[x]]
| y::ys => if width x + span y ≤ q then (x::y)::ys else [x]::y::ys

def chunks (q : Nat) : List Nat → Chunks
| [] => []
| x::xs => emit q x (chunks q xs)

def tight (q : Nat) : Chunks → Prop
| [] => True
| [_] => True
| a::b::s => q < span a + span b ∧ tight q (b::s)
def valid (q : Nat) (c : Chunks) :=
  ∀ b ∈ c, b ≠ [] ∧ (span b ≤ q ∨ b.length = 1)

theorem build (q : Nat) (xs : List Nat) :
    (chunks q xs).flatten = xs ∧ tight q (chunks q xs) ∧ valid q (chunks q xs) := by
  induction xs with
  | nil => simp [chunks,tight,valid]
  | cons x xs ih =>
    rw [chunks]
    obtain ⟨e,t,v⟩ := ih
    cases hc : chunks q xs with
    | nil =>
      rw [hc] at e
      simp [emit,←e,tight,valid]
    | cons a z =>
      rw [hc] at e t v
      rw [emit]
      split
      · next fits =>
        refine ⟨by simpa using e,?_,?_⟩
        · cases z with
          | nil => exact True.intro
          | cons b s =>
            rw [tight] at t ⊢
            exact ⟨by rw [span];omega,t.2⟩
        · intro b m
          rcases mem_cons.mp m with rfl | h
          · exact ⟨by simp,.inl fits⟩
          · exact v b (mem_cons_of_mem _ h)
      · next miss =>
        refine ⟨by simpa using e,?_,?_⟩
        · rw [tight]
          exact ⟨by simp [span];omega,t⟩
        · intro b m
          rcases mem_cons.mp m with rfl | h
          · exact ⟨by simp,.inr rfl⟩
          · exact v b h

theorem count (q : Nat) (bs : Chunks) (h : tight q bs) :
    bs.length * q ≤ 2*span bs.flatten + q := by
  match bs with
  | [] => simp
  | [a] => simp
  | a::b::bs =>
    rw [tight] at h
    have s : tight q bs := by
      cases bs with
      | nil => trivial
      | cons c cs => rw [tight] at h; exact h.2.2
    have := count q bs s
    simp only [length_cons,Nat.add_mul,Nat.one_mul,flatten_cons,span_append]
    omega

/-- Discrete substitute for a concavity bound. Each field pays a
base charge at dyadic rank r, then one pair of bits per 2^r mass. -/
theorem field_bound (x r : Nat) :
    (2^r) * width x ≤ (2^r)*(2*r+1) + 2*x := by
  unfold width
  let i := (x+1).log2
  by_cases k : i ≤ r
  · exact Nat.le_trans (Nat.mul_le_mul_left (2^r) (show 2*i+1 ≤ 2*r+1 by omega)) (by omega)
  have a : 2^r * (i-r+1) ≤ x+1 := by
    have b : i-r+1 ≤ 2^(i-r) := Nat.lt_two_pow_self
    apply Nat.le_trans (Nat.mul_le_mul_left _ b)
    rw [←Nat.pow_add, Nat.add_sub_of_le (by omega : r ≤ i)]
    exact Nat.log2_self_le (by omega)
  have e := Nat.pow_pos (a:=2) (n:=r) (by decide)
  rw [Nat.mul_add,Nat.mul_one,Nat.mul_sub] at a
  change 2^r * (2*i+1) ≤ _
  simp only [Nat.mul_add,Nat.mul_one,Nat.mul_left_comm (2^r) 2]
  omega

theorem size_bound (xs : List Nat) (r : Nat) :
    2^r * span xs ≤ 2^r * (2*r+1)*xs.length + 2*xs.sum := by
  induction xs with
  | nil => simp [span]
  | cons x xs ih =>
    have := field_bound x r
    rw [span,Nat.mul_add,length_cons,Nat.mul_succ,sum_cons]
    omega

theorem packet_bound (xs : List Nat) (q r : Nat) :
    2^r * ((chunks q xs).length*q) ≤
      2*(2^r*(2*r+1)*xs.length + 2*xs.sum)+2^r*q := by
  have h := count q _ (build q xs).2.1
  rw [(build q xs).1] at h
  have g := Nat.mul_le_mul_left (2^r) h
  rw [Nat.mul_add,Nat.mul_left_comm (2^r) 2] at g
  have := size_bound xs r
  omega

def stream (q : Nat) (xs : List Nat) := encode (chunks q xs)
theorem decode_stream (q : Nat) (xs : List Nat) :
    decode (stream q xs) = xs := by
  rw [stream,stream_ok,(build q xs).1]
end Compact.Packed
#print axioms Compact.Packed.packet_bound
#print axioms Compact.Packed.decode_stream
