# Fixed-share obstruction at every circular resonance of the fence equations

December 18, 2026. No claim about existence at varying share, nonanalytic branches with no leading derivative, or global optimality. Uses [3605 exact endpoint compatibility](https://github.com/blakestone-x/math/blob/cbfef299567b57855255b6bc249b4e6d8dbe4ebf/Square-Partitions/nonlinear-fence-endpoint-moments-3605/theorem.md) and [3616 forced branch jets and symmetry](https://github.com/blakestone-x/math/blob/1da3809ed41c9411afdc4f555b78cbe5cd907931/Square-Partitions/fence-formal-bifurcation-and-fixed-perimeter-3616/theorem.md).

**Theorem.** Suppose a real amplitude-analytic full compatible family starts at an interior circle with nonzero first-order nonconstant pressure, under the regular positive-curvature and endpoint guards of 3605. Then the shared cap-area fraction increases to strictly positive quadratic order from its circular value. In particular no such bifurcation has fixed area fraction. The assertion also holds for a compatible pressure family admitting the second-order jets in the C²(φ) norm, in the sense of 3616 (including the exact forced mean coefficient), whether or not it is analytic.

By scale normalization take L=2, so the dimensionless pressure angle a=k. The share is invariant under scaling. Normalize phase and amplitude as in 3616. With an amplitude ε and a fixed baseline a, write the pressure a+ε cos(mφ)+ε²(c₂+β cos(2mφ))+o(ε²). All unmarked scalar functions and their derivatives are evaluated at a except when written at the running pressure. Set s=sin a, c=cos a, x=c/s, δ=π/2−a, F=a−sc, R=tan(a)/a, A=R', D=s/a, and M=R sin a. The prime now differentiates in the scalar pressure argument. Let J₀ be a scalar primitive of cot(a)D'(a); this is F(k) of 3605, distinct from the F=a−sc used here. The identities
\[
R'/R=F/(asc)=:U,\quad M'+J_0'=A/s,\quad
\frac{D'}{Rs}=x^2-\frac{x}{a},\quad 1+\frac{D'}{Rs}=Ux
\]
follow by differentiation. Let G=M+J₀. Resonance means \(\tan(m\delta)=mx\) and \(\cos(m\delta)\ne0\). By 3616,
\[
c_2=\tfrac18\left[x-(4-1/m^2)/x-F_0\right],\qquad F_0=2s^2/F-2/a.
\]
The forced second harmonic β will not enter any average.

Nearby actual arcs remain proper: at the baseline the circular arcs are interior except at the transverse endpoint contacts. On compact middle subarcs there is a uniform positive wall clearance; near the contacts uniform transverse entry and exit persist by C² proximity to the circle and C¹ proximity of the arcs, using local boundary graphs. The cap is bounded by the forward wall segment (positive tangent-angle increase \(\phi-\delta(k)\) to \(\phi+\delta(k)\)) and the free circular arc. Both arcs are positively oriented in that boundary when the wall is followed from p to q and the circular arc from q to p. Orthogonality and fixed L give the same cap area for every φ by the cap-area variation argument in 3605; thus averaging over φ recovers that common area.

## Area coefficient by Green's theorem

Write \(h(\theta)\) for the support function as a function of positive wall tangent angle θ around the same fixed origin as the chord midpoint \(C\), and \(\rho=h+h''\) for its curvature radius (primes on h in this identity are angular). With angular brackets denoting normalized means, the total wall area is \(\pi\langle h\rho\rangle\). Origin choices change only the support first harmonic, which integrates to zero here and cancels in the cap formula below; choose the m-fold center in the symmetric case. It suffices for the first-order calculation that any translation jet is removed, as it may be. The 3605 start-wall map \(\theta=\phi-\delta(k)\) pushes \((R(k)+\partial_\phi B(k))d\phi\) to \(\rho(\theta)d\theta\), where \(B'=b/2\). The first-order curvature perturbation at baseline is
\[
R'\cos(m\theta+m\delta)+m R\psi\sin(m\theta+m\delta)
=\mathcal A\cos(m\theta),\qquad
\mathcal A=A/\cos(m\delta),
\]
because \(B'-R=-R\psi\) at L=2 and \(R\psi=Ax\). The mean of ρ is exactly the mean of \(R(k)\), hence its second-order constant is \(\rho_{20}=Ac_2+R''/4\). The first support perturbation is \(\mathcal A\cos(m\theta)/(1-m^2)\) and its mean at second order is also \(\rho_{20}\). One can justify the mean expansion from these facts alone: the quadratic part of \(\langle h\rho\rangle-\langle h\rangle\langle\rho\rangle\) is the product of the two first-order perturbations with an o(ε²) error. Therefore the coefficient in total area T is
\[
T_2=\pi\big[2R\rho_{20}+\mathcal A^2/(2(1-m^2))\big].
\]

In the frame \(e=(\cos\phi,\sin\phi),N=Je\), write \(C=u e+v N\). The derivative from 3605 is \(C_\phi=M(k)e+\partial_\phi J_0(k)N\), hence \(v''+v=\partial_\phi^2J_0(k)-M(k)\), with derivatives here in φ. At baseline \(v_0=-M\); its first-order cosine coefficient is \(\mathcal V=(-m^2J_0'-M')/(1-m^2)\), and its second-order mean is \(-M'c_2-M''/4\). These facts also follow by integrating the closed midpoint equation and Fourier projection, without assumptions on higher jets. A translation of C produces only first harmonics in this frame, canceled by corresponding support translation; remove to first order as above.

The circle center is \(O=C-(\cos k)/k\,N\). Since \(q-p=2D(k)e\) and \(C\times e=-v\), Green's theorem about O on the closed cap loop gives
\[
A_{\rm cap}(\phi)=\tfrac12\int_{\phi-\delta(k)}^{\phi+\delta(k)}h(\theta)\rho(\theta)\,d\theta+D(k)v(\phi)+\frac{k-\sin k\cos k}{k^2}.
\]
Indeed the positive wall integral about O is \(\tfrac12\int h\rho-\tfrac12 O\times(q-p)\), and the reversed free arc contributes \(k/k^2\). The baseline disk cap area is \(A_d=R^2(\delta-sc)+F/a^2\) and \(T_d=\pi R^2\).

For clarity, to compare quadratic coefficients against the circular expressions averaged over the same varying k, the difference in the wall integral consists of two terms. The fixed-endpoint-window mean sees δ times the difference \(\mathcal A^2/(2(1-m^2))-A^2/2\) of covariance terms. The first-order variation of each integration endpoint is \(\mp d\cos(m\phi)\), \(d=\delta'=-1\); the resulting cross contribution is \(R d A[(2-m^2)/(2(1-m^2))-1]\), because multiplying the first-order \(h+\rho\) at the two endpoints by \(\cos(m\phi)\) and averaging uses \(\mathcal A\cos(m\delta)=A\). The constants and second-order endpoint displacements agree with the circular-average counterpart. There is no second-order endpoint correction from a derivative of the baseline constant \(h\rho=R^2\). The difference in the midpoint term is \(D'(\mathcal V+M')/2\), from covariance. The last term in the cap formula is already scalar in k. Thus the total correction to \(\langle A_d(k)\rangle\) at order two is
\[
\frac{m^2}{2(1-m^2)}
 [\delta A^2(1+x^2)+R d A-D'G']
=\frac{m^2 A^2}{2(1-m^2)}[\delta(1+x^2)-x].
\]
Here \(\mathcal V+M'=-m^2G'/(1-m^2)\), \(\mathcal A^2=(1+m^2x^2)A^2\), and \(Rd A-D'G'=-A^2x\) by the preceding scalar identities. Similarly \(T_2\) differs from the coefficient of \(\langle T_d(k)\rangle\) by \(\pi m^2 A^2(1+x^2)/(2(1-m^2))\).

Put \(S_d=A_d/T_d=(\delta-sc+x^2F)/\pi\). The cap share is \(S_d+\epsilon^2 S_2+o(\epsilon^2)\), with zero linear coefficient by averaging the first harmonics. The above differences and quotient differentiation give
\[
S_2=S_d'(c_2+U)+S_d''/4+
\frac{m^2U^2\,x^2(1+x^2)F}{2\pi(m^2-1)}.
\]
For the last term use \((\delta-\pi S_d)(1+x^2)-x=-x^2(1+x^2)F\). Direct differentiation yields \(S_d'=-2x(1+x^2)F/\pi<0\). Dividing out \(S_d'\), using \(F'=2s^2\), then multiplying by \(8sc\), and setting \(t=s^2,\ y=F/(at),\ r=1/m^2\), reduces exactly to
\[
8sc\,S_2/S_d'=2/y-3+t[6y-3+r-2y^2/(1-r)].
\]
For an explicit algebra check before multiplying, \(S_2/S_d'=U+1/(4a)+s^2/(4F)-5x/8-(6-r)/(8x)-U^2x/[4(1-r)]\); use \(Usc=ty\) and \(sc/a=1-ty\).

## Strict sign on the entire interior

The quantity \(y=2\int_0^1(\sin(av)/\sin a)^2\,dv\) is strictly increasing in a from \(2/3\) to 1: for \(0<v<1\) the log derivative in a of the ratio is \(((av)\cot(av)-a\cot a)/a>0\), since \(z\cot z\) strictly decreases on \((0,\pi/2)\). In the variable t, direct differentiation gives
\[
y'=(2-3y+ty^2)/(2t(1-t)).
\]
Its expansion at zero is \(y=2/3+(4/45)t+(8/189)t^2+O(t^3)\), by Taylor at a=0 and the ODE recursion. With \(b=4/45\), evaluating the ODE right side minus b at the line \(2/3+bt\) has numerator \(t[(4b/3+2b)t+b^2t^2]>0\); the expansion and a first-crossing argument imply \(y>2/3+bt\) for \(0<t<1\).

For \(r=0\) put \(Q=-2y^2+6y-3>0\) and \(H=(3y-2)/(yQ)\). Strict negativity is equivalent to \(t(y)<H(y)\). At \(y=2/3\) both sides are zero, with slopes \(45/4\) and \(81/2\), respectively. At any hypothetical interior equality the ODE for \(t(y)\) gives
\[
t'(y)=\frac{2(1-H)}{y(1-y)(3-2y)}
=\frac{4(1-y)^2}{y^2Q(3-2y)},
\quad
H'-t'=\frac{(1-y)^2}{(yQ)^2}
\left[6(2y-1)-\frac{4Q}{3-2y}\right]>0,
\]
since the bracket has numerator \(-16y^2+24y-6>0\) over \(3-2y\). The first crossing is impossible. For \(y\ge1/\sqrt2\), the correction \(rt[1-2y^2/(1-r)]\) is nonpositive, so strict negativity persists. For \(2/3<y<1/\sqrt2\), the bound from the linear comparison gives \(2/y-3=-3(y-2/3)/y\le -(4\sqrt2/15)t\), while
\[
Q+r[1-2y^2/(1-r)]\le 3\sqrt2-4+1/36<4\sqrt2/15,
\]
using \(r\le1/4\), \(1-2y^2\le1/9\), and the increasing Q. This proves strict negativity for all admissible r. As \(S_d'<0\), it yields \(S_2>0\). The same-sign conclusion holds whether or not short arcs globally minimize. It neither promotes the formal branch to an actual branch nor establishes any global disk conjecture.
