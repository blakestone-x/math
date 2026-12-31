import Quadratic.Final
open scoped BigOperators
namespace Quadratic
universe u
variable (F : Type u) [Field F] [Fintype F] [DecidableEq F]
theorem odd_collision_strict (Q : Quad F) (hodd : Fintype.card F%2=1) (hq5 : 5≤Fintype.card F)
    (hcol : ∀ u v : V F,effective F Q u→effective F Q v→det F u v=0) :
    Fintype.card F*(Kakeya.b F)^2<(K F (eval F Q)).card := by
  let q := Fintype.card F
  let k := (K F (eval F Q)).card
  have hh : q^6≤k*(3*q^3-2*q^2) := (K_cauchy F (eval F Q)).trans (Nat.mul_le_mul_left k (effective_collision_bound F Q hcol))
  change 5≤q at hq5
  have hsub : 2*q^2≤3*q^3 := by nlinarith
  have hq5' : (5:ℚ)≤q := by exact_mod_cast hq5
  have hcast : (q:ℚ)^6≤(k:ℚ)*(3*(q:ℚ)^3-2*(q:ℚ)^2) := by
    have h : (↑(q^6):ℚ)≤((k*(3*q^3-2*q^2):ℕ):ℚ) := by exact_mod_cast hh
    simpa only [Nat.cast_pow,Nat.cast_mul,Nat.cast_ofNat,Nat.cast_sub hsub] using h
  by_contra! hn
  have hn' : (k:ℚ)≤(q:ℚ)*((q:ℚ)+1)^2/4 := by
    have h : (k:ℚ)≤(q:ℚ)*(Kakeya.b F:ℚ)^2 := by exact_mod_cast hn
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
theorem pure_image_strict (Q : Quad F) (h2 : (2:F)=0) (hc : Q.c=0) (hq5 : 5≤Fintype.card F)
    (hcol : ∀ u v : V F,pureEff F Q u→pureEff F Q v→det F u v=0) :
    (Fintype.card F)^2*(Fintype.card F+2)<4*(K F (eval F Q)).card := by
  let q := Fintype.card F
  let k := (K F (eval F Q)).card
  have hh : q^6≤k*(q^2*(3*q-1)) := (K_cauchy F (eval F Q)).trans (Nat.mul_le_mul_left k (pure_collision_bound F Q h2 hc hcol))
  change 5≤q at hq5
  have hsub : 1≤3*q := by omega
  have hq5' : (5:ℚ)≤q := by exact_mod_cast hq5
  have hcast : (q:ℚ)^6≤(k:ℚ)*((q:ℚ)^2*(3*(q:ℚ)-1)) := by
    have h : (↑(q^6):ℚ)≤((k*(q^2*(3*q-1)):ℕ):ℚ) := by exact_mod_cast hh
    simpa only [Nat.cast_pow,Nat.cast_mul,Nat.cast_ofNat,Nat.cast_sub hsub,Nat.cast_one] using h
  by_contra! hn
  have hn' : (4:ℚ)*k≤(q:ℚ)^2*((q:ℚ)+2) := by exact_mod_cast hn
  have hN : 0≤(q:ℚ)^2*(3*(q:ℚ)-1) := mul_nonneg (sq_nonneg _) (by linarith)
  have hm := mul_le_mul_of_nonneg_right hn' hN
  have hp1 : 0<(q:ℚ)^2-5*(q:ℚ)+2 := by
    nlinarith [mul_nonneg (show (0:ℚ)≤q by positivity) (show (0:ℚ)≤(q:ℚ)-5 by linarith)]
  have hp : 0<(q:ℚ)^4*((q:ℚ)^2-5*(q:ℚ)+2) := mul_pos (pow_pos (by linarith) _) hp1
  nlinarith

