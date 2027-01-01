# The rectangular extension of Fenn's table theorem is false

## An explicit smooth hill and counterexamples for every non-square aspect ratio except the possible exceptional ratio \(\sqrt3:1\)

**Abstract.** Fenn's 1970 theorem guarantees a prescribed square table can be placed horizontally on a nonnegative continuous hill supported on a convex planar domain, with the center of the table in that domain. Meyerson's question, recorded in Klee and Wagon's 1991 problem book, asks whether the same conclusion holds for every prescribed rectangle. The fixed-size rectangular extension was also formulated explicitly by Yang in June 2026 and Naseri Sadr in October 2026. We answer these questions negatively. We construct a smooth hill supported on a disk and strictly positive in its interior for which a given rectangle of aspect ratio \(1+\sqrt2\) has no horizontal placement with center in the disk. More generally, we give such examples for every acute diagonal angle \(0<\alpha<\pi/2\) other than the possible exceptional angle \(\pi/3\) (aspect ratio \(\sqrt3\)). Our construction perturbs a quadratic radial hill by an odd angular mode and two even corrections. The antipodal-pair equalities determine a unique small center, and the remaining pair-height difference has a nonzero, constant-sign fourth-order term after the lower-order and oscillatory contributions are canceled. No limiting, numerical, or generic-position assertion is used in place of the fixed-size counterexample.

## 1. Problem and exact theorem

For a compact convex domain \(D\subset\mathbb R^2\), a **Fenn hill** is a continuous function \(f:\mathbb R^2\to\mathbb R\) with \(f=0\) outside \(D\) and \(f\ge0\) on \(D\). The table is a prescribed four-point configuration in the plane; a horizontal placement means a planar isometric image of it whose four points have equal \(f\)-value and whose center belongs to \(D\). The four points may lie outside \(D\) under the original formulation, so possible zero-valued placements must be excluded in a counterexample.

Roger Fenn, *The table theorem*, Bull. London Math. Soc. **2** (1970), 73–76, proves the assertion for every square of a prescribed positive size. V. Klee and S. Wagon, *Old and New Unsolved Problems in Plane Geometry and Number Theory*, Dolciani Mathematical Expositions 11, MAA (1991), §11, printed p. 142, records Meyerson's question whether every convex Jordan curve is good for every rectangular table, with the preceding definitions and Fenn's positive square theorem on pp. 141–142. See the book text at https://djvu.online/file/oV2vSMK3bRPf8 .

M. D. Meyerson, *Balancing Acts*, Topology Proceedings **6** (1981), 59–75, actual author text printed p. 64, https://topology.nipissingu.ca/tp/reprints/v06/tp06107.pdf#page=7 , explicitly leaves open horizontal balancing of tables of prescribed cyclic quadrilateral shape on any hill; the hill and fixed table-size convention are defined on p. 59. Klee–Wagon's Problem 11.7 asks the remaining rectangular subproblem, not the already-obstructed arbitrary cyclic-quadrilateral version. Thus the historical source dates at least to 1981.

The same fixed-size rectangular conjecture is stated literally as Conjecture 5.2 in Xiao-Song Yang, *Table Problem Revisited*, arXiv:2606.23089v1 (22 June 2026), printed p. 6, https://arxiv.org/pdf/2606.23089v1 . The conjecture requires all four \(f(Tv_i)\) equal and \(T(0)\in D\) for a prescribed rectangle inscribed in a radius-\(r\) circle, with planar rigid placement \(T\). Yang and Xuan Zhou, *On the mathematics table problem*, arXiv:2607.05945v1 (7 July 2026), pp. 1 and 6–7, https://arxiv.org/pdf/2607.05945v1 , distinguish the fixed-size question from their similar-rectangle result on regular levels. Ali Naseri Sadr, *The Table Problem for Convex Domains*, arXiv:2610.41010v1 (29 October 2026), Theorem 1.2 and Conjecture 2, pp. 1, 6, https://arxiv.org/pdf/2610.41010v1 , proves the square version without the nonnegativity assumption and asks whether all prescribed rectangle radii and diagonal angles work. Our strictly positive hill satisfies all these boundary conditions and therefore refutes both explicit modern rectangular conjectures as well as the older problem.

Use complex coordinates \(z=x+iy\) on the plane. Given the acute angle \(0<\alpha\le\pi/2\) between the two diagonals, a rectangle of circumradius one has vertex set
\[
 \{u,-u,v,-v\},\qquad
 u=e^{i\theta},\quad v=e^{i(\theta+\alpha)}.
 \tag{1}
\]
Every rigid placement is a translated copy of (1) for some \(\theta\): the diagonals are undirected, and if an orientation-reversing map is applied one may relabel the two diagonals to recover this increasing-angle convention. Its side ratio (larger side divided by smaller side) is \(\cot(\alpha/2)\).

