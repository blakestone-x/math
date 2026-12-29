import Saturation
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
open scoped BigOperators
namespace Pinwheel
variable {I J : Type*} [Fintype J] [DecidableEq I] [DecidableEq J]

def clockSlots (word : ℤ→I⊕J) (s T : ℤ) (j : J) : Finset ℤ := (Finset.Ioc s (s+T)).filter (fun t=>word t=Sum.inr j)

def payloadSlots (word : ℤ→I⊕J) (s T : ℤ) : Finset ℤ := (Finset.Ioc s (s+T)).filter (fun t=>(word t).isLeft)

theorem slot_partition (word : ℤ→I⊕J) (s T : ℤ) :
    (payloadSlots word s T).card+∑ j,(clockSlots word s T j).card=T.toNat := by
  classical
  unfold payloadSlots clockSlots
  simp_rw [Finset.card_filter]
  rw [Finset.sum_comm]
  rw [←Finset.sum_add_distrib]
  have h : ∀ t : ℤ,(if (word t).isLeft then 1 else 0)+(∑ j : J, if word t=Sum.inr j then 1 else 0)=1 := by
    intro t
    cases hw : word t with
    | inl i => simp [Sum.isLeft]
    | inr j => simp [Sum.isLeft]
  simp_rw [h]
  simp [Int.card_Ioc]

theorem clocks_force_payload (word : ℤ→I⊕J) (d : J→ℤ) (T : ℤ) (w : ℕ) (hT : 0<T)
    (hd : ∀ j,0<d j) (hdiv : ∀ j,d j∣T)
    (hgap : ∀ j a b,word a=Sum.inr j→word b=Sum.inr j→a<b→d j≤b-a)
    (hquota : (∑ j,(T/d j).toNat)+w=T.toNat) (s : ℤ) : w≤(payloadSlots word s T).card := by
  have hc : ∀ j,(clockSlots word s T j).card≤(T/d j).toNat := by
    intro j
    apply spacing_count _ s T (d j) hT (hd j) (hdiv j)
    · exact Finset.filter_subset _ _
    · intro a ha b hb hab
      exact hgap j a b (Finset.mem_filter.mp ha).2 (Finset.mem_filter.mp hb).2 hab
  have hsum : ∑ j,(clockSlots word s T j).card≤∑ j,(T/d j).toNat := Finset.sum_le_sum (fun j _=>hc j)
  have hp := slot_partition word s T
  omega

omit [Fintype J] [DecidableEq I] [DecidableEq J] in
theorem payload_window_eq (word : ℤ→I⊕J) (x : ℤ→ℤ) (h : ∀ t,(word t).isLeft ↔ ∃ j,x j=t) (s T : ℤ) :
    payloadWindow x s T=payloadSlots word s T := by
  classical
  ext t
  simp only [payloadWindow,payloadSlots,Finset.mem_filter,h]

theorem literal_rank_progression (word : ℤ→I⊕J) (x : ℤ→ℤ) (hx : StrictMono x) (h : ∀ t,(word t).isLeft ↔ ∃ j,x j=t)
    (d : J→ℤ) (T : ℤ) (w : ℕ) (hT : 0<T) (hw : 0<w)
    (hd : ∀ j,0<d j) (hdiv : ∀ j,d j∣T)
    (hgap : ∀ j a b,word a=Sum.inr j→word b=Sum.inr j→a<b→d j≤b-a)
    (hquota : (∑ j,(T/d j).toNat)+w=T.toNat) (j : ℤ) : x (j+w)≤x j+T := by
  apply rank_progression x hx T w _ j hw
  intro s
  rw [payload_window_eq word x h]
  exact clocks_force_payload word d T w hT hd hdiv hgap hquota s
end Pinwheel

#print axioms Pinwheel.clockSlots
#print axioms Pinwheel.payloadSlots
#print axioms Pinwheel.slot_partition
#print axioms Pinwheel.clocks_force_payload
#print axioms Pinwheel.payload_window_eq
#print axioms Pinwheel.literal_rank_progression
