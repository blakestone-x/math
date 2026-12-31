import Quadratic.DiagonalBounds
open scoped BigOperators
namespace Quadratic
universe u
variable (F : Type u) [Field F] [Fintype F] [DecidableEq F]

theorem odd_collision_lower (Q : Quad F) (hodd : Fintype.card F%2=1)
    (hcol : ∀ u v : V F,effective F Q u→effective F Q v→det F u v=0) :
    Fintype.card F*(Kakeya.b F)^2≤(K F (eval F Q)).card := by
  let q := Fintype.card F
  let k := (K F (eval F Q)).card
  have hh : q^6≤k*(3*q^3-2*q^2) := (K_cauchy F (eval F Q)).trans (Nat.mul_le_mul_left k (effective_collision_bound F Q hcol))
  have hq : 1<q := Fintype.one_lt_card
  change q%2=1 at hodd
  by_cases h3 : q=3
  · change q*((q+1)/2)^2≤k
    rw [h3] at hh ⊢
    norm_num at hh ⊢
    omega
  · have hq5 : 5≤q := by omega
    have hsub : 2*q^2≤3*q^3 := by nlinarith
    have hq5' : (5:ℚ)≤q := by exact_mod_cast hq5
    have hcast : (q:ℚ)^6≤(k:ℚ)*(3*(q:ℚ)^3-2*(q:ℚ)^2) := by
      have h : (↑(q^6):ℚ)≤((k*(3*q^3-2*q^2):ℕ):ℚ) := by exact_mod_cast hh
      simpa only [Nat.cast_pow,Nat.cast_mul,Nat.cast_ofNat,Nat.cast_sub hsub] using h
    by_contra! hn
    have hn' : (k:ℚ)≤(q:ℚ)*((q:ℚ)+1)^2/4 := by
      have h : (k:ℚ)≤(q:ℚ)*(Kakeya.b F:ℚ)^2 := by exact_mod_cast hn.le
      rw [Kakeya.b_formula F hodd] at h
      change _≤(q:ℚ)*(((q:ℚ)+1)/2)^2 at h
      nlinarith
    have hN : 0≤3*(q:ℚ)^3-2*(q:ℚ)^2 := by
      nlinarith [mul_nonneg (sq_nonneg (q:ℚ)) (show 0≤3*(q:ℚ)-2 by linarith)]
    have hm := mul_le_mul_of_nonneg_right hn' hN
    have hp1 : 0<(q:ℚ)^3-4*(q:ℚ)^2+(q:ℚ)+2 := by
      nlinarith [mul_pos (sq_pos_of_pos (show (0:ℚ)<q by linarith)) (show (0:ℚ)<(q:ℚ)-4 by linarith)]
    have hp : 0<(q:ℚ)^3*((q:ℚ)^3-4*(q:ℚ)^2+(q:ℚ)+2) := mul_pos (pow_pos (by linarith) _) hp1
    nlinarith

theorem odd_quadratic_lower (Q : Quad F) (hodd : Fintype.card F%2=1) :
    Fintype.card F*(Kakeya.b F)^2≤(K F (eval F Q)).card := by
  by_cases hex : ∃ u v : V F,effective F Q u ∧ effective F Q v ∧ det F u v≠0
  · obtain ⟨u,v,hu,hv,hdet⟩ := hex
    obtain ⟨alpha,beta,a,c,he⟩ := odd_effective_diagonal F Q u v hdet hu hv (Kakeya.odd_two_ne_zero F hodd)
    rw [basis_card F Q u v hdet alpha beta a c he]
    exact odd_diagonal_lower F alpha beta a c hodd
  · apply odd_collision_lower F Q hodd
    intro u v hu hv
    by_contra hn
    exact hex ⟨u,v,hu,hv,hn⟩

theorem pure_image_lower (Q : Quad F) (h2 : (2:F)=0) (hc : Q.c=0)
    (hcol : ∀ u v : V F,pureEff F Q u→pureEff F Q v→det F u v=0) :
    (Fintype.card F)^2*(Fintype.card F+2)≤4*(K F (eval F Q)).card := by
  let q := Fintype.card F
  let k := (K F (eval F Q)).card
  have hh : q^6≤k*(q^2*(3*q-1)) := (K_cauchy F (eval F Q)).trans (Nat.mul_le_mul_left k (pure_collision_bound F Q h2 hc hcol))
  have hq : 1<q := Fintype.one_lt_card
  have heven : q%2=0 := by
    apply (FiniteField.even_card_iff_char_two (F:=F)).mp
    exact CharP.ringChar_of_prime_eq_zero Nat.prime_two h2
  by_cases h2q : q=2
  · change q^2*(q+2)≤4*k
    rw [h2q] at hh ⊢
    norm_num at hh ⊢
    omega
  by_cases h4q : q=4
  · change q^2*(q+2)≤4*k
    rw [h4q] at hh ⊢
    norm_num at hh ⊢
    omega
  have hq5 : 5≤q := by omega
  have hsub : 1≤3*q := by omega
  have hq5' : (5:ℚ)≤q := by exact_mod_cast hq5
  have hcast : (q:ℚ)^6≤(k:ℚ)*((q:ℚ)^2*(3*(q:ℚ)-1)) := by
    have h : (↑(q^6):ℚ)≤((k*(q^2*(3*q-1)):ℕ):ℚ) := by exact_mod_cast hh
    simpa only [Nat.cast_pow,Nat.cast_mul,Nat.cast_ofNat,Nat.cast_sub hsub,Nat.cast_one] using h
  by_contra! hn
  have hn' : (4:ℚ)*k≤(q:ℚ)^2*((q:ℚ)+2) := by exact_mod_cast hn.le
  have hN : 0≤(q:ℚ)^2*(3*(q:ℚ)-1) := mul_nonneg (sq_nonneg _) (by linarith)
  have hm := mul_le_mul_of_nonneg_right hn' hN
  have hp1 : 0<(q:ℚ)^2-5*(q:ℚ)+2 := by
    nlinarith [mul_nonneg (show (0:ℚ)≤q by positivity) (show (0:ℚ)≤(q:ℚ)-5 by linarith)]
  have hp : 0<(q:ℚ)^4*((q:ℚ)^2-5*(q:ℚ)+2) := mul_pos (pow_pos (by linarith) _) hp1
  nlinarith

