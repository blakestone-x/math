import YankNorm

namespace YankovskiyFinal

open YankovskiyLift YankovskiyNorm

theorem pgroup_power_iff {p : ℕ} [Fact p.Prime] {G : Type*} [Group G]
    (hG : IsPGroup p G) (x : G) (k u : ℕ) (hu : ¬p∣u) :
    x^(p^k*u)=1 ↔ x^(p^k)=1 := by
  obtain ⟨n,hn⟩ := hG x
  obtain ⟨j,hj,hord⟩ := (Nat.dvd_prime_pow (Fact.out : p.Prime)).mp (orderOf_dvd_of_pow_eq_one hn)
  have hc : (p^j).Coprime u := (Nat.Coprime.pow_left _ ((Fact.out : p.Prime).coprime_iff_not_dvd.mpr hu))
  rw [←orderOf_dvd_iff_pow_eq_one,←orderOf_dvd_iff_pow_eq_one,hord,hc.dvd_mul_right]

theorem failure_fraction_small (p : ℕ) [Fact p.Prime] (ε : ℚ) (hε : 0<ε) :
    ∃ r : ℕ, 0<(1/(p:ℚ))^r*(((p:ℚ)-1)/(p:ℚ))^2 ∧
      (1/(p:ℚ))^r*(((p:ℚ)-1)/(p:ℚ))^2<ε := by
  have hp : (1:ℚ)<p := by exact_mod_cast (Fact.out : p.Prime).one_lt
  have hp0 : (0:ℚ)<p := by linarith
  have hq : (1/(p:ℚ))<1 := by rw [div_lt_iff₀ hp0]; linarith
  obtain ⟨r,hr⟩ := exists_pow_lt_of_lt_one hε hq
  have hv : (0:ℚ)<((p:ℚ)-1)/(p:ℚ) := div_pos (by linarith) hp0
  have hv1 : ((p:ℚ)-1)/(p:ℚ)<1 := by rw [div_lt_iff₀ hp0]; linarith
  have hv2 : (((p:ℚ)-1)/(p:ℚ))^2≤1 := by nlinarith
  refine ⟨r,mul_pos (pow_pos (div_pos (by norm_num) hp0) _) (pow_pos hv _),?_⟩
  exact (mul_le_of_le_one_right (by positivity) hv2).trans_lt hr

theorem pgroup_failure_card {p : ℕ} [Fact p.Prime] {G : Type*} [Group G]
    (hG : IsPGroup p G) (k u : ℕ) (hu : ¬p∣u) :
    Nat.card {x : G // x^(p^k*u)≠1}=Nat.card {x : G // x^(p^k)≠1} := by
  apply Nat.card_congr
  refine ⟨fun x=>⟨x.val,fun h=>x.property ((pgroup_power_iff hG x.val k u hu).mpr h)⟩,
    fun x=>⟨x.val,fun h=>x.property ((pgroup_power_iff hG x.val k u hu).mp h)⟩,?_,?_⟩ <;>
    intro x <;> apply Subtype.ext <;> rfl

theorem nonsquarefree_factor_construction (p s u : ℕ) [Fact p.Prime] (hu : ¬p∣u)
    (ε : ℚ) (hε : 0<ε) :
    ∃ r : ℕ,let G := ActualG (p:=p) ⟨0,(Fact.out : p.Prime).pos⟩ (p^s) r (Nat.pow_pos (Fact.out : p.Prime).pos)
    Finite G ∧ IsPGroup p G ∧ derivedSeries G 3=⊥ ∧
    0<(Nat.card {x : G // x^(p^(s+2)*u)≠1}:ℚ)/(Nat.card G:ℚ) ∧
      (Nat.card {x : G // x^(p^(s+2)*u)≠1}:ℚ)/(Nat.card G:ℚ)<ε := by
  obtain ⟨r,hpos,hle⟩ := failure_fraction_small p ε hε
  use r
  dsimp
  let i : Fin p := ⟨0,(Fact.out : p.Prime).pos⟩
  let G := ActualG i (p^s) r (Nat.pow_pos (Fact.out : p.Prime).pos)
  have h := actualG_construction i s r
  change Finite G ∧ IsPGroup p G ∧ derivedSeries G 3=⊥ ∧ _
  refine ⟨h.1,h.2.1,h.2.2.1,?_⟩
  change 0<(Nat.card {x : ActualG i (p^s) r (Nat.pow_pos (Fact.out : p.Prime).pos) // x^(p^(s+2)*u)≠1}:ℚ)/(Nat.card G:ℚ) ∧ (Nat.card {x : ActualG i (p^s) r (Nat.pow_pos (Fact.out : p.Prime).pos) // x^(p^(s+2)*u)≠1}:ℚ)/(Nat.card G:ℚ)<ε
  rw [pgroup_failure_card h.2.1 (s+2) u hu,h.2.2.2]
  exact ⟨hpos,hle⟩

theorem nonsquarefree_decomposition (n : ℕ) (hn : n≠0) (hs : ¬Squarefree n) :
    ∃ p s u : ℕ,p.Prime ∧ ¬p∣u ∧ n=p^(s+2)*u := by
  rw [Nat.squarefree_iff_prime_squarefree] at hs
  push Not at hs
  obtain ⟨p,hp,hd⟩ := hs
  have he : 2≤n.factorization p := (hp.pow_dvd_iff_le_factorization hn).mp (by simpa [pow_two] using hd)
  refine ⟨p,n.factorization p-2,n/p^n.factorization p,hp,Nat.not_dvd_ordCompl hp hn,?_⟩
  rw [Nat.sub_add_cancel he,Nat.mul_div_cancel' (Nat.ordProj_dvd n p)]

theorem nonsquarefree_construction (n : ℕ) (hn : n≠0) (hs : ¬Squarefree n)
    (ε : ℚ) (hε : 0<ε) :
    ∃ p s r : ℕ,∃ hp : p.Prime,
      letI : Fact p.Prime := ⟨hp⟩
      let G := ActualG (p:=p) ⟨0,hp.pos⟩ (p^s) r (Nat.pow_pos hp.pos)
      Finite G ∧ IsPGroup p G ∧ derivedSeries G 3=⊥ ∧
      0<(Nat.card {x : G // x^n≠1}:ℚ)/(Nat.card G:ℚ) ∧
      (Nat.card {x : G // x^n≠1}:ℚ)/(Nat.card G:ℚ)<ε := by
  obtain ⟨p,s,u,hp,hu,rfl⟩ := nonsquarefree_decomposition n hn hs
  letI : Fact p.Prime := ⟨hp⟩
  obtain ⟨r,hr⟩ := nonsquarefree_factor_construction p s u hu ε hε
  exact ⟨p,s,r,hp,hr⟩

end YankovskiyFinal

#print axioms YankovskiyFinal.pgroup_power_iff
#print axioms YankovskiyFinal.failure_fraction_small
#print axioms YankovskiyFinal.pgroup_failure_card
#print axioms YankovskiyFinal.nonsquarefree_factor_construction
#print axioms YankovskiyFinal.nonsquarefree_decomposition
#print axioms YankovskiyFinal.nonsquarefree_construction
