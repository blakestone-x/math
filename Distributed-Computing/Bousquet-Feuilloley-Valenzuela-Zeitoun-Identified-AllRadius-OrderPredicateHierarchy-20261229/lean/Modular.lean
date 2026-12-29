import Complete
import Mathlib.Data.ZMod.Basic
namespace UnaryRadius
open Finset
open scoped BigOperators

theorem gcd_val_dvd_natCast (T n : ℕ) : Nat.gcd ((n : ZMod T).val) T ∣ n := by
  rw [ZMod.val_natCast]
  have h1 := Nat.gcd_dvd_left (n%T) T
  have h2 := Nat.gcd_dvd_right (n%T) T
  have he := dvd_add h1 (dvd_mul_of_dvd_left h2 (n/T))
  rwa [Nat.mod_add_div] at he

theorem closed_residues_divisors (T : ℕ) (U : Set (ZMod T))
    (hm : ∀ x ∈ U, ∀ k : ZMod T, k*x ∈ U) (n : ℕ) :
    ((n : ZMod T) ∈ U) ↔ ∃ x ∈ U, Nat.gcd x.val T ∣ n := by
  constructor
  · intro h
    exact ⟨(n : ZMod T),h,gcd_val_dvd_natCast T n⟩
  · rintro ⟨x,hx,k,hk⟩
    have h := hm x hx ((k : ZMod T)*x⁻¹)
    have he : ((k : ZMod T)*x⁻¹)*x = (n : ZMod T) := by
      calc
        ((k : ZMod T)*x⁻¹)*x = (x*x⁻¹)*(k : ZMod T) := by ring
        _ = (n : ZMod T) := by rw [ZMod.mul_inv_eq_gcd,hk,Nat.cast_mul]
    rwa [he] at h

noncomputable def divisors (T : ℕ) [NeZero T] (U : Set (ZMod T)) : Finset ℕ := by
  classical
  exact (univ.filter (fun x : ZMod T => x∈U)).image (fun x => Nat.gcd x.val T)

theorem divisors_positive (T : ℕ) [NeZero T] (U : Set (ZMod T)) {d : ℕ}
    (hd : d ∈ divisors T U) : 0<d ∧ d∣T := by
  classical
  obtain ⟨x,_,rfl⟩ := mem_image.mp hd
  exact ⟨Nat.gcd_pos_of_pos_right _ (Nat.pos_of_ne_zero (NeZero.ne T)),Nat.gcd_dvd_right ..⟩

theorem closed_residues_finite_union (T : ℕ) [NeZero T] (U : Set (ZMod T))
    (hm : ∀ x ∈ U, ∀ k : ZMod T, k*x ∈ U) (n : ℕ) :
    ((n : ZMod T) ∈ U) ↔ ∃ d ∈ divisors T U, d∣n := by
  classical
  rw [closed_residues_divisors T U hm n]
  constructor
  · rintro ⟨x,hx,hd⟩
    exact ⟨_,mem_image.mpr ⟨x,by simp [hx],rfl⟩,hd⟩
  · rintro ⟨d,hd,hn⟩
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hd
    exact ⟨x,(mem_filter.mp hx).2,hn⟩

theorem eventual_multiplier_closed (T : ℕ) [NeZero T] (A : ℕ → Prop)
    (U : Set (ZMod T)) (B : ℕ) (hperiod : ∀ n>B, A n ↔ (n : ZMod T) ∈ U)
    (hm : ∀ k>0, ∃ D, ∀ n>D, A n → A (k*n)) :
    ∀ x ∈ U, ∀ k : ZMod T, k*x ∈ U := by
  intro x hx k
  let m := k.val+T
  have ht : 0<T := Nat.pos_of_ne_zero (NeZero.ne T)
  have hmpos : 0<m := by unfold m; omega
  obtain ⟨D,hD⟩ := hm m hmpos
  let n := x.val+T*(max B D+1)
  have hpos : max B D+1 ≤ T*(max B D+1) :=
    Nat.le_mul_of_pos_left _ ht
  have hBn : B<n := by unfold n; omega
  have hDn : D<n := by unfold n; omega
  have hncast : (n : ZMod T)=x := by
    unfold n
    push_cast
    simp
  have hmcast : (m : ZMod T)=k := by
    unfold m
    push_cast
    simp
  have hA : A n := (hperiod n hBn).mpr (hncast ▸ hx)
  have hn' : n≤m*n := Nat.le_mul_of_pos_left _ hmpos
  have hmA := hD n hDn hA
  have hmul := (hperiod (m*n) (by omega)).mp hmA
  rwa [Nat.cast_mul,hmcast,hncast] at hmul

theorem eventual_union (T : ℕ) [NeZero T] (A : ℕ → Prop)
    (U : Set (ZMod T)) (B : ℕ) (hperiod : ∀ n>B, A n ↔ (n : ZMod T) ∈ U)
    (hm : ∀ k>0, ∃ D, ∀ n>D, A n → A (k*n)) :
    ∃ ds : Finset ℕ, (∀ d∈ds, 0<d ∧ d∣T) ∧ ∀ n>B, A n ↔ ∃ d∈ds, d∣n := by
  refine ⟨divisors T U,fun _ hd => divisors_positive T U hd,?_⟩
  intro n hn
  exact (hperiod n hn).trans (closed_residues_finite_union T U
    (eventual_multiplier_closed T A U B hperiod hm) n)

end UnaryRadius

#print axioms UnaryRadius.gcd_val_dvd_natCast
#print axioms UnaryRadius.closed_residues_divisors
#print axioms UnaryRadius.divisors_positive
#print axioms UnaryRadius.closed_residues_finite_union
#print axioms UnaryRadius.eventual_multiplier_closed
#print axioms UnaryRadius.eventual_union
