# The exceptional Pólya exponent in the plane: a positive fourth-order direction

Blake Stone — 31 December 2026

Companion to the companion note *The exceptional local transition exponent of the Pólya functional is a saddle in every dimension at least three*. Together these notes classify the exceptional local endpoint in all dimensions n≥2 of Amato–Nitsch–Trombetti–Villone, arXiv:2601.09592v1, Theorem 1.6, in precisely their nearly spherical class (smooth strictly convex witnesses suffice). The journal DOI is 10.1007/s11118-026-10328-2; the directly consulted preprint omits this exceptional exponent. No global optimum conclusion is claimed.

## 1. Claim and normalization

Let j be the first positive zero of J_0, set X=j² and q_*=(X−2)/4. This is the source critical exponent in dimension two. Their scale-invariant functional is F=T^q Λ V^{1−2q}. The disk is a saddle at q=q_*. We prove the strict increasing direction with the perturbation r=1+t cos(2θ), while a degree-four perturbation gives strict decrease at quadratic order by the source's second variation (see below). Both satisfy the zero mean and first-harmonic conditions exactly and are smooth strictly convex for sufficiently small |t|.

Write f=cos(2θ), h=cos(4θ). Normalized angular average is denoted by brackets. In particular ⟨f²⟩=1/2, ⟨f⁴⟩=3/8, ⟨f²h⟩=1/4. Rotation θ→θ+π/2 sends t to −t, so the functional along the single-mode family is even.

## 2. Torsion and volume to fourth order

As in the companion proof, H is the harmonic extension of a finite trigonometric sum, and D its boundary radial derivative, multiplying frequency l by l. The finite approximate torsion is
 u=(1−r²)/4+Σ_{i=1}^4 t^i H p_i.
Using the boundary r=1+t f gives successive equations
 p_1=f/2,
 p_2=f²/4−f Dp_1=−3f²/4,
 p_3=−(f²/2)D(D−1)p_1−f Dp_2
     =(3/8) cos(2θ)+(5/8) cos(6θ),
 p_4=−(f³/6)D(D−1)(D−2)p_1−(f²/2)D(D−1)p_2−f Dp_3.
Here the first term of p_4 vanishes, and ⟨p_4⟩=9/16−3/8=3/16. These finite trigonometric polynomials extend harmonically throughout the plane. The approximate torsion has exactly −Δu=1 and boundary error O(t⁵), so by the maximum principle its difference from true torsion is uniformly O(t⁵).

For T/(2π), integrate radial powers with measure r dr and average in θ. The base term contributes (1+t f)²/8−(1+t f)^4/16, and each frequency l of p_i contributes t^i (p_i)_l (1+t f)^{l+2}/(l+2). At second order the respective base, p1, p2 contributions are −1/8, +1/4, −3/16, hence −1/16. At fourth order the respective base, p1, p2, p3, p4 contributions are
 −3/128, 3/16, −21/64, 3/16, 3/32.
For p2, the constant and cos(4θ) parts contribute −3/32 and −15/64. For p3 one obtains ⟨f p_3⟩=3/16. All odd coefficients vanish by rotation, and the constant is 1/16. Consequently
 T/(2π)=1/16−t²/16+15 t⁴/128+O(t⁵),
 log(T/T(B))=−t²+(11/8)t⁴+O(t⁵).
The exact volume divided by 2π is 1/2+t²/4, so log(V/V(B))=t²/2−t⁴/8+O(t⁶).

## 3. Eigenvalue expansion by a finite Helmholtz residual

All Bessel functions and derivatives below are evaluated at j unless an argument is displayed. Set k=j+A t²+B t⁴. Use the finite exact Helmholtz solution
 v_t(r,θ)=J_0(kr)/J_0'(j)
   + (−j t+c_0 t³) f J_2(kr)/J_2(j)
   + A t² h J_4(kr)/J_4(j)
   + d_6 t³ cos(6θ) J_6(kr)/J_6(j)
   + t⁴ Σ_{l=2,4,6,8} d_l' cos(lθ) J_l(kr)/J_l(j).
