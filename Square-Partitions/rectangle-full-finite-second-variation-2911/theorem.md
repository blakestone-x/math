# An exact finite matrix for the second variation of a free-wall rectangle network (2911)

Let a labeled partition of an open rectangle \(Q\) have a finite regular embedded representative. Its true interfaces have positive length and are circular or straight, including possible entire circles in \(Q\); open edges lie in \(Q\), three distinct labels meet with \(120^\circ\) sectors at interior triples, and its only wall contacts are perpendicular tips on open sides. The \(k\ge2\) positive total label areas are prescribed. A label can have several chambers, and a chamber may have more than one boundary component. Count each true interface once and no rectangle-wall length. Assume stationarity with pressures \(p_i\) such that the signed curvature on an oriented interface is the left-label pressure minus the right-label pressure. The geometric hypotheses hold for every global prescribed-area rectangle minimizer by [2673][regular].

We consider two-sided small \(C^2\) families of embedded curves with these labeled incidences and their prescribed label areas, not families required to remain circular or stationary. The claimed equivalence concerns **only the sign of the second variation** on this class. A negative direction certifies a shorter nearby competitor; a nonnegative Hessian does not imply a local or global minimum.

## 1. Finite data and exact statement

Orient each true edge \(e\) arbitrarily, with original arclength parameter, tangent \(T_e\), right normal \(n_e\) and signed curvature \(\kappa_e=p_{\rm left}-p_{\rm right}\). Write \(\ell_e>0\) for its length and \(\nu_e=|\kappa_e|\). An open edge has endpoints \(-,+\) in this orientation. The finite data are:

1. One displacement \(U_T\in\mathbb R^2\) at each interior triple, one displacement **along the same side** at each wall tip.
2. One real mean normal speed \(\mu_e\) on each true interface, including entire circles.

At open-edge endpoints put \(a_e=U_-\cdot n_-\), \(b_e=U_+\cdot n_+\) and \(w_\pm=U_\pm\cdot T_\pm\), with the tangent and the right normal of the same oriented edge at either end. Set \(c_e=(a_e+b_e)/2\), \(d_e=(b_e-a_e)/2\). The wall conditions give \(w_\pm=0\) at each wall tip. Let \(B_{\rm lab}\) be the label-by-edge incidence matrix with \(+1\) at the left-label row and \(-1\) at the right-label row. The feasible finite data are exactly those satisfying
\[
                  B_{\rm lab}\operatorname{diag}(\ell_e)\mu=0.                    \tag{1}
\]
For an open curved edge put \(z_e=\nu_e\ell_e/2\) and \(\operatorname{sinc}z=\sin z/z\). In the geometry above \(0<z_e<\pi\). Define
\[
 G_e=\begin{cases}
 2\nu_e\cot z_e\,d_e^2+
   \nu_e^2\ell_e\left[
     \dfrac{\operatorname{sinc}z_e}{\operatorname{sinc}z_e-\cos z_e}
          (\mu_e-c_e)^2-\mu_e^2\right],
       & \text{open curved},\\[6pt]
 \dfrac{4d_e^2+12(\mu_e-c_e)^2}{\ell_e},& \text{open straight},\\[6pt]
 -\nu_e^2\ell_e\mu_e^2,& \text{entire circle}.
 \end{cases}
\]
The finite quadratic form on (1) is
\[
               H(U,\mu)=\sum_eG_e
                    -\sum_{e\ {\rm open}}\kappa_e(b_e w_+-a_e w_-).               \tag{2}
\]

**Theorem.** Every exactly label-area-preserving variation realizes a feasible vector of finite data and has length second derivative at least \(H(U,\mu)\). Every feasible vector admits such a variation attaining exactly \(H(U,\mu)\). Thus the full second variation of these incidence-preserving families is nonnegative if and only if the finite form on (1) is positive semidefinite. Its Morse index, defined on first-order geometric normal velocities with zero label-area derivatives, equals the negative index of that finite form. If there are \(t\) interior triples, \(w\) wall tips and \(e\) true interfaces (including circles), this finite space has dimension \(2t+w+e-k+1\).

## 2. First and second variations, including the walls

For a velocity on one oriented edge write \(U=u n_e+\omega T_e\). With \(\det(T_e,n_e)=-1\) we have \(T'_e=-\kappa_e n_e,\ n'_e=\kappa_e T_e\). The first length derivative is \([\omega]+\int\kappa_e u\,ds\). In sum the endpoint terms vanish by triple tangent balance, orthogonal wall contact, and periodicity on circles. For the signed Green area of a chamber, use all its oriented boundary pieces with the chamber to the left, including wall segments and reversed inner boundaries. Differentiating \(\frac12\int X\wedge X'\) gives \(\int U\wedge X'\) plus endpoint terms \(\frac12[X\wedge U]\), which cancel on the chamber boundary. True-edge flux is thus \(\ell_e\mu_e\) with the prescribed sign and wall flux is zero. Summing by label gives (1); the preceding length derivative equals the pressure-weighted area derivative.

