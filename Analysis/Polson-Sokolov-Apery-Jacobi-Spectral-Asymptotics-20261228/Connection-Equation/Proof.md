# Explicit transcendental spectral equation and weight residues for the Apéry Jacobi matrix

Independently internally audited mathematical result, same source program; no new named count. Complements independently audited large-k limits and small-k estimates, addressing the remaining explicit-equation clause of Open Problem 30.1. Not an elementary closed formula for individual eigenvalues, nor a claim of new classical Frobenius or Fredholm methods.

## 1. Source and prior

Polson–Sokolov, On Langlands Conjectures: Probabilistic Methods, edition 1, Open Problem 30.1 p560, direct author status https://vsokolov.org/books/langlands/results.html lines1742–1749 and tagged actual source https://github.com/VadimSokolov/langlands/blob/v1.4.0/book/chapters/ch_zeta.tex lines1164–1167, ask the two leading asymptotics, small-k errors, and whether eigenvalues have a closed form, explicitly allowing roots of a transcendental equation. We give a particular entire scalar equation constructed from three fixed-midpoint Taylor-series jets of a spectral deformation of Apéry's classical differential operator, together with exact spectral-weight residues from one more inhomogeneous connection. All coefficients are elementary and recursively explicit; no unknown eigenvalue, eigenvector or spectral determinant needed to evaluate the equation. We do not claim elementary or named-special-function roots.

Classical prior exactly credited: the undeformed Apéry differential operator is Eq(22) in Bloch–Vlasenko, Gamma functions, monodromy and Frobenius constants, https://arxiv.org/abs/1908.07501 and https://www.math.uchicago.edu/~bloch/paper-gamma-apery.pdf p14. Its monodromy/reflection singularities and Frobenius-constant techniques at λ=0 have substantial prior. General Jacobi second-kind solutions and Weyl transform, analytic Frobenius solutions, Abel Wronskian identity and spectral products are classical. General connection-coefficient matrix methods in a different orthogonal polynomial setting: https://doi.org/10.1007/s00220-021-03939-w. Singularity analysis as used in optional product identification: Flajolet–Odlyzko, SIAM J. Discrete Math. 3 (1990), 231–247, DOI 10.1137/0403019. Direct keyword searches for Apéry Jacobi eigenvalues generating-function spectral parameter and connection equation returned those broad methods and classical λ=0 Apéry equation, not this spectral accessory-parameter equation. Priority provisional. The earlier Weyl counting is a prior-derived Kuijlaars–Van Assche 1999 application, credited separately. No new Langlands or irrationality claim.

**Additional prior at λ=0:** Bloch–Vlasenko arXiv:1908.07501 Remark 32 explicitly gives analyticity of B−ζ(3)A across r and the corresponding ζ(3)/6 Frobenius ratio. The λ=0 diagnostic is therefore prior, not a new evaluation. The spectral accessory-parameter connection equation and residues at all eigenvalues are the candidate distinct contribution. Classical spectral-determinant product identification is also prior (Šťovíček–Świderski, arXiv:2409.19644); no first Fredholm identity claim.

## 2. Explicit equation

Write b_n=34n³+51n²+27n+5, a_n=n³. Let J on ℓ²(N_0) have diagonal b_n and offdiagonal a_{n+1} between n and n+1. Independently audited parent proves selfadjointness on the diagonal domain by relative bound≤2/5, positivity J≥diag(32n³+48n²+24n+4), compact resolvent, and simple eigenvalues λ_k>0 with positive spectral weights w_k at e_0. These properties also follow from the same direct argument: b_n≥5(n+1)³, offdiagonal shifts bounded by 2||(n+1)³v||, finite support core and compact diagonal embedding; recurrence fixes every eigenvector from its entry0.