theorem odd_diagonal_equality (alpha beta a c : F) (hodd : Fintype.card F%2=1)
    (hq5 : 5≤Fintype.card F) (he : (K F (diagonal F alpha beta a c)).card=Fintype.card F*(Kakeya.b F)^2) :
    alpha≠0 ∧ beta≠0 := by
  have hq : (5:ℚ)≤Fintype.card F := by exact_mod_cast hq5
  have h := odd_diagonal_formula F alpha beta a c hodd
  rw [he] at h
  push_cast at h
  unfold oddBase oddJump at h
  by_cases ha : alpha=0 <;> by_cases hb : beta=0 <;> by_cases hc : a=c <;>
    simp [ha,hb,hc,Kakeya.b_formula F hodd] at h ⊢ <;>
    nlinarith [mul_nonneg (show (0:ℚ)≤(Fintype.card F:ℚ)-5 by linarith) (sq_nonneg (Fintype.card F:ℚ)),
      mul_nonneg (show (0:ℚ)≤(Fintype.card F:ℚ)-5 by linarith) (show (0:ℚ)≤(Fintype.card F:ℚ) by positivity)]

theorem even_diagonal_equality (alpha beta a c : F) (h2 : (2:F)=0)
    (hq8 : 8≤Fintype.card F) (he : 4*(K F (diagonal F alpha beta a c)).card=Fintype.card F^2*(Fintype.card F+2)) :
    alpha≠0 ∧ beta≠0 ∧ a≠c := by
  have hq : (8:ℚ)≤Fintype.card F := by exact_mod_cast hq8
  have h := even_diagonal_formula F alpha beta a c h2
  have h' : (4:ℚ)*((K F (diagonal F alpha beta a c)).card:ℚ)=(Fintype.card F:ℚ)^2*((Fintype.card F:ℚ)+2) := by exact_mod_cast he
  rw [h] at h'
  unfold evenBase evenJump at h'
  by_cases ha : alpha=0 <;> by_cases hb : beta=0 <;> by_cases hc : a=c <;>
    simp [ha,hb,hc] at h' ⊢ <;>
    nlinarith [mul_nonneg (show (0:ℚ)≤(Fintype.card F:ℚ)-8 by linarith) (sq_nonneg (Fintype.card F:ℚ)),
      mul_nonneg (show (0:ℚ)≤(Fintype.card F:ℚ)-8 by linarith) (show (0:ℚ)≤(Fintype.card F:ℚ) by positivity)]

theorem odd_rigidity (Q : Quad F) (hodd : Fintype.card F%2=1) (hq5 : 5≤Fintype.card F)
    (he : (K F (eval F Q)).card=Fintype.card F*(Kakeya.b F)^2) :
    ∃ u v : V F,det F u v≠0 ∧ ∃ alpha beta a c : F,alpha≠0 ∧ beta≠0 ∧
       ∀ x : V F,eval F Q (T F u v x)=T F u v (diagonal F alpha beta a c x)+Q.k := by
  have hex : ∃ u v : V F,effective F Q u ∧ effective F Q v ∧ det F u v≠0 := by
    by_contra hn
    have h := odd_collision_strict F Q hodd hq5 (fun u v hu hv=>by
      by_contra hdet;exact hn ⟨u,v,hu,hv,hdet⟩)
    omega
  obtain ⟨u,v,hu,hv,hdet⟩ := hex
  obtain ⟨alpha,beta,a,c,hh⟩ := odd_effective_diagonal F Q u v hdet hu hv (Kakeya.odd_two_ne_zero F hodd)
  have hcard := basis_card F Q u v hdet alpha beta a c hh
  have hcoeff := odd_diagonal_equality F alpha beta a c hodd hq5 (hcard.symm.trans he)
  exact ⟨u,v,hdet,alpha,beta,a,c,hcoeff.1,hcoeff.2,hh⟩

