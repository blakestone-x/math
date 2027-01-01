import RankOne
namespace H80
open Classical BigOperators
noncomputable section
variable {F : Type*} [Field F]
theorem match_quad {n:ℕ} {a b c d a' b' c' d':Fin n} (h:fourDistinct a b c d) (h':fourDistinct a' b' c' d') :
    ∃ s:Equiv.Perm (Fin n),s a=a' ∧ s b=b' ∧ s c=c' ∧ s d=d' := by
  let s1:=Equiv.swap a a'
  have h1a:s1 a=a':=Equiv.swap_apply_left _ _
  let s2:Equiv.Perm (Fin n):=s1.trans (Equiv.swap (s1 b) b')
  have h2a:s2 a=a' := by
    change Equiv.swap (s1 b) b' (s1 a)=a'
    rw [h1a]
    exact Equiv.swap_apply_of_ne_of_ne (by rw [← h1a]; exact s1.injective.ne h.1) h'.1
  have h2b:s2 b=b':=Equiv.swap_apply_left _ _
  let s3:Equiv.Perm (Fin n):=s2.trans (Equiv.swap (s2 c) c')
  have h3a:s3 a=a' := by
    change Equiv.swap (s2 c) c' (s2 a)=a'
    rw [h2a]
    exact Equiv.swap_apply_of_ne_of_ne (by rw [← h2a]; exact s2.injective.ne h.2.1) h'.2.1
  have h3b:s3 b=b' := by
    change Equiv.swap (s2 c) c' (s2 b)=b'
    rw [h2b]
    exact Equiv.swap_apply_of_ne_of_ne (by rw [← h2b]; exact s2.injective.ne h.2.2.2.1) h'.2.2.2.1
  have h3c:s3 c=c':=Equiv.swap_apply_left _ _
  let s4:Equiv.Perm (Fin n):=s3.trans (Equiv.swap (s3 d) d')
  have h4a:s4 a=a' := by
    change Equiv.swap (s3 d) d' (s3 a)=a'
    rw [h3a]
    exact Equiv.swap_apply_of_ne_of_ne (by rw [← h3a]; exact s3.injective.ne h.2.2.1) h'.2.2.1
  have h4b:s4 b=b' := by
    change Equiv.swap (s3 d) d' (s3 b)=b'
    rw [h3b]
    exact Equiv.swap_apply_of_ne_of_ne (by rw [← h3b]; exact s3.injective.ne h.2.2.2.2.1) h'.2.2.2.2.1
  have h4c:s4 c=c' := by
    change Equiv.swap (s3 d) d' (s3 c)=c'
    rw [h3c]
    exact Equiv.swap_apply_of_ne_of_ne (by rw [← h3c]; exact s3.injective.ne h.2.2.2.2.2) h'.2.2.2.2.2
  exact ⟨s4,h4a,h4b,h4c,Equiv.swap_apply_left _ _⟩
def irreducibleSpecht (F:Type*) [Field F] (n:ℕ) : Prop :=
  ∀ W:Submodule F (M F n),W≤specht F n→invariant W→W=⊥∨W=specht F n
theorem irreducible_of_radical_zero {n:ℕ} (hR:radical F n=⊥) : irreducibleSpecht F n := by
  intro W hW hi
  by_cases h0:W=⊥
  · exact Or.inl h0
  right
  have Hex:∃ z∈W,z≠0 := by
    by_contra hn
    push Not at hn
    exact h0 ((Submodule.eq_bot_iff _).mpr hn)
  obtain ⟨z,hz,hnz⟩:=Hex
  have hnot:z∉(pairForm F n).orthogonal (specht F n) := by
    intro h
    have H:z∈radical F n := ⟨hW hz,h⟩
    rw [hR,Submodule.mem_bot] at H
    exact hnz H
  have hsq:¬vanishSquares z := fun h=>hnot ((orthogonal_iff_squares z).mpr h)
  unfold vanishSquares at hsq
  push Not at hsq
  obtain ⟨a,b,c,d,h,hpair⟩:=hsq
  have hc : pairForm F n (rectangle a b c d h) z≠0 := by rwa [rectangle_pairing]
  have ht : doubleSwap a b c d z∈W := by
    unfold doubleSwap
    exact W.add_mem (W.sub_mem (W.sub_mem hz (hi _ _ hz)) (hi _ _ hz)) (hi _ _ (hi _ _ hz))
  rw [doubleSwap_rank_one a b c d h z] at ht
  have hrect : rectangle (F:=F) a b c d h∈W := by
    have H := W.smul_mem (pairForm F n (rectangle a b c d h) z)⁻¹ ht
    rwa [smul_smul,inv_mul_cancel₀ hc,one_smul] at H
  apply le_antisymm hW
  unfold specht
  apply Submodule.span_le.mpr
  rintro w ⟨a',b',c',d',h',rfl⟩
  obtain ⟨s,ha,hb,hc',hd⟩:=match_quad h h'
  have H:=hi s _ hrect
  rw [permute_rectangle] at H
  have Heq : rectangle (F:=F) (s a) (s b) (s c) (s d) ⟨s.injective.ne h.1,s.injective.ne h.2.1,s.injective.ne h.2.2.1,s.injective.ne h.2.2.2.1,s.injective.ne h.2.2.2.2.1,s.injective.ne h.2.2.2.2.2⟩=rectangle a' b' c' d' h' := by
    subst a'; subst b'; subst c'; subst d'; rfl
  rwa [Heq] at H

theorem radical_proper {n:ℕ} (hn:6≤n) : radical F n≠specht F n := by
  intro h
  have hle : specht F n ≤ (pairForm F n).orthogonal (specht F n) := by
    calc specht F n=radical F n:=h.symm
      _≤(pairForm F n).orthogonal (specht F n):=inf_le_right
  have hdim:=Submodule.finrank_mono hle
  rw [specht_dim (by omega),orthogonal_dim (by omega)] at hdim
  have H : n.choose 2 > 2*n := by
    rw [Nat.choose_two_right]
    have H : n*(n-1)≥5*n := by
      calc n*(n-1)≥n*5:=Nat.mul_le_mul_left _ (by omega)
        _=5*n:=Nat.mul_comm _ _
    omega
  omega
theorem irreducible_iff_radical_zero {n:ℕ} (hn:6≤n) : irreducibleSpecht F n ↔ radical F n=⊥ := by
  constructor
  · intro h
    rcases h (radical F n) inf_le_left (radical_invariant F n) with hz|he
    · exact hz
    · exact False.elim (radical_proper hn he)
  · exact irreducible_of_radical_zero
theorem irreducible_odd_prime {n p:ℕ} (hn:6≤n) (hp:2<p) [CharP F p] :
    irreducibleSpecht F n ↔ n%p≠1∧n%p≠2 := by rw [irreducible_iff_radical_zero hn,radical_odd_prime_criterion (by omega) hp]
theorem irreducible_characteristic_two {n:ℕ} (hn:6≤n) [CharP F 2] :
    irreducibleSpecht F n ↔ n%4=3 := by rw [irreducible_iff_radical_zero hn,radical_char_two_criterion (by omega)]
end
end H80

#print axioms H80.match_quad
#print axioms H80.irreducibleSpecht
#print axioms H80.irreducible_of_radical_zero
#print axioms H80.radical_proper
#print axioms H80.irreducible_iff_radical_zero
#print axioms H80.irreducible_odd_prime
#print axioms H80.irreducible_characteristic_two
