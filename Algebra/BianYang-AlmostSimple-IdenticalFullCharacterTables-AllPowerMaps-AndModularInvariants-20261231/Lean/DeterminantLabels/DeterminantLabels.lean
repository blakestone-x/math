import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic
namespace DeterminantLabels
open Finset
open scoped BigOperators

def geom (p c : ℕ) : ℕ := ∑ i ∈ range c, p^i

theorem linear_power_mod (l d i : ℕ) (h : l ∣ d) :
    (d+1)^i ≡ 1+i*d [MOD l*d] := by
  induction i with
  | zero => simpa using (Nat.ModEq.refl (n:=l*d) 1)
  | succ i ih =>
    rw [pow_succ]
    have hh := ih.mul_right (d+1)
    apply hh.trans
    obtain ⟨k,hk⟩ := h
    have he : (1+i*d)*(d+1) = (1+(i+1)*d) + (i*k)*(l*d) := by rw [hk]; ring
    rw [he,Nat.add_mul_modulus_modEq_iff]

theorem geom_linear_mod (l d c : ℕ) (h : l ∣ d) :
    geom (d+1) c ≡ c+d*(∑ i ∈ range c,i) [MOD l*d] := by
  induction c with
  | zero => exact Nat.ModEq.refl 0
  | succ c ih =>
    have hh := ih.add (linear_power_mod l d c h)
    unfold geom at hh ⊢
    rw [sum_range_succ,sum_range_succ]
    convert hh using 1
    ring

theorem triangular_dvd (l c : ℕ) (hodd : Nat.Coprime l 2) (hc : l ∣ c*(c-1)) :
    l ∣ ∑ i ∈ range c,i := by
  apply hodd.dvd_of_dvd_mul_right
  rwa [sum_range_id_mul_two]

theorem geom_mod_of_triangular (l d c : ℕ) (hd : l ∣ d) (hodd : Nat.Coprime l 2)
    (hc : l ∣ c*(c-1)) : geom (d+1) c ≡ c [MOD l*d] := by
  obtain ⟨k,hk⟩ := triangular_dvd l c hodd hc
  exact (geom_linear_mod l d c hd).trans (by
    rw [hk,show d*(l*k) = k*(l*d) by ring,Nat.add_mul_modulus_modEq_iff])

theorem geom_norm_mod (l d : ℕ) (hd : l ∣ d) (hodd : Nat.Coprime l 2) :
    geom (d+1) l ≡ l [MOD l*d] :=
  geom_mod_of_triangular l d l hd hodd (dvd_mul_right _ _)

theorem geom_power_mod (l d c : ℕ) (hd : l ∣ d) (hodd : Nat.Coprime l 2)
    (hc : l ∣ c-1) : geom (d+1) c ≡ c [MOD l*d] :=
  geom_mod_of_triangular l d c hd hodd (dvd_mul_of_dvd_right hc _)

theorem geom_norm_dvd (l d : ℕ) (hd : l ∣ d) (hodd : Nat.Coprime l 2) :
    l ∣ geom (d+1) l := by
  have h : geom (d+1) l ≡ l [MOD l] := (geom_norm_mod l d hd hodd).of_dvd (dvd_mul_right l d)
  exact Nat.modEq_zero_iff_dvd.mp (h.trans (by simp [Nat.ModEq]))

