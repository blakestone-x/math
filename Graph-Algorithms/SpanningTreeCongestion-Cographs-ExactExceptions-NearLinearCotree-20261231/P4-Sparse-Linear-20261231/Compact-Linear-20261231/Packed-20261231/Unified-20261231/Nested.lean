import Hidden
namespace Compact.Hidden
/- Maintain the whole original prefix at the left boundary as a ghost.
In particular the charge for a fill does not double at each split. -/
abbrev Curve := Nat → Nat
def Good (x : Curve) := x 0 = 0 ∧ ∀ i j, i ≤ j → x i ≤ x j ∧ x j - x i ≤ j-i
def act (x : Curve) (f t : Nat) : Curve := fun i => pref (x i) i f t
def piece (x : Curve) (a b : Nat) : Curve := fun i => x (min (a+i) b) - x a

theorem act_good {x : Curve} (h : Good x) (f t : Nat) : Good (act x f t) := by
  constructor
  · simp [act,pref]
  intro i j ij
  have := h.2 i j ij
  unfold act pref; omega

theorem piece_good {x : Curve} (h : Good x) (a b : Nat) (ab : a ≤ b) :
    Good (piece x a b) := by
  constructor
  · simp [piece,Nat.min_eq_left ab]
  intro i j ij
  have := h.2 (min (a+i) b) (min (a+j) b) (by omega)
  unfold piece; omega

theorem part {x : Curve} (h : Good x) (a b f t : Nat) (ab : a ≤ b) :
    let y := act x f t
    piece y a b = act (piece x a b) (f + x a - y a) (y b - y a) := by
  intro y
  funext i
  let k := min (a+i) b
  have ak : a ≤ k := by unfold k; omega
  have kb : k ≤ b := by unfold k; omega
  obtain ⟨m,n⟩ := h.2 a k ak
  obtain ⟨u,v⟩ := h.2 k b kb
  have j := (restrict a k b (x a) (x k) (x b) f t ak kb m u n v).2.2
  change y k - y a = pref (x k-x a) (k-a) (f+x a-y a) (y b-y a) at j
  change y k - y a = pref (x k-x a) i (f+x a-y a) (y b-y a)
  have l := (act_good h f t).2 k b kb
  change _ ∧ y b - y k ≤ _ at l
  unfold pref at *
  unfold k at *
  omega

-- At anchor a with extent m the original curves are X and Y.
-- F is the global fill parameter. u,v are the local curves and c is
-- the local parameter computed incrementally along a nested split path.
inductive View (X Y : Curve) (F : Nat) : Nat → Nat → Curve → Curve → Nat → Prop
| initial (m) : View X Y F 0 m X Y F
| split {a m u v c} (h : View X Y F a m u v c) (l r : Nat)
    (lr : l ≤ r) (rm : r ≤ m) :
    View X Y F (a+l) (r-l) (piece u l r) (piece v l r) (c+u l-v l)

theorem localize {X Y : Curve} {F a m c : Nat} {u v : Curve}
    (hx : Good X) (hy : Good Y) (dom : ∀ i, Y i ≤ X i + F)
    (h : View X Y F a m u v c) :
    c + Y a = F + X a ∧
    ∀ i, i ≤ m → u i + X a = X (a+i) ∧ v i + Y a = Y (a+i) := by
  induction h with
  | initial => simp [hx.1,hy.1]
  | @split a m u v c _ l r lr rm ih =>
    have k := ih.2 l (by omega)
    have := dom (a+l)
    constructor
    · omega
    intro i hi
    have z := ih.2 (l+i) (by omega)
    rw [←Nat.add_assoc] at z
    have := hx.2 (a+l) (a+l+i) (by omega)
    have := hy.2 (a+l) (a+l+i) (by omega)
    simp only [piece,Nat.min_eq_left (show l+i ≤ r by omega)]
    omega

theorem nested {X : Curve} {F t a m c : Nat} {u v : Curve}
    (hx : Good X) (h : View X (act X F t) F a m u v c) :
    Good u ∧ (∃ z, v = act u c z) ∧ c ≤ F + X a := by
  have localEq := localize hx (act_good hx F t)
    (fun i => by unfold act pref;omega) h
  suffices p : Good u ∧ (∃ z, v = act u c z) from ⟨p.1,p.2,by omega⟩
  clear localEq
  induction h with
  | initial => exact ⟨hx,t,rfl⟩
  | @split a m u v c _ l r lr _ ih =>
    obtain ⟨hu,z,rfl⟩ := ih
    exact ⟨piece_good hu l r lr,_,part hu l r c z lr⟩

/-- Across nested restrictions the local fill parameter is bounded by
the original parameter plus the number of erasures, independently of depth. -/
theorem bounded {X : Curve} {F t a m c n e : Nat} {u v : Curve}
    (hx : Good X) (size : ∀ i, X i ≤ n) (erased : n + F ≤ t + e)
    (h : View X (act X F t) F a m u v c) : c ≤ F + e := by
  have z := (localize hx (act_good hx F t)
    (fun i => by unfold act pref;omega) h).1
  have := size a
  have := hx.2 0 a (by omega)
  have := hx.1
  unfold act pref at z; omega
end Compact.Hidden
#print axioms Compact.Hidden.localize
#print axioms Compact.Hidden.nested
#print axioms Compact.Hidden.bounded
