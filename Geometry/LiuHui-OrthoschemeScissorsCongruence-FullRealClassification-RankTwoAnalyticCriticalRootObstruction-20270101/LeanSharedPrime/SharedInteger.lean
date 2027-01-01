import SharedSign
import OddInteger
noncomputable section
namespace Orthoscheme
open Complex
theorem integer_slice_shared_prime_bound {a c d g A D p : ℕ} [Fact p.Prime]
    (ha : 0<a) (hc : 0<c) (hd : a^2+c^2<d^2) (hg : 0<g) (hA : 0<A) (hAD : A<D)
    (hag : a=g*A) (hdg : d=g*D) (hcop : Nat.Coprime A D) (hp : 3≤p)
    (hpg : p∣g) (hpc : ¬p∣c)
    (hangle : let B := Real.sqrt ((d:ℝ)^2-(a:ℝ)^2-(c:ℝ)^2)
      rationalPi ((a:ℝ)*Real.arctan ((c:ℝ)/B)+(c:ℝ)*Real.arctan ((a:ℝ)/B)+
        (d:ℝ)*Real.arctan (B*d/((a:ℝ)*c))))
    (v : AddValuation ℂ (WithTop ℝ))
    (hv : ∀ n : ℕ, n≠0 → val v (n:ℂ)=padicValNat p n) :
    p∣D-A ∧ 2*A*padicValNat p g=(D-A)*padicValNat p (D-A) ∧ g>D := by
  have ha' : (0:ℝ)<a := by exact_mod_cast ha
  have hc' : (0:ℝ)<c := by exact_mod_cast hc
  have hd' : (a:ℝ)^2+(c:ℝ)^2<(d:ℝ)^2 := by exact_mod_cast hd
  have hB : 0<(d:ℝ)^2-(a:ℝ)^2-(c:ℝ)^2 := by linarith
  let B := Real.sqrt ((d:ℝ)^2-(a:ℝ)^2-(c:ℝ)^2)
  have hB0 : 0<B := Real.sqrt_pos.mpr hB
  have hB2 : B^2=(d:ℝ)^2-(a:ℝ)^2-(c:ℝ)^2 := Real.sq_sqrt hB.le
  have hd0 : (0:ℝ)<d := by
    have hd₀ : (0:ℝ)≤d := by positivity
    nlinarith
  let α := Real.arctan ((c:ℝ)/B)
  let γ := Real.arctan ((a:ℝ)/B)
  let δ := Real.arctan (B*d/((a:ℝ)*c))
  let u := (B:ℂ)*I
  have hu2 : u^2= -((d:ℂ)^2-(a:ℂ)^2-(c:ℂ)^2) := by
    dsimp [u]
    rw [mul_pow,Complex.I_sq]
    have he : ((B:ℂ))^2=(d:ℂ)^2-(a:ℂ)^2-(c:ℂ)^2 := by exact_mod_cast hB2
    rw [he]; ring
  have hu : u≠0 := mul_ne_zero (by exact_mod_cast hB0.ne') I_ne_zero
  have hNc : (d:ℂ)^2-(a:ℂ)^2≠0 := by
    have h : (d:ℝ)^2-(a:ℝ)^2>0 := by linarith [sq_nonneg (c:ℝ)]
    exact_mod_cast h.ne'
  have hNa : (d:ℂ)^2-(c:ℂ)^2≠0 := by
    have h : (d:ℝ)^2-(c:ℝ)^2>0 := by linarith [sq_nonneg (a:ℝ)]
    exact_mod_cast h.ne'
  have hx : angleExp α=(u-(c:ℂ))/(u+(c:ℂ)) := by simpa [α,u] using angleExp_outer_ratio (a:=(c:ℝ)) hB0
  have hy : angleExp γ=(u-(a:ℂ))/(u+(a:ℂ)) := by simpa [γ,u] using angleExp_outer_ratio (a:=(a:ℝ)) hB0
  have hz : angleExp δ=((a:ℂ)*(c:ℂ)+(d:ℂ)*u)/((a:ℂ)*(c:ℂ)-(d:ℂ)*u) := by
    simpa [δ,u] using angleExp_diagonal_ratio (b:=B) (d:=(d:ℝ)) ha' hc'
  have hdehn := (integer_dehn_iff ha (c:=c) (d:=d) (A:=α) (C:=γ) (D:=δ)).mpr hangle
  have hr := (integer_dehn_root_phase ha).mp hdehn
  change ∃ n : ℕ, 0<n ∧ (angleExp α^a*angleExp γ^c*angleExp δ^d)^n=1 at hr
  rw [hx,hy,hz] at hr
  exact shared_prime_relation_sign_free ha hc (by exact_mod_cast hd0) hg hA hAD hag hdg hcop hp hpg hpc hu hu2 hNc hNa v hv hr
end Orthoscheme

#print axioms Orthoscheme.integer_slice_shared_prime_bound