**Theorem A (explicit counterexample).** There exists a \(C^\infty\) Fenn hill with \(D=\{z:|z|\le4\}\), strictly positive on \(\operatorname{int}D\), for which no prescribed rectangle of circumradius one and diagonal angle \(\alpha=\pi/4\) has a horizontal placement centered in \(D\). It may be chosen with convex superlevel sets. Consequently the universally quantified rectangular extensions of Fenn's theorem, including Yang Conjecture 5.2 and Naseri Sadr Conjecture 2, are false.

**Theorem B (all other non-square angles except one).** For every
\[
 0<\alpha<\pi/2,\qquad \alpha\ne\pi/3,
 \tag{2}
\]
there exists a smooth hill of the same kind for which the fixed circumradius-one rectangle of diagonal angle \(\alpha\) has no horizontal placement centered in its disk. Any desired positive circumradius can be achieved by rescaling the plane. The square case is the established Fenn theorem; the possible exceptional non-square angle \(\pi/3\), corresponding to side ratio \(\sqrt3\), is not resolved here.

Both theorems concern prescribed size, not a rectangle of freely varying scale. They do not contradict results on similar inscriptions in Jordan curves, including Greene–Lobb, or the nonhorizontal balancing theorem for rectangular tables.

## 2. Smooth supported hill and uniform localization of a possible placement

We first give the localization argument common to both proofs. Fix \(\alpha\in(0,\pi/2]\). Let
\[
 \eta_\alpha=\sin(\alpha/2)>0,\qquad
 R>\max\{4,\,1+1/(2\eta_\alpha)\}
 \tag{3}
\]
or use any \(R\ge4\) for which \(R-1>1/(2\eta_\alpha)\). For the explicit angle \(\pi/4\), \(R=4\) satisfies this inequality. Choose a \(C^\infty\) function \(w:[0,\infty)\to[0,\infty)\) that is one on \([0,4]\), strictly positive for \(0\le s<R^2\), and zero for \(s\ge R^2\), flat at \(R^2\). Such a function is obtained by an ordinary smooth cutoff with an everywhere-positive transition before \(R^2\). Define
\[
 F(s)=\int_s^{R^2} w(t)\,dt\quad(0\le s\le R^2),
 \qquad F(s)=0\quad(s\ge R^2).
\]
Thus \(f_0(z)=F(|z|^2)\) is smooth, positive on the disk interior, zero outside, and strictly decreases as a function of \(|z|\) for \(0<|z|<R\). For \(|z|\le2\),
\[
 f_0(z)=A-|z|^2,\quad A=\int_0^{R^2}w(t)\,dt.
 \tag{4}
\]
Choose a radial \(C^\infty\) cutoff \(\chi(|z|^2)\) equal to one for \(|z|\le3/2\) and equal to zero when \(|z|\ge2\), with \(0\le\chi\le1\). For fixed real polynomials \(g,h,k\), with \(g\) odd and \(h,k\) even under \(z\mapsto-z\), put
\[
 f_\epsilon(z)=f_0(z)+\chi(|z|^2)
       \big(\epsilon g(z)+\epsilon^2 h(z)+\epsilon^4 k(z)\big).
 \tag{5}
\]
For all sufficiently small real \(|\epsilon|\), this is smooth, zero outside \(D=\{|z|\le R\}\), positive on \(\operatorname{int}D\). Indeed the perturbation is confined to the compact disk \(|z|\le2<R\), on which \(f_0\) has a strictly positive minimum, and its sup norm tends to zero. It agrees with the polynomial
\[
 f_\epsilon(z)= A-|z|^2+\epsilon g(z)+\epsilon^2 h(z)+\epsilon^4 k(z)
 \tag{6}
\]
when \(|z|\le3/2\).

The construction also permits convex superlevel sets. On \(|z|\le2\) the Hessian of \(f_0\) is \(-2I\), and the \(C^2\) norm of the perturbation tends to zero; hence the restriction to this disk is strictly concave for all sufficiently small \(|\epsilon|\). At \(|z|=2\), its value is the constant \(A-4\). Outside this disk its value is radial and decreasing, and inside the disk concavity implies \(f_\epsilon\ge A-4\) (every interior point lies in a chord joining two boundary points). Therefore superlevel sets at height between zero and \(A-4\) are concentric disks; those at height strictly greater than \(A-4\) are contained in \(|z|<2\) and are convex by concavity. Superlevels at height zero or below are the whole plane, and empty superlevels are also convex. This establishes the optional stronger geometric property.

