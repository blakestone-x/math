import Frame

/-! Three growing moduli. Take H = M + p t (1 + M n). Then p H - M
and t H - M are coprime: any shared divisor divides (t-p) H. -/
namespace Twin
open Finset
set_option maxHeartbeats 1500000

structure Final (p t M H r s : ℕ) : Prop where
  a : r+M = p*H
  b : s+M = t*H
  h : (p*t).Coprime H
  mh : M.Coprime H
  mr : M.Coprime r
  ms : M.Coprime s
  pr : (p*t).Coprime r
  ps : (p*t).Coprime s
  hr : H.Coprime r
  hs : H.Coprime s
  rs : r.Coprime s

variable {k x w p t q j L R Q M H r s : ℕ}

private theorem one_side {v u n : ℕ} (pv : 2 < v) (pu : 2 < u) (V : v.Prime)
    (U : u.Prime) (bound : v ≤ 2*u) (div : v*u ∣ n) (mv : (v*u).Coprime M)
    (mh : M.Coprime H) (h : H=M+n) (eq : r+M=v*H) :
    M.Coprime r ∧ (v*u).Coprime r ∧ H.Coprime r := by
  have g : M.Coprime (r+M) := by
    rw [eq]
    exact (mv.of_dvd_left (dvd_mul_right v u)).symm.mul_right mh
  have m := Nat.coprime_add_self_right.mp g
  have b : r.Coprime (v*H) := by rw [← eq,add_comm,Nat.coprime_add_self_right];exact m.symm
  obtain ⟨bv,bh⟩ := Nat.coprime_mul_iff_right.mp b
  have dm : u ∣ v*n := dvd_mul_of_dvd_right (dvd_trans (dvd_mul_left _ _) div) _
  obtain ⟨i,hi⟩ := dm
  have e : r = u*i + (v-1)*M := by
    rw [← hi,Nat.sub_mul,one_mul]
    rw [h,mul_add] at eq
    have := Nat.le_mul_of_pos_left M V.pos
    omega
  have c : u.Coprime r := by
    rw [e,Nat.coprime_mul_left_add_right]
    exact (large_prime _ _ U V pu pv bound).symm.mul_right (mv.of_dvd_left (dvd_mul_left _ _))
  exact ⟨m,bv.symm.mul_left c,bh.symm⟩