theorem geom_norm_quotient_mod (l d : ℕ) (hl : 0 < l) (hd : l ∣ d) (hodd : Nat.Coprime l 2) :
    geom (d+1) l/l ≡ 1 [MOD d] := by
  have hh := geom_norm_mod l d hd hodd
  have hdiv := geom_norm_dvd l d hd hodd
  apply Nat.ModEq.mul_left_cancel' hl.ne'
  simpa [Nat.mul_div_cancel' hdiv] using hh

theorem geometric_identity (p c : ℕ) (hp : 1 ≤ p) :
    (p-1)*geom p c = p^c-1 := by
  induction c with
  | zero => simp [geom]
  | succ c ih =>
    rw [geom,sum_range_succ,mul_add,← geom,ih,pow_succ]
    have h1 : 1 ≤ p^c := Nat.one_le_pow c p hp
    have h2 : p-1+1=p := by omega
    have h3 : p^c-1+1=p^c := by omega
    have h4 : 1 ≤ p^c*p := Nat.mul_pos h1 hp
    have h5 : p^c*p-1+1=p^c*p := by omega
    nlinarith [congrArg (fun x : ℕ => x*p^c) h2]

theorem determinant_power_exponent (l d c x : ℕ)
    (hd : l ∣ d) (hodd : Nat.Coprime l 2) (hc : l ∣ c-1) :
    x*geom (d+1) c ≡ c*x [MOD l*d] := by
  simpa [mul_comm] using (geom_power_mod l d c hd hodd hc).mul_left x

theorem geom_add (p j k : ℕ) : geom p (j+k) = geom p j+p^j*geom p k := by
  induction k with
  | zero => simp [geom]
  | succ k ih =>
    have hs (n : ℕ) : geom p (n+1) = geom p n+p^n := by simp [geom,sum_range_succ]
    rw [Nat.add_succ,hs,ih,hs,pow_add]
    ring

theorem geom_mod_base (l d c : ℕ) (hd : l ∣ d) : geom (d+1) c ≡ c [MOD l] := by
  have hh := (geom_linear_mod l d c hd).of_dvd (dvd_mul_right l d)
  exact hh.trans (by
    obtain ⟨k,hk⟩ := hd
    rw [hk,show l*k*(∑ i ∈ range c,i) = (k*(∑ i ∈ range c,i))*l by ring,
      Nat.add_mul_modulus_modEq_iff])

theorem norm_modulus_dvd (l d : ℕ) (hd : l ∣ d) (hodd : Nat.Coprime l 2) :
    l*d ∣ (d+1)^l-1 := by
  rw [← geometric_identity _ _ (by omega)]
  obtain ⟨k,hk⟩ := geom_norm_dvd l d hd hodd
  exact ⟨k,by rw [hk]; simp [mul_comm,mul_left_comm]⟩

def determinant_correction (l d a x j : ℕ) : ZMod (l*d) :=
  (x : ZMod (l*d)) + (a : ZMod (l*d)) * j - (a : ZMod (l*d))*geom (d+1) j

theorem correction_add (l d a x y j k : ℕ) (hd : l ∣ d)
    (hy : y ≡ a*k [MOD l]) :
    determinant_correction l d a (x+(d+1)^j*y) (j+k) =
      determinant_correction l d a x j + determinant_correction l d a y k := by
  have h0 : y ≡ a*geom (d+1) k [MOD l] := hy.trans ((geom_mod_base l d k hd).symm.mul_left a)
  have h1 := h0.mul_left' d
  rw [mul_comm d l] at h1
  have hzero : (d : ZMod (l*d)) * ((y : ZMod (l*d))-(a : ZMod (l*d))*geom (d+1) k) = 0 := by
    have hh := (ZMod.natCast_eq_natCast_iff _ _ _).mpr h1
    push_cast at hh
    rw [mul_sub,hh]
    ring
  have hp := (ZMod.natCast_eq_natCast_iff _ _ _).mpr (linear_power_mod l d j hd)
  push_cast at hp
  unfold determinant_correction
  rw [geom_add]
  push_cast
  rw [hp]
  linear_combination (j : ZMod (l*d))*hzero

theorem correction_F_label (l d a x : ℕ) :
    determinant_correction l d a x 1 = (x : ZMod (l*d)) := by
  simp [determinant_correction,geom]

theorem correction_scalar_label (l d a x : ℕ) :
    determinant_correction l d a (l*x) 0 = (l : ZMod (l*d))*x := by
  simp [determinant_correction,geom]

theorem correction_period_j (l d a x j : ℕ) (hd : l ∣ d) (hodd : Nat.Coprime l 2) :
    determinant_correction l d a x (j+l) = determinant_correction l d a x j := by
  have hM := (ZMod.natCast_eq_natCast_iff _ _ _).mpr (geom_norm_mod l d hd hodd)
  have hp := (ZMod.natCast_eq_natCast_iff _ _ _).mpr (linear_power_mod l d j hd)
  push_cast at hp
  have hz : (l : ZMod (l*d))*d=0 := by
    rw [← Nat.cast_mul,ZMod.natCast_self]
  unfold determinant_correction
  rw [geom_add]
  push_cast
  rw [hM,hp]
  linear_combination -(a : ZMod (l*d))*(j : ZMod (l*d))*hz

theorem correction_period_x (l d a x x' j : ℕ) (hd : l ∣ d) (hodd : Nat.Coprime l 2)
    (h : x ≡ x' [MOD (d+1)^l-1]) :
    determinant_correction l d a x j = determinant_correction l d a x' j := by
  have hh := (ZMod.natCast_eq_natCast_iff _ _ _).mpr (h.of_dvd (norm_modulus_dvd l d hd hodd))
  simp [determinant_correction,hh]

theorem split_phase (l d u v r x x' : ℕ) (huv : u*v ≡ 1 [MOD l*d])
    (hx : x' ≡ u*x [MOD l*d]) :
    v*r*x' ≡ r*x [MOD l*d] := by
  have h1 := hx.mul_left (v*r)
  have h2 := huv.mul_left (r*x)
  exact h1.trans (by convert h2 using 1 <;> ring)

theorem nonsplit_phase (l d u v r x x' : ℕ) (huv : u*v ≡ 1 [MOD l*d])
    (hx : x' ≡ u*x [MOD d]) (hr : l ∣ r) :
    v*r*x' ≡ r*x [MOD l*d] := by
  obtain ⟨k,hk⟩ := hr
  have hh := (hx.mul_left' l).mul_left (v*k)
  rw [hk]
  have he : v*(l*k)*x' ≡ v*k*(l*(u*x)) [MOD l*d] := by convert hh using 1; ring
  exact he.trans (by
    have hh := huv.mul_left (l*k*x)
    convert hh using 1 <;> ring)

theorem determinant_scalar_shift (l d x s : ℕ) (h : d ∣ s) :
    x+l*s ≡ x [MOD l*d] := by
  obtain ⟨k,hk⟩ := h
  rw [hk,show l*(d*k) = k*(l*d) by ring,Nat.add_mul_modulus_modEq_iff]

theorem determinant_inner_shift (l d x b : ℕ) (h : l ∣ b) :
    x+d*b ≡ x [MOD l*d] := by
  obtain ⟨k,hk⟩ := h
  rw [hk,show d*(l*k)=k*(l*d) by ring,Nat.add_mul_modulus_modEq_iff]

theorem norm_kernel (d M x : ℕ) (hM : 0 < M) :
    M*x ≡ 0 [MOD d*M] ↔ d ∣ x := by
  rw [Nat.modEq_zero_iff_dvd,mul_comm d M]
  exact ⟨Nat.dvd_of_mul_dvd_mul_left hM,fun h => Nat.mul_dvd_mul_left M h⟩

abbrev LabelFiber (l d e : ℕ) := {x : Fin (l*d) // x.val%d=e}

def labelFiberEquiv (l d e : ℕ) (hd : 0 < d) (he : e<d) :
    Fin l ≃ LabelFiber l d e where
  toFun i := ⟨⟨e+d*i.val,by
    have hh := Nat.mul_le_mul_left d (Nat.succ_le_of_lt i.isLt)
    nlinarith⟩, by
      change (e+d*i.val)%d=e
      rw [Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt he]⟩
  invFun x := ⟨x.1.val/d,(Nat.div_lt_iff_lt_mul hd).mpr (by simp [x.1.isLt])⟩
  left_inv i := by
    apply Fin.ext
    change (e+d*i.val)/d=i.val
    rw [Nat.add_mul_div_left _ _ hd,Nat.div_eq_of_lt he,zero_add]
  right_inv x := by
    apply Subtype.ext
    apply Fin.ext
    change e+d*(x.1.val/d)=x.1.val
    exact (congrArg (fun z : ℕ => z+d*(x.1.val/d)) x.2.symm).trans (Nat.mod_add_div _ _)

theorem labelFiber_card (l d e : ℕ) (hd : 0<d) (he : e<d) :
    Fintype.card (LabelFiber l d e)=l :=
  (Fintype.card_congr (labelFiberEquiv l d e hd he)).symm.trans (Fintype.card_fin _)

theorem norm_label_power (l d u x e : ℕ) (h : x%d=e) :
    (u*x%(l*d))%d=u*e%d := by
  rw [Nat.mod_mod_of_dvd _ (dvd_mul_left d l)]
  have he : x ≡ e [MOD d] := by unfold Nat.ModEq; rw [← h,Nat.mod_mod]
  exact he.mul_left u
theorem inverse_power_mod (L u v x : ℕ) (huv : u*v ≡ 1 [MOD L]) (hx : x<L) :
    (v*(u*x%L))%L=x := by
  apply Nat.mod_eq_of_modEq _ hx
  have h := (Nat.mod_modEq (u*x) L).mul_left v
  exact h.trans (by simpa [mul_comm,mul_assoc,mul_left_comm] using huv.mul_right x)

def labelPowerMap (l d e u : ℕ) (hL : 0<l*d) :
    LabelFiber l d e → LabelFiber l d (u*e%d) :=
  fun x => ⟨⟨u*x.1.val%(l*d),Nat.mod_lt _ hL⟩,norm_label_power l d u x.1.val e x.2⟩

theorem labelPowerMap_val (l d e u : ℕ) (hL : 0<l*d) (x : LabelFiber l d e) :
    (labelPowerMap l d e u hL x).1.val = u*x.1.val%(l*d) := rfl

def labelPowerEquiv (l d e u v : ℕ) (hL : 0<l*d) (he : e<d)
    (huv : u*v ≡ 1 [MOD l*d]) :
    LabelFiber l d e ≃ LabelFiber l d (u*e%d) := by
  have hve : v*(u*e%d)%d=e := inverse_power_mod d u v e (huv.of_dvd (dvd_mul_left d l)) he
  refine ⟨labelPowerMap l d e u hL,fun x => ⟨⟨v*x.1.val%(l*d),Nat.mod_lt _ hL⟩,
    (norm_label_power l d v x.1.val (u*e%d) x.2).trans hve⟩,?_,?_⟩
  · intro x
    apply Subtype.ext
    apply Fin.ext
    exact inverse_power_mod (l*d) u v x.1.val huv x.1.isLt
  · intro x
    apply Subtype.ext
    apply Fin.ext
    exact inverse_power_mod (l*d) v u x.1.val (by simpa [mul_comm] using huv) x.1.isLt

theorem norm_kernel_image (d M x : ℕ) (hM : 0 < M) :
    M*x ≡ 0 [MOD d*M] ↔ ∃ z, x = d*z := norm_kernel d M x hM

end DeterminantLabels

#print axioms DeterminantLabels.linear_power_mod
#print axioms DeterminantLabels.geom_linear_mod
#print axioms DeterminantLabels.triangular_dvd
#print axioms DeterminantLabels.geom_mod_of_triangular
#print axioms DeterminantLabels.geom_norm_mod
#print axioms DeterminantLabels.geom_power_mod
#print axioms DeterminantLabels.geom_norm_dvd
#print axioms DeterminantLabels.geom_norm_quotient_mod
#print axioms DeterminantLabels.geometric_identity
#print axioms DeterminantLabels.determinant_power_exponent
#print axioms DeterminantLabels.geom_add
#print axioms DeterminantLabels.geom_mod_base
#print axioms DeterminantLabels.norm_modulus_dvd
#print axioms DeterminantLabels.correction_add
#print axioms DeterminantLabels.correction_F_label
#print axioms DeterminantLabels.correction_scalar_label
#print axioms DeterminantLabels.correction_period_j
#print axioms DeterminantLabels.correction_period_x
#print axioms DeterminantLabels.split_phase
#print axioms DeterminantLabels.nonsplit_phase
#print axioms DeterminantLabels.determinant_scalar_shift
#print axioms DeterminantLabels.determinant_inner_shift
#print axioms DeterminantLabels.norm_kernel
#print axioms DeterminantLabels.labelFiber_card
#print axioms DeterminantLabels.norm_label_power
#print axioms DeterminantLabels.inverse_power_mod
#print axioms DeterminantLabels.labelPowerMap_val
#print axioms DeterminantLabels.norm_kernel_image

#print axioms DeterminantLabels.labelFiberEquiv
#print axioms DeterminantLabels.labelPowerEquiv