Let
r=17−12sqrt2, R=17+12sqrt2=1/r, z_*=r/2, A(z)=1−34z+z².
For complex spectral parameter λ define the differential operator
  L_λ y = z² A(z) y''' + z(3−153z+6z²)y'' +(1−112z+7z²)y' +(λ−5+z)y.
Let U_λ be the unique power series at z=0 satisfying L_λ U=0 with U(0)=1. Let P_λ,Q_λ be the two Taylor solutions at z=r of L_λ y=0, normalized by
  P(r)=1,P'(r)=0; Q(r)=0,Q'(r)=1.
They are uniquely determined by these two initial coefficients despite the order-three equation, because r is a simple leading-coefficient zero with two analytic local modes. All three series converge at z_* and their jets depend entirely holomorphically on λ, as proved below. Write W(f,g,h)(z)=det of columns (f,f',f'')^T,(g,g',g'')^T,(h,h',h'')^T at z.

Define
  D(λ)=W(U_λ,P_λ,Q_λ)(z_*).
Then D is a nonzero entire transcendental function, its only zeros are the positive simple eigenvalues λ_k of J, each with multiplicity one. Their increasing ordering gives every λ_k. In particular D(λ)=0 is the requested explicit scalar transcendental equation with no truncation parameter.

For weights, let V_λ be the Taylor solution at 0 of L_λ V=−1 with V(0)=0. Let B_λ be the Taylor solution at r of L_λ B=−1 with B(r)=B'(r)=0. Set
  N(λ)=W(V_λ−B_λ,P_λ,Q_λ)(z_*).
Then N is entire and
  m(λ)=<e_0,(J−λ I)^−1e_0>=−N(λ)/D(λ),
  w_k=N(λ_k)/D'(λ_k).
This is a second explicit series formula, not relying on high-index asymptotics.

## 3. All series are explicit and convergent

For U and V, write y=Σ u_n z^n. Multiplying L_λ by z and setting θ=z d/dz gives
  z L_λ = θ³−z(34θ³+51θ²+27θ+5−λ)+z²(θ+1)³.
Thus u_0=1,u_1=5−λ for U, and u_0=0,u_1=−1 for V; for n≥1 both obey
  (n+1)³u_(n+1)=(b_n−λ)u_n−n³u_(n−1).
These are polynomial coefficients in λ. For each compact parameter set, the recurrence coefficients are bounded and eventually uniformly close to 34 and −1 respectively. Induction yields |u_n|≤C 36^n after absorbing finitely many initial terms, since for sufficiently large n the sum of absolute coefficients is <36. This proves local power-series convergence uniformly on compact λ sets. Ordinary analytic ODE continuation extends each solution to the whole disk |z|<r since the only possible singularities are 0,r,R and the selected solution is analytic at 0. More explicitly the punctured disk has fundamental group generated by a circle around 0, on which a germ analytic at 0 has trivial continuation. Thus these series and their differentiated sums converge at z_*; their values there are entire in λ via local uniform analytic parameter dependence and continuation along fixed segments.

At r write x=z−r and expand the coefficient of y''' as x c(x), that of y'' as d(x), and the other two coefficients as e(x),f(x). They are explicit polynomials:
  x c(x)=(r+x)² A(r+x),
  d(x)=(r+x)(3−153(r+x)+6(r+x)²),
  e(x)=1−112(r+x)+7(r+x)²,
  f(x)=λ−5+r+x.
In particular c(0)=r²(2r−34)≠0, and d(0)=3c(0)/2 (use A(r)=0). For y=Σ_{j≥0}v_j x^j and forcing h constant 0 or −1, the coefficient equation at x^m gives
  v_(m+2) = {h 1_{m=0} − [x^m]L_λ(Σ_{j=0}^{m+1} v_j x^j)}
             /{(m+2)(m+1)c(0)(m+3/2)}.                    (3)
