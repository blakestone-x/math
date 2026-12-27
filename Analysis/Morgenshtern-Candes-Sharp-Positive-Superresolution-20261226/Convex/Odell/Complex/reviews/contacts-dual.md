# Simultaneous fourth-power convexity on the space and its dual

**Theorem.** There is a seven-dimensional complex normed space \(X\) with
\[
 \delta_X(\epsilon)\ge c\epsilon^4,\qquad
 \delta_{X^*}(\epsilon)\ge c'\epsilon^4\qquad(0\le\epsilon\le2)
\]
which is isometric to no subquotient of complex \(C(K)\) with \(K\) countable compact Hausdorff. Here \(c,c'>0\).

The proof uses a nonintegrable phase on a two-dimensional family of contacts. Each individual discrepancy is only of order equal to the square root of the deficit. Subdividing a loop makes their total negligible but retains a nonzero circulation. The construction of the norm uses a tree of convex combinations with an explicit fourth-power correction, in order to retain quantitatively both primal convexity and dual convexity.

## Interpolation of contacts

Work in a finite-dimensional complex Hilbert space \(H\), identifying a complex-linear functional with its real part on the underlying real space. The Euclidean primal and dual norms are denoted by \(|\cdot|\). Suppose a nonempty compact set \(\mathcal D\) of pairs \((x,b)\in H\times H^*\) is invariant under \((x,b)\mapsto(\omega x,\bar\omega b)\) for \(|\omega|=1\). Assume \(b(x)=1\) for each pair and
\[
 1-\Re b(y)\ \ge\ \eta\big(|x-y|^4+|b-c|^4\big)
       \qquad ((x,b),(y,c)\in\mathcal D)
 \tag{1}
\]
for some \(\eta>0\). Then there exists a complex norm \(N\) with both fourth-power lower bounds above such that every \((x,b)\in\mathcal D\) is a unit vector and its norm-one functional.

To prove this, choose a large constant \(A>0\) and write
\[
 U(z)=\inf_{(y,c)\in\mathcal D}
       \{\Re c(z)+A(|z-y|^{4/3}+|z-y|^4)\}.
\]
For every fixed \((x,b)\in\mathcal D\), (1), the estimate
\[
 \Re(c-b)(z)\ge1-\Re b(y)-|c-b|\,|z-y|,
\]
and Young's inequality give
\[
                 U(z)\ge\Re b(z)+\kappa |z-x|^4
                 \tag{2}
\]
with some \(\kappa>0\) independent of the pair. In detail, absorb the product with \(\eta|c-b|^4/2+C_\eta|z-y|^{4/3}\) and use \(|z-x|^4\le8(|z-y|^4+|y-x|^4)\). In particular \(U(x)=1\) for every contact.

Let \(F(z)\) be the infimum over all finite probability trees carrying finite real-vector-space martingales \(Z_0=z,Z_1,\dots,Z_n\) of
\[
 \mathbb E\left[U(Z_n)-\lambda\sum_{j=1}^n|Z_j-Z_{j-1}|^4\right].
 \tag{3}
\]
Allow a tree of length zero and use \(\lambda=\kappa/6\). The elementary inequality
\[
 |a+h|^4\ge |a|^4+4|a|^2\Re\langle a,h\rangle+\tfrac13|h|^4
\]
follows by expansion and minimization of the quadratic remainder in \(a\) at fixed \(h\). Conditional expectations and summation therefore give
\[
 \mathbb E\sum_j|Z_j-Z_{j-1}|^4
 \le 3(\mathbb E|Z_n-x|^4-|z-x|^4).
\]
For every contact, the objective in (3) is bounded below by
\[
 \Re b(z)+\tfrac{\kappa}{2}\mathbb E|Z_n-x|^4+
                   \tfrac{\kappa}{2}|z-x|^4.
 \tag{4}
\]
It follows that \(F\) is finite, \(F\le U\), \(F(x)=1\) at the contacts, and \(F(z)\ge\Re b(z)+\kappa |z-x|^4\) by Jensen. The function is invariant under complex unit scalars by rotation of the finite trees. Concatenating near-minimizing trees after an initial equal split and padding with constant steps gives
\[
   F(z)+\lambda|h|^4\le\big(F(z+h)+F(z-h)\big)/2.
   \tag{5}
\]
Arbitrary initial probabilities give convexity directly, so the finite function \(F\) is continuous and locally Lipschitz. It is coercive by (4).

For smoothness, the upper second differences of the obstacle satisfy
\[
 U(w+h)+U(w-h)-2U(w)\le C(1+|w|^2)|h|^{4/3}
                   \qquad(|h|\le1).
\]
Use a minimizer at \(w\). For the \(4/3\)-power, the estimate follows directly when \(|w-y|\le2|h|\), and otherwise from the Hessian bound \(C|w-y|^{-2/3}\) along the segment. The quartic is immediate by expansion and compactness of the contact set. Translating an entire tree by \(h\) or \(-h\) does not change the fourth-power increment costs. For \(z\) in a bounded ball and objective within one of optimality, (4) gives a uniform bound on \(\mathbb E|Z_n|^4\), since \(U\) is bounded there. Translating near-minimizers, then taking the error to zero, proves
\[
    F(z+h)+F(z-h)-2F(z)\le C_R |h|^{4/3}\quad (|z|\le R,\ |h|\le1).
    \tag{6}
\]
For any real subgradient \(l\) at \(z\), (6) and the lower affine support at \(z-h\) give \(0\le F(z+h)-F(z)-l(h)\le C_R |h|^{4/3}\). Thus \(F\) is differentiable at every point with this uniform remainder on bounded sets.

Put \(B=\{F\le1\}\). It is bounded, closed, convex, invariant under complex unit scalars and contains zero in its interior by (5) at a contact and its negative. Let \(N\) denote its complex gauge. The estimate (4) shows that every prescribed pair satisfies \(N(x)=N^*(b)=1\). For \(y,z\in B\), (5) gives a drop \(1-F((y+z)/2)\ge \lambda|(y-z)/2|^4\). On \(B\), \(1-F(w)\le C(1-N(w))\) by Lipschitz continuity on a containing ball and comparison with \(w/N(w)\), with \(w=0\) immediate. Equivalence of norms gives the primal fourth-power estimate.

For the dual estimate take real parts of two dual unit-ball elements \(b,c\). Select \(z\) on the primal sphere with \(\Re((b+c)/2)(z)=N^*((b+c)/2)\), and any such \(z\) when \(b+c=0\). Write \(l=DF(z)\). The quantity \(l(z)\) is bounded below by \(1-F(0)>0\), and \(l\) is uniformly bounded there by local Lipschitz continuity on a ball. For small \(|h|\), put \(a=1+l(h)/l(z)+D|h|^{4/3}\) with \(D\) fixed sufficiently large. Then \(a\in[1/2,2]\) for small enough \(|h|\), and
\[
                 F((z+h)/a)\le1-\frac{D l(z)}a |h|^{4/3}
                                            + C' |h|^{4/3}\le1 .
\]
Here \(|(z+h)/a-z|\le C|h|\) with \(C\) independent of \(D\) once \(D|h|^{1/3}\le1\). This proves the uniform first-order gauge upper estimate. Applying it for both signs yields
\[
 \Re b(z+h)+\Re c(z-h)\le N(z+h)+N(z-h)\le2+C'' |h|^{4/3}.
\]
Choose \(h\) in a Euclidean norming direction for \(b-c\) of length \(t=\gamma |b-c|^3\). For a small fixed \(\gamma>0\) this is always permissible since the dual ball is bounded. Rearranging gives \(1-N^*((b+c)/2)\ge c_2 |b-c|^4\), yielding the dual estimate by norm equivalence.

## A seven-dimensional contact family

For \(s=(s_1,s_2),t=(t_1,t_2)\) in a small closed square \(S\subset(1/3,2/3)^2\), write \(a=t_1-s_1,\ h=t_2-s_2,\ \gamma=s_1\). Put
\[
 P(s,t)=1+i\gamma\sin h-\gamma^2(1-\cos h)-(1-\cos a)^2 .
\]
It is a complex-linear functional \(b_s\) of the seven coordinates
\[
 x_t=(1,\cos t_1,\sin t_1,\cos 2t_1,\sin 2t_1,\cos t_2,\sin t_2),
\]
with the coefficient vector \(b_s\) varying smoothly. Indeed the double-angle identity expands the final square. All diagonal entries are one. For \(A=1-\cos h\), \(B=(1-\cos a)^2\),
\[
        1-|P(s,t)|^2=\gamma^2(1-\gamma^2)A^2+
                                     2(1-\gamma^2 A)B-B^2.
\]
Thus \(|P|\ge1/2\), \(1-|P|\asymp |s-t|^4\) uniformly on a small square, and
\[
                 \arg P(s,t)=s_1(t_2-s_2)+O(|t-s|^2)
                 \tag{7}
\]
using the branch near zero. For all contact pairs include the circles \((\omega x_s,\bar\omega b_s)\). To check (1), write \(\rho=\bar\omega\nu\). The left side for points with phases \(\omega,\nu\) is
\[
  1-\Re(\rho P)=1-|P|+\tfrac12|P|\,|1-\rho P/|P||^2.
\]
Since \(|1-P/|P||\le C|s-t|\), this dominates \(c(|s-t|^4+|\omega-\nu|^4)\). The coefficient and vector maps are Lipschitz on the square, so this proves (1). The interpolation construction yields a norm \(N\) with both modulus estimates and the required exact contacts.

## The loop contradiction

Suppose a metric quotient \(Q:E\to X\) exists from a subspace of \(C(K)\) with \(K\) countable compact Hausdorff. Extend \(b_sQ\) by Hahn–Banach to a norm-one measure \(\mu_s\), atomic by countability. For each \(t\) take lifts of \(x_t\) of norm at most \(1+1/n\). A subsequence converges pointwise to a bounded function \(a_t:K\to\overline{\mathbb D}\) by countability. Absolute summability gives \(\sum_j\mu_s(j)a_t(j)=P(s,t)\) for every \(s,t\), with no continuity in either parameter needed. At \(s=t\), equality forces \(|a_t(j)|=1\) and \(\mu_t(j)=|\mu_t(j)|\overline{a_t(j)}\) at every nonzero atom.

The countably many sets \(S_{j,k}=\{s\in S:|\mu_s(j)|\ge1/k\}\) cover \(S\). By Baire some such set is dense on a nonempty open square \(O\) in the interior. For \(s,t\in S_{j,k}\cap O\), taking real parts after multiplication by the conjugate phase of \(P(s,t)\) shows
\[
 \frac{1}{2k}|\overline{a_s(j)}a_t(j)-P(s,t)/|P(s,t)||^2
          \le 1-|P(s,t)| \le C |s-t|^4 .
\]
In particular \(a_s(j)\) is Lipschitz on this dense subset, so extends to a unit-circle-valued function \(A(s)\) on \(O\) satisfying the same inequality. Shrink \(O\) to take a continuous real argument \(\theta\) of \(A\). Equation (7) gives
\[
      \theta(t)-\theta(s)=s_1(t_2-s_2)+O(|s-t|^2)
\]
locally. Thus \(\partial_1\theta=0\) and \(\partial_2\theta=s_1\), impossible even by integration along horizontal and vertical segments of a rectangle. This contradiction proves the theorem.

The same proof applies to the dual of this example by exchanging the two contact families in the canonical bidual pairing. The restricted kernel becomes \(P(t,s)\) and the limiting one-form changes sign. Hence both the space and the dual fail exact representation.
