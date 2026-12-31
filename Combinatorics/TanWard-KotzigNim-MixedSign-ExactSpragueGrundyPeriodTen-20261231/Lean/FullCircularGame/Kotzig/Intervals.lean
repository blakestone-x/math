import Kotzig.Chains
namespace Kotzig

def low (b m : ℕ) := (Finset.range (b+m)).filter (fun x => b<x)
def holes (n q : ℕ) := (Finset.range n).filter (fun x => n-2*q≤x ∧ (n-x)%2=1)
def freeA (n b m q : ℕ) := low b m ∪ holes n q
def freeB (n b m q : ℕ) := insert (b+m+1) (freeA n b m q)
def A (n b m q : ℕ) := circ n (b+m) (freeA n b m q)
def B (n b m q : ℕ) := circ n (b+m) (freeB n b m q)

@[simp] theorem mem_low (b m x : ℕ) : x∈low b m ↔ b<x ∧ x<b+m := by simp [low,and_comm]
@[simp] theorem mem_holes (n q x : ℕ) : x∈holes n q ↔ x<n ∧ n-2*q≤x ∧ (n-x)%2=1 := by simp [holes]
@[simp] theorem mem_freeA (n b m q x : ℕ) : x∈freeA n b m q ↔
    (b<x ∧ x<b+m) ∨ (x<n ∧ n-2*q≤x ∧ (n-x)%2=1) := by simp [freeA]
@[simp] theorem mem_freeB (n b m q x : ℕ) : x∈freeB n b m q ↔
    x=b+m+1 ∨ (b<x ∧ x<b+m) ∨ (x<n ∧ n-2*q≤x ∧ (n-x)%2=1) := by simp [freeB]

theorem portal_tail_eq (n q : ℕ) (hq:0<q) (hn:2*q+3≤n) :
    (holes n q).erase (n-1)=backward (n-2*q+1) (q-1) := by
  ext x; simp; omega

