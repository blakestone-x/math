import Join
import Mathlib.Data.Nat.Prime.Factorial

/-! Simultaneous moduli. The short scales are chosen once, before the
arithmetic progression in the last common factor H. -/
namespace Twin
open Finset
set_option maxHeartbeats 1600000

structure Frame (k x w p t q j L R Q M : ℕ) : Prop where
  kpos : 1 ≤ k
  xpos : 3*k+5 ≤ x
  big : 8 < w
  lo : (k+1)*x < p
  lt : p < t
  hi : t ≤ (k+2)*x
  prime : p.Prime
  prime' : t.Prime
  qlo : k*Q ≤ q
  jlo : q ≤ j
  eq : q+2*L = R
  eq' : j+L = R
  wide : R + 4*(w+1)*L + 2 ≤ (k+3)*Q
  qpos : 0 < Q
  lpos : 0 < L
  lfact : w.factorial ∣ L
  lc : L.Coprime R
  wc : w.Coprime R
  qc : q.Coprime j
  first : (w*R).Coprime (q*j)
  mpos : 0 < M
  dm : ((k+1)*x).factorial ∣ M
  wm : w*R*(q*j) ∣ M
  pc : (p*t).Coprime M

private theorem avoid {d w : ℕ} (hw : 0 < w) (dw : w ≤ 2*d^2) (hd : 2 < d)
    {p t u : ℕ} (hp : p.Prime) (ht : t.Prime) (hu : u.Prime)
    (a : d<p) (b : d<t) (c : d<u) (i : p≠t) (j : p≠u) (k : t≠u) :
    p.Coprime w ∨ t.Coprime w ∨ u.Coprime w := by
  by_contra! h
  obtain ⟨y,z,v⟩ := h
  change ¬p.Coprime w at y
  change ¬t.Coprime w at z
  change ¬u.Coprime w at v
  rw [hp.coprime_iff_not_dvd,not_not] at y
  rw [ht.coprime_iff_not_dvd,not_not] at z
  rw [hu.coprime_iff_not_dvd,not_not] at v
  have dt := ((Nat.coprime_primes ht hu).mpr k).mul_dvd_of_dvd_of_dvd z v
  have dp := (((Nat.coprime_primes hp ht).mpr i).mul_right
    ((Nat.coprime_primes hp hu).mpr j)).mul_dvd_of_dvd_of_dvd y dt
  have l : 2*d^2 < p*(t*u) := by
    rw [sq]
    exact Nat.mul_lt_mul_of_lt_of_lt (by omega) (Nat.mul_lt_mul_of_lt_of_lt b c)
  exact l.not_ge ((Nat.le_of_dvd hw dp).trans dw)

private theorem chooseTwo {d w u : ℕ} (hw : 0 < w) (dw : w ≤ 2*d^2) (hd : 2 < d)
    (P : Fin 6 → ℕ) (inj : Function.Injective P)
    (hp : ∀ i, (P i).Prime ∧ d < P i ∧ P i ≤ u) :
    ∃ p t : ℕ, d < p ∧ p < t ∧ t ≤ u ∧ p.Prime ∧ t.Prime ∧ (p*t).Coprime w := by
  have sel (a b c : Fin 6) (ab : a≠b) (ac : a≠c) (bc : b≠c) :
      ∃ i, (i=a ∨ i=b ∨ i=c) ∧ (P i).Coprime w := by
    rcases avoid hw dw hd (hp a).1 (hp b).1 (hp c).1
      (hp a).2.1 (hp b).2.1 (hp c).2.1 (inj.ne ab) (inj.ne ac) (inj.ne bc) with e|e|e
    · exact ⟨a,by simp,e⟩
    · exact ⟨b,by simp,e⟩
    · exact ⟨c,by simp,e⟩
  obtain ⟨a,ha,ca⟩ := sel 0 1 2 (by decide) (by decide) (by decide)
  obtain ⟨b,hb,cb⟩ := sel 3 4 5 (by decide) (by decide) (by decide)
  have ne : P a ≠ P b := inj.ne (by rcases ha with rfl|rfl|rfl <;>
    rcases hb with rfl|rfl|rfl <;> decide)
  rcases lt_or_gt_of_ne ne with h|h
  · exact ⟨_,_,(hp a).2.1,h,(hp b).2.2,(hp a).1,(hp b).1,ca.mul_left cb⟩
  exact ⟨_,_,(hp b).2.1,h,(hp a).2.2,(hp b).1,(hp a).1,cb.mul_left ca⟩