The derivatives in the numerator are in x (same as z). The coefficient of v_(m+2) was omitted from numerator and exactly equals the stated denominator: x c(0)y''' provides m c(0)(m+2)(m+1), and d(0)y'' supplies the rest. It never vanishes for integer m≥0. Prescribe (v0,v1)=(1,0),(0,1),(0,0) respectively for P,Q,B; choose h accordingly. Equation(3) is the promised entirely explicit finite recursion. It is polynomial in λ over the real algebraic field Q(r), apart from fixed nonzero denominators.

For rigor of convergence, the numerator in (3) uses only finitely many immediately preceding coefficients because all coefficient polynomials have bounded degree, multiplied by factors polynomial in m of degree≤3 divided by a denominator cubic in m. These ratios are uniformly bounded for m≥0 on compact λ sets. A simple induction with fixed sufficiently large geometric bound gives convergence in some disk about r, uniformly on those compact sets. Ordinary continuation extends the analytic Taylor solution to the disk |z−r|<r, whose only possible puncture is the already analytic central point r; the next singularity 0 is on the boundary and R farther away. Hence the Taylor series converges at z_*, distance r/2. Analytic dependence in λ given by local uniform series and ODE continuation implies all jets entire. This justifies (3) and the determinant evaluation without any asymptotic approximation.

## 4. Reflection-mode connection and exact eigenvalues

At r the indicial polynomial is
  c(0)ρ(ρ−1)(ρ−2)+d(0)ρ(ρ−1) = c(0)ρ(ρ−1)(ρ−1/2).
The two analytic solutions P,Q already constructed have independent first two jets. Root exponent 1/2 differs from both 0 and1 by nonintegers. Classical Frobenius theorem (or same finite coefficient recursion after substituting (r−z)^(1/2) times a Taylor series, with nonzero denominators at all positive integral increments) gives third homogeneous solution H_λ=(r−z)^(1/2)(1+O(r−z)), with positive square-root branch on the interval (0,r). Thus every homogeneous solution near r on that interval decomposes uniquely into P,Q,H. Inhomogeneous solutions for forcing −1 have the same decomposition after subtracting B. A solution is analytic at r iff the coefficient of H vanishes; the half-integer mode cannot be canceled by analytic modes.

For explicit normalization, the Wronskian of H,P,Q satisfies Abel equation
 W' /W = −z(3−153z+6z²)/(z²A(z))
       = −3/z−(3/2)A'(z)/A(z).
Since H''=−(1/4)(r−z)^(-3/2)+O((r−z)^(-1/2)), while P,Q normalized with determinant of first two jets tending to1, one gets
 W(H,P,Q)(z)=−r³(R−r)^(3/2)/(4 z³ A(z)^(3/2)),  0<z<r.
This never vanishes and is independent of λ. Therefore D/W and N/W are exactly the coefficients of this single square-root mode in U,V respectively; B is analytic. In particular D=0 iff U analytic at r.

Now let p_n(λ)=(-1)^n u_n of U. It is precisely the formal Jacobi eigenvector with p_0=1, p_1=λ−5. If λ is an eigenvalue, its true eigenvector has nonzero p_0 and scales to this recurrence; p∈ℓ² implies the power series U has radius at least1 by Cauchy–Schwarz, so is analytic at r<1. Conversely if U analytic at r, it is analytic in |z|<R: on the punctured disk away from 0,r the ODE continues the germ; analyticity at both punctures makes the generating loops act trivially on this solution, giving a single-valued holomorphic extension with removable punctures. For any 1<T<R, Cauchy coefficient bound |u_n|≤C_T T^−n implies p in the diagonal domain (Σ b_n²|p_n|²<∞). Its exact recurrence gives Jp=λ p and p0=1. Selfadjointness forces λ real, and positivity λ>0. Thus D zeros exactly the claimed eigenvalue set, for all complex λ. In particular D(0)≠0.

## 5. Weyl ratio, simplicity and weights

Let q_n=(-1)^n times the coefficients of V. Then q_0=0,q_1=1 and q obeys homogeneous Jacobi recurrence at n≥1 but not n=0; formally (J−λ)q=e_0. For λ not an eigenvalue, actual resolvent vector c=(J−λ)^−1e_0 satisfies c_n=m(λ)p_n+q_n by recurrence and the equation at n=0 (a_1=1). Its generating function after alternating signs is m U+V. Since c∈ℓ², this is analytic at r. Its square-root connection coefficient vanishes, giving m D+N=0 exactly. This proves m=−N/D globally off the simple discrete spectrum.

At λ=λ_k, D vanishes but N cannot vanish: otherwise V itself analytic at r, hence in |z|<R by inhomogeneous continuation, yielding q in domain with (J−λ_k)q=e_0. Taking inner product with eigenvector v^(k) gives 0=<v^(k),e_0>≠0 (nonzero first coordinate), impossible. Thus no common zero. Since the spectral theorem and simplicity give m(λ)=w_k/(λ_k−λ)+analytic near λ_k, each zero of D is simple and residue comparison gives w_k=N(λ_k)/D'(λ_k). This also proves D transcendental entire, having infinitely many zeros and not identically zero.

## 6. Optional exact normalized Fredholm product

The connection equation can also be identified with the classical spectral determinant, but it was constructed above without any unknown spectral data. Specifically
 D(λ)/D(0)=∏_{k≥0}(1−λ/λ_k).
Here is a proof showing the link to finite Apéry recurrence polynomials rather than using the product as definition.

For every fixed λ, U is analytic on a dented disk of radius >r (cut a narrow wedge outward from r), with no other singularity until R. Its local expansion at r has analytic part plus C_λ (r−z)^(1/2)(1+O(r−z)), where C_λ=D(λ)/W(H,P,Q)(z_*). The standard coefficient transfer theorem for this algebraic singularity gives
  [z^n]U = C_λ sqrt(r) r^−n n^−3/2 / Γ(−1/2) + o(r^−n n^−3/2).
This is valid also C_λ=0 (then exponentially smaller coefficients by analyticity in |z|<R). One may apply transfer after subtracting sufficiently many terms of the analytic Taylor part, which are polynomial and do not affect high coefficients, and the first fractional term; the remaining local O((r−z)^(3/2)) contributes smaller order. The stated domain follows from ODE continuation on the slit region; branch at r is exactly the local Frobenius solution. Hence p_n(λ)/p_n(0)→C_λ/C_0=D(λ)/D(0), using C_0≠0 and independent W normalization.

On the other hand continuant recurrence gives p_n(λ)=det(λ I−J_n)/∏_{j=1}^n a_j, where J_n is the leading n-by-n Jacobi section. Thus p_n(λ)/p_n(0)=∏_{j<n}(1−λ/λ_j^(n)). By nested finite-support Rayleigh–Ritz spaces on a form core, λ_j^(n) decrease to λ_j for each fixed j. To detail convergence, approximate the first j+1 eigenvectors in the graph norm by finite-support vectors, yielding convergence of their forms and Gram matrices and hence an arbitrarily close Rayleigh maximum, while min–max gives λ_j^(n)≥λ_j. The diagonal quadratic lower bound yields λ_j≥32j³+48j²+24j+4 by min–max comparison with increasing diagonal. Thus Σ 1/λ_j finite and dominates every finite-section sum tail, since λ_j^(n)≥λ_j. The products converge uniformly on compact λ sets by elementary absolute-product tail bound and convergence of finitely many factors. This identifies D ratio with the trace-class Fredholm determinant product, with explicit spectral-free connection formula.

## 7. Numerical diagnostic (not proof dependency)

For stable evaluation use rescaled variable t=z/r, midpoint t=1/2. Multiplying the transformed ODE by r gives coefficient polynomials
 t²(1−34rt+r²t²) y''' + t(3−153rt+6r²t²)y'' +(1−112rt+7r²t²)y' + r(λ−5+rt)y,
now derivatives in t. Taylor at t=1 uses Q'(1)=1 in t units, same determinant zeros and ratio; inhomogeneous forcing −r. At origin coefficient recurrence is multiplied by r and r², with u1=r(5−λ) and v1=−r. A direct 160-term double-precision diagnostic gave −N(0)/D(0)=0.2003428171932657, matching ζ(3)/6. Normalized D near first three source eigenvalues:
 D(4.990)/D(0)=+0.0002002899683, D(4.992)/D(0)=−0.0001767232200;
 D(116.8)/D(0)=−0.006897441057, D(116.9)/D(0)=+0.005491948015;
 D(534.3)/D(0)=+0.01811620868, D(534.5)/D(0)=−0.03600434200.
At quoted table values 4.99106250,116.855684,534.366967 the normalized residuals are approximately −6.2e−10,−2.5e−8,+6.3e−8. These are sanity checks only; exact entire-function equation and weight formula proved analytically.

The source explicit transcendental-equation example is addressed in the form of a computable connection determinant at a fixed ordinary point, simultaneously giving exact weights. Together with the two separately audited companions, all concrete clauses of Open30.1 have mathematical answers, subject to independent review of this companion. A simple elementary expression for individual roots is not claimed. No public edits.