For any center \(p\in D\) and any \(\theta\), at least one of the four points \(p\pm u,p\pm v\) lies strictly inside the disk. If \(|p|<R-1\), all four do. If \(|p|\ge R-1\), use
\[
 \max\{|p\cdot u|,|p\cdot v|\}\ge\eta_\alpha |p|.
 \tag{7}
\]
For completeness, \(u,v\) span a pair of unoriented lines with smaller angle \(\alpha\). The positive quadratic form \(uu^{\mathsf T}+vv^{\mathsf T}\) has smallest eigenvalue \(1-\cos\alpha=2\sin^2(\alpha/2)\). Hence the larger of the two squared projections is at least half their sum, proving (7). By taking the sign opposite to a maximum projection, a vertex has squared norm at most
\[
 |p|^2+1-2\eta_\alpha|p|
 \le R^2+1-2\eta_\alpha(R-1)<R^2
\]
by (3). This also covers \(|p|=R-1\).

Suppose a sequence of nonzero \(\epsilon\to0\) admits horizontal placements centered in \(D\). By compactness, pass to a subsequence with centers and angles converging to \(p_*,\theta_*\). Uniform convergence \(f_\epsilon\to f_0\), the equality of all four heights, and the preceding interior-vertex fact imply that all four limiting heights are the same **positive** value. By strict radial decrease, equality at \(p_*\pm u_*\) implies \(p_*\cdot u_*=0\), and equality at \(p_*\pm v_*\) implies \(p_*\cdot v_*=0\). Since \(\sin\alpha>0\), \(p_*=0\).

It follows, by contradiction with compactness, that for any fixed neighborhood of the origin all possible horizontal placements for sufficiently small \(|\epsilon|\) have their center in it. In particular, take \(|p|<1/4\); then all four vertices have norm less than \(5/4<3/2\), so (6) applies. Notice that this argument excludes any possible *zero*-level placement centered in \(D\), not just positive-level placements. It does not forbid the trivial all-zero rectangles far outside \(D\), which are irrelevant to the original problem.

For angles very small one can choose the larger disk in (3); there is no uniform-in-\(\alpha\) assertion about its radius. In Theorem B the disk depends on the prescribed angle.

## 3. Uniform implicit center and the exact fourth-order expansion

For each \(\theta\) look first only at the two antipodal-pair equalities
\[
 f_\epsilon(p+u)=f_\epsilon(p-u),\qquad
 f_\epsilon(p+v)=f_\epsilon(p-v).
 \tag{8}
\]
Using (6) near \(p=0\), their Jacobian in the center \(p\) at \(\epsilon=0\) has rows \(-4u^{\mathsf T},-4v^{\mathsf T}\), and is invertible for \(\sin\alpha\ne0\). The polynomial expressions in \(p,\epsilon\) depend real-analytically on \(\theta\). The analytic implicit function theorem, compactness of the angle circle, and local uniqueness give a real-analytic center branch \(p_\epsilon(\theta)\) for all \(\theta\) and common sufficiently small \(|\epsilon|\), with \(p_0=0\). One can make the uniqueness completely uniform: on a fixed small center disk the Jacobian is uniformly close, as \(\epsilon\to0\), to the above invertible linear matrix (whose smallest singular value is \(4\sqrt{1-\cos\alpha}>0\) and independent of \(\theta\)); the mean-value integral along a segment then shows that the map in (8) has at most one zero in that disk. Thus the local branches from a finite angle cover agree. By §2 every horizontal placement must use this unique branch once \(|\epsilon|\) is sufficiently small.

Because \(g\) is odd and \(h,k\) even, (5) satisfies
\[
 f_{-\epsilon}(-z)=f_\epsilon(z).
\]
The equalities (8) and uniqueness imply \(p_{-\epsilon}(\theta)=-p_\epsilon(\theta)\). The analytic expansion is therefore odd:
\[
 p_\epsilon(\theta)=\epsilon C(\theta)+\epsilon^3 E(\theta)+O(\epsilon^5),
 \tag{9}
\]
uniformly in \(\theta\). We use \(C,E\) for the vector coefficients, not the disk or its center. Uniformity of each Taylor remainder follows from the compact angle circle and the common analytic neighborhood just established, or from uniform bounds on the requisite derivatives in a smaller common interval of \(\epsilon\).

