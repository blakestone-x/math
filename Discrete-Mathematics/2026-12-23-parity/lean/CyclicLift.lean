import TwoLayers
import Mathlib.Data.Nat.Prime.Factorial
import Mathlib.RingTheory.Int.Basic
/-! Arithmetic progressions for the two lifts. Only one prime is needed. -/
namespace Parity
open Finset

set_option maxHeartbeats 1000000

def size (w q L r M : ℕ) := 2*w*(q*((q+L)*(r*(r+M))))

def margin (n L : ℕ) := 2*(n+1)*L+2

structure Params (w p K q L r M h : ℕ) : Prop where
  qpos : 0 < q
  lpos : 0 < L
  lfact : w.factorial ∣ L
  lc : L.Coprime (q+L)
  rpos : 0 < r
  mpos : 0 < M
  mfact : (p-1).factorial ∣ M
  mc : M.Coprime (r+M)
  split : r+M = p*h
  pr : p ≤ r
  first : K*margin w L ≤ q
  second : K*margin (p-1) M ≤ r
  wq : (2*w).Coprime q
  wR : (2*w).Coprime (q+L)
  qR : q.Coprime (q+L)
  rest : (2*w*(q*(q+L))).Coprime (r*(r+M))
  last : r.Coprime (r+M)

private theorem progression (m A : ℕ) (hm : 0 < m) :
    ∃ x, A ≤ x ∧ 0 < x ∧ m.Coprime x := by
  exact ⟨1+m*A,by have := Nat.le_mul_of_pos_left A hm;omega,by omega,
    (Nat.coprime_add_mul_left_right _ _ _).mpr (Nat.coprime_one_right _)⟩

private theorem neighbors {n m : ℕ} (h : m.Coprime (n+m)) :
    m.Coprime n ∧ n.Coprime (n+m) := by
  have c := Nat.coprime_add_self_right.mp h
  exact ⟨c,by rw [add_comm];exact Nat.coprime_add_self_right.mpr c.symm⟩

theorem params {w p : ℕ} (K : ℕ) (hw : 0<w) (hp : p.Prime)
    (hc : p.Coprime w) (ht : 2<p) :
    ∃ q L r M h, Params w p K q L r M h := by
  let L := 2*w*(w.factorial*p)
  have hl : 0<L := by have := Nat.factorial_pos w;unfold L; positivity
  obtain ⟨q,h₁,hq,g⟩ := progression L (K*margin w L) hl
  have g' := Nat.coprime_add_self_right.mpr g
  have dv : 2*w ∣ L := dvd_mul_right _ _
  have dv' : p ∣ L := dvd_mul_of_dvd_right (dvd_mul_left _ _) _
  let W := 2*w*(q*(q+L))
  let M := W*(p-1).factorial
  have hm : 0 < M := by
    have := Nat.factorial_pos (p-1)
    unfold M W
    positivity
  have h2 : p.Coprime 2 := hp.coprime_iff_not_dvd.mpr
    (fun d => (not_le.mpr ht) (Nat.le_of_dvd (by decide) d))
  have cp : p.Coprime M :=
    (h2.mul_right hc |>.mul_right ((g.of_dvd_left dv').mul_right
      (g'.of_dvd_left dv'))).mul_right (hp.coprime_iff_not_dvd.mpr
        (by rw [hp.dvd_factorial];omega))
  obtain ⟨h,hh,_,ch⟩ := progression M (M+p+K*margin (p-1) M) hm
  let r := p*h-M
  have ge := Nat.le_mul_of_pos_left h hp.pos
  have he : r+M = p*h := by unfold r;omega
  have hmc : M.Coprime (r+M) := by rw [he];exact cp.symm.mul_right ch
  obtain ⟨cm,fr⟩ := neighbors hmc
  exact ⟨q,L,r,M,h,hq,hl,dvd_mul_of_dvd_right (dvd_mul_right _ _) _,g',
    by omega,hm,dvd_mul_left _ _,hmc,he,by omega,h₁,by omega,
    g.of_dvd_left dv,g'.of_dvd_left dv,(neighbors g').2,
    (cm.mul_right hmc).of_dvd_left (dvd_mul_right _ _),fr⟩

variable {w p K q L r M h : ℕ}

noncomputable def Params.crt (P : Params w p K q L r M h) :
    Space w q (q+L) r (r+M) ≃+ ZMod (size w q L r M) := by
  obtain ⟨a,b⟩ := Nat.coprime_mul_iff_left.mp P.rest
  obtain ⟨c,d⟩ := Nat.coprime_mul_iff_left.mp b
  have e := P.wq.mul_right (P.wR.mul_right a)
  have f := P.qR.mul_right c
  exact ((ZMod.chineseRemainder e).trans (RingEquiv.prodCongr (RingEquiv.refl _)
    ((ZMod.chineseRemainder f).trans (RingEquiv.prodCongr (RingEquiv.refl _)
    ((ZMod.chineseRemainder d).trans (RingEquiv.prodCongr (RingEquiv.refl _)
    (ZMod.chineseRemainder P.last))))))).toAddEquiv.symm

theorem cyclic_lift [NeZero w] [Fact p.Prime] {d : ℕ}
    (P : Params w p K q L r M h) (hp : d < p)
    (S : Finset (ZMod w)) (hs : S.card ≤ d) (hn : ∀ x ∈ S, -x ∈ S)
    (ha : ∀ z : ZMod w, ∃ x ∈ S, ∃ y ∈ S, x+y=z) :
    ∃ T E : Finset (ZMod (size w q L r M)),
      T.card ≤ cost w p q L r M h ∧ E.card ≤ loss w d p q L r M ∧
      (∀ x ∈ T, -x ∈ T) ∧
      ∀ z, z ∉ E → ∃ x ∈ T, ∃ y ∈ T, x+y=z := by
  obtain ⟨T,E,ht,he,s,c⟩ := two_layers P.qpos P.lpos P.lfact P.lc
    P.rpos P.mpos P.mfact P.mc P.split hp S hs hn ha
  refine ⟨T.image P.crt,E.image P.crt,card_image_le.trans ht,card_image_le.trans he,?_,?_⟩
  · intro x hx
    obtain ⟨y,hy,rfl⟩ := mem_image.mp hx
    exact mem_image.mpr ⟨-y,s _ hy,map_neg P.crt y⟩
  intro z hz
  have h₀ : P.crt.symm z ∉ E := fun g => hz (mem_image.mpr ⟨_,g,P.crt.apply_symm_apply z⟩)
  obtain ⟨x,hx,y,hy,eq⟩ := c _ h₀
  exact ⟨_,mem_image_of_mem _ hx,_,mem_image_of_mem _ hy,
    by rw [← map_add,eq,P.crt.apply_symm_apply]⟩

#print axioms cyclic_lift
end Parity