theorem Frame.progression (F : Frame k x w p t q j L R Q M) {n : ℕ}
    (e : H=M+p*t*(1+M*n)) : ∃ r s, Final p t M H r s := by
  have dm := F.dm
  have lo := F.lo
  have lt := F.lt
  have hi := F.hi
  have hx := F.xpos
  have hdx : x ≤ (k+1)*x := Nat.le_mul_of_pos_left _ (by omega)
  rw [show (k+2)*x=(k+1)*x+x by ring] at hi
  have mh : M.Coprime H := by
    rw [e,add_comm,Nat.coprime_add_self_right]
    exact F.pc.symm.mul_right ((Nat.coprime_add_mul_left_right _ _ _).mpr
      (Nat.coprime_one_right _))
  have ph : (p*t).Coprime H := by
    rw [e,Nat.coprime_add_mul_left_right]
    exact F.pc
  let r := p*H-M
  let s := t*H-M
  have h₁ : r+M=p*H := Nat.sub_add_cancel (le_trans (by omega : M ≤ H)
    (Nat.le_mul_of_pos_left _ F.prime.pos))
  have h₂ : s+M=t*H := Nat.sub_add_cancel (le_trans (by omega : M ≤ H)
    (Nat.le_mul_of_pos_left _ F.prime'.pos))
  obtain ⟨mr,pr,hr⟩ := one_side (by omega) (by omega) F.prime F.prime'
    (by omega) (dvd_mul_right _ _) F.pc mh e h₁
  obtain ⟨ms,ps,hs⟩ := one_side (by omega) (by omega) F.prime' F.prime
    (by omega) (dvd_mul_of_dvd_left (by rw [mul_comm]) _)
    (by rw [mul_comm];exact F.pc) mh e h₂
  rw [mul_comm t p] at ps
  have delta : t-p ∣ M := dvd_trans (Nat.dvd_factorial (by omega) (by omega)) dm
  have eq : s=(t-p)*H+r := by
    rw [Nat.sub_mul]
    have := Nat.mul_le_mul_right H lt.le
    omega
  have rs : r.Coprime s := by
    rw [eq,Nat.coprime_add_self_right]
    exact (mr.of_dvd_left delta).symm.mul_right hr.symm
  exact ⟨r,s,h₁,h₂,ph,mh,mr,ms,pr,ps,hr,hs,rs⟩

def order (w R H q r p j s t : ℕ) := (w*(R*H))*((q*(r*p))*(j*(s*t)))

private noncomputable def merge {m n : ℕ} {A B : Type} [AddCommGroup A] [AddCommGroup B]
    (h : m.Coprime n) (e : A ≃+ ZMod m) (f : B ≃+ ZMod n) :
    A × B ≃+ ZMod (m*n) := (e.prodCongr f).trans (ZMod.chineseRemainder h).toAddEquiv.symm

noncomputable def Frame.iso (F : Frame k x w p t q j L R Q M) (Y : Final p t M H r s) :
    Core w R H × Index q r p × Index j s t ≃+ ZMod (order w R H q r p j s t) := by
  have f := F.first
  have g := F.pc.of_dvd_right F.wm
  have l := F.wc
  have i := F.qc
  have u := Y.mh.of_dvd_left F.wm
  have v := Y.mr.of_dvd_left F.wm
  have z := Y.ms.of_dvd_left F.wm
  have pt := (Nat.coprime_primes F.prime F.prime').mpr F.lt.ne
  obtain ⟨_,_,a,_,_,_,b,c,d,e,o⟩ := Y
  simp only [Nat.coprime_mul_iff_left,Nat.coprime_mul_iff_right] at f g u v z a b c
  rcases f with ⟨⟨hleft,hright⟩,⟨hleft,hright⟩⟩
  rcases g with ⟨⟨⟨hleft,hright⟩,⟨hleft,hright⟩⟩,⟨⟨hleft,hright⟩,⟨hleft,hright⟩⟩⟩
  rcases u with ⟨⟨hleft,hright⟩,⟨hleft,hright⟩⟩
  rcases v with ⟨⟨hleft,hright⟩,⟨hleft,hright⟩⟩
  rcases z with ⟨⟨hleft,hright⟩,⟨hleft,hright⟩⟩
  rcases a with ⟨hleft,hright⟩
  rcases b with ⟨hleft,hright⟩
  rcases c with ⟨hleft,hright⟩
  let id (m : ℕ) := AddEquiv.refl (ZMod m)
  refine merge ?_ (merge ?_ (id w) (merge ?_ (id R) (id H)))
    (merge ?_ (merge ?_ (id q) (merge ?_ (id r) (id p)))
      (merge ?_ (id j) (merge ?_ (id s) (id t))))
  all_goals
    try simp only [Nat.coprime_mul_iff_left,Nat.coprime_mul_iff_right]
    repeat' first | constructor | assumption | apply Nat.Coprime.symm; assumption

theorem Three.send {G : Type} [AddCommGroup G] {C n : ℕ} (e : G ≃+ ZMod n)
    (h : Three G C) : Three (ZMod n) C := by
  classical
  obtain ⟨A,ha,s,f,c⟩ := h
  refine ⟨A.image e,card_image_le.trans ha,?_,?_,?_⟩
  · intro x hx
    obtain ⟨y,hy,rfl⟩ := mem_image.mp hx
    exact mem_image.mpr ⟨-y,s _ hy,map_neg e y⟩
  · intro x hx eq
    obtain ⟨y,hy,rfl⟩ := mem_image.mp hx
    exact f y hy (e.injective ((map_neg e _).trans eq))
  · intro z
    obtain ⟨x,hx,y,hy,u,hu,he⟩ := c (e.symm z)
    exact ⟨_,mem_image_of_mem _ hx,_,mem_image_of_mem _ hy,_,mem_image_of_mem _ hu,
      by rw [← map_add,← map_add,he,e.apply_symm_apply]⟩
end Twin
