import Exit
namespace Compact
def mass (a : Tail) (i : Int) := a i - a (i+1)
def spare (a b u : Tail) (i : Int) := u i - a i + b i

/-- Descending PAY kernel, including the unused carry. -/
theorem descending {a b u : Tail} (h : Red a b u) (i : Int) :
    let d := mass a i - mass b i - spare a b u (i+1)
    0 ≤ spare a b u (i+1) ∧ mass u i = max d 0 ∧ spare a b u i = max (-d) 0 := by
  have l := (h i).1 i (by omega)
  have r := (h (i+1)).1 (i+1) (by omega)
  obtain ⟨x,ix,p⟩ := (h i).2
  obtain ⟨y,iy,q⟩ := (h (i+1)).2
  have m := (h i).1 y (by omega)
  dsimp only [mass,spare]
  by_cases e : x = i
  · subst x; omega
  · have := (h (i+1)).1 x (by omega); omega

/-- Ascending PAY kernel, with an unfulfilled demand carried to the right. -/
theorem ascending {a b u : Tail} (h : Remainder a b u) (i : Int) :
    let c := a i - b i - u i
    let d := mass a i - mass b i - c
    0 ≤ c ∧ mass u i = max d 0 ∧ a (i+1) - b (i+1) - u (i+1) = max (-d) 0 := by
  have l := (h i).1 i (by omega)
  have r := (h (i+1)).1 (i+1) (by omega)
  obtain ⟨x,ix,p⟩ := (h i).2
  obtain ⟨y,iy,q⟩ := (h (i+1)).2
  have m := (h (i+1)).1 x (by omega)
  dsimp only [mass]
  by_cases e : y = i+1
  · subst y; omega
  · have := (h i).1 y (by omega); omega

/-- If a whole chunk can be exhausted by the incoming offers, the
outgoing carry uses just the two chunk totals. -/
theorem skip_chunk (s : List (Nat × Nat)) (carry : Nat)
    (enough : (s.map Prod.fst).sum ≤ carry) :
    s.foldl (fun (p : Nat × Nat) (z : Nat × Nat) =>
       (p.1 + (z.1 - (p.2+z.2)), p.2+z.2-z.1)) (0,carry) =
       (0,carry+(s.map Prod.snd).sum-(s.map Prod.fst).sum) := by
  induction s generalizing carry with
  | nil => simp
  | cons x s ih =>
    simp only [List.foldl_cons,List.map_cons,List.sum_cons] at *
    rw [show 0 + (x.1 - (carry+x.2)) = 0 by omega]
    rw [ih (carry+x.2-x.1) (by omega)]
    congr 1; omega
end Compact
#print axioms Compact.descending
#print axioms Compact.ascending
#print axioms Compact.skip_chunk