The denominators are nonzero because the disk ground state is radial and its eigenspace is simple; a zero of J_l(j) for l≥1 would supply an independent angular eigenfunction. J_0'(j)≠0 by uniqueness for its ODE. Coefficients d_6,d_l' will simply cancel the remaining nonconstant residual. We derive all three essential constants A, c_0, B exactly, so no high-order shape derivative theorem is assumed.

Write G_m=J_0^{(m)}(j)/J_0'(j), U_m=J_2^{(m)}(j)/J_2(j), W_m=J_4^{(m)}(j)/J_4(j). On the boundary, the Taylor increment from j is e=j t f+A t²+A t³ f+B t⁴+O(t⁵). The first-order radial contribution j t f cancels the chosen −j t f. At second order the remaining residual is
 A + (G_2 j²/2−j² U_1)f² + A h.
Since f²=(1+h)/2, it vanishes identically if
 A/j=a=1/4+u/2, where u=j U_1 and G_2=−1/j.
At third order the coefficient of f is canceled by choosing
 c_0=−[A+G_2 j A−j U_1 A
            +(3/4)(G_3 j³/6−j³ U_2/2)+ A W_1 j/2].
The remaining term is purely cos(6θ), hence can be canceled by d_6. In particular there is no constant term.

For the fourth-order angular mean list all contributions from the first five displayed modes:
* J_0/J_0': B+G_2(A²/2+jA/2)+G_3 j² A/4+G_4 j⁴/64.
* −j t f mode: −j(U_1 A/2+U_2 j A/2+U_3 j³/16).
* c_0 t³ f mode: c_0 U_1 j/2.
* A t² h mode: A W_2 j²/8, since ⟨f²h⟩=1/4 and ⟨h⟩=0.
* d_6 t³ mode: zero, since ⟨f cos(6θ)⟩=0.
The t⁴ modes themselves have mean zero. Thus choose B so that the sum is zero, and choose each d_l' to cancel the remaining nonconstant frequencies, which are even and at most eight. All boundary modes vanish through degree four. They are finite fixed smooth modes of analytic functions, so the boundary error is O(t⁵) in C². This part also verifies that no unknown fifth-order or higher coefficient enters any of the computed constants.

