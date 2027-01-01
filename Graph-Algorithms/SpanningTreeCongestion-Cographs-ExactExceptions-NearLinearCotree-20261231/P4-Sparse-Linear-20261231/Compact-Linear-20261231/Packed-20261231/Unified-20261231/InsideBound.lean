import SearchI
namespace Compact.Inside
open List Engine Jump Machine

variable {b : Nat} {B : Store b}
theorem sameWeight (x : Input) (j : Nat) (s : List HeadR) (T : Int) :
    weight T (cache x j s) = vertices x := by
  unfold weight cache size
  rw [←(compile_ok _ _ _ _).bag.length_eq]
  exact quote_size .. 

theorem test_bill (t : Code) (N k : Nat) (m : State B) (e : ∀ T, weight T t=N) :
    b*(testI k t m).2.asks ≤ b*m.asks+2*N := by
  have a := (solvedTree B k (weight k t) t (Nat.le_refl _) (cost k t) (root_state _) m).2
  rw [←e k];exact a

theorem row_cost (t : Code) (N n l r : Nat) (m : State B) (e : ∀ T, weight T t=N) :
    b*(rowI t n l r m).2.asks ≤ b*m.asks+(n+1)*(2*N) := by
  induction n generalizing l r m with
  | zero => simpa [rowI] using test_bill t N l m e
  | succ n ih =>
    rw [rowI]
    split
    · have p := test_bill t N ((l+r)/2) m e
      dsimp only;rw [Nat.succ_mul (n+1)]
      split
      · have z := ih l ((l+r)/2) (testI ((l+r)/2) t m).2
        omega
      · have z := ih ((l+r)/2+1) r (testI ((l+r)/2) t m).2
        omega
    · have z := test_bill t N l m e
      dsimp only;rw [Nat.succ_mul (n+1)];omega

theorem book_cost (x : Input) (j l r : Nat) (s : Shelf) (m : State B) :
    b*(bookI x j s l r m).2.asks ≤ b*m.asks+(j+1)*(10*vertices x) := by
  induction j generalizing s l r m with
  | zero =>
    have p := row_cost _ _ 4 l r m (sameWeight x 0 (s.headD []))
    simp only [bookI,Nat.one_mul];omega
  | succ j ih =>
    rw [bookI]
    let t := cache x (j+1) (s.headD [])
    let a := rowI t 4 l r m
    have p := row_cost t _ 4 l r m (sameWeight x (j+1) (s.headD []))
    have z := ih (2*a.1.1-6) (2*a.1.1+8) s.tail a.2
    rw [Nat.succ_mul (j+1)]
    dsimp only [a,t] at z p ⊢
    omega

theorem visits (x : Input) (B : Store b) :
    b*(solveI x B).2.asks ≤ bitsR x*(10*vertices x) := by
  have h := book_cost x (firstLevel x) 0 6 (tower x (firstLevel x)) (blankState B)
  simp only [blankState,Nat.mul_zero,Nat.zero_add] at h
  exact h

def fee (s : State (paged b)) :=
  roots b+s.asks*4+(show RAM b from s.mem).misses*(leaves b+b)

theorem linear_directory (x : Input) (ok : ConnectedRoot x) (large : 512 ≤ bitsR x) :
    let b := bitsR x/512
    let u := solveI x (paged b)
    yes x (answerP u.1) ∧ (∀ i, yes x i → answerP u.1 ≤ i) ∧
      u.2.asks ≤ 10240*vertices x ∧ fee u.2 ≤ 40964*vertices x := by
  let d := bitsR x/512
  let s := (solveI x (paged d)).2
  have pos : 0<d := by unfold d;omega
  have y : bitsR x ≤ 1024*d := by unfold d;omega
  have p := Nat.le_trans (visits x (paged d)) (Nat.mul_le_mul_right _ y)
  have v : s.asks ≤ 10240*vertices x := by
    apply Nat.le_of_mul_le_mul_left _ pos
    refine Nat.le_trans p ?_
    rw [Nat.mul_comm 1024 d,Nat.mul_assoc,←Nat.mul_assoc 1024 10];exact Nat.le_refl _
  have h : 2^(512*d) ≤ 2*vertices x := by
    have a : 2^(bitsR x) ≤ 2*vertices x := by
      rw [bitsR,Packed.rank,Nat.pow_succ,Nat.mul_comm]
      exact Nat.mul_le_mul_left _ (Nat.log2_self_le (Nat.ne_of_gt (order_pos _)))
    exact Nat.le_trans (Nat.pow_le_pow_right (by decide) (by unfold d;omega)) a
  have t := table_size h pos
  have k := Nat.mul_le_mul_right (leaves d+d) (miss_bound s)
  refine ⟨(exactI x ok (paged d)).2.1,(exactI x ok (paged d)).2.2,v,?_⟩
  change fee s ≤ _
  unfold fee
  omega

end Compact.Inside
#print axioms Compact.Inside.visits
#print axioms Compact.Inside.linear_directory