For \(\xi=u\) or \(v\), Taylor expand the difference in (8). Oddness of \(g\), evenness of \(h\), and \(-|p+\xi|^2+|p-\xi|^2=-4p\cdot\xi\) give
\[
 -4p\cdot\xi+\epsilon\big(2g(\xi)+D^2 g(\xi)[p,p]+O(|p|^4)\big)
 +\epsilon^2\big(2\nabla h(\xi)\cdot p+O(|p|^3)\big)
 +O(\epsilon^4|p|).
\]
The coefficients at orders one and three yield the exact relations
\[
 C\cdot\xi=\frac{g(\xi)}2,\qquad
 E\cdot\xi=\frac14D^2g(\xi)[C,C]
              +\frac12\nabla h(\xi)\cdot C.
 \tag{10}
\]
They determine \(C,E\) uniquely because \(u,v\) are independent. In particular \(k\) cannot affect them.

Let the remaining height difference, at the center branch, be
\[
 B(\epsilon,\theta)=\frac{f_\epsilon(p_\epsilon+u)+f_\epsilon(p_\epsilon-u)}2
                   -\frac{f_\epsilon(p_\epsilon+v)+f_\epsilon(p_\epsilon-v)}2.
 \tag{11}
\]
At a pair-equality center this is the difference of the two actual common heights. A horizontal placement occurs if and only if \(B=0\). The quadratic terms in the two pair averages cancel because \(|u|=|v|=1\). Expanding their remaining terms and using (9) gives
\[
 B(\epsilon,\theta)=\epsilon^2 B_2(\theta)
               +\epsilon^4 \big(B_4(\theta)+k(u)-k(v)\big)+O(\epsilon^6),
 \tag{12}
\]
where
\[
 \begin{split}
 B_2={}&(\nabla g(u)-\nabla g(v))\cdot C+h(u)-h(v),\\
 B_4={}&(\nabla g(u)-\nabla g(v))\cdot E\\
 &+\frac16(D^3g(u)-D^3g(v))[C,C,C]
  +\frac12(D^2h(u)-D^2h(v))[C,C].
 \end{split}
 \tag{13}
\]
For example, the \(g\)-contribution to a pair average is
\(\epsilon(\nabla g(\xi)\cdot p+D^3g(\xi)[p,p,p]/6+O(|p|^5))\); the \(h\)-contribution is \(\epsilon^2(h(\xi)+D^2h(\xi)[p,p]/2+O(|p|^4))\); the \(k\)-contribution is \(\epsilon^4(k(\xi)+O(|p|^2))\). These identities yield (12) and (13) with the stated uniform remainder. Equivalently \(B\) is analytic and even in \(\epsilon\), by the center parity and the pair averages, and its expansion has no odd terms. There is no approximation of the target table size in this calculation.

## 4. Explicit polynomials at diagonal angle \(\pi/4\)

Take the following real polynomials in \(x,y\):
\[
 \begin{split}
 g(z)&=\Re z^3,\\
 h(z)&=\frac32\Re z^6+\frac{|z|^2-1}{2}\Im z^6,\\
 k(z)&=\frac{225\Re z^6+3\Im z^6+
                  99\Re z^{12}-\Im z^{12}}8.
 \end{split}
 \tag{14}
\]
We shall verify directly
\[
 B_2=0,\qquad B_4+k(u)-k(v)=-\frac12.
 \tag{15}
\]

Set \(X=\cos3\theta\), \(Y=\sin3\theta\). In an orthonormal frame \((\xi,i\xi)\) at \(\xi\in S^1\), use components denoted by subscripts \(r,t\). At \(u=e^{i\theta}\),
\[
 (g(u),\,\sin3\theta)=(X,Y),
\]
whereas at \(v=e^{i(\theta+\pi/4)}\) these two values are
\[
 (g(v),\,\sin(3\theta+3\pi/4))
  =\frac1{\sqrt2}(-X-Y,\,X-Y).
 \tag{16}
\]
From (10) and the change of frame through angle \(\pi/4\), the components of \(C\) are
\[
 (C_r^u,C_t^u)=(X/2,-X-Y/2),\qquad
 (C_r^v,C_t^v)=\frac1{\sqrt2}(-(X+Y)/2,-(3X+Y)/2).
 \tag{17}
\]
For a point whose angular quantities are \(P=\cos3\varphi,Q=\sin3\varphi\), the derivatives of \(g\) in its rotating frame are
\[
 \nabla g=(3P,-3Q),\qquad
 D^2g=6\begin{pmatrix}P&-Q\\-Q&-P\end{pmatrix},
 \tag{18}
\]
and for local components \(a,b\),
\[
 \frac16D^3g[(a,b)^3]
      =P(a^3-3ab^2)-Q(3a^2b-b^3).
 \tag{19}
\]
These follow directly by expanding
\(\Re(e^{3i\varphi}(1+a+ib)^3)\).

