import Enumerate
namespace PivotSupport
variable {A : Type*} [LinearOrder A]

def Potential (N : A → Finset A) (R : Finset A) (D d : ℕ) (I X : Finset A) : ℕ :=
  (Frontier N R I X).card+D*(d-I.card)

theorem potential_exclude (N : A → Finset A) (R : Finset A) (D d : ℕ) (I X : Finset A)
    (a : A) (ha : a∈Frontier N R I X) :
    Potential N R D d I (insert a X)+1=Potential N R D d I X := by
  unfold Potential
  rw [frontier_exclude,Finset.card_erase_of_mem ha]
  have hpos := Finset.card_pos.mpr ⟨a,ha⟩
  omega

theorem potential_include (N : A → Finset A) (R : Finset A) (D d : ℕ) (I X : Finset A)
    (hD : ∀ a,(N a).card ≤ D) (hc : I.card < d)
    (a : A) (ha : a∈Frontier N R I X) :
    Potential N R D d (insert a I) X+1 ≤ Potential N R D d I X := by
  have hmem := mem_frontier.mp ha
  have he := Finset.card_insert_of_notMem hmem.2.1
  have hc1 : d-(insert a I).card+1=d-I.card := by rw [he]; omega
  have hm := congrArg (D*·) hc1
  dsimp only at hm
  rw [Nat.mul_add,mul_one] at hm
  have hfront := Finset.card_le_card (frontier_include_subset N R I X a)
  have hcup := Finset.card_union_le ((Frontier N R I X).erase a) (N a)
  rw [Finset.card_erase_of_mem ha] at hcup
  have hpos := Finset.card_pos.mpr ⟨a,ha⟩
  have hv := hD a
  unfold Potential
  omega

theorem binomial_branch (p b : ℕ) (hb : 0 < b)
    (p1 p0 : ℕ) (h1 : p1+1 ≤ p) (h0 : p0+1 ≤ p) :
    Nat.choose (p1+(b-1)) (b-1)+Nat.choose (p0+b) b ≤ Nat.choose (p+b) b := by
  have hL := Nat.choose_le_choose (b-1) (show p1+(b-1) ≤ p+b-1 by omega)
  have hR := Nat.choose_le_choose b (show p0+b ≤ p+b-1 by omega)
  have hpas := Nat.choose_succ_succ' (p+b-1) (b-1)
  rw [show p+b-1+1=p+b by omega,show b-1+1=b by omega] at hpas
  omega

theorem enumerator_binomial (N : A → Finset A) (R : Finset A) (D d fuel : ℕ)
    (hD : ∀ a,(N a).card ≤ D) (I X : Finset A) (hc : I.card ≤ d) :
    (Enumerate N R d fuel I X).length ≤ Nat.choose (Potential N R D d I X+(d-I.card)) (d-I.card) := by
  induction fuel generalizing I X with
  | zero =>
    rw [Enumerate,List.length_singleton]
    exact Nat.choose_pos (by omega)
  | succ fuel ih =>
    rw [Enumerate]
    by_cases hd : d ≤ I.card
    · rw [if_pos hd,List.length_singleton]
      exact Nat.choose_pos (by omega)
    · rw [if_neg hd]
      cases hp : Pick (Frontier N R I X) with
      | none =>
        simp only [List.length_singleton]
        exact Nat.choose_pos (by omega)
      | some a =>
        rw [List.length_append]
        have ha := pick_some_mem hp
        have hm := mem_frontier.mp ha
        have hcard : (insert a I).card=I.card+1 := Finset.card_insert_of_notMem hm.2.1
        have hc' : (insert a I).card ≤ d := by omega
        have hleft := ih (insert a I) X hc'
        have hright := ih I (insert a X) hc
        rw [show d-(insert a I).card=d-I.card-1 by omega] at hleft
        have h1 := potential_include N R D d I X hD (by omega) a ha
        have h0 := potential_exclude N R D d I X a ha
        have hb : 0 < d-I.card := by omega
        have hbound := binomial_branch (Potential N R D d I X) (d-I.card) hb
          (Potential N R D d (insert a I) X) (Potential N R D d I (insert a X)) h1 (by omega)
        omega

theorem supports_binomial [Fintype A] (N : A → Finset A) (R : Finset A) (D d : ℕ)
    (hD : ∀ a,(N a).card ≤ D) (hR : R.card ≤ (D+1)*d) :
    (Supports N R d).length ≤ Nat.choose ((2*D+2)*d) d := by
  have h := enumerator_binomial N R D d (Fintype.card A) hD ∅ ∅ (by simp)
  change (Supports N R d).length ≤ _ at h
  have hpot : Potential N R D d (∅ : Finset A) ∅=R.card+D*d := by simp [Potential,Frontier,Neighbors]
  rw [hpot,Finset.card_empty,Nat.sub_zero] at h
  apply h.trans
  apply Nat.choose_le_choose
  nlinarith

#print axioms potential_exclude
#print axioms potential_include
#print axioms binomial_branch
#print axioms enumerator_binomial
#print axioms supports_binomial

end PivotSupport