Each term of v_t solves −Δv_t=k²v_t exactly. Write the actual boundary error b_t(θ)=v_t(1+t f,θ). Extend it as E_t(r,θ)=χ(r)b_t(θ) with a fixed smooth radial cutoff equal to one on a collar containing the perturbed boundaries and zero near the origin. Then E_t has H² norm O(t⁵) uniformly. The corrected v_t−E_t belongs to H²∩H¹_0(Ω_t), has L² norm bounded below as t→0 (its radial limit is J_0(jr)/J_0'(j)), and has (−Δ−k²)-residual O(t⁵) in L². By the spectral theorem some Dirichlet eigenvalue lies within O(t⁵) of k². The disk inclusions B_{1−|t|}⊂Ω_t⊂B_{1+|t|} and domain monotonicity of all eigenvalues show that the first two eigenvalues tend to their distinct corresponding disk values. Thus the eigenvalue near k² is the first, and Λ(Ω_t)=k²+O(t⁵).

## 4. Exact rational formulas and positive sign

The Bessel ODE and recurrence yield
 G_2=−1/j, G_3=(2−X)/j², G_4=(2X−6)/j³,
 u=jU_1=X/2−2,
 u_2=j²U_2=6−3X/2,
 u_3=j³U_3=−u_2+(5−X)u−8,
 w=jW_1=X(8−X)/[8(6−X)]−4,
 w_2=j²W_2=−w−X+16.
For verification, J_2=(2/j)J_1, J_3=(8/j²−1)J_1, and J_4=(48/j³−8/j)J_1 at j by the three-term recurrence. Then J_l'=J_{l−1}−l J_l/j yields u and w. The ODE for mode l is J_l''=−J_l'/j−(1−l²/j²)J_l, and its derivative gives u_3 and G_3; differentiating once more for l=0 gives G_4. These formulas also agree with the nonzero denominators above.

Put a=A/j, c=c_0/j, b=B/j. The coefficients of Section 3 simplify to
 a=1/4+u/2,
 c=a u−(3/4)[(2−X)/6−u_2/2]−a w/2,
 b=−S, where
 S=−(a²+a)/2+(2−X)a/4+(2X−6)/64
       −(u a/2+u_2 a/2+u_3/16)+c u/2+a w_2/8.
Therefore log(Λ/Λ(B))=2a t²+(2b−a²)t⁴+O(t⁵).
With q=(X−2)/4 the total second coefficient is
 2a−q+(1−2q)/2=0.
The total fourth coefficient is
 L=2b−a²+(13q−1)/8.
We now prove L>0 entirely with rational inequalities.

The Bessel series J_0(x)=Σ_{m≥0}(−1)^m (x²/4)^m/(m!)² is alternating with decreasing magnitudes after m=1 for 0≤x≤2.405. Define S_m(x) as the partial sum through m. Exact rational evaluation gives
 S_7(24048/10000)>13/10^6>0,
 S_8(24049/10000)<−38/10^6<0.
These inequalities may be checked by multiplying through by 10^6 (4·10000²)^m(m!)² and summing integer products. The odd and even truncations bound the true series in the appropriate directions. Moreover J_0'(x)=−J_1(x)<0 for 0<x≤2.405: the alternating series for J_1(x)/(x/2) has terms decreasing from the beginning and is bounded below by 1−x²/8>0. Thus this locates the first positive zero, 2.4048<j<2.4049, and gives 5.783<X<5.784.

Every following decimal denotes an exact terminating rational. Directly from the displayed rational formulas with X in this interval,
 .8915<u<.892, −2.676<u_2<−2.6745,
 −6.026<u_3<−6.021, 3.37<w<3.43,
 6.786<w_2<6.847, .69575<a<.696.
The bounds for w follow using 5.783·2.216<X(8−X)<5.784·2.217 and 1.728<8(6−X)<1.736. The bounds for u_3 follow by multiplying the interval 5−X by the positive interval for u, then subtracting u_2 and 8. Further,
 c<.621−.529−.69575·3.37/2<−1.08.
In particular c u/2<−.48. Term by term, the six terms defining S satisfy the strict upper bounds
 −.58, −.65, .088, 1.001, −.48, .60.
For the fourth bound use −a(u+u_2)/2−u_3/16<.696·1.7845/2+6.026/16<1.001. For the sixth use .696·6.847/8<.60. All the bounds are rational, and their sum −.021 is negative. Hence b>0. Since a<.70 and q>.94, we obtain
 L>−.49+(13·.94−1)/8>0.
This proves strict increase for arbitrarily small nonzero t, with no reliance on floating-point evaluation.

## 5. Strict decreasing direction and conclusion

For completeness the decreasing direction follows without an additional source estimate. For g=cos(4θ) and radial graph 1+t g, normalized angular mean M2=1/2. The general second-order eigenvalue calculation in the dimension-at-least-three companion works for arbitrary single harmonic l: k_2/j=[w_l'(1)+(n−1)/2] M2, where w_l(r)=r^{−ν}J_{ν+l}(jr)/J_{ν+l}(j); this uses only the first and second boundary balances, with degree-two-specific recurrence unnecessary. In dimension two and l=4, w_l'(1)=w. The second-order torsion follows from p_1=g/2, p_2=(1/4−l/2)g². Integrating as in Section 2 gives its normalized second coefficient as follows: base contribution −M2/4, p_1 contribution M2/2, p_2 contribution (1/8−l/4)M2, total (3/8−l/4)M2 divided by baseline 1/16 gives (6−4l)M2. Volume log coefficient is M2; the combined coefficient is [2w+2+q(4−4l)] M2. At l=4 this is 2w+2−12q<2·3.43+2−12·.94<0. (For l=2 this reproduces the vanishing second coefficient.) This establishes strict decrease along smooth strictly convex admissible graphs 1+t cos(4θ). Hence the disk is a saddle at q=q_*. Combined with the cubic proof for n≥3, the missing endpoint classification holds in every dimension of the source.