private theorem prepare {k x w p t : ℕ} (hk : 1 ≤ k) (hx : 3*k+5 ≤ x) (hw : 8 < w)
    (lo : (k+1)*x < p) (lt : p<t) (hi : t ≤ (k+2)*x)
    (pp : p.Prime) (pt : t.Prime) (cp : (p*t).Coprime w) :
    ∃ q j L R Q M, Frame k x w p t q j L R Q M := by
  let L := 2*w*(w.factorial*(p*t))
  let Q := 10*(w+1)*L
  let q := k*Q + 1
  let j := q+L
  let R := j+L
  let W := w*R*(q*j)
  let M := W*((k+1)*x).factorial
  have h₀ := Nat.factorial_pos w
  have h₁ := pp.pos
  have h₂ := pt.pos
  have hl : 0 < L := by unfold L; positivity
  have hq : 0 < Q := by unfold Q; positivity
  have hm : 0 < M := by
    have := Nat.factorial_pos ((k+1)*x)
    unfold M W R j q
    positivity
  have hq' : L.Coprime q := by
    rw [show q=k*(10*(w+1))*L+1 by unfold q Q;ring,Nat.coprime_mul_right_add_right]
    simp
  have hj : L.Coprime j := Nat.coprime_add_self_right.mpr hq'
  have hr : L.Coprime R := Nat.coprime_add_self_right.mpr hj
  have wc : w ∣ L := dvd_mul_of_dvd_left (dvd_mul_left _ _) _
  have pc : p*t ∣ L := dvd_mul_of_dvd_right (dvd_mul_left _ _) _
  have h2 : 2 ∣ L := dvd_mul_of_dvd_left (dvd_mul_right _ _) _
  have qr : q.Coprime R := by
    rw [show R=2*L+q by unfold R j;ring,Nat.coprime_add_self_right]
    exact (hq'.of_dvd_left h2).symm.mul_right hq'.symm
  have jr : j.Coprime R := by
    unfold R
    rw [add_comm,Nat.coprime_add_self_right]
    exact hj.symm
  have jq : q.Coprime j := by
    unfold j
    rw [add_comm,Nat.coprime_add_self_right]
    exact hq'.symm
  have fac (v : ℕ) (hv : Nat.Prime v) (g : (k+1)*x < v) :
      v.Coprime ((k+1)*x).factorial := hv.coprime_iff_not_dvd.mpr
    (by rw [hv.dvd_factorial];omega)
  have pM : (p*t).Coprime M :=
    ((cp.mul_right (hr.of_dvd_left pc)).mul_right
      ((hq'.of_dvd_left pc).mul_right (hj.of_dvd_left pc))).mul_right
      ((fac _ pp lo).mul_left (fac _ pt (lo.trans lt)))
  refine ⟨q,j,L,R,Q,M,hk,hx,hw,lo,lt,hi,pp,pt,by unfold q;omega,by unfold j;omega,
    by unfold R j;omega,rfl,?_,hq,hl,dvd_mul_of_dvd_right (dvd_mul_right _ _) _,
    hr,hr.of_dvd_left wc,jq,((hq'.of_dvd_left wc).mul_right (hj.of_dvd_left wc)).mul_left
      (qr.symm.mul_right jr.symm),hm,dvd_mul_left _ _,dvd_mul_right _ _,pM⟩
  unfold R j q
  rw [add_mul k]
  unfold Q
  nlinarith

theorem frame (K : ℕ) (hK : 1 ≤ K) :
    ∃ (x w p t q j L R Q M : ℕ) (_ : NeZero w) (φ : ZMod w →+ ZMod 2),
      Frame (16*K) x w p t q j L R Q M ∧ Good w φ ((16*K+1)*x) ∧
      w%2=0 ∧ 198*K^2*x^2 ≤ w := by
  let k := 16*K
  have hk : 1 ≤ k := by unfold k;omega
  obtain ⟨D,g⟩ := paired (198*K^2) ((k+1)^2) (by positivity) (by unfold k;nlinarith)
  obtain ⟨x,P,hx,inj,hp⟩ := Lewis.cluster 6 (k+1) (D+3*k+5) (by decide) (by omega)
  have hx' : 3*k+5 ≤ x := by omega
  have d : x ≤ (k+1)*x := Nat.le_mul_of_pos_left x (by omega)
  obtain ⟨w,nw,φ,even,gap,basis⟩ := g ((k+1)*x) (by omega)
  have lower : 198*K^2*x^2 < w := by
    have a : (k+1)^2*(198*K^2*x^2) < (k+1)^2*w := by
      rw [show (k+1)^2*(198*K^2*x^2) = 198*K^2*((k+1)*x)^2 by ring]
      exact gap
    exact Nat.lt_of_mul_lt_mul_left a
  have hw : 8 < w := by
    have : 0 < x := by omega
    have l : 0 < K^2*x^2 := by positivity
    nlinarith
  obtain ⟨p,t,lo,lt,hi,pp,pt,cp⟩ := chooseTwo (NeZero.pos w) basis.upper
    (by omega) P inj hp
  obtain ⟨q,j,L,R,Q,M,h⟩ := prepare hk hx' hw lo lt hi pp pt cp
  exact ⟨x,w,p,t,q,j,L,R,Q,M,nw,φ,h,basis,even,lower.le⟩
#print axioms frame
end Twin
