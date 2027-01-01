import InsidePay
namespace Compact.Inside
open List Engine Jump Machine

theorem max_le_iff {a b k : Int} : max a b ≤ k ↔ a≤k ∧ b≤k := by omega
-- Peak on (a,b] includes a zero candidate even on empty bands.
def scanMax (f : Tail) (a : Int) : Nat → Int
| 0 => 0
| n+1 => max (scanMax f a n) (f (a+n+1))

def peak (a b : Int) (D : Bag) (R : Tail) :=
  scanMax (fun i => qty D i-R i) a (b-a).toNat

theorem scanMax_le (a k : Int) (f : Tail) (n : Nat) :
    scanMax f a n ≤ k ↔ 0≤k ∧ ∀ i, a<i → i≤a+n → f i ≤ k := by
  induction n with
  | zero => simp only [scanMax];exact ⟨fun h => ⟨h,by intro;omega⟩,And.left⟩
  | succ n ih =>
    rw [scanMax,max_le_iff,ih]
    constructor
    · rintro ⟨⟨p,q⟩,u⟩
      refine ⟨p,?_⟩
      intro i l h
      by_cases v : i=a+n+1
      · exact v.symm ▸ u
      · exact q i l (by omega)
    · rintro ⟨p,q⟩
      exact ⟨⟨p,fun i v w => q i v (by omega)⟩,q _ (by omega) (by omega)⟩

theorem peak_le (a b k : Int) (D : Bag) (R : Tail) :
    peak a b D R ≤ k ↔ 0≤k ∧ ∀ i, a<i → i≤b → qty D i-R i ≤ k := by
  rw [peak,scanMax_le]
  exact and_congr_right fun _ => forall_congr' fun i =>
    imp_congr_right fun _ => imp_congr (by omega) Iff.rfl

theorem peak_shift (a b d : Int) (X Y : Bag) (R S : Tail)
    (d0 : 0≤d) (h : ∀ i, a<i → i≤b → qty X i-R i=qty Y i-S i+d) :
    peak a b Y S = max 0 (peak a b X R-d) := by
  apply Int.le_antisymm
  · rw [peak_le]
    refine ⟨by omega,?_⟩
    intro i u v
    have := ((peak_le a b _ X R).mp (Int.le_refl _)).2 i u v
    rw [h i u v] at this;omega
  · obtain ⟨p,q⟩ := (peak_le a b _ Y S).mp (Int.le_refl _)
    have z : peak a b X R ≤ peak a b Y S+d := (peak_le ..).mpr
      ⟨by omega,fun i u v => by rw [h i u v];have := q i u v;omega⟩
    omega

theorem peak_cap (a b l m : Int) (D : Bag) (f : Tail) (h : l ≤ a) :
    peak a b D (debit f l m) =
      max (peak a b D f) (if a<b then qty D (a+1)-f l+m else 0) := by
  apply Int.le_antisymm
  · obtain ⟨p,q⟩ := (peak_le a b _ D f).mp (Int.le_refl _)
    rw [peak_le]
    refine ⟨by omega,?_⟩
    intro i u v
    have := q i u v
    have := anti D (a+1) i (by omega)
    simp only [debit,if_neg (by omega : ¬i≤l),if_pos (by omega : a<b)];omega
  · obtain ⟨p,q⟩ := (peak_le a b _ D (debit f l m)).mp (Int.le_refl _)
    rw [max_le_iff,peak_le]
    refine ⟨⟨p,?_⟩,?_⟩
    · intro i u v
      have z := q i u v
      simp only [debit,if_neg (by omega : ¬i≤l)] at z ⊢;omega
    · split
      · have z := q (a+1) (by omega) (by omega)
        simp only [debit,if_neg (by omega : ¬a+1≤l)] at z ⊢;omega
      · exact p

theorem peak_copy (a b : Int) (L : Int) (n : Nat) (D : Bag) (f : Tail)
    (h : L≤a) :
    peak a b (replicate n L++D) f = peak a b D f := by
  have u := peak_shift a b 0 (replicate n L++D) D f f (by omega) (by
    intro i l r;rw [qplus,constant_qty,if_neg (by omega)];omega)
  have := ((peak_le a b _ (replicate n L++D) f).mp (Int.le_refl _)).1
  omega

end Compact.Inside
#print axioms Compact.Inside.peak_cap
