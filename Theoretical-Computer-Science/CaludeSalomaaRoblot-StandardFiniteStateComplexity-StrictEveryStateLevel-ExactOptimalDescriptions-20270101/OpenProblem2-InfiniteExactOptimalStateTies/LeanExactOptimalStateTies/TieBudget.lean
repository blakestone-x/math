import Mathlib.Tactic
namespace CSR.Tie

theorem leak_deficit (l a n e : ℤ) (h : 2*l*l≤a*n+e) :
    a*(4*l-(2*a+n))≤e := by
  nlinarith [sq_nonneg (a-l)]

theorem unit_leak_bound (l a n e : ℤ) (ha : 1≤a) (he : 0≤e)
    (h : 2*l*l≤a*n+e) : 4*l≤2*a+n+e := by
  have hd:=leak_deficit l a n e h
  by_contra! H
  have hn : 0≤4*l-(2*a+n) := by omega
  have hm:=mul_nonneg (show 0≤a-1 by omega) hn
  nlinarith

theorem scaled_leak_bound (l a n e : ℤ) (hl : 0≤l) (he : 0≤e)
    (ha : l≤23*a) (h : 2*l*l≤a*n+e) :
    l*(4*l-(2*a+n))≤23*e := by
  have hd:=leak_deficit l a n e h
  by_cases hn : 0≤4*l-(2*a+n)
  · have hm:=mul_nonneg (show 0≤23*a-l by omega) hn
    nlinarith
  · have hm:=mul_nonneg hl (show 0≤ -(4*l-(2*a+n)) by omega)
    nlinarith

theorem two_run_rounding (l a0 a1 E p n0 n1 e0 e1 d0 d1 r eps0 eps1 : ℤ)
    (hl : 12791≤l) (ha0 : l≤23*a0) (ha1 : l≤23*a1)
    (hE : 0≤E) (hr : 0≤r)
    (he0 : 0≤e0) (he1 : 0≤e1) (he : e0+e1≤E)
    (hn : n0+n1≤p)
    (h0 : 2*l*l≤a0*n0+e0) (h1 : 2*l*l≤a1*n1+e1)
    (hd : d0+d1+r=p)
    (hep0 : 0≤eps0) (hep1 : 0≤eps1) (hep : eps0+eps1≤E*r)
    (hd0 : 2*l*l≤a0*d0+eps0) (hd1 : 2*l*l≤a1*d1+eps1)
    (hcap : 2*(a0+a1+E)+p≤8*l+15) :
    E≤15 ∧ r≤30 ∧ 8*l+2*E+r≤2*(a0+a1+E)+p := by
  have hn0:=unit_leak_bound l a0 n0 e0 (by omega) he0 h0
  have hn1:=unit_leak_bound l a1 n1 e1 (by omega) he1 h1
  have hE15 : E≤15 := by omega
  have hD0:=scaled_leak_bound l a0 d0 eps0 (by omega) hep0 ha0 hd0
  have hD1:=scaled_leak_bound l a1 d1 eps1 (by omega) hep1 ha1 hd1
  have hsum : l*(8*l+2*E+r-(2*(a0+a1+E)+p)) ≤23*E*r := by
    rw [←hd]
    nlinarith
  have hcapmul:=mul_nonneg (show 0≤l by omega) (show 0≤8*l+15-(2*(a0+a1+E)+p) by omega)
  have hEr:=mul_nonneg (show 0≤15-E by omega) hr
  have hLr:=mul_nonneg (show 0≤l-690 by omega) hr
  have hr30 : r≤30 := by
    by_contra! H
    have hpos:=mul_pos (show 0<l by omega) (show 0<r-30 by omega)
    have hLE:=mul_nonneg (show 0≤l by omega) hE
    nlinarith
  refine ⟨hE15,hr30,?_⟩
  by_contra! H
  have hpos := mul_nonneg (show 0≤l by omega)
    (show 0≤8*l+2*E+r-(2*(a0+a1+E)+p)-1 by omega)
  have hEr2:=mul_nonneg (show 0≤30-r by omega) hE
  nlinarith

end CSR.Tie
#print axioms CSR.Tie.leak_deficit
#print axioms CSR.Tie.unit_leak_bound
#print axioms CSR.Tie.scaled_leak_bound
#print axioms CSR.Tie.two_run_rounding
