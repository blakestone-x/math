import Word
namespace Compact.Packed
open List
-- Most recently emitted block first. Within each block the order is
-- unchanged. io is the left-to-right append used in stream.hpp.
def io (q : Nat) (z : Chunks) (b : List Nat) : Chunks :=
  match z with
  | [] => [b]
  | x::xs => if span x + span b ≤ q then (x++b)::xs else b::x::xs

def GoodBlock (q : Nat) (b : List Nat) :=
  b ≠ [] ∧ (span b ≤ q ∨ b.length = 1)

theorem output {q : Nat} {z : Chunks} {b : List Nat} (hz : valid q z)
    (tz : tight q z) (hb : GoodBlock q b) :
    valid q (io q z b) ∧ tight q (io q z b) ∧
    (io q z b).reverse.flatten = z.reverse.flatten ++ b ∧
    (io q z b).length ≤ z.length+1 := by
  cases z with
  | nil => simpa [io,tight,valid] using hb
  | cons x xs =>
    rw [io]
    split
    · next h =>
      refine ⟨?_,?_,by simp,by simp⟩
      · intro y hy
        rcases mem_cons.mp hy with rfl | r
        · exact ⟨by simp [hb.1],.inl (by rw [span_append]; exact h)⟩
        · exact hz y (mem_cons_of_mem _ r)
      cases xs with
      | nil => trivial
      | cons y ys =>
        rw [tight] at tz ⊢
        exact ⟨by rw [span_append];omega,tz.2⟩
    · next h =>
      refine ⟨?_,?_,by simp,by simp⟩
      · intro y hy
        rcases mem_cons.mp hy with rfl | r
        · exact hb
        · exact hz y r
      rw [tight]
      exact ⟨by omega,tz⟩

def write (q : Nat) (bs : Chunks) := (bs.foldl (io q) []).reverse
theorem emit_all {q : Nat} {z bs : Chunks} (hz : valid q z)
    (tz : tight q z) (h : valid q bs) :
    let a := bs.foldl (io q) z
    valid q a ∧ tight q a ∧ a.reverse.flatten = z.reverse.flatten ++ bs.flatten ∧
    a.length ≤ z.length+bs.length := by
  induction bs generalizing z with
  | nil => simpa using And.intro hz tz
  | cons b bs ih =>
    obtain ⟨v,t,e,k⟩ := output hz tz (b:=b) (h b (by simp))
    obtain ⟨a,c,d,l⟩ := ih v t (fun y hy => h y (mem_cons_of_mem _ hy))
    simp only [foldl_cons,flatten_cons,length_cons]
    exact ⟨a,c,by rw [d,e,append_assoc],by omega⟩

theorem span_rev (bs : Chunks) : span bs.reverse.flatten = span bs.flatten := by
  induction bs with
  | nil => rfl
  | cons b bs ih => simp [span_append,ih,Nat.add_comm]

/-- Actual left-to-right coalescing. The output stream may be used by
another scan without accumulating short fragments at old seams. -/
theorem seam {q : Nat} {bs : Chunks} (h : valid q bs) :
    decode (encode (write q bs)) = bs.flatten ∧
    (write q bs).length ≤ bs.length ∧
    (write q bs).length*q ≤ 2*span bs.flatten + q ∧ valid q (write q bs) := by
  obtain ⟨v,t,e,k⟩ := emit_all (z:=[]) (by simp [valid]) (by trivial) h
  have a := count q _ t
  simp only [flatten_nil,nil_append,length_nil,Nat.zero_add] at e k
  rw [←span_rev (bs.foldl (io q) []),e] at a
  unfold write
  rw [stream_ok,length_reverse]
  exact ⟨e,k,a,fun y hy => v _ (mem_reverse.mp hy)⟩
end Compact.Packed
#print axioms Compact.Packed.seam
