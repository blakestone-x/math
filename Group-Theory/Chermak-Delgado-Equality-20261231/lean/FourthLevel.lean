import PowerRange
open Subgroup
namespace CD
noncomputable section
variable {G : Type} [Group G] [Finite G]

/-- The ambient group need not itself be a Z-group. -/
theorem maximal_z_subgroup {K : Subgroup G} [IsZGroup K] (mk : Maximal K) :
    IsCyclic K := by
  obtain ⟨U,V,_,cu,cv,h,cp⟩ := z_split K
  haveI : IsMulCommutative U := ⟨IsCyclic.commutative⟩
  haveI : IsMulCommutative V := ⟨IsCyclic.commutative⟩
  haveI : IsMulCommutative K := coprime_abelian_self h cp (max_self mk)
  infer_instance

/-- First reduction in the fourth-level classification of Z-groups. -/
theorem z_four_sylow [IsZGroup G] {p : ℕ} (hp : p.Prime) (P : Sylow p G)
    (moves : 1 < Nat.card (Sylow p G)) (four : delta G = target G + 3) :
    p = 2 ∧ ((Nat.card (Sylow p G) = 5 ∧ P.1.index = 5 ∧ P.1 = P.1.normalizer) ∨
      (Nat.card (Sylow p G) = 3 ∧ P.1 ≠ P.1.normalizer)) := by
  haveI := Fact.mk hp
  obtain ⟨cnt,big⟩ := z_sylow_gap hp P
  have lo := (sylow_lower hp moves).1
  have pr := hp.two_le
  have hd := (Nat.modEq_iff_dvd' moves.le).mp (card_sylow_modEq_one p G).symm
  by_cases self : P.1 = P.1.normalizer
  · have i : Nat.card (Sylow p G) = P.1.index := P.card_eq_index_normalizer.trans
      (congrArg Subgroup.index self.symm)
    have five : Nat.card (Sylow p G) = 5 := by
      by_contra ne
      by_cases three : Nat.card (Sylow p G) = 3
      · have e : p = 2 := by omega
        subst p
        have := z_index_three P (i.symm.trans three) three
        omega
      have e : Nat.card (Sylow p G) = 4 := by omega
      rw [e] at hd
      have h3 := (Nat.prime_dvd_prime_iff_eq hp (show Nat.Prime 3 by decide)).mp hd
      subst p
      exact no_index_four P (i.symm.trans e) self
    rw [five] at hd
    have dv : p ∣ 2 := hp.dvd_of_dvd_pow (show p ∣ 2^2 from hd)
    exact ⟨(Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp dv,
      Or.inl ⟨five,i.symm.trans five,self⟩⟩
  have := big self
  exact ⟨by omega,Or.inr ⟨by omega,self⟩⟩

/-- Numerical implication only. The step estimates are explicit inputs. -/
theorem binary_growth_arithmetic {a h k r s g : ℕ} (height : a+r = 2*h+k) (pos : 1 ≤ k)
    (one : k=1 → r+s+h ≤ g+1+(r-1)/2)
    (special : k=1 → r=0 → s=0 → h ≤ g)
    (many : 2 ≤ k → r+h+2*k ≤ g+3+(r-1)/2) : a/2 ≤ g := by
  omega

theorem odd_growth_arithmetic {a h k r g p : ℕ} (height : a+r = 2*h+k)
    (pos : 1 ≤ k) (odd : 3 ≤ p)
    (estimate : r + (p-2)*h + p*(k-1) ≤ g) :
    (p-2)*(a/2) + (1-a%2) ≤ g := by
  suffices aux : ∀ j e : ℕ, a+e=2*j+1 → e ≤ r+(k-1) →
      (p-2)*j + e ≤ g from aux _ _ (by omega) (by omega)
  intro j e relation more
  have gap : (2:ℤ)*((p-2:ℕ)*j + (e:ℤ)) ≤
      2*((r:ℤ) + (p-2:ℕ)*h + p*(k-1:ℕ)) := by
    rw [Nat.cast_sub (by omega : 2 ≤ p),Nat.cast_sub pos]
    push_cast
    have hn : (a:ℤ)+r=2*h+k := by omega
    have div : (a:ℤ)+e=2*j+1 := by omega
    have nn : 0 ≤ (r:ℤ)+(k-1)-e := by omega
    have nk : 0 ≤ (k:ℤ)-1 := by omega
    nlinarith only [hn,div,nk,mul_nonneg (Int.ofNat_nonneg p) nn,
      congrArg (fun z : ℤ => (p:ℤ)*z) hn,congrArg (fun z : ℤ => (p:ℤ)*z) div]
  have g2 : 2*((p-2)*j + e) ≤ 2*(r + (p-2)*h + p*(k-1)) := by exact_mod_cast gap
  omega
end
end CD
