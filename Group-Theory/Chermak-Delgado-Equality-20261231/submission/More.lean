import Unrestricted

namespace FiveQuestions
open Subgroup
universe u

/-- Every finite group with a subgroup of order p^k satisfies the requested
    multiplicity bound. The exact exceptional isomorphism type is retained. -/
theorem question_three (G : Type u) [Group G] [Finite G] (H : Subgroup G)
    {p k : ℕ} (hp : p.Prime) (size : Nat.card H = p^k) :
    k ≤ CD.delta G ∨
      (p = 2 ∧ Nonempty (G ≃* QuaternionGroup 2) ∧ k ≤ CD.delta G + 2) := by
  have h := H.card_subgroup_dvd_card
  rw [size] at h
  have d := Finset.card_le_card (Nat.divisors_subset_of_dvd Nat.card_pos.ne' h)
  change CD.tau (p^k) ≤ _ at d
  rw [CD.tau_prime_pow hp] at d
  by_cases ex : Nonempty (G ≃* QuaternionGroup 2)
  · obtain ⟨e⟩ := ex
    have a : Nat.card G = 8 := (Nat.card_congr e.toEquiv).trans CD.Eight.card_Q
    have b : CD.delta G = 1 := (CD.delta_iso e).trans CD.Eight.delta_Q
    rw [a] at h d
    have t : (8:ℕ).divisors.card = 4 := by decide
    by_cases z : k = 0
    · exact Or.inl (by omega)
    have ph : p ∣ 2^3 := (dvd_pow_self p z).trans h
    have pe := (Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp (hp.dvd_of_dvd_pow ph)
    exact Or.inr ⟨pe,⟨e⟩,by omega⟩
  have g := (CD.divisor_bound_iff G).mpr ex
  exact Or.inl (by omega)

/-- There is no uniform upper bound even at the fixed multiplicity two. -/
theorem question_two (b : ℕ) :
    ∃ (G : Type) (_ : Group G) (_ : Finite G) (p : ℕ),
      p.Prime ∧ Nat.card G = p^2 ∧ b < CD.delta G := by
  obtain ⟨p,hp,pr⟩ := Nat.exists_infinite_primes (b+2)
  haveI := Fact.mk pr
  let G := Multiplicative (ZMod p × ZMod p)
  have cp : Nat.card (ZMod p) = p := by rw [Nat.card_eq_fintype_card,ZMod.card]
  refine ⟨G,inferInstance,inferInstance,p,pr,?_,?_⟩
  · change Nat.card (ZMod p × ZMod p) = p^2
    rw [Nat.card_prod,cp,pow_two]
  let line (a : ZMod p) : Subgroup G :=
    { carrier := {v | v.toAdd.2 = a * v.toAdd.1}
      mul_mem' := by
        intro x y hx hy
        exact (congrArg₂ (· + ·) hx hy).trans (mul_add a x.toAdd.1 y.toAdd.1).symm
      one_mem' := (mul_zero a).symm
      inv_mem' := by
        intro x hx
        exact (congrArg Neg.neg hx).trans (mul_neg a x.toAdd.1).symm }
  have inj : Function.Injective line := by
    intro a c h
    have m : Multiplicative.ofAdd ((1 : ZMod p),a) ∈ line a := (mul_one a).symm
    rw [h] at m
    exact (show a = c*1 from m).trans (mul_one c)
  have lo := Nat.card_le_card_of_injective line inj
  rw [cp] at lo
  change p ≤ CD.total G at lo
  haveI : IsMulCommutative G := ⟨⟨fun x y => congrArg Multiplicative.ofAdd (add_comm x.toAdd y.toAdd)⟩⟩
  have ct := CD.partition G
  rw [CD.abelian_good] at ct
  omega

#print axioms question_two
#print axioms question_three
end FiveQuestions

namespace FiveQuestions

/-- Arithmetic part of the spectrum proof. The cases are the odd family,
    the modular 2- and 3-groups, three progressions of step three and the
    ten explicitly tabulated deficits. No group realization is assumed. -/
theorem spectrum_arithmetic (k : ℕ) (lo : 4 ≤ k) :
    (∃ a : ℕ, 1 ≤ a ∧ k = 2*a+3) ∨
    (∃ a : ℕ, 4 ≤ a ∧ k = 3*(a-2)) ∨
    (∃ a : ℕ, 3 ≤ a ∧ k = 4*(a-2)) ∨
    (∃ a : ℕ, 1 ≤ a ∧ k = 3*a+12) ∨
    (∃ a : ℕ, 1 ≤ a ∧ k = 3*a+56) ∨
    (∃ a : ℕ, 2 ≤ a ∧ k = 3*a+58) ∨
    k ∈ [10,14,22,26,34,38,46,50,58,62] := by
  by_cases odd : k % 2 = 1
  · exact Or.inl ⟨(k-3)/2,by omega,by omega⟩
  right
  by_cases three : k % 3 = 0
  · exact Or.inl ⟨k/3+2,by omega,by omega⟩
  right
  by_cases four : k % 4 = 0
  · exact Or.inl ⟨k/4+2,by omega,by omega⟩
  right
  by_cases hi : 64 ≤ k
  · by_cases rem2 : k % 3 = 2
    · exact Or.inr (Or.inl ⟨(k-56)/3,by omega,by omega⟩)
    exact Or.inr (Or.inr (Or.inl ⟨(k-58)/3,by omega,by omega⟩))
  right; right; right
  simp only [List.mem_cons,List.not_mem_nil,or_false]
  omega

/-- The three large families alone cover the whole tail. -/
theorem tail_arithmetic (k : ℕ) (lo : 62 ≤ k) :
    (∃ a : ℕ, 1 ≤ a ∧ k = 3*a+12) ∨
    (∃ a : ℕ, 1 ≤ a ∧ k = 3*a+56) ∨
    (∃ a : ℕ, 2 ≤ a ∧ k = 3*a+58) := by
  by_cases rem0 : k % 3 = 0
  · exact Or.inl ⟨(k-12)/3,by omega,by omega⟩
  by_cases rem2 : k % 3 = 2
  · exact Or.inr (Or.inl ⟨(k-56)/3,by omega,by omega⟩)
  exact Or.inr (Or.inr ⟨(k-58)/3,by omega,by omega⟩)

#print axioms spectrum_arithmetic
#print axioms tail_arithmetic
end FiveQuestions

namespace FiveQuestions

/-- Each even target is ten, a modular 2-group value, or one of the
    product values for p = 3 (d = 1,2,4) or p = 7 (d = 2). -/
theorem even_arithmetic (k : ℕ) (lo : 4 ≤ k) (ev : k % 2 = 0) :
    k = 10 ∨
    (∃ a : ℕ, 4 ≤ a ∧ k = 3*(a-2)) ∨
    (∃ a : ℕ, 3 ≤ a ∧ k+6 = 4*a-2) ∨
    (∃ a : ℕ, 3 ≤ a ∧ k+6 = 2*(4*a-2)) ∨
    (∃ a : ℕ, 3 ≤ a ∧ k+6 = 4*(4*a-2)) ∨
    (∃ a : ℕ, 3 ≤ a ∧ k+10 = 2*(8*a-6)) := by
  by_cases ten : k = 10
  · exact Or.inl ten
  right
  by_cases three : k % 3 = 0
  · exact Or.inl ⟨k/3 + 2, by omega, by omega⟩
  right
  by_cases four : k % 4 = 0
  · exact Or.inl ⟨k/4 + 2, by omega, by omega⟩
  right
  by_cases eight : k % 8 = 6
  · exact Or.inl ⟨(k+10)/8, by omega, by omega⟩
  right
  by_cases sixteen : k % 16 = 2
  · exact Or.inl ⟨(k+14)/16, by omega, by omega⟩
  exact Or.inr ⟨(k+22)/16, by omega, by omega⟩

/-- For a fixed odd part 17^2, choose the action and the 2-exponent. -/
theorem fixed_arithmetic (k : ℕ) (lo : 921 ≤ k) :
    ∃ a t : ℕ, 1 ≤ t ∧ t ≤ 3 ∧ t ≤ a ∧ k = 3*a+2+304*t := by
  by_cases zero : k % 3 = 0
  · exact ⟨(k-306)/3,1,by omega,by omega,by omega,by omega⟩
  by_cases one : k % 3 = 1
  · exact ⟨(k-610)/3,2,by omega,by omega,by omega,by omega⟩
  exact ⟨(k-914)/3,3,by omega,by omega,by omega,by omega⟩

#print axioms even_arithmetic
#print axioms fixed_arithmetic
end FiveQuestions