For the edgewise linear family \(X+tU\), the length second derivative is \(\int(u'-\kappa_e\omega)^2\) and the second Green area contribution is \(\int U\wedge U'\). The identity
\[
 U\wedge U'=u\omega'-\omega u'+\kappa_e(u^2+\omega^2)
\]
follows by the two moving-frame equations. For a wall subsegment use a linear interpolation of its endpoint velocities along its fixed line, giving zero second area determinant. On each true edge its two orientations in the pressure-weighted area sum yield coefficient \(\kappa_e\). Subtracting the area terms from the length yields the fixed-pressure Lagrangian form
\[
          \sum_e\int_e (u'^2-\kappa_e^2u^2)\,ds
                  -\sum_{e\ {\rm open}}\kappa_e[u\omega]_-^+.                    \tag{3}
\]
A \(C^2\) family with the same initial velocity but arbitrary second acceleration has the same second Lagrangian derivative, since its difference is the first Lagrangian derivative in that acceleration, which vanishes by stationarity. The acceleration is again compatible at each vertex and tangent to any wall. When the label areas remain exactly fixed, (3) is the length second derivative.

Every compatible smooth edgewise initial field with zero first whole-label area derivative can be realized with exact areas. At all open endpoints use the prescribed common vectors to obtain \(u,\omega\) endpoint values, and freely interpolate tangential \(\omega\) along the edge; choose periodic velocities on entire circles. A small linear displacement gives an embedded network: disjoint narrow tubes away from vertices exclude new distant contacts, and in each moving vertex neighborhood the incident regular pieces remain in disjoint cones about their original outgoing directions. At a wall tip, transversality is open and its translation is along the side. The preserved cyclic sector orders and wall port orders supply the labeled complementary chambers, or one may extend the local tube homeomorphisms into their vertex sectors. No globally smooth ambient displacement is required. The same construction works with added small smooth normal bumps supported strictly inside true edges.

To correct volume, choose one true interface per edge of a spanning tree of the label adjacency graph. This graph is connected by generic transversal polygonal paths in \(Q\) avoiding all vertices, and then taking the succession of adjacent labels along a path. On each chosen interface insert a smooth normal bump with nonzero flux away from vertices. Their first volume derivatives are nonzero multiples of the independent tree incidence columns, so the \(k-1\) independent area equations have full rank in these parameters. The implicit function theorem gives \(C^2\) corrections with zero first derivative (and size \(O(t^2)\)) for an initial field satisfying (1). Because the Lagrangian is stationary, its second derivative is unchanged by the corrections. This proves existence of a genuine two-sided area-preserving variation with the prescribed velocities. It also shows that the rank of (1) is \(k-1\), since the edge lengths are positive and the label graph is connected.

## 3. Exact elimination of the interior edge profiles

For a nonclosed circular edge, the total unsigned turn is \(<2\pi\): a circular parametrization of a simple open edge cannot make a full turn without its endpoint returning to the start, and an embedded edge with distinct endpoints never does so. A return to a triple by a loop would use the same pair of incident labels on two arms there, impossible with three distinct labels, and a wall tip has only one arm. This excludes all returning endpoint cases in the stated model. A nonstraight entire circle is treated separately.

Fix an open edge and suppress the subscript. Put \(x=s-\ell/2\) and \(K(u)=\int_{-\ell/2}^{\ell/2}(u'^2-\nu^2u^2)\,dx\). The prescribed endpoint values \(a,b\) and integral \(\ell\mu\) yield an odd component with endpoint \(d\) at \(\ell/2\), and an even component with endpoint \(c\) and mean \(\mu\). When \(\nu>0\), the minimizing candidates are
\[
 u_o(x)=d\frac{\sin(\nu x)}{\sin z},\quad
 u_{\rm ev}(x)=A\cos(\nu x)+B,\quad
 A=\frac{\mu-c}{\operatorname{sinc}z-\cos z},\quad B=c-A\cos z.
\]
Here \(\sin z>0\) and \(\operatorname{sinc}z-\cos z>0\): indeed \((\sin z-z\cos z)'=z\sin z>0\) on \(0<z<\pi\). These profiles meet both the endpoint conditions and the mean. They together solve \(u_*''+\nu^2u_*=\nu^2 B\).

For any other profile with the same data, write \(u=u_*+h\). The cross term of \(K\) vanishes by integration by parts since \(h\) has zero endpoints and zero mean. The two zero traces give a periodic \(H^1\) representative on the circle of length \(\ell\), so periodic mean-zero Wirtinger gives
\[
 K(h)\ge
       \left(1-\Big(\frac{\nu\ell}{2\pi}\Big)^2\right)\int h'^2>0
\]
for nonzero \(h\). Thus the minimizing profile is unique. This argument also applies to the straight case.

Odd and even parts are orthogonal for \(K\). The odd contribution is \([u_o u_o']_-^+=2\nu\cot z\,d^2\). The even contribution is
\[
 [u_{\rm ev}u_{\rm ev}']_-^+-\nu^2B\ell\mu
    =-\nu^2\ell(Ac\operatorname{sinc}z+B\mu)
    =\nu^2\ell\left[
         \frac{\operatorname{sinc}z}{\operatorname{sinc}z-\cos z}(\mu-c)^2-\mu^2
       \right].
\]
The last equality uses \(\mu=A\operatorname{sinc}z+B\), \(c=A\cos z+B\). This gives the curved expression in (2). Its odd coefficient may be negative on a major arc; no minor-arc assumption was used.

For \(\nu=0\) the odd profile is \(2dx/\ell\); the even one is \(c+6(\mu-c)((\ell/2)^2-x^2)/\ell^2\). Direct integration gives \(4d^2/\ell+12(\mu-c)^2/\ell\). This is also the curved limit, since \(z\cot z\to1\) and \(z^2\operatorname{sinc}z/(\operatorname{sinc}z-\cos z)\to3\) by the elementary sine and cosine expansions. In particular no divisor at \(z=0\) is used.

On an entire circle \(\nu\ell=2\pi\) and there are no endpoint variables. Write \(u=\mu+h\) with \(h\) periodic of mean zero. Then \(K(u)=-\nu^2\ell\mu^2+K(h)\). Periodic Wirtinger gives \(K(h)\ge0\), with equality exactly on the first real Fourier harmonic span \(\cos(\nu s),\sin(\nu s)\). These are the normal components of translating that circle. The constant realization \(h=0\) suffices for attaining the finite value.

## 4. Sign equivalence and controls

For any variation, the remainder after replacing every edge by the just-computed minimizing profile is nonnegative independently on the edges, and (3)'s endpoint terms do not change. Conversely, for each feasible finite datum the minimizing profiles are smooth on the edges, share the required vertex velocity projections, and have the prescribed first area fluxes. The construction and exact correction in §2 realize them simultaneously. This proves both directions of the sign equivalence. The lifting to these minimizing profiles is linear at the velocity level. A negative definite subspace of the original normal-velocity form projects injectively to the finite data, since zero data have nonnegative remainder, and its image is negative definite for (2). Lifting any finite negative definite subspace gives the reverse index inequality. This proves the index statement without turning a zero mode into a supposed minimizer. In particular the circle translation modes and tangential reparametrizations are not spurious finite negative modes.

**Controls.** A straight vertical bisection of the unit square has \(\ell=1\) and forces \(\mu=0\); its two wall-tip normal speeds give \((b-a)^2+3(a+b)^2\), positive unless both vanish. A semicircle has \(z=\pi/2\); at fixed endpoints its reduced bulk term is zero for any \(\mu\), illustrating why quadratic information alone need not suffice. Two disjoint quarter disks of radius \(r=1/5\) at opposite unit-square corners labeled \(A\), with complement \(B\), form an actual stationary two-label partition. Opposite means \(\mu_1=1,\mu_2=-1\) with both endpoint velocities given by those constants times their own outward normals satisfy (1) and have \(c_e=\mu_e,d_e=0\). Formula (2) gives \(-\pi/r\), independently matched by the exactly area-preserving radii \(r+t,\sqrt{2r^2-(r+t)^2}\). Thus this particular fragmented stationary partition is not a local minimum. No statement about arbitrary fragmentation, the global ten-square optimum, or second variations which change incidence is made.

The interior planar second-variation formula and pressure-sum endpoint coefficient are classical, as in [Wichiramala, Proposition 4.8][wich] and the related higher-dimensional [Hutchings–Morgan–Ritoré–Ros, Proposition 3.3][hmrr]. The exact arclength reduction here uses the rectangle's straight free walls, a scalar constrained Jacobi profile on each interface, and a finite projection/lifting argument. No novelty or priority claim is made.

[regular]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[wich]: https://www2.math.sc.chula.ac.th/~wacharin/old/maths/thesisss.pdf
[hmrr]: https://annals.math.princeton.edu/2002/155-2/p04
