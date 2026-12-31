import Hol.Obstruction
namespace HolReal
set_option linter.unusedSectionVars false
variable {n : ℕ} [NeZero n]

theorem center_translation (w : Aff (ZMod n)) (hw : ∀ z,w*z=z*w) :
    w.lin=1 ∧ w.shift+w.shift=0 := by
  have h := congrArg Aff.shift (hw ⟨1,1⟩)
  simp only [Aff.mul_shift,Units.val_one,mul_one,one_mul] at h
  have hlin : w.lin=1 := by
    apply Units.ext
    change (w.lin:ZMod n)=1
    exact add_left_cancel (h.trans (add_comm 1 w.shift))
  have h' := congrArg Aff.shift (hw ⟨0,-1⟩)
  simp only [Aff.mul_shift,mul_zero,add_zero,Units.val_neg,Units.val_one,neg_one_mul,zero_add] at h'
  exact ⟨hlin, by calc w.shift+w.shift=(-w.shift)+w.shift := congrArg (fun x=>x+w.shift) h'
      _=0 := neg_add_cancel _⟩

theorem central_nontrivial_half (w : Aff (ZMod n)) (hw : ∀ z,w*z=z*w) (hne : w≠1) :
    2*w.shift.val=n ∧ w=⟨((n/2:ℕ):ZMod n),1⟩ := by
  obtain ⟨hlin,ha⟩ := center_translation w hw
  have hz : w.shift≠0 := by intro h; exact hne (Aff.ext _ _ h hlin)
  have hp : 0<w.shift.val := Nat.pos_of_ne_zero (fun hh=>hz ((ZMod.val_eq_zero _).mp hh))
  have hlt : w.shift.val<n := ZMod.val_lt _
  have hd : n ∣ 2*w.shift.val := by
    apply (ZMod.natCast_eq_zero_iff _ n).mp
    push_cast
    rw [two_mul,ZMod.natCast_zmod_val,ha]
  obtain ⟨k,hk⟩ := hd
  have hk0 : k≠0 := by intro hh; rw [hh,mul_zero] at hk; omega
  have hk1 : k=1 := by
    by_contra! hh
    have h2 : 2≤k := by omega
    have h' := Nat.mul_le_mul_left n h2
    omega
  have he : 2*w.shift.val=n := by simpa [hk1] using hk
  refine ⟨he,Aff.ext _ _ ?_ hlin⟩
  have hval : w.shift.val=n/2 := by omega
  rw [←hval,ZMod.natCast_zmod_val]

theorem characteristicZeroNecessary {R : Type*} [Ring R] [CharZero R]
    (e : Rˣ ≃* Aff (ZMod n)) : n%4=2 := by
  let w := e (-1)
  have hcentral : ∀ z,w*z=z*w := by
    intro z
    obtain ⟨v,rfl⟩ := e.surjective z
    change e (-1)*e v=e v*e (-1)
    rw [←map_mul,←map_mul]
    apply congrArg e
    apply Units.ext
    simp
  have hne : w≠1 := by
    intro h
    have hh : (-1:Rˣ)=1 := e.injective (by rw [map_one]; exact h)
    have hc := congrArg Units.val hh
    change (-1:R)=1 at hc
    have hn : (2:R)=0 := by
      calc (2:R)=1-(-1) := by norm_num
        _=0 := by rw [hc,sub_self]
    exact (by norm_num : (2:ℕ)≠0) (by exact_mod_cast hn)
  obtain ⟨he,hw⟩ := central_nontrivial_half w hcentral hne
  have hn2 : n%2=0 := by omega
  by_contra! h
  have hn4 : 4 ∣ n := by omega
  letI : Finite (Aff (ZMod n)) := Finite.of_injective
    (fun w : Aff (ZMod n)=>(w.shift,w.lin)) (by intro x y h; exact Aff.ext _ _ (congrArg Prod.fst h) (congrArg Prod.snd h))
  letI : Finite Rˣ := Finite.of_injective e e.injective
  let H : Aff (ZMod n) := ⟨((n/4:ℕ):ZMod n),1⟩
  let S : Aff (ZMod n) := ⟨0,-1⟩
  let hU := e.symm H
  let sU := e.symm S
  have Hsq : H*H=w := by
    rw [hw]
    apply Aff.ext
    · change ((n/4:ℕ):ZMod n)+1*((n/4:ℕ):ZMod n)=_
      rw [one_mul,←Nat.cast_add]
      congr 1
      omega
    · simp [H]
  have Ssq : S*S=1 := by apply Aff.ext <;> simp [S]
  have SHS : S*H*S=H⁻¹ := by apply Aff.ext <;> simp [S,H]
  have hhU : hU*hU=(-1:Rˣ) := by
    apply e.injective
    simp only [map_mul,hU,MulEquiv.apply_symm_apply]
    exact Hsq
  have hsU : sU*sU=1 := by
    apply e.injective
    simp only [map_mul,sU,MulEquiv.apply_symm_apply,map_one]
    exact Ssq
  have hshU : sU*hU*sU=hU⁻¹ := by
    apply e.injective
    simp only [map_mul,map_inv,sU,hU,MulEquiv.apply_symm_apply]
    exact SHS
  have hh : (hU:R)*(hU:R)=-1 := by exact congrArg Units.val hhU
  have hs : (sU:R)*(sU:R)=1 := by exact congrArg Units.val hsU
  have hneg : (↑hU⁻¹:R)=-(hU:R) := by
    have h' := congrArg (fun x : R=>(↑hU⁻¹:R)*x) hh
    change (↑hU⁻¹:R)*((hU:R)*(hU:R))=(↑hU⁻¹:R)*(-1) at h'
    rw [←mul_assoc,Units.inv_mul,one_mul,mul_neg,mul_one] at h'
    have he' := congrArg Neg.neg h'
    simpa using he'.symm
  have hsh : (sU:R)*(hU:R)*(sU:R)=-(hU:R) := by
    have h' := congrArg Units.val hshU
    exact h'.trans hneg
  exact no_quaternion_reflection hU sU (by simpa [pow_two] using hh) (by simpa [pow_two] using hs) hsh

end HolReal

#print axioms HolReal.center_translation
#print axioms HolReal.central_nontrivial_half
#print axioms HolReal.characteristicZeroNecessary
