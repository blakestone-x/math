import Modular
namespace UnaryRadius
open Finset
open scoped BigOperators

theorem forward_pump_many (A : ℕ → Prop) (B T : ℕ)
    (hp : ∀ n>B, A n → A (n+T)) (s : ℕ) (hs : B<s) (hA : A s) (k : ℕ) :
    A (s+T*k) := by
  induction k with
  | zero => simpa using hA
  | succ k ih =>
    have h := hp (s+T*k) (by omega) ih
    simpa [Nat.mul_succ,add_assoc] using h

theorem forward_pump_eventually_periodic (T : ℕ) [NeZero T] (A : ℕ → Prop) (B : ℕ)
    (hp : ∀ n>B, A n → A (n+T)) :
    ∃ (D : ℕ) (U : Set (ZMod T)), ∀ n>D, A n ↔ (n : ZMod T)∈U := by
  classical
  let U : Set (ZMod T) := {x | ∃ s>B, A s ∧ (s : ZMod T)=x}
  have hw : ∀ x : ZMod T, ∃ s : ℕ, x∈U → (B<s ∧ A s ∧ (s : ZMod T)=x) := by
    intro x
    by_cases hx : x∈U
    · obtain ⟨s,hs,ha,he⟩ := hx
      exact ⟨s,fun _ => ⟨hs,ha,he⟩⟩
    · exact ⟨0,fun h => (hx h).elim⟩
  choose w hW using hw
  let D := B+∑ x : ZMod T, w x
  refine ⟨D,U,?_⟩
  intro n hn
  constructor
  · intro hA
    exact ⟨n,by unfold D at hn; omega,hA,rfl⟩
  · intro hU
    obtain ⟨hs,hA,hcast⟩ := hW (n : ZMod T) hU
    have hsum : w (n : ZMod T) ≤ ∑ x : ZMod T, w x :=
      single_le_sum (fun x _ => Nat.zero_le (w x)) (mem_univ _)
    have hwle : w (n : ZMod T) ≤ n := by unfold D at hn; omega
    have hm := (ZMod.natCast_eq_natCast_iff _ _ T).mp hcast
    obtain ⟨k,hk⟩ := (Nat.modEq_iff_dvd' hwle).mp hm
    have he : n=w (n : ZMod T)+T*k := by omega
    rw [he]
    exact forward_pump_many A B T hp _ hs hA k

theorem pump_and_multiplier_exact (T : ℕ) [NeZero T] (A : ℕ → Prop) (B : ℕ)
    (hp : ∀ n>B, A n → A (n+T))
    (hm : ∀ k>0, ∃ D, ∀ n>D, A n → A (k*n)) :
    ∃ (D : ℕ) (ds : Finset ℕ), (∀ d∈ds, 0<d ∧ d∣T) ∧ ∀ n>D, A n ↔ ∃ d∈ds, d∣n := by
  obtain ⟨D,U,hper⟩ := forward_pump_eventually_periodic T A B hp
  obtain ⟨ds,hd,he⟩ := eventual_union T A U D hper hm
  exact ⟨D,ds,hd,he⟩

theorem divisibility_union_pumps (T : ℕ) (A : ℕ → Prop) (D : ℕ) (ds : Finset ℕ)
    (ht : ∀ d∈ds, 0<d ∧ d∣T)
    (h : ∀ n>D, A n ↔ ∃ d∈ds, d∣n) :
    (∀ n>D, A n → A (n+T)) ∧ (∀ k>0, ∃ B, ∀ n>B, A n → A (k*n)) := by
  constructor
  · intro n hn hA
    obtain ⟨d,hd,hdn⟩ := (h n hn).mp hA
    exact (h (n+T) (by omega)).mpr ⟨d,hd,dvd_add hdn (ht d hd).2⟩
  · intro k hk
    refine ⟨D,?_⟩
    intro n hn hA
    obtain ⟨d,hd,hdn⟩ := (h n hn).mp hA
    have hn' := Nat.le_mul_of_pos_left n hk
    exact (h (k*n) (by omega)).mpr ⟨d,hd,dvd_mul_of_dvd_right hdn k⟩

theorem eventual_divisibility_characterization (T : ℕ) [NeZero T] (A : ℕ → Prop) :
    ((∃ B, ∀ n>B, A n → A (n+T)) ∧
     (∀ k>0, ∃ D, ∀ n>D, A n → A (k*n))) ↔
    ∃ (D : ℕ) (ds : Finset ℕ), (∀ d∈ds, 0<d ∧ d∣T) ∧ ∀ n>D, A n ↔ ∃ d∈ds, d∣n := by
  constructor
  · rintro ⟨⟨B,hp⟩,hm⟩
    exact pump_and_multiplier_exact T A B hp hm
  · rintro ⟨D,ds,ht,h⟩
    have he := divisibility_union_pumps T A D ds ht h
    exact ⟨⟨D,he.1⟩,he.2⟩

end UnaryRadius

#print axioms UnaryRadius.forward_pump_many
#print axioms UnaryRadius.forward_pump_eventually_periodic
#print axioms UnaryRadius.pump_and_multiplier_exact
#print axioms UnaryRadius.divisibility_union_pumps
#print axioms UnaryRadius.eventual_divisibility_characterization
