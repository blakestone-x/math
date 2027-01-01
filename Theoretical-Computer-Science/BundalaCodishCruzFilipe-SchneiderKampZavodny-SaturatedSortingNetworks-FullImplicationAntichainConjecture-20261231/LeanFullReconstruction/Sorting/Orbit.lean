import Sorting.Degrees
namespace Sorting
namespace Orbit
variable {I : Type*}
def perm (L : Layer I) : Equiv.Perm I := ⟨L.mate,L.mate,L.inv,L.inv⟩
def rot (S T : Layer I) : Equiv.Perm I := perm T * perm S

theorem perm_apply (L : Layer I) (x : I) : perm L x=L.mate x := rfl
theorem perm_inv (L : Layer I) : (perm L)⁻¹=perm L := rfl
theorem perm_sq (L : Layer I) : perm L*perm L=1 := by
  ext x; exact L.inv x
theorem rot_inv (S T : Layer I) : (rot S T)⁻¹=rot T S := by simp [rot,mul_inv_rev,perm_inv]
theorem rot_apply (S T : Layer I) (x : I) : rot S T x=T.mate (S.mate x) := rfl

theorem pow_shift (p : Equiv.Perm I) (k l : ℤ) (x : I) :
    (p^k) ((p^l) x)=(p^(k+l)) x := by rw [zpow_add];rfl

theorem flip_pow (S T : Layer I) (k : ℤ) (x : I) :
    S.mate (((rot S T)^k) x)=((rot S T)^(-k)) (S.mate x) := by
  have hconj : (MulAut.conj (perm S)) (rot S T)=(rot S T)⁻¹ := by
    rw [MulAut.conj_apply,rot_inv,rot,rot,perm_inv]
    simp only [mul_assoc,perm_sq,mul_one]
  have h := map_zpow (MulAut.conj (perm S)) (rot S T) k
  rw [hconj,inv_zpow,← zpow_neg] at h
  have h' := congrArg (fun p : Equiv.Perm I => p (S.mate x)) h
  change (perm S * (rot S T)^k * (perm S)⁻¹) (S.mate x) = _ at h'
  simpa [Equiv.Perm.mul_apply,perm_inv,perm_apply,S.inv x] using h'

theorem T_rot (S T : Layer I) (x : I) : T.mate x=rot S T (S.mate x) := by rw [rot_apply,S.inv]
theorem flip_pow_T (S T : Layer I) (k : ℤ) (x : I) :
    T.mate (((rot S T)^k) x)=((rot S T)^(-k)) (T.mate x) := by
  rw [T_rot S T _ ,flip_pow,T_rot S T x]
  have h : (rot S T) = (rot S T)^(1:ℤ) := by simp
  calc
    _ = ((rot S T)^(1:ℤ)) (((rot S T)^(-k)) (S.mate x)) := by rw [← h]
    _ = ((rot S T)^(1-k)) (S.mate x) := by rw [pow_shift]; ring_nf
    _ = ((rot S T)^(-k+1)) (S.mate x) := by rw [show 1-k = -k+1 by omega]
    _ = ((rot S T)^(-k)) (((rot S T)^(1:ℤ)) (S.mate x)) := (pow_shift _ _ _ _).symm
    _ = _ := by rw [←h]

theorem reflection_well_defined (p : Equiv.Perm I) (x : I) {k l : ℤ}
    (h : (p^k) x=(p^l) x) : (p^(-k)) x=(p^(-l)) x := by
  have hh := congrArg (fun y => (p^(-k-l)) y) h
  dsimp only at hh
  rw [pow_shift,pow_shift] at hh
  have h₁ : -k-l+k = -l := by ring
  have h₂ : -k-l+l = -k := by ring
  rw [h₁,h₂] at hh
  exact hh.symm

theorem reflection_shift_well_defined (p : Equiv.Perm I) (x : I) {k l c : ℤ}
    (h : (p^k) x=(p^l) x) : (p^(c-k)) x=(p^(c-l)) x := by
  have hh := congrArg (fun y => (p^c) y) (reflection_well_defined p x h)
  dsimp only at hh
  rw [pow_shift,pow_shift] at hh
  simpa [sub_eq_add_neg] using hh

theorem orbit_transfer (p : Equiv.Perm I) (x : I) {k l m : ℤ}
    (h : (p^k) x=(p^l) x) : (p^k) ((p^m) x)=(p^l) ((p^m) x) := by
  rw [pow_shift,pow_shift,add_comm k m,add_comm l m,←pow_shift,←pow_shift,h]

def inOrbit (p : Equiv.Perm I) (x y : I) : Prop := ∃ k : ℤ,(p^k) x=y
theorem orbit_refl (p : Equiv.Perm I) (x : I) : inOrbit p x x := ⟨0,by simp⟩
theorem orbit_symm {p : Equiv.Perm I} {x y : I} (h : inOrbit p x y) : inOrbit p y x := by
  obtain ⟨k,rfl⟩ := h
  exact ⟨-k,by rw [pow_shift];simp⟩
theorem orbit_trans {p : Equiv.Perm I} {x y z : I} (h : inOrbit p x y) (h' : inOrbit p y z) :
    inOrbit p x z := by
  obtain ⟨k,rfl⟩ := h
  obtain ⟨l,rfl⟩ := h'
  exact ⟨l+k,(pow_shift _ _ _ _).symm⟩

theorem orbit_flip (S T : Layer I) {x y : I} (h : inOrbit (rot S T) x y) :
    inOrbit (rot S T) (S.mate x) (S.mate y) := by
  obtain ⟨k,rfl⟩ := h
  exact ⟨-k,(flip_pow S T k x).symm⟩

theorem orbit_flip_T (S T : Layer I) {x y : I} (h : inOrbit (rot S T) x y) :
    inOrbit (rot S T) (T.mate x) (T.mate y) := by
  obtain ⟨k,rfl⟩ := h
  exact ⟨-k,(flip_pow_T S T k x).symm⟩

end Orbit
end Sorting

#print axioms Sorting.Orbit.perm
#print axioms Sorting.Orbit.rot
#print axioms Sorting.Orbit.perm_apply
#print axioms Sorting.Orbit.perm_inv
#print axioms Sorting.Orbit.perm_sq
#print axioms Sorting.Orbit.rot_inv
#print axioms Sorting.Orbit.rot_apply
#print axioms Sorting.Orbit.pow_shift
#print axioms Sorting.Orbit.flip_pow
#print axioms Sorting.Orbit.T_rot
#print axioms Sorting.Orbit.flip_pow_T
#print axioms Sorting.Orbit.reflection_well_defined
#print axioms Sorting.Orbit.reflection_shift_well_defined
#print axioms Sorting.Orbit.orbit_transfer
#print axioms Sorting.Orbit.inOrbit
#print axioms Sorting.Orbit.orbit_refl
#print axioms Sorting.Orbit.orbit_symm
#print axioms Sorting.Orbit.orbit_trans
#print axioms Sorting.Orbit.orbit_flip
#print axioms Sorting.Orbit.orbit_flip_T