theorem even_rigidity (Q : Quad F) (h2 : (2:F)=0) (hq8 : 8≤Fintype.card F)
    (he : 4*(K F (eval F Q)).card=Fintype.card F^2*(Fintype.card F+2)) :
    ∃ u v : V F,det F u v≠0 ∧ ∃ alpha beta a c : F,alpha≠0 ∧ beta≠0 ∧ a≠c ∧
       ∀ x : V F,eval F Q (T F u v x)=T F u v (diagonal F alpha beta a c x)+Q.k := by
  have hc : Q.c=0 := by
    by_contra hne
    have h := polar_image_strict F Q h2 hne (by omega)
    omega
  have hex : ∃ u v : V F,pureEff F Q u ∧ pureEff F Q v ∧ det F u v≠0 := by
    by_contra hn
    have h := pure_image_strict F Q h2 hc (by omega) (fun u v hu hv=>by
      by_contra hdet;exact hn ⟨u,v,hu,hv,hdet⟩)
    omega
  obtain ⟨u,v,hu,hv,hdet⟩ := hex
  obtain ⟨alpha,beta,a,c,hh⟩ := pure_effective_diagonal F Q u v hdet hu hv h2 hc
  have hcard := basis_card F Q u v hdet alpha beta a c hh
  have hcoeff := even_diagonal_equality F alpha beta a c h2 hq8 (by rwa [←hcard])
  exact ⟨u,v,hdet,alpha,beta,a,c,hcoeff.1,hcoeff.2.1,hcoeff.2.2,hh⟩

theorem odd_diagonal_attains (alpha beta a c : F) (ha : alpha≠0) (hb : beta≠0) (hodd : Fintype.card F%2=1) :
    (K F (diagonal F alpha beta a c)).card=Fintype.card F*(Kakeya.b F)^2 := by
  have h := odd_diagonal_formula F alpha beta a c hodd
  simp [oddBase,oddJump,ha,hb] at h
  exact_mod_cast (show ((K F (diagonal F alpha beta a c)).card:ℚ)=(Fintype.card F:ℚ)*(Kakeya.b F:ℚ)^2 by nlinarith)

theorem even_diagonal_attains (alpha beta a c : F) (ha : alpha≠0) (hb : beta≠0) (hc : a≠c) (h2 : (2:F)=0) :
    4*(K F (diagonal F alpha beta a c)).card=Fintype.card F^2*(Fintype.card F+2) := by
  have h := even_diagonal_formula F alpha beta a c h2
  simp [evenBase,evenJump,ha,hb,hc] at h
  exact_mod_cast (show (4:ℚ)*((K F (diagonal F alpha beta a c)).card:ℚ)=(Fintype.card F:ℚ)^2*((Fintype.card F:ℚ)+2) by nlinarith)

theorem odd_equality_iff (Q : Quad F) (hodd : Fintype.card F%2=1) (hq5 : 5≤Fintype.card F) :
    (K F (eval F Q)).card=Fintype.card F*(Kakeya.b F)^2 ↔
      ∃ u v : V F,det F u v≠0 ∧ ∃ alpha beta a c : F,alpha≠0 ∧ beta≠0 ∧
        ∀ x : V F,eval F Q (T F u v x)=T F u v (diagonal F alpha beta a c x)+Q.k := by
  constructor
  · exact odd_rigidity F Q hodd hq5
  · rintro ⟨u,v,h,alpha,beta,a,c,ha,hb,he⟩
    rw [basis_card F Q u v h alpha beta a c he]
    exact odd_diagonal_attains F alpha beta a c ha hb hodd

theorem even_equality_iff (Q : Quad F) (h2 : (2:F)=0) (hq8 : 8≤Fintype.card F) :
    4*(K F (eval F Q)).card=Fintype.card F^2*(Fintype.card F+2) ↔
      ∃ u v : V F,det F u v≠0 ∧ ∃ alpha beta a c : F,alpha≠0 ∧ beta≠0 ∧ a≠c ∧
        ∀ x : V F,eval F Q (T F u v x)=T F u v (diagonal F alpha beta a c x)+Q.k := by
  constructor
  · exact even_rigidity F Q h2 hq8
  · rintro ⟨u,v,h,alpha,beta,a,c,ha,hb,hc,he⟩
    rw [basis_card F Q u v h alpha beta a c he]
    exact even_diagonal_attains F alpha beta a c ha hb hc h2

end Quadratic

#print axioms Quadratic.odd_collision_strict
#print axioms Quadratic.pure_image_strict
#print axioms Quadratic.odd_diagonal_equality
#print axioms Quadratic.even_diagonal_equality
#print axioms Quadratic.odd_rigidity
#print axioms Quadratic.even_rigidity
#print axioms Quadratic.odd_diagonal_attains
#print axioms Quadratic.even_diagonal_attains
#print axioms Quadratic.odd_equality_iff
#print axioms Quadratic.even_equality_iff
