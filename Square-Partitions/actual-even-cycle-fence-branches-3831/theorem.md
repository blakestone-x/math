# Even cycles of shared-endpoint fences: sharp local rigidity and analytic realizations

December 19, 2026 UTC. Independently reconstructed in two cold audits. Extends actual odd-cycle theorem [3824](https://github.com/blakestone-x/math/blob/0acc32bb97aee1373adfb27f849e6d9084578fa6/Square-Partitions/actual-odd-cycle-fence-rigidity-3824/theorem.md); not a global fence conjecture proof or arbitrary graph theorem.

Let \(m\ge4\) be even, let \(1\le p<m/2\) be coprime to \(m\), set \(x=\pi p/m\), and give the reference contacts and arc midpoints normal angles \(\theta_j=\theta_0+2jx\), \(\beta_j=\theta_j+x\), \(j\bmod m\). In a strictly convex \(C^1\) area-\(\pi\) wall assume actual shared vertices with normal angles close to \(\theta_j\) in the same branches and exact midpoint normals \(\beta_j\) of the positive wall intervals. Assume consecutive shared vertices are joined by proper inward **minor** orthogonal circular arcs with the disk-like signs, all of the same length \(\ell\), each enclosing the marked disk-cap area \(a(x)\) with its positive wall interval. Then for all sufficiently small normal offsets (depending on \(m,p\)), there is a number \(u\) such that the actual normal angles are \(\theta_j+(-1)^ju\), and:
1. There is an exact, real-analytic even length law \(\ell=\ell(u)\). It equals the disk length \(\ell_D=I_D(a(x))\) at \(u=0\), and \(\ell(u)>\ell_D\) for every sufficiently small \(u\ne0\), with a strictly positive quadratic coefficient.
2. There are strictly convex area-\(\pi\) real-analytic walls converging to the disk realizing this cycle for every sufficiently small \(u\), including \(u\ne0\). They are not round at \(u\ne0\).
3. In the Hausdorff neighborhood of [3582](https://github.com/blakestone-x/math/blob/bf397f6c0625bf48e0e72e9ca67be0cc8109940f/Square-Partitions/hausdorff-local-planar-all-share-fences-3582/theorem.md) after centering, the cycle consists of minimizing cuts only on a disk, with \(u=0\). Thus the alternating contact degree of freedom does not evade the minimizing rigidity, though ordinary orthogonal cuts realize it.

## Exact length and sign

The midpoint equations in compatible angle lifts give \(u_j+u_{j+1}=0\), so \(u_j=\varepsilon_j u\) where \(\varepsilon_j=(-1)^j\). The actual normal half-aperture of arc \(j\) is \(x_j=x-\varepsilon_j u\). Put \(z=\pi/2-x\) and \(z_j=z+\varepsilon_j u\). The arc turns through angle \(2z_j\), hence its radius is \(r_j=\ell/(2z_j)\). Write \(n_j=(\cos\theta_j,\sin\theta_j)\) and \(\tau_j=Jn_j\) for \(J\) the counterclockwise right-angle rotation. The center equality at the two orthogonal contacts is
\[
 C_j=P_j+r_j\tau(\theta_j+\varepsilon_j u)
     =P_{j+1}-r_j\tau(\theta_{j+1}-\varepsilon_j u).
\]
It gives chord vector \(\ell D(z_j)\tau(\beta_j)\), where \(D(z)=\sin z/z\). If \(d_\pm=\ell D(z\pm u)\), set
\[
 R=\frac{d_++d_-}{4\sin x},\qquad S=\frac{d_--d_+}{4\cos x}.
\]
Then the chord equations have the explicit simultaneous solution \(P_j=c+Rn_j+\varepsilon_j S\tau_j\), unique up to the common translation \(c\). Indeed \(n_{j+1}-n_j=2\sin x\,\tau(\beta_j)\) and \(\tau(\theta_j)+\tau(\theta_{j+1})=2\cos x\,\tau(\beta_j)\), so its adjacent differences give the required alternating chord lengths. This also constructs a closed configuration for every small \(u\) and positive \(\ell\).

Let \(F_j\) denote the signed Green integral \(\tfrac12\int\det(y,dy)\) on the arc directed from \(P_j\) to \(P_{j+1}\). Orient the actual positive cap boundary along the wall from \(P_j\) to \(P_{j+1}\) and then backward along the arc. The forward arc has signed central turn \(-2z_j\); compared to the forward straight chord its Green integral is smaller by the circular segment area \(r_j^2(2z_j-\sin 2z_j)/2\). Thus \(F_j=\det(P_j,P_{j+1})/2-\ell^2 E(z_j)\), where \(E(z)=(z-\sin z\cos z)/(4z^2)\). The sum over \(j\) is translation invariant (chord differences sum to zero). With \(c=0\), the average chord Green integral is \((R^2-S^2)\sin(2x)/2\), as is apparent by writing \(P_j=(R+i\varepsilon_j S)e^{i\theta_j}\). Consequently the average of \(F_j/\ell^2\) is
\[
 Q(u)=\frac{\tan z}{16}[D(z+u)+D(z-u)]^2
       -\frac{\cot z}{16}[D(z+u)-D(z-u)]^2
       -\frac{E(z+u)+E(z-u)}2 .
\]

The positive wall intervals cover the wall \(p\) times, because each walks exactly \(p\) adjacent intervals between actual contacts in their cyclic order, and each adjacent interval is counted exactly \(p\) times. A strictly convex \(C^1\) wall has a cyclic-order preserving Gauss homeomorphism, so this count carries to its positive geometric intervals. The Green area relation gives
\[
 \ell^2 Q(u)=x-a(x).
\]
At \(u=0\) the disk simultaneously realizes all conditions and has \(a(x)<x\), since the cut's cap is contained in the sector of angle \(2x\) and excludes a small open piece of that sector near the origin (see elementary sector proof in 3824). Thus \(Q(0)>0\) and \(\ell(u)=\sqrt{(x-a(x))/Q(u)}\) is analytic and even near zero.

Its quadratic sign is strict. If \(Q(u)=Q(0)+q_2u^2+O(u^4)\), differentiating gives \(4q_2=\tan z\,DD''-\cot z(D')^2-2E''\) at \(z\). Since \(E'=-\cos z\,D'/(2z)\), the expression simplifies to \([D''/\cos z-D'/\sin z]/z\). The numerator of \(\sin z\,D''-\cos z\,D'\) is \(2\sin^2 z-z\sin z\cos z-z^2\) over \(z^3\). Its negative numerator \(g(z)=z^2+z\sin z\cos z-2\sin^2 z\) has \(g(0)=g'(0)=0\) and \(g''(z)=4\sin z(\sin z-z\cos z)>0\) for \(0<z<\pi/2\), as the last factor has derivative \(z\sin z>0\). Thus \(q_2<0\), and the coefficient in \(\ell(u)/\ell_D\) is \(-q_2/(2Q(0))>0\).

By 3582 each nonround sufficiently Hausdorff-near wall of area \(\pi\) has a strictly smaller profile than this disk value at the marked share. This contradicts \(\ell(u)\ge\ell_D\) for minimizing arcs. For a round wall of area \(\pi\), this strict quadratic inequality forces \(u=0\).

## Analytic realization and exact area matching

Use the explicit vertices and arcs scaled by \(\ell(u)\), center \(c=0\). Number the contacts instead in physical cyclic order \(i=0,\ldots,m-1\); their normals are \(\phi_i=\theta_0+2\pi i/m+(-1)^iu\), since \(p\) is odd. The specified contact data at \(\phi_i\) for the support function \(s(\theta)\) are
\[
 s(\phi_i)=R\cos u+S\sin u,\qquad
 s'(\phi_i)=(-1)^i(-R\sin u+S\cos u).
\]
This is just \(P_i\cdot n(\phi_i),P_i\cdot\tau(\phi_i)\). Let \(n=m/2\), abbreviate \(v(\theta)=\sin(n(\theta-\theta_0))\), and set
\[
 s(\theta)=A+Bv(\theta)+c_0[v(\theta)-\sin(nu)]^2
              +c_1v(\theta)[v(\theta)-\sin(nu)]^2.
\]
At the specified normals \(v=\sin(nu)\) and \(v'=n(-1)^i\cos(nu)\); thus unique analytic \(A,B\) near zero fit the support values/derivatives. At zero \(A=1,B=0\). Both free terms vanish to first order at contacts, so every choice of \(c_0,c_1\) preserves contact data.

All data have \(m/2\)-fold rotational symmetry. The target wall Green value for prescribed arc \(j\) is \(a(x)+F_j\), depending just on parity, since the arcs for each parity are rotations about zero of one another. Every such wall interval consists of \(p\) consecutive elementary intervals between physical contacts, \((p+1)/2\) of its starting type and \((p-1)/2\) of the other. Therefore the required elementary Green values \(W_e,W_o\) are uniquely and analytically prescribed by the symmetric two-by-two system with those two entries, whose determinant is \(p\). At zero both values are \(\pi/m\). Their sum gives total wall area \((m/2)(W_e+W_o)=\pi\) by \(\sum_j(a(x)+F_j)=p\pi\).

For a support with \(s+s''>0\), wall contact parameterization is \(P=s n+s'\tau\) and the Green value per interval is \(\tfrac12\int s(s+s'')\,d\theta\). The Jacobian in \(c_0,c_1\) for the two elementary interval values at \(u=0,c_0=c_1=0\) has first column the integrals of \(v^2\) and second column the integrals of \(v^3\). Indeed differentiation leaves \(\int f +\frac12[f']\), and the free directions have zero endpoint derivatives. The first column has equal strictly positive entries and the second has opposite nonzero entries because \(v\) takes alternating strict signs on consecutive elementary open intervals. Thus analytic IFT supplies \(c_0(u),c_1(u)\) near zero. The resulting support is \(C^2\)-close to 1 and analytic in angle, so \(s+s''>0\) for small \(u\). It realizes the wall values and hence each exact cap area. The finite prescribed arcs remain proper: in the disk their interiors away from contact neighborhoods are compact subsets of the open disk, and near each contact they enter transversely along the inward normal. This uniform transverse property and \(C^2\) closeness keep them inside there too. The wall cannot be a disk for \(u\ne0\), since every disk cap on this branch with the prescribed area has length \(\ell_D\) (standard disk profile). This completes the realization.

## Scope and checks

Only exactly fixed midpoint normals and coherent valid minor-arc branches are treated. Realization is local for sufficiently small shifts; there is no claim of wall existence for large shifts, incoherent cycles, or distant-wall/global shape extremality. For known relative-perimeter arc geometry see the prior citations in the pinned 3582 and 3824 papers; exploratory targeted primary search in convex relative isoperimetry (including [the disk and other least-perimeter partitions in Ritoré et al.](https://www.ugr.es/~ritore/preprints/0307207.pdf)) did not identify an equivalent shared-contact theorem. This is not a novelty or external-review claim.


## Stronger sign: the entire valid coherent minor branch

The strict inequality \(Q(u)<Q(0)\) holds for every \(0<|u|<z\), with no smallness hypothesis. Hence for every existing wall configuration in which the reference cyclic ordering and midpoint interval lifts are valid and \(0<x-\varepsilon_j u<\pi/2\), its length exceeds the disk length unless \(u=0\). (Indeed an existing wall forces \(Q(u)>0\) by the area identity.) The analytic existence statement above still concerns sufficiently small \(u\). The exact simplification, by sine addition and cancellation of the cross terms, is
\[
 Q(u)=\frac{z^2(\tan z\cos^2u-\cot z\sin^2u)-z(z^2-u^2)}{4(z^2-u^2)^2},
 \qquad Q(0)=\frac{\tan z-z}{4z^2}.
\]
Writing \(Y=u^2,Z=z^2\), the comparison \(Q(u)<Q(0)\) for \(0<Y<Z\) is equivalent to
\[
 \frac{\sin^2 u}{u^2}>
 \frac{2\tan z-z-(\tan z-z)Y/Z}{z^2(\tan z+\cot z)}.
\]
The right side is the tangent line of \(f(Y)=(\sin\sqrt Y/\sqrt Y)^2\) at \(Y=Z\): its value there is \(f(Z)=\sin^2z/z^2\), and its derivative is \((z\sin z\cos z-\sin^2 z)/z^4\). The function is strictly convex on \([0,Z]\) since \(f(Y)=\int_0^2(1-t/2)\cos(t\sqrt Y)\,dt\), and the second derivative of the cosine integrand equals \(t(\sin(t\sqrt Y)-t\sqrt Y\cos(t\sqrt Y))/(4Y^{3/2})>0\) for \(0<t<2\) and \(0<Y<Z<\pi^2/4\). This is because \(\sin v-v\cos v\) increases strictly on \((0,\pi)\), starting at zero. This also proves the strictly positive quadratic coefficient by strict separation of the tangent at \(Y=Z\) from the value at zero; the direct local derivation above makes that coefficient explicit.
