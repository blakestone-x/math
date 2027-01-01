import TwoPrimes
open Subgroup
namespace CD
noncomputable section

/-- Form of Question 1 using the actual number of positive divisors. -/
def Bound (G : Type) [Group G] := target G ≤ delta G + 1
def PQ (G : Type) := ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p < q ∧ Nat.card G = p*q
def SplitProper (G : Type) [Group G] :=
  ∃ (A B : Type) (_ : Group A) (_ : Group B), Finite A ∧ Finite B ∧
    1 < Nat.card A ∧ 1 < Nat.card B ∧ (Nat.card A).Coprime (Nat.card B) ∧
      Nonempty ((A × B) ≃* G)

variable {G A B : Type} [Group G] [Group A] [Group B] [Finite G] [Finite A] [Finite B]

theorem pq_strict (h : PQ G) (nc : ¬IsCyclic G) : target G + 1 ≤ delta G := by
  obtain ⟨p,q,hp,hq,lt,sz⟩ := h
  have cp := hp.coprime_iff_not_dvd.mpr
    (show ¬p ∣ q from fun hd => lt.ne ((Nat.prime_dvd_prime_iff_eq hp hq).mp hd))
  have htp : tau p = 2 := by simpa using tau_prime_pow hp 1
  have htq : tau q = 2 := by simpa using tau_prime_pow hq 1
  have tt : target G = 4 := by
    unfold target tau
    rw [sz,cp.card_divisors_mul]
    change tau p * tau q = 4
    rw [htp,htq]
  have h₂ := two_primes hp hq lt sz nc
  have := hp.two_le
  omega

theorem pq_bound (h : PQ G) : Bound G := by
  by_cases c : IsCyclic G
  · exact (cyclic_count G).ge
  have := pq_strict h c
  unfold Bound
  omega

theorem prod_bound (hc : (Nat.card A).Coprime (Nat.card B)) (ha : Bound A) (hb : Bound B) :
    Bound (A × B) := by
  unfold Bound at *
  rw [target_prod hc,delta_prod hc]
  have h₁ := Nat.mul_le_mul_left (delta A) (good_pos B)
  have h₂ := Nat.mul_le_mul_right (delta B) (good_pos A)
  have := Nat.mul_le_mul ha hb
  nlinarith

theorem q_prod_bound (hc : (Nat.card A).Coprime (Nat.card B)) (qa : Quaternion A)
    (nb : 1 < Nat.card B) (hb : Bound B) : Bound (A × B) := by
  obtain ⟨e⟩ := qa
  unfold Bound at *
  rw [target_prod hc,delta_prod hc,target_iso e,delta_iso e,good_iso e,
      Eight.delta_Q,Eight.good_Q,target_Q]
  have := good_pos B
  have hh : 2 ≤ target B := tau_at_least_two nb
  omega

omit [Finite G] in
/-- A minimal counterexample cannot have a nontrivial coprime direct decomposition. -/
theorem indecomposable (bad : ¬Bound G)
    (smaller : ∀ (X : Type) [Group X] [Finite X], Nat.card X < Nat.card G →
        ¬Quaternion X → Bound X) : ¬ SplitProper G := by
  rintro ⟨Y,Z,_,_,_,_,hy,hz,cp,⟨e⟩⟩
  have mul : Nat.card Y * Nat.card Z = Nat.card G :=
    (Nat.card_prod _ _).symm.trans (Nat.card_congr e.toEquiv)
  have sy := Nat.mul_lt_mul_of_pos_left hz (Nat.card_pos (α := Y))
  rw [mul_one,mul] at sy
  have sz := Nat.mul_lt_mul_of_pos_right hy (Nat.card_pos (α := Z))
  rw [one_mul,mul] at sz
  have both : Quaternion Y → ¬Quaternion Z := fun qy qz =>
    Nat.prime_two.coprime_iff_not_dvd.mp (cp.of_dvd_left (quat_even qy)) (quat_even qz)
  apply bad
  unfold Bound
  rw [← target_iso e,← delta_iso e]
  by_cases qy : Quaternion Y
  · exact q_prod_bound cp qy hz (smaller Z sz (both qy))
  by_cases qz : Quaternion Z
  · rw [target_iso (MulEquiv.prodComm : (Y × Z) ≃* (Z × Y)),delta_iso (MulEquiv.prodComm : (Y × Z) ≃* (Z × Y))]
    exact q_prod_bound cp.symm qz hy (smaller Y sy qy)
  exact prod_bound cp (smaller Y sy qy) (smaller Z sz qz)

