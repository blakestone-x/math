import Guo.Blocks
namespace Guo
noncomputable def r (L : ℝ) := 1+1/L
noncomputable def amp (L : ℝ) : Amp :=
  let R := r L
  let a := 4*L
  let d := 1
  let c := 2*L/R
  let b := -Real.sqrt (c^2+(R-R⁻¹)*a*L^2)
  ⟨a,b,c,d,a*L,R*c/L,b/(R*L),L⟩
noncomputable def q1 (L : ℝ) := 4*L^3/(r L)^2
noncomputable def q0 (L : ℝ) := 4*L/(r L)^4
noncomputable def t (L : ℝ) := 4*L*(1-(r L)⁻¹^4)
noncomputable def Z (p : Amp) := p.a^2+p.b^2+p.c^2+p.d^2+p.e^2+p.f^2+p.g^2+p.h^2

theorem r_pos (L : ℝ) (hL : 0<L) : 0<r L := by unfold r; positivity
theorem r_gt (L : ℝ) (hL : 0<L) : 1<r L := by unfold r; have h := one_div_pos.mpr hL; linarith

theorem amplitude_square (L : ℝ) (hL : 0<L) :
    (amp L).b^2=(amp L).c^2+(r L-(r L)⁻¹)*4*L^3 := by
  have hr := r_pos L hL
  have hr1 := r_gt L hL
  have hinv : (r L)⁻¹<1 := by rw [inv_lt_one₀ hr]; exact hr1
  have hdiff : 0≤r L-(r L)⁻¹ := by linarith
  have h : 0≤(2*L/r L)^2+(r L-(r L)⁻¹)*(4*L)*L^2 := by positivity
  unfold amp
  rw [neg_pow,Real.sq_sqrt h]; ring

theorem source_parameter_identities (L : ℝ) (hL : 0<L) :
    let p:=amp L
    let R:=r L
    p.e*p.f=R*p.a*p.c ∧ p.b*p.d=R*p.g*p.h ∧ p.a*p.b=R*p.e*p.g ∧ p.f*p.h=R*p.c*p.d ∧
    p.g^2+q0 L=p.d*p.a/R ∧ p.f^2+t L+q0 L=R*p.d*p.a ∧
    p.c^2+q1 L=p.d*p.a*L^2/R ∧ p.b^2+q1 L=R*p.d*p.a*L^2 ∧ p.e*p.h=p.d*p.a*L^2 := by
  dsimp only
  let p:=amp L
  have hr := ne_of_gt (r_pos L hL)
  have hL0 := ne_of_gt hL
  have he : r L*L=L+1 := by unfold r; field_simp
  have ha : p.a=4*L := rfl
  have hd : p.d=1 := rfl
  have hc : p.c=2*L/r L := rfl
  have he' : p.e=4*L*L := rfl
  have hf : p.f=r L*p.c/L := rfl
  have hg : p.g=p.b/(r L*L) := rfl
  have hh : p.h=L := rfl
  have hb : p.b^2=p.c^2+(r L-(r L)⁻¹)*4*L^3 := amplitude_square L hL
  change p.e*p.f=_ ∧ _
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · rw [he',hf,ha]; field_simp; rfl
  · rw [hd,hg,hh]; field_simp; rfl
  · rw [ha,he',hg]; field_simp; rfl
  · rw [hf,hh,hd]; field_simp; rfl
  · rw [hg,ha,hd,div_pow,hb,hc]; unfold q0 r
    field_simp [hL0,show L+1≠0 by positivity]
    ring
  · rw [hf,ha,hd,hc]; unfold t q0 r
    field_simp [hL0,show L+1≠0 by positivity]
    ring
  · rw [hc,ha,hd]; unfold q1 r
    field_simp [hL0,show L+1≠0 by positivity]
    ring
  · rw [hb,hc,ha,hd]; unfold q1 r
    field_simp [hL0,show L+1≠0 by positivity]
    ring
  · rw [he',hh,ha,hd]; ring

end Guo

#print axioms Guo.r_pos
#print axioms Guo.r_gt
#print axioms Guo.amplitude_square
#print axioms Guo.source_parameter_identities
