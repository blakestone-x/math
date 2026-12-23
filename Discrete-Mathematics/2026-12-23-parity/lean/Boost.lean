import Gain
import AllDegrees
/-! One exact coefficient gives all smaller coefficients than 2c/(1+c)^2.
The prime choice uses divergence of prime reciprocals through Lewis.cluster. -/
namespace Parity
open Finset Lewis Transfer

set_option maxHeartbeats 1000000

def Good (a b : ℕ) : Prop :=
  ∃ D₀ : ℕ, ∀ D ≥ D₀, ∃ N : ℕ, a*D^2 < b*N ∧ ExactTwo N D

private theorem pad_base {w z : ℕ} [NeZero w] (e : ExactTwo w z) :
    w ≤ (z+1)^2 ∧ ∃ S : Finset (ZMod w), S.card ≤ z+1 ∧
      (∀ x ∈ S, -x ∈ S) ∧ ∀ a : ZMod w, ∃ x ∈ S, ∃ y ∈ S, x+y=a := by
  obtain ⟨T,hz,hs,ht,ha,_⟩ := e
  let S := insert 0 T
  have hc : S.card = z+1 := (card_insert_of_notMem hz).trans (by rw [ht])
  refine ⟨?_,S,hc.le,?_,ha⟩
  · let F (a : ZMod w × ZMod w) := a.1+a.2
    have h : (univ : Finset (ZMod w)) ⊆ (S ×ˢ S).image F := by
      intro a _
      obtain ⟨x,hx,y,hy,he⟩ := ha a
      exact mem_image.mpr ⟨(x,y),mem_product.mpr ⟨hx,hy⟩,he⟩
    simpa only [card_univ,ZMod.card,card_product,hc,sq] using (card_le_card h).trans card_image_le
  · intro x hx
    rcases mem_insert.mp hx with rfl|g
    · simp [S]
    · exact mem_insert_of_mem (hs x g)

private theorem avoid {K x w : ℕ} (p : Fin 2 → ℕ) (inj : Function.Injective p)
    (hp : ∀ i, Nat.Prime (p i) ∧ (K+1)*x < p i ∧ p i ≤ (K+1+1)*x)
    (hx : 1 ≤ x) (hw : 0<w) (h : w ≤ (K*x+1)^2) :
    ∃ i, (p i).Coprime w := by
  by_contra! bad
  have g (i) : p i ∣ w := by
    have this : ¬ (p i).Coprime w := bad i
    rwa [(hp i).1.coprime_iff_not_dvd,not_not] at this
  have j := (Nat.coprime_primes (hp 0).1 (hp 1).1).mpr (inj.ne (by decide : (0:Fin 2) ≠ 1))
  have lo := Nat.le_of_dvd hw (j.mul_dvd_of_dvd_of_dvd (g 0) (g 1))
  have f (i) : K*x+1 < p i := by
    have := (hp i).2.1
    rw [add_mul,one_mul] at this
    omega
  have u := Nat.mul_lt_mul_of_lt_of_lt (f 0) (f 1)
  rw [sq] at h
  omega

theorem boost {a b A B : ℕ} (old : Good A B) (gap : a*(A+B)^2 < 2*b*A*B) :
    Good a b := by
  obtain ⟨K,hk,eg⟩ := scale_gap gap
  obtain ⟨D₀,g⟩ := old
  obtain ⟨x,P,hx,inj,hP⟩ := cluster 2 (K+1) (D₀+400*K) (by decide) (by omega)
  let z := K*x
  have xz : x ≤ z := Nat.le_mul_of_pos_left _ hk
  obtain ⟨w,hc,exactTwo⟩ := g z (by omega)
  have hw : 0<w := Nat.pos_of_ne_zero (by intro e;rw [e,mul_zero] at hc;omega)
  have : NeZero w := ⟨hw.ne'⟩
  obtain ⟨upp,S,hS,hn,ha⟩ := pad_base exactTwo
  obtain ⟨i,cp⟩ := avoid P inj hP (by omega) hw upp
  let p := P i
  obtain ⟨prime,lo,hi⟩ := hP i
  have : Fact p.Prime := ⟨prime⟩
  have pl : z+1 < p := by
    rw [add_mul,one_mul] at lo
    unfold z p;omega
  have pu : p ≤ z+2*x := by
    rw [show (K+1+1)*x = K*x+2*x by ring] at hi
    exact hi
  obtain ⟨q,L,r,M,h,T⟩ := params K hw prime cp (show 2<p by omega)
  obtain ⟨U,E,hu,he,s,c⟩ := cyclic_lift T pl S hS hn ha
  have hc' := gain T hk (show 400*K ≤ x by omega) (show z=K*x from rfl)
    eg hw hc.le upp (by omega) pu
  have res := reserve T hk (show z=K*x from rfl) (by omega) (by nlinarith) (by omega) pu
  have : NeZero (size w q L r M) := ⟨by intro e;rw [e,mul_zero] at hc';omega⟩
  have even : size w q L r M % 2 = 0 := Nat.mod_eq_zero_of_dvd
    (dvd_mul_of_dvd_left (dvd_mul_right _ _) _)
  have ht : 0 < x*(q*r) := Nat.mul_pos (by omega) (Nat.mul_pos T.qpos T.rpos)
  exact from_finite even _ _ a b ht U E hu (by omega) s c hc'

#print axioms boost
end Parity