theorem prime_of_no_split [Group.IsNilpotent G] (nc : ¬IsCyclic G)
    (no : ¬SplitProper G) : ∃ p a : ℕ, p.Prime ∧ Nat.card G = p^a := by
  have non : Nat.card G ≠ 1 := by
    intro h
    haveI := (Nat.card_eq_one_iff_unique.mp h).1
    exact nc inferInstance
  let p := (Nat.card G).minFac
  have hp := Nat.minFac_prime non
  obtain ⟨Y,Z,_,_,_,_,_,⟨e⟩,⟨a,ca⟩,dy,cp,_⟩ := split G p hp (Nat.minFac_dvd _)
  have hy := hp.one_lt.trans_le (Nat.le_of_dvd Nat.card_pos dy)
  have hz : Nat.card Z = 1 := by
    have hn : ¬1 < Nat.card Z := fun hz => no ⟨Y,Z,_,_,inferInstance,inferInstance,hy,hz,cp,⟨e⟩⟩
    have hpos := Nat.card_pos (α := Z)
    omega
  exact ⟨p,a,hp, by rw [← Nat.card_congr e.toEquiv,Nat.card_prod,hz,mul_one,ca]⟩

/-- The two remaining classes for the unrestricted lower bound. -/
def Remaining (G : Type) [Group G] :=
  ¬Quaternion G ∧ ¬IsMulCommutative G ∧ ¬SplitProper G ∧ ¬PQ G ∧
  (¬Group.IsNilpotent G ∨ ((∃ p a : ℕ, p.Prime ∧ Nat.card G = p^a) ∧
    IsCyclic (center G) ∧ ¬Scarce G))

theorem minimal_case (bad : ¬Bound G) (nq : ¬Quaternion G)
    (smaller : ∀ (X : Type) [Group X] [Finite X], Nat.card X < Nat.card G →
        ¬Quaternion X → Bound X) : Remaining G := by
  have no := indecomposable bad smaller
  have na : ¬IsMulCommutative G := fun _ => bad abelian_classification.1
  have nc : ¬IsCyclic G := fun _ => bad (cyclic_count G).ge
  refine ⟨nq,na,no,fun h => bad (pq_bound h),?_⟩
  by_cases nil : Group.IsNilpotent G
  · right
    have p := prime_of_no_split nc no
    obtain ⟨l,a,hp,hc⟩ := p
    have ns : ¬Scarce G := fun hs => bad ((scarce_prime_gap hp hc nc hs).trans (Nat.le_succ _))
    exact ⟨⟨l,a,hp,hc⟩,center_cyclic_of_many ns,ns⟩
  · exact Or.inl nil

/-- An equivalence, not a proof of the right hand side. -/
theorem question_one_reduction :
    (∀ (X : Type) [Group X] [Finite X], ¬Quaternion X → Bound X) ↔
    (∀ (X : Type) [Group X] [Finite X], Remaining X → Bound X) := by
  constructor
  · exact fun h X _ _ hr => h X hr.1
  intro h X _ _ nq
  generalize hn : Nat.card X = n
  induction n using Nat.strong_induction_on generalizing X with
  | h n ih =>
    by_contra bad
    apply bad
    apply h
    apply minimal_case bad nq
    intro Y _ _ lt ny
    exact ih (Nat.card Y) (lt.trans_eq hn) Y ny rfl
end
end CD
