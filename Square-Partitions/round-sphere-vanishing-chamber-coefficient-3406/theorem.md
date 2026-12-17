# A curvature coefficient for a vanishing chamber on the round sphere

## Statement

On the unit round sphere \(S^n\), \(n\ge2\), use ordinary, **not**
probability-normalized, volume and perimeter. For a finite-perimeter
partition \(A,B,E\), take the cost
\[
             t\,\mathcal H^{n-1}(\partial^*A\cap\partial^*B)+P(E),
                 \qquad 0<t<2.
\]
Write \(I_v(a)\) for its minimum at \(|A|=a,\ |E|=v\), and \(J\)
for the ordinary single-region isoperimetric profile. Put
\[
 s=t/2,\quad L=B_1(s e_n)\cap B_1(-s e_n)\subset\mathbb R^n,\quad
 V=|L|,\quad \sigma=nV^{1/n},\quad \alpha=(n-1)/n.
\]
Use \(x=(x',z)\), \(z=x_n\), and the moments
\[
       M_1=\int_L |z|\,dx,\qquad Z=\int_L z^2\,dx,\qquad
       M_2=\int_L |x|^2\,dx .
\]
Write \(R_c\in(0,\pi)\) for the spherical radius of a cap of volume
\(c\), and set
\[
 C_t(c)=\frac{n(n-1)}{2V^{1+1/n}}
              \big[Z+s\csc^2 R_c\,M_1\big] > 0.                 \tag{1}
\]

**Theorem (all tensions, upper comparison).** Fix \(n,t\) as above.
Uniformly for \(c=a+v/2\) in any compact subset of \((0,|S^n|)\),
as \(v\downarrow0\) there is an exact-volume competitor of cost
\[
 \mathcal E_v(a)=tJ(c)+\sigma v^\alpha
                      - C_t(c) v^{1+1/n}+O(v^{1+3/n}).          \tag{2}
\]
In particular \(I_v(a)\le\mathcal E_v(a)\); the remainder after
subtracting \(tJ(a+v/2)+\sigma v^\alpha\) from the **minimum** cannot
be \(o(v^{1+1/n})\), even at any fixed interior \(a\). The same
obstruction holds for the exactly symmetric bulk volumes
\(a=(|S^n|-v)/2\).

**Corollary (equal tensions, using Milman–Neeman).** At \(t=1\)
we have \(I_v(a)=\mathcal E_v(a)\), so (2) gives the actual profile
coefficient. Moreover the profile is real analytic in
\((c,r)=(a+v/2,v^{1/n})\) up to \(r=0\) in the sense of analytic
extension, and
\[
     \partial_a I_v(a)=J'(c)- C_1'(c)v^{1+1/n}+O(v^{1+3/n}).    \tag{3}
\]
No minimality of this construction at \(t\ne1\) is used or asserted.

## 1. Exact volumes in a conformal chart

Let \(H=1+w^2\), \(d=H/4\) and use the chart
\[
 y=2w e_n+H x,\qquad
 X=\Phi_w(x)=\frac{(y,\,1-|y|^2/4)}{1+|y|^2/4}.
\]
It covers \(S^n\) except for one point, irrelevant for volume and
perimeter. Direct differentiation gives the pullback metric
\(f_w^2\,dx^2\), where
\[
                   f_w(x)=(1+w z+d|x|^2)^{-1}.
\]
The image of \(z<0\) is the cap \(X_n-wX_{n+1}<w\), of radius
\(R\) with \(\cot R=-w\). Write \(b(w)\) for its volume. In fact
\[
 b(w)=|S^{n-1}|\int_0^R\sin^{n-1}\theta\,d\theta,\quad
 J(b(w))=|S^{n-1}|\sin^{n-1}R,\quad J'(b(w))=-(n-1)w             \tag{4}
\]
by classical spherical isoperimetry (also [MN], \(q=2\)).
Thus \(b'(w)>0\), and all these functions are real analytic in the
interior.

Map \(\lambda L\) to \(E\) by \(\Phi_w\); outside it use the lower
and upper halves for \(A,B\), respectively. The \(AB\) area removed
from the full separating cap boundary comes from \(\lambda D\),
where \(D=\{z=0,\ |x'|<\sqrt{1-s^2}\}\). The rims are null for
surface area. Define the analytic functions
\[
 U(\lambda,w)=\int_L f_w(\lambda x)^n\,dx,\quad
 Q(\lambda,w)=
     \int_{L\cap\{z<0\}}f_w(\lambda x)^n\,dx-\tfrac12 U(\lambda,w).
\]
Integrating the locally uniformly convergent power series at
\(\lambda=0\) suffices for analyticity, uniformly on compact
\(w\)-intervals. By reflection \(U\) is even and \(Q\) odd in
\(\lambda\). The exact volume equations are
\[
     r=\lambda U(\lambda,w)^{1/n},\qquad
     c=b(w)-\lambda^n Q(\lambda,w),\qquad r=v^{1/n}.              \tag{5}
\]
At \((\lambda,w)=(0,w_c)\), \(w_c=-\cot R_c\), the right-hand
Jacobian is diagonal with entries \(V^{1/n},b'(w_c)>0\). Thus (5)
has a locally unique analytic solution near this point for all
nearby \((r,c)\), positive in \(\lambda\) for \(r>0\). The local
solutions and their bounds are uniform on compact interior
\(c\)-intervals by the analytic implicit function theorem and
compactness: the germs agree near every common base point by local
uniqueness. For the exactly symmetric choice \(c=|S^n|/2\), we
have \(w=0\) exactly by reflection, not just to first order.

Expansion of the volume integrals gives
\[
 \begin{aligned}
 U&=V+n\lambda^2[-dM_2+\tfrac{n+1}{2}w^2 Z]+O(\lambda^4),\\
 Q&=\tfrac n2 w M_1\lambda+O(\lambda^3).
 \end{aligned}                                                  \tag{6}
\]
Consequently \(\lambda=r V^{-1/n}(1+O(r^2))\) and
\(w=w_c+O(r^{n+1})\). In particular the **actual** bulk correction
from the cap, using (4)–(6), is
\[
 t[J(b(w))-J(c)]
      =-s n(n-1)w^2 M_1\lambda^{n+1}+O(\lambda^{n+3}).           \tag{7}
\]
Here the quadratic Taylor error is \(O(\lambda^{2n+2})\).
Omitting this volume correction would change the coefficient away
from the equator.

## 2. Moment identities

Use \(dS\) on \(\partial L\) and on the flat disk \(D\), and put
\(d_2=\int_D |x'|^2\,dS\). On either spherical face the exterior
unit normal is \(\nu=x+s\operatorname{sgn}(z)e_n\), so
\(x\cdot\nu=1-s|\nu_n|=|x|^2+s|z|\). Projection onto the disk
gives \(\int_{\partial L}|\nu_n|\,dS=2|D|\) and
\(\int_{\partial L}|x'|^2|\nu_n|\,dS=2d_2\). Also
\(\int_{\partial L}z^2|\nu_n|\,dS=2M_1\) by divergence applied
to \(z|z|e_n\). Applying divergence to \(x,\,|x|^2 x,\,z^2 x\)
therefore gives
\[
 \begin{aligned}
 \mathcal H^{n-1}(\partial L)-2s|D| &= nV,\\
 \int_{\partial L}|x|^2\,dS-2s d_2 &= (n+2)M_2+2sM_1,\\
 \int_{\partial L}z^2\,dS &= (n+2)Z+2sM_1.
 \end{aligned}                                                  \tag{8}
\]
Finally
\[
                        M_2=nZ+(n-1)sM_1.                       \tag{9}
\]
Indeed, at \(0<z<1-s\) the cross-section is an \((n-1)\)-ball
of radius \(\rho(z)=\sqrt{1-(z+s)^2}\). Its mean \(|x'|^2\) is
\((n-1)\rho^2/(n+1)\). Integration by parts gives
\(\int_0^{1-s}\rho^{n+1}\,dz
=(n+1)\int_0^{1-s}z(z+s)\rho^{n-1}\,dz\); doubling supplies (9).

## 3. Cost and the sign

The cost minus \(tJ(b(w))\) is exactly
\[
  \lambda^{n-1}\left[
        \int_{\partial L} f_w(\lambda x)^{n-1}\,dS
              -2s\int_D f_w(\lambda x)^{n-1}\,dS\right].
\]
The bracket is even in \(\lambda\). Its expansion by (8) is
\[
 nV+(n-1)\lambda^2
   \left[-d((n+2)M_2+2sM_1)
       +\tfrac n2 w^2((n+2)Z+2sM_1)\right]+O(\lambda^4).
\]
Meanwhile (6) gives
\[
 \sigma v^\alpha=\lambda^{n-1}
  \left[nV+n(n-1)\lambda^2
       \left(-dM_2+\tfrac{n+1}2 w^2 Z\right)+O(\lambda^4)\right].
\]
Subtracting this term and adding (7), the coefficient of
\(\lambda^{n+1}\) in the centered excess is
\[
 \begin{aligned}
 (n-1)[-2d(M_2+sM_1)+\tfrac n2 w^2 Z]
       &=-\tfrac{n(n-1)}2[Z+s(1+w^2)M_1]
 \end{aligned}
\]
by (9). The error is \(O(\lambda^{n+3})\). Substitution from (5)–(6)
proves (1)–(2), including the uniform order of the error since
\(1+w_c^2=\csc^2 R_c\). Every expression for the cost extends
analytically in \(c,r\), interpreting the leading power
\(v^\alpha\) as \(r^{n-1}\). The remainder is thus \(r^{n+3}\)
times a locally analytic function, so differentiation in \(c\) at
fixed \(r\) preserves its uniform order.

## 4. Why the competitor is standard when \(t=1\)

This step is needed for the corollary only. Spherical pieces meeting
at equal angles alone are not the justification. We check the
spherical Voronoi parameters in [MN, Definition 1.4].

For \(s=1/2\) the three cells are, away from ties, the respective
strict minimizers of the following three functions:
\[
       \ell_A=z/2,\qquad \ell_B=-z/2,\qquad
       \ell_E=\frac{|x|^2-3\lambda^2/4}{2\lambda}.
\]
Indeed the condition for \(E\) is
\(|x|^2+\lambda |z|<3\lambda^2/4\), precisely \(x\in\lambda L\).
For a polynomial \(p(x)=u|x|^2+h\cdot x+k\) write
\(p^\sharp(y)=H p((y-2we_n)/H)\). The quantity
\(|h|^2-4uk\) is unchanged by this substitution with prefactor,
as is seen by expansion. If
\(p^\sharp=\tilde u|y|^2+\tilde h\cdot y+\tilde k\), then
\[
 \frac{p^\sharp(y)}{1+|y|^2/4}
   =\tilde h\cdot X_{1:n}+2\tilde u(1-X_{n+1})
                 +\tfrac{\tilde k}{2}(1+X_{n+1})
   =c_p\cdot X+k_p .
\]
Thus \(|c_p|^2-k_p^2=|h|^2-4uk\). This common positive
rescaling preserves the cell inequalities, and the affine functions
extend across the omitted pole. For each pairwise difference of the
three \(\ell_i\), the invariant is \(1\): for \(A,B\) this is
immediate and for \(E,A\) or \(E,B\) it is \(1/4+3/4\).
After subtracting the mean of the three affine functions, the
parameters sum to zero as in [MN]. On every interface the affine
difference \(c_{ij}\cdot X+k_{ij}=0\) has outward spherical normal
\(c_{ij}+k_{ij}X\) from cell \(i\), of unit length by the invariant,
with curvature \(k_{ij}\) by tangential differentiation. This checks
both requirements in the definition. All three interfaces are
nonempty, since the two lens faces and the unremoved part of the
separating sphere have positive area.

By [MN, Proposition 10.10(ii) ⇒ (i)] this is a standard spherical
double bubble. The prescribed positive volumes determine a standard
bubble up to orthogonal transformations by [MN, Corollary 10.12].
The minimizing theorem [MN, Theorem 1.13] applies with \(q=3\)
for every \(n\ge2\); its probability normalization makes no
difference after scaling the prescribed volumes and the energy by
the common normalization factor. At \(t=1\) our cost is precisely
total interface area counted once. Hence (2) is the true profile
expansion and the analyticity argument in §3 gives (3).

## References and scope

* [MN] E. Milman and J. Neeman,
  [The Structure of Isoperimetric Bubbles on Euclidean Space and the Sphere](https://arxiv.org/pdf/2205.09102),
  Definition 1.4, Theorem 1.13, Proposition 10.10 and Corollary 10.12.
* The comparison concerns the error in *The universal half-volume
  shift for a vanishing chamber* (SHA-256
  f18960a224f08cd8a99fb8760c773e9e0765a382068f578c62411848048d7a18).
  Its asymptotic result is not an input to this calculation.

A December 17, 2026 literature screen included spherical double
bubbles, unequal surface tensions and one-small-volume asymptotics.
The spherical classification at equal tensions is prior work. This
note computes a profile expansion from it and a separate all-tension
upper comparison; it is not a general weighted classification, a
claim of historical priority or a matching lower bound at unequal
tensions.
