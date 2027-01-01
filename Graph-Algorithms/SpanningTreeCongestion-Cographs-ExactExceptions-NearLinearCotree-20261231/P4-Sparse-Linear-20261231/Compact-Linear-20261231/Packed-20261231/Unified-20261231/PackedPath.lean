import Intervals
namespace Compact.Packed

/-- Only histograms and zero-initialized packed calls occur in this
specification. No auxiliary matching or greedy transcript is an input. -/
def Accept (q : Nat) : {D : List Int} → Plan D → Tail → Tail → Prop
| _,.stop X _, _, W => Compact.Fits (qty X) W
| _,@Plan.supply B C A p, U, _ =>
    ∃ V, RangeOK q true U (qty (B++C)) V ∧ Accept q p V (White (qty A) V)
| _,@Plan.request B A p, _, W =>
    Compact.Fits (qty B) W ∧ ∃ Y, RangeOK q false W (qty B) Y ∧ Accept q p (White (qty A) Y) Y

variable {D U W : List Int}
theorem implements (q : Nat) (p : Plan D) (s : White (qty D) (qty U) = qty W) :
    Accept q p (qty U) (qty W) ↔ Marked p U W := by
  induction p generalizing U W with
  | stop => rfl
  | @supply B C A p ih =>
    rw [Accept,Marked]
    constructor
    · rintro ⟨v,h,m⟩
      obtain ⟨V,z⟩ := scan_exists (B++C) U
      obtain ⟨v',sc⟩ := scan_exists (C++W) A
      obtain ⟨Y,k⟩ := split_scan sc
      rw [unique_red (scan_red sc) (join_scan s z)] at k
      rw [unique h (ranges q (d:=true) (scan_red z)),k] at m
      exact ⟨V,Y,z,k,(ih k).mp m⟩
    · rintro ⟨V,Y,h,k,m⟩
      refine ⟨qty V,ranges q (d:=true) (scan_red h),?_⟩
      rw [k]; exact (ih k).mpr m
  | @request B A p ih =>
    rw [Accept,Marked]
    constructor
    · rintro ⟨ok,y,h,m⟩
      obtain ⟨Y,z⟩ := sufficient ok true
      obtain ⟨V,sc⟩ := scan_exists Y A
      have k := unique_red (scan_red sc) (union_scan s z)
      have a : White (qty A) (qty V) = qty Y := by
        rw [k]; funext t;unfold White;omega
      rw [unique h (ranges q (d:=false) (pay_rem z)),←k] at m
      exact ⟨V,Y,z,a,(ih a).mp m⟩
    · rintro ⟨V,Y,h,k,m⟩
      refine ⟨necessary h,qty Y,ranges q (d:=false) (pay_rem h),?_⟩
      have a : White (qty A) (qty Y) = qty V := by
        rw [←k];funext t;unfold White;omega
      rw [a];exact (ih k).mpr m

theorem packed_correct (q : Nat) (p : Plan D) :
    Accept q p (qty D) (qty []) ↔ Run false p [] :=
  (implements q p (by funext t; simp [White,qty])).trans (marked_correct p)
end Compact.Packed
#print axioms Compact.Packed.packed_correct
