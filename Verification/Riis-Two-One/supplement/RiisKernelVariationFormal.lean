import Mathlib
/-! Formalizes the kernel-variation and corrected-rank estimates used by the
    p16 finite-tail proof. The source renewal/lower/increment inequalities
    are explicit input hypotheses; no assertion that those have been ported. -/
noncomputable section
open Finset
open scoped BigOperators
namespace RiisKernelVariation

theorem lower_constant (u nu CA CB x M : Real)
    (hu0 : 0 ≤ u) (hu : u ≤ 1/256)
    (hnu0 : 0 ≤ nu) (hnu : nu ≤ 1/32)
    (hCA0 : 1 ≤ CA) (hCA : CA ≤ 9/8) (hCB0 : 1 ≤ CB) (hCB : CB ≤ 9/8)
    (hx : (1-u-2*nu*CA*CB)/(CA+CB) ≤ x)
    (hM : (1-u)*x-2*nu ≤ M) : 1/3 < M := by
  have hsum : 0 < CA+CB := by linarith
  have hx0 := (div_le_iff₀ hsum).1 hx
  have hprod : CA*CB ≤(9/8:Real)^2 := by nlinarith
  have hprod0 : 0 ≤ CA*CB := by positivity
  have hprod2 : 2*nu*(CA*CB)≤ 2*(1/32:Real)*(9/8)^2 := by
    have H := mul_le_mul hnu hprod hprod0 (by norm_num : 0 ≤(1/32:Real))
    nlinarith
  have hnum : (1-1/256-2*(1/32:Real)*(9/8)^2)≤ 1-u-2*nu*CA*CB := by nlinarith
  have hxp : 0 < x := by
    by_contra! h
    have H := mul_nonpos_of_nonpos_of_nonneg h hsum.le
    nlinarith
  have hxm : x*(CA+CB)≤ x*(9/4:Real) := by
    exact mul_le_mul_of_nonneg_left (by linarith) hxp.le
  have hxlow : (1-1/256-2*(1/32:Real)*(9/8)^2)/(9/4:Real)≤ x := by
    norm_num at hnum hx0 hxm ⊢
    linarith
  have hmx : (1-1/256:Real)*x ≤(1-u)*x := by
    exact mul_le_mul_of_nonneg_right (by linarith) hxp.le
  linarith

theorem normalized_increment (n u mu CA DA G0 E : Real)
    (hn : 0 ≤ n) (hu : 0 < u) (hmu : 0 < mu) (hG : 0 < G0)
    (hCA0 : 1 ≤ CA) (hCA : CA ≤ 9/8) (hDA : DA ≤ n)
    (hrel : mu*u=CA) (hM : 1/3 < mu*G0)
    (hE : |E| ≤(2*n+4*CA*DA)*u^2) :
    |E/G0| ≤ 22*n*u := by
  have hcoef : (2*n+4*CA*DA)≤(13/2:Real)*n := by
    have H1 := mul_le_mul_of_nonneg_left hDA (show 0 ≤ CA by linarith)
    have H2 := mul_le_mul_of_nonneg_right hCA hn
    linarith
  have hE' := hE.trans (mul_le_mul_of_nonneg_right hcoef (sq_nonneg u))
  have hrecip : 1/G0 ≤ 3*mu := by
    apply (div_le_iff₀ hG).2
    nlinarith
  have H1 : |E/G0|=|E| *(1/G0) := by
    rw [abs_div,abs_of_pos hG]; ring
  rw [H1]
  have H2 := mul_le_mul hE' hrecip (by positivity : 0 ≤ 1/G0)
    (show 0 ≤(13/2:Real)*n*u^2 by positivity)
  have Heq : (13/2:Real)*n*u^2*(3*mu)=(39/2:Real)*n*u*(mu*u) := by ring
  rw [Heq,hrel] at H2
  have H3 := mul_le_mul_of_nonneg_left hCA (show 0 ≤(39/2:Real)*n*u by positivity)
  have H0 : 0≤n*u := mul_nonneg hn hu.le
  nlinarith

