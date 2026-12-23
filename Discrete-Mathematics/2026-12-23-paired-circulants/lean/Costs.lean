import Moduli

/-! Uniform estimates for both sets. They have different horizontal
lengths, different primes, and exactly the same two vertical scales. -/
namespace Twin
open Parity (width)
set_option maxHeartbeats 1800000

def budget (k x Q : ℕ) := (k+8)^3*x^2*Q
def threshold (k x Q M : ℕ) := 8*Q+2*((k+1)*x+1)*M+2+x

variable {k x w p t q j L R Q M H r s b : ℕ}

private theorem cost_est {d : ℕ} (hx : 1 ≤ x) (hp : p ≤ (k+3)*x)
    (e : width w q L ≤ (k+3)*Q) (f : width d r M ≤ (k+3)*x*H)
    (hb : b ≤ (k+3)*x*Q) (hb' : b ≤ (k+3)*x*H) :
    Wing.cost w d p q L r M b ≤ budget k x Q * H := by
  have y : q ≤ (k+3)*Q := le_trans (by unfold width; omega) e
  have z : r+M ≤ (k+3)*x*H := by
    apply le_trans _ f
    unfold width
    nlinarith
  have z' : r ≤ (k+3)*x*H := by omega
  have y' : q ≤ (k+3)*x*Q := y.trans (Nat.mul_le_mul_right Q
    (Nat.le_mul_of_pos_right _ hx))
  have fin : (k+3)^3+14*(k+3)^2 ≤ (k+8)^3 := by nlinarith
  calc
    _ ≤ (k+3)*x*((k+3)*Q)*((k+3)*x*H) + 8*((k+3)*x*Q)*((k+3)*x*H) +
        2*((k+3)*x*H*((k+3)*x*Q)+(k+3)*x*Q*((k+3)*x*H)+
          (k+3)*x*Q*((k+3)*x*H)) := by
      unfold Wing.cost
      rw [sq b]
      exact Nat.add_le_add (Nat.add_le_add (Nat.mul_le_mul (Nat.mul_le_mul hp e) f)
        (Nat.mul_le_mul (Nat.mul_le_mul_left _ y') z'))
        (Nat.mul_le_mul_left _ (Nat.add_le_add (Nat.add_le_add (Nat.mul_le_mul z' hb)
          (Nat.mul_le_mul hb z)) (Nat.mul_le_mul hb hb')))
    _ = ((k+3)^3+14*(k+3)^2)*x^2*Q*H := by ring
    _ ≤ _ := Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ fin))

private theorem small {v y l : ℕ} (F : Frame k x w p t q j L R Q M)
    (hH : threshold k x Q M ≤ H) (vp : p ≤ v) (vt : v ≤ t)
    (l₁ : l ≤ 2*L) (eq : y+l=R) (he : r+M=v*H) :
    k*x*H ≤ r ∧ 2 < r ∧ v ≤ r ∧
    0 < x*R ∧ (3*((k+1)*x)+1)*(y*(y+l)) ≤ (x*R)^2 ∧ x*R+x*R < r+M ∧
    Wing.cost w ((k+1)*x) v y l r M (x*R) ≤ budget k x Q * H := by
  have hk := F.kpos
  have hx := F.xpos
  have hm := F.mpos
  have hl := F.lpos
  have hw := F.wide
  have hR := F.eq
  have lo := F.lo
  have hi := F.hi
  unfold threshold at hH
  have hX : 1 ≤ x := by omega
  have hXH : H ≤ x*H := Nat.le_mul_of_pos_left _ hX
  have low : k*x*H + x*H + H ≤ v*H := by
    rw [← add_mul,← add_one_mul]
    apply Nat.mul_le_mul_right
    rw [add_mul k 1,one_mul] at lo
    omega
  have kx : x ≤ k*x := Nat.le_mul_of_pos_left _ hk
  have kH : x*H ≤ k*x*H := Nat.mul_le_mul_right _ kx
  have vH : v+H ≤ v*H := by
    have : 2 ≤ v := by rw [add_mul,one_mul] at lo;omega
    have : 2 ≤ H := by omega
    nlinarith
  have v0 : 2 < v := by rw [add_mul,one_mul] at lo;omega
  have upper : M ≤ 2*((k+1)*x+1)*M := Nat.le_mul_of_pos_left _ (by omega)
  have vr : v ≤ r := by omega
  have hq := F.qpos
  have hR' : R ≤ (k+3)*Q := by omega
  have hXQ : x*R ≤ (k+3)*x*Q := by
    rw [show (k+3)*x*Q=x*((k+3)*Q) by ring]
    exact Nat.mul_le_mul_left _ hR'
  have hbig : x*R+x*R < r+M := by
    have Hq : 2*(k+3)*Q < (k+1)*H := by
      have : 8*Q ≤ H := by omega
      nlinarith
    have hh := Nat.mul_lt_mul_of_pos_right Hq hX
    have h' : (k+1)*x*H ≤ v*H := Nat.mul_le_mul_right _ (by omega)
    rw [show 2*(k+3)*Q*x = (k+3)*x*Q+(k+3)*x*Q by ring,
      show (k+1)*H*x=(k+1)*x*H by ring] at hh
    omega
  refine ⟨by omega,by omega,vr,Nat.mul_pos hX (by omega),?_,hbig,?_⟩
  · rw [mul_pow,sq R]
    have : 3*((k+1)*x)+1 ≤ x^2 := by nlinarith
    exact Nat.mul_le_mul this (Nat.mul_le_mul (by omega) eq.le)
  · have len : width w y l ≤ (k+3)*Q := by
      unfold width
      have a := Nat.mul_le_mul_left (2*(w+1)) l₁
      rw [show 2*(w+1)*(2*L)=4*(w+1)*L by ring] at a
      omega
    have wid : width ((k+1)*x) r M ≤ (k+3)*x*H := by
      unfold width
      have a := Nat.mul_le_mul_right H (vt.trans hi)
      rw [show (k+3)*x*H=(k+2)*x*H+x*H by ring]
      omega
    apply cost_est hX (vt.trans (hi.trans (Nat.mul_le_mul_right _ (by omega)))) len wid hXQ
    exact hXQ.trans (Nat.mul_le_mul_left _ (by omega))

theorem Frame.build [NeZero w] (F : Frame k x w p t q j L R Q M)
    {φ : ZMod w →+ ZMod 2} (g : Good w φ ((k+1)*x))
    (hH : threshold k x Q M ≤ H) (Y : Final p t M H r s) :
    Three (ZMod (order w R H q r p j s t)) (2*budget k x Q*H) ∧
    (w*(k*Q*H))*((k*Q*(k*x*H*(k*x)))*(k*Q*(k*x*H*(k*x)))) ≤ order w R H q r p j s t := by
  have y₁ := Y.a
  have y₂ := Y.b
  have hl := F.lpos
  have hk := F.kpos
  have hx := F.xpos
  have ht := F.lt
  have lo := F.lo
  have hr := F.eq
  have hj := F.eq'
  have hq := F.qlo
  have hq' := F.jlo
  have pos := Nat.mul_pos hk F.qpos
  have z : k*x ≤ p := by rw [add_mul,one_mul] at lo;omega
  have : Fact p.Prime := ⟨F.prime⟩
  have : Fact t.Prime := ⟨F.prime'⟩
  obtain ⟨a,u,v,b,b₁,b₂,c⟩ := small F hH le_rfl ht.le le_rfl hr y₁
  obtain ⟨a',u',v',b',b₁',b₂',c'⟩ := small F hH ht.le le_rfl (by omega) hj y₂
  have cp : (2*L).Coprime R := by
    have : 2 ∣ L := dvd_trans (Nat.dvd_factorial (by decide) (by have := F.big;omega)) F.lfact
    exact (F.lc.of_dvd_left this).mul_left F.lc
  have rM : M.Coprime (r+M) := Nat.coprime_add_self_right.mpr Y.mr
  have sM : M.Coprime (s+M) := Nat.coprime_add_self_right.mpr Y.ms
  have A := Wing.fit g F.big 0 (by omega) (by omega)
    (dvd_mul_of_dvd_right F.lfact 2) (by rwa [hr]) u F.mpos F.dm rM y₁
    (Y.h.of_dvd_left (dvd_mul_right _ _)) lo v b b₁ b₂ hr c
  have B := Wing.fit g F.big 1 (by omega) hl F.lfact (by rw [hj]; exact F.lc) u'
    F.mpos F.dm sM y₂ (Y.h.of_dvd_left (dvd_mul_left _ _)) (lo.trans ht) v' b' b₁' b₂' hj c'
  constructor
  · rw [two_mul,add_mul]
    exact Three.send (F.iso Y) (join A B)
  · exact Nat.mul_le_mul (Nat.mul_le_mul_left _ (Nat.mul_le_mul_right H (by omega)))
      (Nat.mul_le_mul (Nat.mul_le_mul hq (Nat.mul_le_mul a z))
        (Nat.mul_le_mul (hq.trans hq') (Nat.mul_le_mul a' (z.trans ht.le))))

#print axioms Frame.build
end Twin
