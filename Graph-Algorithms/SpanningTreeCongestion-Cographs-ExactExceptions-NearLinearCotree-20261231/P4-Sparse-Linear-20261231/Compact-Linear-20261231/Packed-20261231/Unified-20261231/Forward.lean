import Path
namespace Compact
open List
variable {A B C D U W R V Y : List Int}

theorem unique_red {a b r z : Tail} (h : Red a b r) (g : Red a b z) : r = z := by
  funext t
  obtain ⟨x,e,u⟩ := (h t).2
  obtain ⟨y,f,v⟩ := (g t).2
  have := (g t).1 x e
  have := (h t).1 y f
  omega

theorem split_scan (h : Scan R D U) : ∃ W, White (qty D) (qty U) = qty W := by
  obtain ⟨w,p⟩ := scan_perm h
  refine ⟨w,?_⟩
  funext t
  unfold White
  rw [qperm p,qplus]
  omega

theorem join_scan (s : White (qty (B++A)) (qty U) = qty W) (h : Scan (B++C) U V) :
    Red (qty A) (qty (C++W)) (qty V) := by
  have a := scan_red h
  have q : qty (B++C) = (fun t => qty B t + qty C t) := funext (qplus B C)
  rw [q] at a
  have w := (join_identity (U:=qty U) (D:=qty (B++A)) (A:=qty A)
    (B:=qty B) (C:=qty C) (Q:=qty V) (by intro t;rw [qplus];omega)).mpr a
  rw [s] at w
  have f : qty (C++W) = (fun t => qty W t + qty C t) := by
    funext t; rw [qplus];omega
  rw [f]
  exact w

theorem union_scan (s : White (qty (B++A)) (qty U) = qty W) (h : Pay true B W Y) :
    Red (qty A) (qty Y) (White (qty A) (qty Y)) := by
  have a := pay_rem h
  rw [←s] at a
  have q := (union_identity (U:=qty U) (D:=qty (B++A)) (A:=qty A)
    (B:=qty B) (Q:=qty Y) (by intro t;rw [qplus];omega)).mp a
  intro t
  refine ⟨?_,t,Int.le_refl _,rfl⟩
  intro z tz
  obtain ⟨i,iz,e⟩ := (q z).2
  unfold White
  by_cases it : i ≤ t
  · have := (q t).1 i it
    have := anti A t z tz
    omega
  · have := anti A i z iz
    have := anti U t i (by omega)
    have := (q t).1 t (Int.le_refl _)
    omega

/-- Red/white transitions. The supply scan consumes the sibling costs
plus the new supports, the request scan pays from whites. Only the
unused color is reconstructed by complementing against the child. -/
def Marked : {D : List Int} → Plan D → List Int → List Int → Prop
| _,.stop X _, _, W => Fits (qty X) (qty W)
| _,@Plan.supply B C A q, U, _ =>
    ∃ V Y, Scan (B++C) U V ∧ White (qty A) (qty V) = qty Y ∧ Marked q V Y
| _,@Plan.request B A q, _, W =>
    ∃ V Y, Pay true B W Y ∧ White (qty A) (qty V) = qty Y ∧ Marked q V Y

theorem forward (p : Plan D) (s : White (qty D) (qty U) = qty W) :
    Marked p U W ↔ Run true p W := by
  induction p generalizing U W with
  | stop X spare => rw [Marked,Run]; exact (pay_iff X W true).symm
  | @supply B C A q ih =>
    rw [Marked,Run]
    constructor
    · rintro ⟨V,Y,h,k,m⟩
      exact (path_normalize q (join_scan s h) k true).mpr ((ih k).mp m)
    · intro m
      obtain ⟨V,h⟩ := scan_exists (B++C) U
      have z := join_scan s h
      obtain ⟨v,sc⟩ := scan_exists (C++W) A
      obtain ⟨Y,k⟩ := split_scan sc
      rw [unique_red (scan_red sc) z] at k
      exact ⟨V,Y,h,k,(ih k).mpr ((path_normalize q z k true).mp m)⟩
  | @request B A q ih =>
    rw [Marked,Run]
    constructor
    · rintro ⟨V,Y,h,k,m⟩
      exact ⟨Y,h,(ih k).mp m⟩
    · rintro ⟨Y,h,m⟩
      obtain ⟨V,sc⟩ := scan_exists Y A
      have k : White (qty A) (qty V) = qty Y := by
        rw [unique_red (scan_red sc) (union_scan s h)]
        funext t; unfold White; omega
      exact ⟨V,Y,h,k,(ih k).mpr m⟩

theorem marked_correct (p : Plan D) :
    Marked p D [] ↔ Run false p [] := by
  have w : White (qty D) (qty D) = qty [] := by funext t; simp [White,qty]
  exact (forward p w).trans (path_greedy p [])
end Compact
#print axioms Compact.join_scan
#print axioms Compact.union_scan
#print axioms Compact.forward
#print axioms Compact.marked_correct