/-- Discrete telescoping with explicit endpoint normalization. -/
theorem variation (n : Nat) (u mu : Real) (g : Nat→Real)
    (hu : 0 < u) (hmu : 0 < mu) (hmuinv : 1/mu ≤ u)
    (hnu : (n:Real)*u ≤ 1/32)
    (hg0 : g 0=1) (hmono : Monotone g)
    (herr : ∀ j, j < n → |mu*(g (j+1)-g j)-g (j+1)| ≤ 22*(n:Real)*u) :
    (∀ j, j ≤ n → |g j-1| ≤ 2*(n:Real)*u) ∧
    (∀ j, j < n → |mu*(g (j+1)-g j)-1| ≤ 24*(n:Real)*u) := by
  let a := (n:Real)*u
  have ha0 : 0 ≤ a := by dsimp [a]; positivity
  have ha : a ≤ 1/32 := hnu
  have hgn : 1 ≤ g n := by rw [← hg0]; exact hmono (Nat.zero_le _)
  have hstep (j : Nat) (hj : j < n) : g (j+1)-g j ≤ u*(g n+22*a) := by
    have H := (abs_le.mp (herr j hj)).2
    have Hn := hmono (show j+1 ≤ n by omega)
    have Hbound : mu*(g (j+1)-g j)≤ g n+22*a := by dsimp [a] at *; linarith
    have H1 := (le_div_iff₀ hmu).2 (show (g (j+1)-g j)*mu ≤ g n+22*a by linarith)
    have H2 : (g n+22*a)/mu ≤ u*(g n+22*a) := by
      have H := mul_le_mul_of_nonneg_left hmuinv (show 0 ≤ g n+22*a by linarith)
      convert H using 1 <;> ring
    exact H1.trans H2
  have hsum (j : Nat) (hj : j ≤ n) : g j-1 ≤ (j:Real)*u*(g n+22*a) := by
    induction j with
    | zero => simp [hg0]
    | succ j ih =>
      have H1 := ih (by omega)
      have H2 := hstep j (by omega)
      push_cast
      nlinarith
  have Hn := hsum n le_rfl
  change g n-1 ≤ a*(g n+22*a) at Hn
  have hmax : g n-1 ≤ 2*a := by
    have h1 : 0 ≤(1-a)*(2*a-(g n-1)) := by
      have H : 0 ≤ a*(1-24*a) := mul_nonneg ha0 (by linarith)
      nlinarith
    by_contra! H
    have H' := mul_neg_of_pos_of_neg (show 0 < 1-a by linarith) (show 2*a-(g n-1)< 0 by linarith)
    linarith
  have hv (j : Nat) (hj : j ≤ n) : |g j-1| ≤ 2*a := by
    have h1 : 1 ≤ g j := by rw [← hg0]; exact hmono (Nat.zero_le _)
    have H := hmono hj
    rw [abs_of_nonneg (by linarith : 0 ≤ g j-1)]
    linarith
  refine ⟨?_,?_⟩
  · intro j hj
    simpa [a,mul_assoc] using hv j hj
  intro j hj
  have he : mu*(g (j+1)-g j)-1 =
      (mu*(g (j+1)-g j)-g (j+1))+(g (j+1)-1) := by ring
  rw [he]
  exact (abs_add _ _).trans (by dsimp [a] at *; linarith [herr j hj,hv (j+1) (by omega)])

theorem affine_variation (n : Nat) (u mu : Real) (g : Nat→Real)
    (hu : 0 ≤ u) (hmu : 0 < mu) (hmuinv : 1/mu ≤ u) (hg0 : g 0=1)
    (herr : ∀ j, j < n → |mu*(g (j+1)-g j)-1| ≤ 24*(n:Real)*u) :
    ∀ j, j ≤ n → |g j-(1+(j:Real)/mu)| ≤ 24*(n:Real)^2*u^2 := by
  have hstep (j : Nat) (hj : j < n) : |g (j+1)-g j-1/mu| ≤ 24*(n:Real)*u^2 := by
    have H := herr j hj
    have he : g (j+1)-g j-1/mu = (mu*(g (j+1)-g j)-1)/mu := by field_simp; ring
    rw [he,abs_div,abs_of_pos hmu]
    have H' := mul_le_mul H hmuinv (by positivity : 0 ≤ 1/mu)
      (show 0 ≤ 24*(n:Real)*u by positivity)
    convert H' using 1 <;> ring
  have hlocal (j : Nat) (hj : j ≤ n) : |g j-(1+(j:Real)/mu)| ≤ 24*(j:Real)*(n:Real)*u^2 := by
    induction j with
    | zero => simp [hg0]
    | succ j ih =>
      have he : g (j+1)-(1+((j+1:Nat):Real)/mu)=
          (g j-(1+(j:Real)/mu))+(g (j+1)-g j-1/mu) := by push_cast; ring
      rw [he]
      have H1 := ih (by omega)
      have H2 := hstep j (by omega)
      exact (abs_add _ _).trans (by push_cast; nlinarith)
  intro j hj
  have H : (j:Real)≤ n := by exact_mod_cast hj
  have H' := mul_le_mul_of_nonneg_right H (show 0 ≤ 24*(n:Real)*u^2 by positivity)
  exact (hlocal j hj).trans (by nlinarith)

end RiisKernelVariation
#print axioms RiisKernelVariation.lower_constant
#print axioms RiisKernelVariation.variation
#print axioms RiisKernelVariation.affine_variation