Write \(L=\cos6\varphi\), \(M=\sin6\varphi\). The derivatives of \(h\) on the unit circle are
\[
 h=\tfrac32L,\quad
 \nabla h=(9L+M,-9M),\quad
 D^2h=
 \begin{pmatrix}
 45L+13M&-45M+6L\\
 -45M+6L&-45L+M
 \end{pmatrix}.
 \tag{20}
\]
For clarity, in polar coordinates \(h(r,\varphi)=\frac32 r^6\cos6\varphi+(r^8-r^6)\sin6\varphi/2\). The Euclidean orthonormal-frame Hessian at \(r=1\) has radial entry \(h_{rr}\), mixed entry \(h_{r\varphi}-h_\varphi\), and tangential entry \(h_{\varphi\varphi}+h_r\). Differentiating this expression gives (20).

At \(u\), \((L,M)=(X^2-Y^2,2XY)\); at \(v\), \((L,M)=(2XY,Y^2-X^2)\), since the phase changes by \(3\pi/2\).

Substituting (16)–(17) in \((\nabla g(u)-\nabla g(v))\cdot C\) yields
\[
 \frac32(\sin6\theta-\cos6\theta).
\]
On the other hand \(h(u)-h(v)=\frac32(\cos6\theta-\sin6\theta)\). This proves the first identity in (15).

Here are explicit intermediate polynomial identities for the fourth-order computation. Formula (10), with (17)–(20), gives the radial components of \(E\):
\[
 \begin{split}
 E_r^u&=\frac98X^3+\frac{19}2X^2Y+\frac{21}8XY^2,\\
 \sqrt2\,E_r^v&=-\frac{49}8X^3-\frac{37}8X^2Y
                  +\frac{31}8XY^2+\frac{19}8Y^3 .
 \end{split}
 \tag{21}
\]
If \(U=E_r^u,\ V=\sqrt2\,E_r^v\), then
\[
 E_t^u=V-U,\qquad \sqrt2\,E_t^v=V-2U.
 \tag{22}
\]
These are just the rotated-frame relations \(E_r^v=(E_r^u+E_t^u)/\sqrt2\) and \(E_t^v=(-E_r^u+E_t^u)/\sqrt2\).

Insert (16)–(22) into the second identity of (13). All factors of \(\sqrt2\) cancel in the quartic expression, and the resulting polynomial is
\[
 B_4=-\frac{215}4X^4+\frac{113}2X^3Y+
            \frac{295}2X^2Y^2+\frac{109}2XY^3+\frac{13}4Y^4 .
 \tag{23}
\]
To make the arithmetic independently reproducible without trusting a symbolic expansion, the five terms in (13) are respectively the two scalar contractions \(\nabla g(u)\cdot E\), \(-\nabla g(v)\cdot E\), the difference of the cubic forms (19), and the two signed halves of the Hessian forms (20). Equations (16)–(22) supply each polynomial factor; the accompanying exact dyadic-arithmetic checker directly performs their addition and multiplication, recovers (21) and (23), and checks the Fourier coefficients below. No numerical sampling establishes (23).

By the elementary power-to-angle identities for \(X=\cos3\theta,Y=\sin3\theta\), the quartic (23) equals
\[
 B_4=-\frac12-\frac{57}2\cos6\theta
       +\frac{111}4\sin6\theta
       -\frac{99}4\cos12\theta+\frac14\sin12\theta.
 \tag{24}
\]
For a sixth-order angular mode, shifting \(\theta\) by \(\pi/4\) changes \(\cos6\theta\) to \(\sin6\theta\), and \(\sin6\theta\) to \(-\cos6\theta\). For a twelfth-order mode the shift changes both signs. Therefore the polynomial \(k\) of (14) satisfies
\[
 k(u)-k(v)=\frac{57}2\cos6\theta
            -\frac{111}4\sin6\theta
            +\frac{99}4\cos12\theta-\frac14\sin12\theta.
 \tag{25}
\]
This proves the second identity in (15).