theorem even_quadratic_lower (Q : Quad F) (h2 : (2:F)=0) :
    (Fintype.card F)^2*(Fintype.card F+2)≤4*(K F (eval F Q)).card := by
  by_cases hc : Q.c=0
  · by_cases hex : ∃ u v : V F,pureEff F Q u ∧ pureEff F Q v ∧ det F u v≠0
    · obtain ⟨u,v,hu,hv,hdet⟩ := hex
      obtain ⟨alpha,beta,a,c,he⟩ := pure_effective_diagonal F Q u v hdet hu hv h2 hc
      rw [basis_card F Q u v hdet alpha beta a c he]
      exact even_diagonal_lower F alpha beta a c h2
    · apply pure_image_lower F Q h2 hc
      intro u v hu hv
      by_contra hn
      exact hex ⟨u,v,hu,hv,hn⟩
  · by_cases hq : 4≤Fintype.card F
    · exact (polar_image_strict F Q h2 hc hq).le
    · have hq' : Fintype.card F=2 := by
        have hq2 : 1<Fintype.card F := Fintype.one_lt_card
        have heven : Fintype.card F%2=0 := (FiniteField.even_card_iff_char_two (F:=F)).mp (CharP.ringChar_of_prime_eq_zero Nat.prime_two h2)
        omega
      have h := (K_cauchy F (eval F Q)).trans (Nat.mul_le_mul_left _ (polar_count_bound F Q h2 hc))
      rw [hq'] at h ⊢
      norm_num at h ⊢
      omega

def witness (a c : F) : Quad F := ⟨(1,0),0,(0,1),(a,0),(0,c),0⟩
omit [Fintype F] [DecidableEq F] in
theorem witness_eval (a c : F) : eval F (witness F a c)=diagonal F 1 1 a c := by
  funext x
  apply Prod.ext <;> simp [eval,witness,diagonal,smul_eq_mul] <;> ring

theorem odd_attains (hodd : Fintype.card F%2=1) :
    (K F (eval F (witness F 0 0))).card=Fintype.card F*(Kakeya.b F)^2 := by
  rw [witness_eval]
  have h := odd_diagonal_formula F 1 1 0 0 hodd
  simp [oddBase,oddJump] at h
  exact_mod_cast (show ((K F (diagonal F 1 1 0 0)).card:ℚ)=(Fintype.card F:ℚ)*(Kakeya.b F:ℚ)^2 by nlinarith)

theorem even_attains (h2 : (2:F)=0) :
    4*(K F (eval F (witness F 0 1))).card=Fintype.card F^2*(Fintype.card F+2) := by
  rw [witness_eval]
  have h := even_diagonal_formula F 1 1 0 1 h2
  simp [evenBase,evenJump] at h
  exact_mod_cast (show (4:ℚ)*((K F (diagonal F 1 1 0 1)).card:ℚ)=(Fintype.card F:ℚ)^2*((Fintype.card F:ℚ)+2) by nlinarith)

theorem all_fields_exact (Q : Quad F) :
    (Fintype.card F%2=1 →
       Fintype.card F*(Kakeya.b F)^2≤(K F (eval F Q)).card ∧
       (K F (eval F (witness F 0 0))).card=Fintype.card F*(Kakeya.b F)^2) ∧
    (Fintype.card F%2=0 →
       Fintype.card F^2*(Fintype.card F+2)≤4*(K F (eval F Q)).card ∧
       4*(K F (eval F (witness F 0 1))).card=Fintype.card F^2*(Fintype.card F+2)) := by
  constructor
  · intro h; exact ⟨odd_quadratic_lower F Q h,odd_attains F h⟩
  · intro h
    have hc : ringChar F=2 := (FiniteField.even_card_iff_char_two (F:=F)).mpr h
    have h2 : (2:F)=0 := by
      haveI : CharP F 2 := hc ▸ inferInstance
      exact CharP.cast_eq_zero F 2
    exact ⟨even_quadratic_lower F Q h2,even_attains F h2⟩

end Quadratic

#print axioms Quadratic.odd_collision_lower
#print axioms Quadratic.odd_quadratic_lower
#print axioms Quadratic.pure_image_lower
#print axioms Quadratic.even_quadratic_lower
#print axioms Quadratic.witness
#print axioms Quadratic.witness_eval
#print axioms Quadratic.odd_attains
#print axioms Quadratic.even_attains
#print axioms Quadratic.all_fields_exact