theorem portal_tail_value (n q : ℕ) (s : Finset ℕ) (hq : 0<q)
    (hn : 2*q+3≤n) (hzero : 0∉s)
    (hs : ∀ x, x∈s ↔ (x<n ∧ n-2*q≤x ∧ (n-x)%2=1 ∧ x≠n-1) ∨
      (x∈s ∧ x<n-2*q-1)) :
    circ n (n-1) s = (q-1)%2 := by
  let t := (holes n q).erase (n-1)
  have ht : t ⊆ s := by
    intro x hx
    apply (hs x).mpr
    left; simpa [t, and_comm, and_left_comm, and_assoc] using hx
  have hc : ∀ w, w=n-1 ∨ w∈t →
      (plus n w∈s → plus n w∈t) ∧ (minus n w∈s → minus n w∈t) := by
    intro w hw
    have hw' : w<n ∧ n-2*q≤w ∧ (n-w)%2=1 := by
      rcases hw with rfl | hw
      · omega
      · simp [t] at hw; omega
    constructor
    · intro hp
      have hs' := (hs _).mp hp
      by_cases h : w+1<n
      · rw [plus_lt n w h] at hs'; omega
      · rw [show w=n-1 by omega,plus_last n (by omega)]
        -- At w=n−1 the only forward arc enters blocked vertex zero.
        rw [show w=n-1 by omega,plus_last n (by omega)] at hp
        exact False.elim (hzero hp)
    · intro hm
      rw [minus_two n w (by omega) hw'.1] at hm ⊢
      have hs' := (hs _).mp hm
      simp [t]; omega
  unfold circ
  rw [← value_trim (plus n) (minus n) (n-1) t s ht hc]
  change circ n (n-1) t=_
  rw [show t=(holes n q).erase (n-1) from rfl,portal_tail_eq n q hq hn,
      show n-1=(n-2*q+1)+2*(q-1) by omega]
  exact backward_value n _ _ (by omega) (by omega) (by omega)

end Kotzig

namespace Kotzig

def valid (n b m q : ℕ) := 1≤m ∧ b+m+2*q+3≤n ∧ (b=0 ∨ q=0)

theorem A_one (n b q : ℕ) (h : valid n b 1 q) : A n b 1 q = q%2 := by
  obtain ⟨_, hn, hb⟩ := h
  unfold A circ
  by_cases hq : q=0
  · subst q
    rw [value_terminal]
    · rw [plus_lt n _ (by omega)]; simp; omega
    · by_cases hb0 : b=0
      · subst b; rw [minus_one n (by omega)]; simp; omega
      · rw [minus_two n _ (by omega) (by omega)]; simp; omega
  · have hb0 : b=0 := by omega
    subst b
    simp only [Nat.zero_add]
    rw [value_minus]
    · rw [minus_one n (by omega), ← show circ n (n-1) _ = value (plus n) (minus n) (n-1) _ from rfl,
          portal_tail_value n q _ (by omega) (by omega)]
      · rw [flip_eq]; split <;> omega
      · simp; omega
      · intro x; simp; omega
    · rw [plus_lt n 1 (by omega)]; simp; omega
    · rw [minus_one n (by omega)]; simp; omega

theorem A_two (n b q : ℕ) (h : valid n b 2 q) : A n b 2 q=0 := by
  obtain ⟨_, hn, hb⟩ := h
  unfold A circ
  rw [value_terminal]
  · rw [plus_lt n _ (by omega)]; simp; omega
  · rw [minus_two n _ (by omega) (by omega)]; simp; omega

theorem A_step (n b m q : ℕ) (h : valid n b m q) (hm:3≤m) :
    A n b m q = flip (B n b (m-2) q) := by
  obtain ⟨_, hn, hb⟩ := h
  unfold A B circ
  rw [value_minus]
  · rw [minus_two n _ (by omega) (by omega),show b+m-2=b+(m-2) by omega]
    congr 2
    ext x; simp; omega
  · rw [plus_lt n _ (by omega)]; simp; omega
  · rw [minus_two n _ (by omega) (by omega)]; simp; omega

theorem B_plus_value (n b m q : ℕ) (h : valid n b m q) (hm:2≤m) :
    circ n (plus n (b+m)) ((freeB n b m q).erase (plus n (b+m))) =
      flip (A n b (m-1) q) := by
  obtain ⟨_, hn, hb⟩ := h
  rw [plus_lt n _ (by omega)]
  unfold circ A
  rw [value_minus]
  · rw [minus_two n _ (by omega) (by omega),show b+m+1-2=b+(m-1) by omega]
    congr 2
    ext x; simp; omega
  · rw [plus_lt n _ (by omega)]; simp; omega
  · rw [minus_two n _ (by omega) (by omega)]; simp; omega

theorem B_minus_value (n b m q : ℕ) (h : valid n b m q) (hm:3≤m) :
    circ n (minus n (b+m)) ((freeB n b m q).erase (minus n (b+m))) =
      B n b (m-2) q := by
  obtain ⟨_, hn, hb⟩ := h
  rw [minus_two n _ (by omega) (by omega),show b+m-2=b+(m-2) by omega]
  unfold circ B
  symm
  apply value_trim
  · intro x hx; simp at hx ⊢; omega
  · intro w hw
    have hw' : (b<w ∧ w≤b+m-1) ∨
      (w<n ∧ n-2*q≤w ∧ (n-w)%2=1) := by simp at hw; omega
    constructor
    · intro hp
      have hne : plus n w≠b+m+1 := by
        by_cases hw1 : w+1<n
        · rw [plus_lt n _ hw1]; omega
        · rw [show w=n-1 by omega,plus_last n (by omega)]; omega
      simp at hp ⊢; omega
    · intro hp
      have hne : minus n w≠b+m+1 := by
        by_cases hw2 : 2≤w
        · rw [minus_two n _ hw2 (by omega)]; omega
        · have hw1 : w=1 := by omega
          rw [hw1,minus_one n (by omega)]; omega
      simp at hp ⊢; omega

theorem B_one_right (n b q : ℕ) (h : valid n b 1 q) :
    circ n (b+2) ((freeB n b 1 q).erase (b+2))=0 := by
  obtain ⟨_, hn, hb⟩ := h
  unfold circ
  rw [value_terminal]
  · rw [plus_lt n _ (by omega)]; simp; omega
  · rw [minus_two n _ (by omega) (by omega)]; simp; omega

theorem B_one (n b q : ℕ) (h : valid n b 1 q) :
    B n b 1 q = if q=0 ∨ q%2=1 then 1 else 2 := by
  obtain ⟨_, hn, hb⟩ := h
  unfold B circ
  have hv := B_one_right n b q ⟨by omega, hn,hb⟩
  unfold circ at hv
  by_cases hq : q=0
  · subst q
    rw [value_plus]
    · rw [plus_lt n _ (by omega),show b+1+1=b+2 by omega,hv]; rfl
    · rw [plus_lt n _ (by omega)]; simp
    · by_cases hb0 : b=0
      · subst b; rw [Nat.zero_add,minus_one n (by omega)]; simp; omega
      · rw [minus_two n _ (by omega) (by omega)]; simp; omega
  · have hb0:b=0 := by omega
    subst b
    simp only [Nat.zero_add] at *
    rw [value_both]
    · rw [plus_lt n 1 (by omega),hv,minus_one n (by omega)]
      change mex (some 0) (some (circ n (n-1) ((freeB n 0 1 q).erase (n-1))))=_
      rw [portal_tail_value n q _ (by omega) (by omega)]
      · by_cases hodd : q%2=1
        · have hh:(q-1)%2=0 := by omega
          simp [mex,hh,hq,hodd]
        · have hh:(q-1)%2=1 := by omega
          simp [mex,hh,hq,hodd]
      · simp; omega
      · intro x; simp; omega
    · rw [plus_lt n 1 (by omega)]; simp
    · rw [minus_one n (by omega)]; simp; omega

theorem B_two (n b q : ℕ) (h : valid n b 2 q) :
    B n b 2 q=flip (flip (A n b 1 q)) := by
  unfold B
  have h' := B_plus_value n b 2 q h (by omega)
  obtain ⟨_, hn, hb⟩ := h
  unfold circ at *
  rw [value_plus,h']
  · rw [plus_lt n _ (by omega)]; simp
  · rw [minus_two n _ (by omega) (by omega)]; simp; omega

theorem B_step (n b m q : ℕ) (h : valid n b m q) (hm:3≤m) :
    B n b m q = mex (some (flip (A n b (m-1) q))) (some (B n b (m-2) q)) := by
  have hp := B_plus_value n b m q h (by omega)
  have hm' := B_minus_value n b m q h hm
  obtain ⟨_, hn, hb⟩ := h
  unfold B circ at *
  rw [value_both,hp,hm']
  · rw [plus_lt n _ (by omega)]; simp
  · rw [minus_two n _ (by omega) (by omega)]; simp; omega
end Kotzig

#print axioms Kotzig.mem_low
#print axioms Kotzig.mem_holes
#print axioms Kotzig.mem_freeA
#print axioms Kotzig.mem_freeB
#print axioms Kotzig.portal_tail_eq
#print axioms Kotzig.portal_tail_value
#print axioms Kotzig.A_one
#print axioms Kotzig.A_two
#print axioms Kotzig.A_step
#print axioms Kotzig.B_plus_value
#print axioms Kotzig.B_minus_value
#print axioms Kotzig.B_one_right
#print axioms Kotzig.B_one
#print axioms Kotzig.B_two
#print axioms Kotzig.B_step