Combining (12), (15),
\[
 B(\epsilon,\theta)=-\frac12\epsilon^4+O(\epsilon^6)
 \tag{26}
\]
uniformly on the full angle circle. For every sufficiently small positive \(\epsilon\) it is strictly negative for every \(\theta\). By §2 every candidate horizontal placement centered in the disk would have to be the branch of §3, and by (11) it would require \(B=0\). The contradiction proves Theorem A, using \(R=4\). The strict positivity and convex-superlevel assertions were proved in §2.

## 5. A general fourth-order mean identity

We now establish the broader statement. Here \(\alpha\) is any acute diagonal angle and \(c=\cos\alpha,\ s=\sin\alpha>0\). Take an odd integer \(m\ge3\) and \(g(z)=\Re z^m\). Denote the angular function \(G(\theta)=\cos m\theta=g(u)\), use \(G'=dG/d\theta\), and write \(G_\pm(\theta)=G(\theta\pm\alpha)\). Likewise use a plus subscript for another angular function evaluated at \(\theta+\alpha\). The orthonormal-frame radial and tangential components of \(C\) in (10) are
\[
 \begin{array}{ll}
 C^u_r=G/2,& C^u_t=(G_+-cG)/(2s),\\
 C^v_r=G_+/2,& C^v_t=(cG_+-G)/(2s).
 \end{array}
 \tag{27}
\]
The gradient of \(g\) at \(u\) has components \(mG,G'\), and similarly at \(v\). Consequently
\[
 (\nabla g(u)-\nabla g(v))\cdot C
 =\frac m2(G^2-G_+^2)
   +\frac{G'G_++G'_+G-c(G'G+G'_+G_+)}{2s}.
\]
The first term is \(\frac m2\sin(m\alpha)\sin(2m\theta+m\alpha)\). The numerator in the second is
\(-m[1-c\cos(m\alpha)]\sin(2m\theta+m\alpha)\). Thus provided \(\sin(m\alpha)\ne0\) we may take
\[
 b=\frac m4\left(\frac{1-c\cos(m\alpha)}{s\sin(m\alpha)}-1\right),\qquad
 h_0(z)=b\Re z^{2m}.
 \tag{28}
\]
The difference \(h_0(u)-h_0(v)\) equals \(2b\sin(m\alpha)\sin(2m\theta+m\alpha)\), and cancels the preceding expression exactly. Adding any even polynomial \(h_1\) that vanishes on the unit circle leaves \(B_2=0\).

Take
\[
 h_1(z)=\frac{|z|^2-1}{2}\Im z^{2m},\qquad
 h=h_0+h_1,\qquad H(\theta)=\sin 2m\theta.
 \tag{29}
\]
On the unit circle \(h_1=0\), its radial derivative is \(H\), and its tangential derivative vanishes. Its mixed Hessian entry is \(H'\), its tangential Hessian entry is \(H\), and its radial Hessian entry is \((4m+1)H\), as follows by differentiating the polar expression \((r^{2m+2}-r^{2m})\sin2m\theta/2\). The latter radial entry will not contribute to the mean.

Let \(B_4^0\) denote the fourth-order coefficient (13) with \(h=h_0\), and \(\Delta B_4=B_4-B_4^0\) the change caused by \(h_1\). By (10), \(E\) is affine in \(h\) while \(C\) depends only on \(g\). Thus (13) makes \(\Delta B_4\) exactly linear in \(h_1\), with no omitted higher-order dependence on it.

The mean of \(B_4^0\) is zero. Indeed \(g,h_0\) and the radial quadratic term are invariant under complex conjugation. Reflection sends the ordered angle pair \((\theta,\theta+\alpha)\) to \((-\theta,-\theta-\alpha)\). Reorder the pair by using base angle \(-\theta-\alpha\), which exchanges the two diagonal roles. The unique local center transforms by the same reflection. Therefore \(B(\epsilon,-\theta-\alpha)=-B(\epsilon,\theta)\) whenever \(k=0,h=h_0\) in the polynomial neighborhood, and comparison of Taylor coefficients gives the same antisymmetry for \(B_4^0\). Its integral over the circle vanishes.

We compute the mean \(\langle\Delta B_4\rangle=(2\pi)^{-1}\int_0^{2\pi}\Delta B_4\,d\theta\) exactly. Let \(\Delta E\) be the change in (10). In the \(u,v\) frames its radial components are \(HG/4,H_+G_+/4\), since \(\nabla h_1(u)=Hu\), \(C_r^u=G/2\). The tangential components are
\[
 (\Delta E)^u_t=\frac{H_+G_+-cHG}{4s},\qquad
 (\Delta E)^v_t=\frac{cH_+G_+-HG}{4s}.
 \tag{30}
\]
The radial contribution to \((\nabla g(u)-\nabla g(v))\cdot\Delta E\) is a difference of translates, and has zero mean. Using (30), shifting the variable in the \(v\)-terms, its tangential contribution has mean
\[
 \frac1{4s}
 \left\langle HG\,(G'_-+G'_+-2cG')\right\rangle.
 \tag{31}
\]
The radial-radial entries of \(D^2h_1\) in (13) likewise contribute a difference of translates
\((4m+1)(H G^2-H_+G_+^2)/8\), whose mean is zero. The mixed entries, with the factor \(1/2\) in (13) and twice the cross component in the quadratic form, have mean
\[
 \frac1{4s}\left\langle
 H'G(G_++G_--2cG)\right\rangle
 \tag{32}
\]
by inserting (27) and shifting the second term. The tangential-tangential entries give mean
\[
 \frac1{8s^2}\left\langle
 H\left((G_+-cG)^2-(G_--cG)^2\right)\right\rangle.
 \tag{33}
\]
These exhaust \(\Delta B_4\), since its cubic \(g\)-term in (13) does not change.

Define \(W=G_++G_--2cG\). Equations (31) and (32) sum to \((4s)^{-1}\langle HGW'+H'GW\rangle\); integrating by parts on the circle gives \(-(4s)^{-1}\langle HG'W\rangle\). The difference of squares in (33) factors as \(W(G_+-G_-)\). Hence the exact mean identity is
\[
 \boxed{
 \langle \Delta B_4\rangle
 =\frac1{8s^2}\left\langle
 H(G_++G_--2cG)(G_+-G_--2sG')\right\rangle .
 }
 \tag{34}
\]
For our angular functions,
\[
 G_++G_--2cG=2(\cos(m\alpha)-c)\cos m\theta,\qquad
 G_+-G_--2sG'=2(ms-\sin(m\alpha))\sin m\theta.
\]
Since \(H=\sin2m\theta\) and
\(\langle \sin2m\theta\cos m\theta\sin m\theta\rangle=1/4\), (34) gives
\[
 \boxed{
 \mu:=\langle B_4\rangle
 =\frac{(\cos(m\alpha)-\cos\alpha)(m\sin\alpha-\sin(m\alpha))}
             {8\sin^2\alpha}.
 }
 \tag{35}
\]
In particular a nonzero fourth-order mean survives while the second-order coefficient remains identically zero. This is the chiral perturbation mechanism: the added term of (29) is odd under reflection across the real axis, while the first perturbation \(g\) and correction \(h_0\) are reflection invariant. The mean in (35) has been computed by exact identities, not asymptotic integration over a numerically chosen center.

## 6. Removing the nonconstant fourth-order terms and proof of Theorem B

The angular dependence of \(B_4\) in (13) involves only frequencies \(0,2m,4m\). Here is a direct verification that does not rely on a guessed symmetry. In either rotating frame, every derivative of \(g(r,\varphi)=r^m\cos m\varphi\) evaluated at \(r=1\), of any of the fixed orders used here, is a linear combination of \(\cos m\varphi,\sin m\varphi\). This follows either from the complex-polynomial expansion or from differentiating in radial and angular coordinates with the orthonormal-frame coefficients at the unit circle. Similarly the derivatives of \(h=h_0+h_1\) in (28)–(29) contain only angular frequency \(2m\). The components of \(C\) in (27) contain frequency \(m\). Hence the components of \(E\) in (10), obtained by solving for the radial and tangential components with division by the fixed \(s\), are sums of products of three frequency-\(m\) terms, or a frequency-\(2m\) term times one frequency-\(m\) term; their only possible frequencies are \(m,3m\). Inserting into (13), \(\nabla g\cdot E\) has frequencies \(0,2m,4m\), the cubic term of \(g\) has the same, and the Hessian of \(h\) times the two components of \(C\) likewise has the same. Shifts by \(\alpha\) and the constant frame change between \(u\) and \(v\) do not alter these frequency sets.

Assume also \(\sin(2m\alpha)\ne0\). The linear operator on trigonometric polynomials
\[
 (\mathcal L_\alpha \ell)(\theta)=\ell(\theta)-\ell(\theta+\alpha)
\]
multiplies the complex Fourier coefficient of frequency \(j\) by \(1-e^{ij\alpha}\). On the real subspace spanned by the sines and cosines of frequencies \(2m,4m\), this operator is invertible: the factors are nonzero by \(\sin(m\alpha)\ne0\) and \(\sin(2m\alpha)\ne0\). Thus there is a real trigonometric polynomial \(\ell\) in those four modes such that
\[
 \ell(\theta)-\ell(\theta+\alpha)=-(B_4(\theta)-\mu).
 \tag{36}
\]
As both frequencies are positive even integers, \(\ell\) is the restriction to the unit circle of a real even polynomial \(k(z)\), a linear combination of \(\Re z^{2m},\Im z^{2m},\Re z^{4m},\Im z^{4m}\). This supplies exactly the final correcting term in (5).

Using \(g,h,k\) so chosen, equations (12), (28)–(29), (35)–(36) give
\[
 B(\epsilon,\theta)=\mu\epsilon^4+O(\epsilon^6)
 \tag{37}
\]
uniformly in \(\theta\).

For every \(\alpha\) in (2) we can arrange \(\mu\ne0\) and the two nonresonance conditions:
* If \(\alpha\ne\pi/6\), take \(m=3\). The conditions \(\sin3\alpha\ne0\) and \(\sin6\alpha\ne0\) hold in \(0<\alpha<\pi/2\) except at \(\pi/6,\pi/3\). Also
\[
 \cos3\alpha-\cos\alpha=-4\cos\alpha\sin^2\alpha\ne0,\qquad
 3\sin\alpha-\sin3\alpha=4\sin^3\alpha>0.
\]
* If \(\alpha=\pi/6\), take \(m=5\). Then \(\sin5\alpha=1/2\), \(\sin10\alpha=-\sqrt3/2\), \(\cos5\alpha-\cos\alpha=-\sqrt3\ne0\), and \(5\sin\alpha-\sin5\alpha=2>0\).

In both cases \(\mu<0\). For all sufficiently small positive \(\epsilon\) the right side of (37) is strictly negative for every angle. The global localization and positivity proof in §2 applies, with \(R\) as chosen there, ruling out every horizontal placement centered in the disk. It also establishes convex superlevel sets. This proves Theorem B.

Scaling the horizontal coordinates of the hill by any positive factor multiplies the forbidden table's circumradius by that factor and preserves the convex domain, nonnegativity, smoothness, and equality-of-heights property. Thus the obstruction concerns shape, and not any special chosen absolute size.

The angle \(\pi/3\) is excluded because for \(m=3\) the cancellation in (28) is resonant, and our alternative \(m=5\) has \(\cos(5\pi/3)=\cos(\pi/3)\), so (35) vanishes. The proof does not establish an affirmative theorem at that angle, nor does it establish a counterexample there. For \(\pi/2\) the original square theorem applies with no such exclusion from existence.

## 7. Scope and independent verification

The analytic implicit-function argument is finite-dimensional and is used only on a uniform neighborhood of the origin; compactness excludes every possible remote horizontal placement before the local calculation is used. The two angular cancellations are exact; the fourth-order coefficient has a strict sign, and the remainder is uniform on the angle circle. Thus the proof yields actual smooth fixed-size counterexamples for all sufficiently small nonzero \(\epsilon\), without a need for an effective numerical value of that smallness threshold.

Fenn's theorem for square tables, the related Livesay theorem about equal values at diameter endpoints on a sphere, the distinction from nonhorizontal rectangular balancing, and Greene–Lobb's similar rectangular inscription theorem remain valid. No result about the existence of some arbitrarily rescaled rectangle on a regular level is contradicted.

## Source and independent audit receipt (1 January 2027)

The exact mathematical body (28,814 UTF-8 bytes before this source-only update) was independently reconstructed and approved by the root, prior-art, and combinatorics reviewers, including the global positivity exclusion, compact localization, uniform analytic center and remainder, explicit fourth-order computation, and general mean/frequency cancellation. The exact companion BigInt rational checker (4,165 bytes) was independently replayed by the root and both reviewers, reproducing the quartic, Fourier vector (-1/2,-57/2,111/4,-99/4,1/4) and the corrected vector (-1/2,0,0,0,0). Current direct source comparison inspected the actual statements of Yang Conjecture 5.2 and Naseri Sadr Conjecture 2, and Yang–Zhou's distinct similar-inscription result. Exact current literature searches, the full WRS 14,045-entry and AIRR 5,212-entry screens, and fresh normalized own-repository screening at b71ec726 (87,444 paths) found no competing fixed-size rectangular disproof. The classical square case, earlier nonhorizontal balancing, and free-size rectangular inscriptions are credited and not claimed as new. The unrestricted angle pi/3 remains unproved here.
