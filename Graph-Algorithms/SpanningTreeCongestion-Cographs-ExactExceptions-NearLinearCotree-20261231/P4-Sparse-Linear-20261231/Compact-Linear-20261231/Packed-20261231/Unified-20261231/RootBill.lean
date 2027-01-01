import RootSearch
namespace Compact.Jump
open List Engine Machine
variable {b : Nat}

def Budget (m : Memo b) := m.entries.length ≤ m.requests ∧
  m.comparisons ≤ m.requests*m.requests

theorem afterLocate (p : Packet b) (m : Memo b) :
    let v := (locate p m).2
    v.entries.length ≤ m.entries.length+1 ∧ v.comparisons ≤ m.comparisons+m.entries.length := by
  have k := (probed (location p) m.entries).2
  unfold locate;dsimp only
  split <;> simp only [length_cons] <;> constructor <;> omega

theorem afterServe (q : Query b) (m : Memo b) (h : Budget m) :
    Budget (serve q m).2 := by
  obtain ⟨u,v⟩ := afterLocate (keyOf q) m
  unfold Budget at *
  simp only [serve,Nat.mul_add,Nat.add_mul,Nat.mul_one,Nat.one_mul];constructor <;> omega

def Charge (m n : Memo b) (a : Nat) := Budget n ∧ n.requests ≤ m.requests+a

theorem afterAttempt (k : Nat) (t : Code) (a : Slot) (r : Code) (m : Memo b) (h : Budget m)
    (f : a.n ≤ b) : Charge m (attempt k t a r m f).2 1 := by
  unfold attempt
  split
  · obtain ⟨u,v⟩ := afterLocate (makeKey ⟨lowPrice r a.cost,a.cost,k⟩ t b) m
    unfold Budget at h
    simp only [Charge,Budget,multiStep,Nat.mul_add,Nat.add_mul,Nat.mul_one,Nat.one_mul]
    omega
  · exact ⟨afterServe _ m h,Nat.le_refl _⟩

theorem afterCached (tab : Array Data) (q k : Nat) (t : Code) (m : Memo b) (h : Budget m) :
    Charge m (cached tab q k t m).2 1 := by
  have u : Charge m m 1 := ⟨h,by omega⟩
  unfold cached;split
  · split
    · dsimp only
      exact afterAttempt _ _ _ _ _ h _
    · exact u
  · exact u

theorem afterRow (tab : Array Data) (q : Nat) (t : Code) (n l r : Nat) (m : Memo b)
    (h : Budget m) : Charge m (decideRow tab q t n l r m).2 (n+1) := by
  induction n generalizing l r m with
  | zero => rw [decideRow];exact afterCached _ _ _ _ _ h
  | succ n ih =>
    rw [decideRow]
    split
    · have p := afterCached tab q ((l+r)/2) t m h
      dsimp only
      split
      · have z := ih l ((l+r)/2) _ p.1
        exact ⟨z.1,by unfold Charge at p z;omega⟩
      · have z := ih ((l+r)/2+1) r _ p.1
        exact ⟨z.1,by unfold Charge at p z;omega⟩
    · have z := afterCached tab q l t m h
      exact ⟨z.1,by dsimp only;unfold Charge at z;omega⟩

theorem afterBook (tab : Array Data) (x : Input) (j l r : Nat) (s : Shelf) (m : Memo b)
    (h : Budget m) : Charge m (collect tab x j s l r m).2 (5*(j+1)) := by
  induction j generalizing s l r m with
  | zero => rw [collect];exact afterRow _ _ _ 4 _ _ _ h
  | succ j ih =>
    rw [collect]
    let t := cache x (j+1) (s.headD [])
    let a := decideRow tab (widthQ x) t 4 l r m
    have p := afterRow tab (widthQ x) t 4 l r m h
    have z := ih (2*a.1.1-6) (2*a.1.1+8) s.tail _ p.1
    exact ⟨z.1,by dsimp only [a,t] at z ⊢;unfold t at p;unfold Charge at p z;omega⟩

theorem square (j : Nat) : (j+1)*(j+1) ≤ 3*2^j := by
  induction j with
  | zero => decide
  | succ j ih =>
    have bound : 2*j+3 ≤ 3*2^j := by
      clear ih
      induction j with
      | zero => decide
      | succ j hi => rw [Nat.pow_succ];omega
    rw [Nat.pow_succ]
    simp only [Nat.mul_add,Nat.add_mul,Nat.one_mul,Nat.mul_one] at ih ⊢
    omega

theorem actual_prices (x : Input) (ok : ConnectedRoot x) (b : Nat) (multi : Bool) :
    let u := memoSearch x b multi
    yes x (answerP u.1) ∧ (∀ i, yes x i → answerP u.1 ≤ i) ∧
    u.2.entries.length ≤ u.2.requests ∧ u.2.requests ≤ 5*bitsR x ∧
    u.2.comparisons ≤ 75*vertices x := by
  obtain ⟨_,a,d⟩ := verified x ok b multi
  have e : Charge (blank b multi) (memoSearch x b multi).2 (5*bitsR x) :=
    afterBook _ _ _ _ _ _ _ (by simp [blank,Budget])
  have p : (memoSearch x b multi).2.requests ≤ 5*bitsR x := by simpa [blank] using e.2
  refine ⟨a,d,e.1.1,p,Nat.le_trans e.1.2 (Nat.le_trans (Nat.mul_le_mul p p) ?_)⟩
  have w : bitsR x * bitsR x ≤ 3*vertices x :=
    Nat.le_trans (square (firstLevel x)) (Nat.mul_le_mul_left _ (Nat.log2_self_le
      (Nat.ne_of_gt (order_pos x))))
  rw [Nat.mul_mul_mul_comm]
  omega
end Compact.Jump
#print axioms Compact.Jump.actual_prices

