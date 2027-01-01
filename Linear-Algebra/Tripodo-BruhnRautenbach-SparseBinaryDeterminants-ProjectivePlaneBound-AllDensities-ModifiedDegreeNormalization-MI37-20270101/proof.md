# The projective-plane determinant bound for every integer density: an analytic completion by modified degree normalization

## Abstract

For every integer \(r\ge15\), every real binary \(n\times n\) matrix with at most \(rn\) ones satisfies the sharp projective-plane determinant bound
\[
|\det A|\le\big[r(r-1)^{(r^2-r)/2}\big]^{n/(r^2-r+1)}.
\]
We prove the stronger affine all-entry-count bound with the exact same constants as Tripodo's earlier verified theorem for \(3\le r\le14\). Equality is characterized by direct sums of incidence matrices of projective planes of order \(r-1\). The proof is analytic, with no density-specific certificates, no cofactor peeling, and no restriction on individual row or column degrees. Its new normalization replaces every positive degree \(d\) by \(D(d)=\max\{d,(d+r-1)/2\}\). Using the normalized Gram log majorant of Tripodo, we retain the exact two-degree correction rather than discard it, and prove the aggregate deficit is nonnegative by decomposing its edge contributions into a strictly positive scalar degree penalty and a nonnegative two-degree difference. The scalar penalty is strictly convex above \(r-1\) and strictly decreasing below \(r-1\). This gives a full affirmative answer to the all-\(r\ge15\) question MI-37 recorded in the December 2026 numerical-linear-algebra registry, and extends to every integer density \(r\ge3\) when combined with the original Tripodo result. We credit the original Bruhn–Rautenbach conjecture and Tripodo's proof; the latter also explicitly reports a separate density-16 result with a different technical companion.

## 1. Historical problem and statement

For integer \(r\ge3\), denote

\[
 t=r-1,\quad R=r^2,\quad v=R-t=r^2-r+1,\qquad
 D_r=r\,t^{(v-1)/2},\quad \ell_r=\frac{\log D_r}{v}.
\tag{1}
\]

An incidence matrix B of a projective plane of order \(t\), if it exists, has order \(v\), every line degree r, and \(BB^T=tI+{\bf1}{\bf1}^T\). Its determinant magnitude is \(D_r\). Direct sums of such matrices show that the claimed exponent cannot be improved at densities admitting planes.

The original problem at density 3 arose from Bruhn–Rautenbach (2018) and was recorded as Conjecture 1 in Araujo–Balogh–Wang (2022). John Tripodo's actual December 2026 manuscript [1], Thm1 and Cor2, reports the full projective-plane bound for \(3\le r\le14\), with a machine-checked proof (Appendix B). Remark7 explains that its numerical two-variable tangent certificate fails at \((d,c)=(3,3)\) for densities 15 and 16, and its cofactor peeling of degree-three lines is not available there. Section 8 explicitly notes a separate proof at density 16, with additional spectral terms and resource allocation; it is credited here and not claimed as new.

The actual current registry [2], MI-37, status open last checked December 30, 2026, asks whether for every integer \(r\ge15\), \(n\ge1\) and binary matrix with at most \(rn\) ones, one has \(|\det A|\le D_r^{n/v}\). The theorem below answers precisely that full range, as well as the affine all-count inequality. No assumption on existence of projective planes is needed for the inequality.

Define the Tripodo constants

\[
 \gamma=\frac{v/t-\log(R/t)}{v^2},\qquad
 \alpha=\frac1r-\frac1{2t}+(r-\tfrac12)\gamma,\qquad
 \ell=\ell_r .
\tag{2}
\]

They are positive: \(\gamma>0\) follows from \(\log x<x-1\) at \(x=R/t>1\), and \(1/r-1/(2t)>0\) for \(r>2\).

**Theorem 1.** For every integer \(r\ge15\), every \(n\ge0\), and every binary \(A\in\{0,1\}^{n\times n}\) with e ones,

\[
 \boxed{\quad|\det A|\le \exp\{n\ell+\alpha(e-rn)\}.\quad}
\tag{3}
\]

At positive order, equality holds if and only if, after independent row and column permutations, A is a direct sum of incidence matrices of projective planes of order \(t=r-1\). The empty matrix has determinant one and is the empty direct sum. In particular if \(e\le rn\), then

\[
 |\det A|\le D_r^{n/v},
\tag{4}
\]

with equality if and only if the same block structure holds. Equality at positive order requires \(e=rn\), divisibility \(v\mid n\), and existence of a projective plane of order t.

The proof below establishes the scalar inequalities for all real \(r\ge15\); the determinant statement uses integer r. Combining (3)–(4) with the exact previously reported Tripodo theorem in [1], Thm1/Cor2, gives the same all-count and budget inequalities for every integer \(r\ge3\), with its equality characterization. No new proof is claimed for their density range or the separate density-16 result. The analytic proof does not use either of them as a premise.

## 2. Modified normalization and the Gram logarithm

For a positive real degree d put

\[
 m(d)=\max\{d,(d+t)/2\},\qquad x(d)=1/m(d),\qquad s(d)=d/m(d).
\tag{5}
\]

Thus \(m(d)\ge d\), with equality for \(d\ge t\). The notation \(m(d)\) refers to a modified degree, not the matrix order. At the regular plane degree r we have \(m(r)=r\). This is the essential departure from Tripodo's normalization, which uses the actual degrees.

If \(n=0\) the assertion is immediate. If A is singular it is strict at positive order, since the right side is positive; hence assume A is nonsingular. Every row and column degree is then positive. Denote the actual row degrees \(d_i\), column degrees \(c_j\), and write \(m_i=m(d_i)\), \(n_j=m(c_j)\), \(x_i=m_i^{-1}\), \(y_j=n_j^{-1}\). Form

\[
 M_{ij}=A_{ij}/\sqrt{m_i n_j},\qquad G=RMM^T .
\tag{6}
\]

The usual matrix with entries \(A_{ij}/\sqrt{d_i c_j}\) is a contraction: by Cauchy–Schwarz each squared row output is at most \(\sum_j A_{ij}|z_j|^2/c_j\), and summing over rows yields \(\sum_j|z_j|^2\). Our M is obtained from that contraction by additional diagonal left and right multiplications with entries \(\sqrt{d_i/m_i}\le1\) and \(\sqrt{c_j/n_j}\le1\). Thus \(\|M\|_2\le1\). It is nonsingular because the scaling factors are positive. Consequently every eigenvalue of G belongs to \((0,R]\), and

\[
 \log|\det A|^2=\log\det G+
     \sum_i\log(m_i/r)+\sum_j\log(n_j/r).
\tag{7}
\]

We use Tripodo's exact Hermite log majorant [1, §3], with coefficients

\[
 b=1/t+2\gamma t,\qquad a=\log t-bt+\gamma t^2,\qquad h(z)=a+bz-\gamma z^2 .
\tag{8}
\]

The conditions \(h(t)=\log t,h'(t)=1/t,h(R)=\log R\) follow from (2), and for \(z>0\),

\[
 h(z)-\log z=(z-t)^2(R-z)
 \int_0^\infty\frac{du}{(u+t)^2(u+R)(u+z)} .
\tag{9}
\]

For completeness the identity follows by writing
\(\log z=\int_0^\infty[(u+1)^{-1}-(u+z)^{-1}]du\)
and applying the quadratic Hermite interpolation at nodes \(t,t,R\) to the reciprocal term. Its interpolation remainder is
\[
 (u+z)^{-1}-H_2[(u+\cdot)^{-1}](z)
       =-\frac{(z-t)^2(z-R)}{(u+t)^2(u+R)(u+z)};
\]
this can be checked by multiplying through by \(u+z\): the residual numerator is a cubic with a double root t, a root R, and value one at \(-u\). Thus the difference of the log and its Hermite interpolant has exactly the negative of the reciprocal remainder, yielding (9) in the displayed direction \(h-\log\). All integrals converge. In particular \(h(z)\ge\log z\) on \((0,R]\), with equality only for \(z=t,R\). Hence by spectral decomposition,

\[
 \log\det G\le na+b\,\operatorname{tr}G-\gamma\operatorname{tr}G^2 .
\tag{10}
\]

The traces and their local decomposition will now be evaluated using the modified, not actual, degrees.

## 3. Exact trace identity and edge decomposition

Define

\[
 u_i=x_i\sum_{j:A_{ij}=1}y_j,\qquad
 w_j=y_j\sum_{i:A_{ij}=1}x_i .
\tag{11}
\]
Then \(\operatorname{tr}G=R\sum_i u_i=R\sum_j w_j\). Moreover
\[
 \sum_i m_i u_i=\sum_j s(c_j),\qquad
 \sum_j n_j w_j=\sum_i s(d_i).
\tag{12}
\]
Indeed expanding the first sum gives \(\sum_j c_j y_j\), and similarly the second. Thus although the cancellations \(\sum_i d_i u_i=n\) in the earlier proof no longer hold, the joint row/column version (12) remains exact.

Put

\[
 Q_0=\sum_{i,j:A_{ij}=1}x_i^2 y_j^2,\qquad
 W=\sum_{\substack{i<i',\,j<j'\\ A_{ij}=A_{i'j}=A_{ij'}=A_{i'j'}=1}}
                   x_i x_{i'} y_j y_{j'} .
\tag{13}
\]

Here W counts the all-one rectangles with positive weights. Expanding \(MM^T\) and then its trace square gives the exact identity

\[
 \operatorname{tr}G^2=R^2\left(\sum_i u_i^2+
                  \sum_j w_j^2-Q_0+4W\right).
\tag{14}
\]

The repeated-row and repeated-column terms give the two sums of squares, the terms with both repeated count twice and give \(Q_0\), and the four orderings of each distinct rectangle give \(4W\). No approximation is used. The exact elementary AM–GM identity is

\[
 \frac{xy(x^2+y^2)}2-x^2y^2
                 =\frac{xy(x-y)^2}2\ge0 .
\tag{15}
\]

In particular
\[
 Q_0=\tfrac12\sum_i x_i^2u_i+\tfrac12\sum_j y_j^2w_j
       -\sum_{A_{ij}=1}\tfrac12 x_i y_j(x_i-y_j)^2.
\]
We retain the last correction in the proof, rather than drop it as a nonnegative slack.

Let

\[
 F(d,u)=\left(\frac{bR}{2}+\frac{\gamma R^2}{2m(d)^2}\right)u
               -\gamma R^2u^2+\log(m(d)/r),
\quad F_*=F(r,1/r)=br/2-\gamma(R-r/2).
\tag{16}
\]

Then (7),(10),(14),(15) give

\[
 \log|\det A|^2\le na+\sum_i F(d_i,u_i)+\sum_j F(c_j,w_j)
 -\frac{\gamma R^2}{2}\sum_{A_{ij}=1}x_i y_j(x_i-y_j)^2-4\gamma R^2 W.
\tag{17}
\]

Define for any fixed real \(\beta\) (one may set \(\beta=0\) throughout)

\[
 q(d,u)=F_*+\alpha(d-r)+\beta(m(d)u-s(d))-F(d,u).
\tag{18}
\]

Its second derivative in u is \(2\gamma R^2>0\). The purpose of writing the \(\beta\)-term is to make the exact transferred cancellation transparent: (12) shows that its joint sum over rows and columns is zero. Also \(a+2F_*=\log t+1/t-v\gamma=\log t+\log(R/t)/v=2\ell\), by (2),(8),(16). Hence (17) yields

\[
\begin{aligned}
 2\log|\det A|&\le2n\ell+2\alpha(e-rn)
       -\sum_i q(d_i,u_i)-\sum_j q(c_j,w_j)\\
 &\quad-\frac{\gamma R^2}{2}\sum_{A_{ij}=1}x_i y_j(x_i-y_j)^2-4\gamma R^2W.
\end{aligned}
\tag{19}
\]

For each degree d use the anchor

\[
 \phi_d=\frac{d}{m(d)^2}.
\tag{20}
\]

By convexity of \(q(d,\cdot)\), for every real u,
\(q(d,u)\ge q(d,\phi_d)+q_u(d,\phi_d)(u-\phi_d)\).
Since \(u_i=x_i\sum_{j:A_{ij}=1}y_j\), the row tangent distributes over its \(d_i\) edges, not over the modified degree. Writing \(d,c\) for the two endpoint actual degrees, \(x=x(d)\), \(y=x(c)\), define

\[
 g(d,c)=\frac{q(d,\phi_d)-q_u(d,\phi_d)\phi_d}{d}
                         +q_u(d,\phi_d)xy .
\tag{21}
\]
Then the sum of all vertex deficits in (19) is at least \(\sum_{A_{ij}=1}[g(d_i,c_j)+g(c_j,d_i)]\). Including the exact AMGM slack gives the edge function

\[
 T(d,c)=g(d,c)+g(c,d)+\tfrac12\gamma R^2xy(x-y)^2 .
\tag{22}
\]

We obtain the bound

\[
 2\log|\det A|\le2n\ell+2\alpha(e-rn)
                  -\sum_{A_{ij}=1}T(d_i,c_j)-4\gamma R^2 W.
\tag{23}
\]

The original Tripodo proof certifies an edge inequality by a degree-specific tangent anchor and interval arithmetic on all degree pairs, with additional cofactor peeling. The new choices (5),(20),(22) will allow a completely analytic proof of \(T(d,c)\ge0\) for all positive integer pairs.

### 3.1. Exact diagonal and difference form

For brevity write
\[
 L(d)=F_*+\alpha(d-r)-\log(m(d)/r),\qquad x=1/m(d),\quad y=1/m(c).
\]
From (16),(18), putting \(B_d=bR/2+\gamma R^2x^2/2\),
\[
 q(d,u)=L(d)-\beta s(d)+(\beta m(d)-B_d)u+\gamma R^2u^2 ,
\]
so
\[
 q(d,\phi_d)-q_u(d,\phi_d)\phi_d
       =L(d)-\beta s(d)-\gamma R^2\phi_d^2 .
\]
Substitution in (21)–(22) cancels the \(\beta\)-terms identically, since \(s(d)/d=x\) and \(m(d)xy=y\). It also combines the terms in \(xy(x^2+y^2)\) with (15), giving exactly

\[
 T(d,c)=\frac{L(d)}d+\frac{L(c)}c-bRxy
   +\gamma R^2\{2xy(\phi_d+\phi_c)-d x^4-c y^4-x^2y^2\}.
\tag{24}
\]

For the diagonal, define the scalar degree penalty

\[
 \boxed{\quad
 P(d)=L(d)-\frac{bR\,d}{2m(d)^2}
          +\frac{\gamma R^2 d(2d-1)}{2m(d)^4}.
 \quad}
\tag{25}
\]

Indeed \(T(d,d)=2P(d)/d\). To separate the two degrees completely, define \(f(x)=d x^3\) with \(x=1/m(d)\). This is well-defined because \(m(d)\) is strictly increasing for \(d>0\). Explicitly,

\[
 f(x)=
 \begin{cases}
    x^2,&0<x\le1/t,\\
    2x^2-tx^3,&1/t\le x<2/t .
 \end{cases}
\tag{26}
\]

The identity uses \(d=1/x\) in the first case and \(d=2/x-t\) in the second. In the application \(d\ge1\) but the formula holds for all positive real d.

Subtract the half-sum of the two diagonal values from (24). The \(-bRxy\) part leaves \(bR(x-y)^2/2\). The residual \(\gamma R^2\)-part is
\[
 2(y-x)[d x^3-c y^3]+\tfrac12(x^2-y^2)^2 .
\]
Thus for \(x\ne y\),

\[
 T(d,c)=\frac{P(d)}d+\frac{P(c)}c
 +(x-y)^2\left[
        \frac{bR}2+\gamma R^2\left(\frac{(x+y)^2}2
                      -2\frac{f(x)-f(y)}{x-y}\right)\right],
\tag{27}
\]
and when \(x=y\) the last term simply vanishes (equivalently use (24)). This identity is the main reduction.

The piecewise polynomial f is continuous at \(1/t\). On its first piece its derivative is \(2x\le2/t\); on its second piece the derivative is \(4x-3tx^2\), decreasing for \(x\ge1/t\), with value \(1/t\) at \(1/t\). Therefore every divided difference in (27) is at most \(2/t\), by integration on each piece. It follows that the bracket in (27) is at least \(bR/2-4\gamma R^2/t\). This is strictly positive for \(r\ge15\): from (2) we know \(\gamma<1/(tv)\), while \(b>1/t\). Hence it suffices that \(tv>8R\), which holds because
\(t\ge14\) and \(v/R=1-1/r+1/r^2\ge14/15\), giving \(tv/R>8\).
Thus

\[
                     T(d,c)\ge P(d)/d+P(c)/c .
\tag{28}
\]

The entire two-variable problem is reduced to a one-variable inequality with no need to truncate pairs at all.

## 4. Analytic positivity of the scalar penalty

Throughout this section all displayed estimates hold for every real \(r\ge15\), with \(t=r-1\), \(R=r^2\), \(v=r^2-r+1\). We prove

\[
              P(d)\ge0\quad(d>0),\qquad
              P(d)=0\ \Longleftrightarrow\ d=r .
\tag{29}
\]

### 4.1. Uniform elementary bounds

We will use

\[
          \frac{3r}{4}<\gamma R^2<2r,\qquad \gamma R<1/4 .
\tag{30}
\]

For the upper bound, \(\gamma<1/(tv)\), and \(R^2/(tv)\le2r\) since
\(2(r-1)(r^2-r+1)-r^3=r(r-2)^2-2>0\).
Consequently \(\gamma R<2/r\le2/15<1/4\).
For the lower bound note \(v/t=r+1/t>r\) and \(R/t=r+1+1/t<r+2\). We have \(\log(r+2)\le r/4\) for \(r\ge15\): it holds at 15 (for instance \(\log17<3<15/4\), as \(e^3>17\) by the positive series expansion), and \(1/(r+2)<1/4\) thereafter. Thus \(v/t-\log(R/t)>3r/4\). Multiplication by \(R^2/v^2>1\) proves (30).

### 4.2. Degrees at least \(t=r-1\)

Here \(m(d)=d\), so (25) becomes

\[
 P(d)=F_*+\alpha(d-r)-\log(d/r)-\frac{bR}{2d}
                          +\frac{\gamma R^2(2d-1)}{2d^3}.
\tag{31}
\]

Direct substitution gives \(P(r)=0\), because \(F_*=br/2-\gamma(R-r/2)\). Its derivative is

\[
 P'(d)=\alpha-\frac1d+\frac{bR}{2d^2}
                           -\frac{2\gamma R^2}{d^3}
                           +\frac{3\gamma R^2}{2d^4}.
\]
At \(d=r\), using \(b/2=1/(2t)+\gamma t\) and (2), this is exactly zero. Its second derivative satisfies

\[
 P''(d)=\frac1{d^3}
     \left(d-bR+6\gamma R^2\frac{d-1}{d^2}\right).
\tag{32}
\]

Call the parentheses \(H(d)\). For \(d\ge t\),

\[
 H'(d)=1+6\gamma R^2\frac{2-d}{d^3}
                \ge1-\frac{6\gamma R^2}{d^2}
                >1-\frac{12r}{t^2}>0 ,
\]
since \(t^2-12r=r^2-14r+1>0\) for \(r\ge15\). At the left endpoint,
\[
 \begin{aligned}
 H(t)&=-(2+1/t)+\gamma R^2
        \left(-\frac{2t}{R}+\frac{6(t-1)}{t^2}\right) \\
 &> -(2+1/t)+\tfrac34\left(4-\frac6{t^2}\right)
 =1-\frac1t-\frac{9}{2t^2}>0 .
 \end{aligned}
\tag{33}
\]
Here the expression multiplying \(\gamma R^2\), when multiplied by r, is \(-2t/r+6r(t-1)/t^2\ge4-6/t^2>0\), and (30) applies. Hence \(H(d)>0\) on the whole interval. By (32), \(P\) is strictly convex there. Since its value and derivative vanish at r, (29) holds for all \(d\ge t\), and in particular \(P(t)>0\).

### 4.3. Degrees below \(t\)

For \(0<d<t\) we have \(m(d)=(d+t)/2\). Substitution in (25) gives

\[
 P(d)=F_*+\alpha(d-r)-\log((d+t)/(2r))
                 -\frac{2bR d}{(d+t)^2}
                 +\frac{8\gamma R^2d(2d-1)}{(d+t)^4}.
\tag{34}
\]

This agrees continuously with (31) at \(d=t\). We prove \(P'(d)<0\) on \((0,t)\), which gives \(P(d)>P(t)>0\).

Set \(z=d/t\in(0,1)\). Differentiating (34), with d as variable, yields

\[
 P'(d)=\alpha-\frac1{t(1+z)}
 -\frac{2bR(1-z)}{t^2(1+z)^3}
 +\frac{8\gamma R^2}{t^3}
       \frac{4z(1-z)+(3z-1)/t}{(1+z)^5}.
\tag{35}
\]

The part of the last positive term containing \(4z(1-z)\) is dominated by the preceding negative term: their ratio in absolute value is

\[
 \frac{16\gamma R z}{bt(1+z)^2}\le\frac{4\gamma R}{bt}<1 ,
\]
using \(z/(1+z)^2\le1/4\), \(bt>1\), and (30). The remaining factor satisfies

\[
 \frac{3z-1}{(1+z)^5}\le\frac18 \qquad(0\le z\le1).
\]
Indeed its derivative is \((8-12z)/(1+z)^6\), so the maximum occurs at \(z=2/3\) with value \(243/3125<1/8\). Also \(1/[t(1+z)]\ge1/(2t)\). Therefore

\[
 P'(d)\le \alpha-\frac1{2t}+\frac{\gamma R^2}{t^4}
 =-\frac1{rt}+\gamma\left(r-\tfrac12+(r/t)^4\right)
 <0 .
\tag{36}
\]

Here is the exact last inequality. For \(r\ge15\), \((r/t)^4\le(15/14)^4<3/2\), hence the bracket is at most \(r+1\). We claim \(\gamma(r+1)<1/(rt)\). By (2), this is equivalent to
\[
 \log(R/t)>\frac vt-\frac{v^2}{rt(r+1)} .
\]
The right side is at most \(2+1/t\): indeed \(v/t=r+1/t\) and
\[
 \frac{v^2}{rt(r+1)}\ge r-2
\]
because \(v^2-(r-2)r(r^2-1)=4r^2-4r+1>0\). Finally \(\log(R/t)>\log r\ge\log15>\log12=\log3+2\log2>1+4/3>2+1/t\). The elementary bounds \(\log3>1\) and \(\log2\ge2/3\) follow from \(e<3\) and the integral or atanh series, respectively. This proves the strict last inequality in (36).

Therefore \(P(d)\) decreases strictly up to t and is positive there by Section 4.2. This completes (29) for every positive real d.

## 5. Inequality and equality characterization

By (28)–(29), all \(T(d,c)\ge0\), and \(T(d,c)>0\) unless \(d=c=r\). In the latter case (24) gives zero, since \(T(r,r)=2P(r)/r\). Every summand W is nonnegative. Thus (23) proves (3) immediately for nonsingular A. No induction on n, no cofactor peeling, and no finite degree or density certificate are needed. The singular and empty cases were disposed of in Section 2. Equation (4) follows since \(\alpha>0\).

For equality at positive order, A is nonsingular, and every edge term in (23) must vanish; hence each nonzero entry is incident to a row and column of degree r. Every row and column has a nonzero entry, so every degree is r. Consequently all modified degrees equal the actual degree r, \(M=A/r\), and \(G=AA^T\).

Equality in (23) also forces \(W=0\), since each rectangle has positive weight and \(\gamma>0\). Thus no two distinct rows share more than one column. Equality in (10) forces all eigenvalues of G to belong to \(\{t,R\}\), by (9). Write \(C=AA^T-tI\). This is a symmetric binary matrix with diagonal one: the diagonal of \(AA^T\) is r, and its off-diagonal entries count common ones, now zero or one. We have

\[
 C^2=vC,\qquad C{\bf1}=v{\bf1}.
\tag{37}
\]

The former follows spectrally and the latter from row and column degree r. Every row of C has v ones. If \(C_{ij}=1\), (37) says the two binary rows have dot product v, so they are identical; if \(C_{ij}=0\), their dot product is zero. Thus \(C_{ij}=1\) is an equivalence relation with classes of exactly v elements.

Rows in different classes of C have no common column of A, so every column of A meets only one class. Each class has rv ones and every column has r ones, whence exactly v columns meet it. Reordering independently gives square diagonal blocks B with \(BB^T=tI+J_v\), \(B{\bf1}=B^T{\bf1}=r{\bf1}\). Such B is nonsingular, and
\[
 B^TB=B^{-1}(BB^T)B=tI+B^{-1}J_v B=tI+J_v,
\]
because \(BJ_v=J_v B=rJ_v\). Therefore each pair of distinct rows, and of distinct columns, intersects exactly once: these are precisely incidence matrices of projective planes of order \(t\). Conversely each such block has determinant magnitude \(D_r\), rv ones and size v, so direct sums attain equality in (3) and (4). This argument matches the equality mechanism of Tripodo [1, §7], credited, now with the analytic proof of the global inequality. Nonexistence of a plane at a particular order does not affect the bound; it prevents the equality case.

## 6. Sources and exact scope

[1] J. Tripodo, *Projective-plane determinant bounds for sparse binary matrices*, Hexagon 2610.00457v2, December 1, 2026, actual primary PDF https://hexagonmath.org/pdf/2610.00457v2 . Thm1 and Cor2 establish the precise all-count and budget inequalities for densities 3–14, with the constants (1)–(2), equality, and reported 98-module Lean formalization in Appendix B. Lemmas3–6 give degree normalization, Hermite log majorant, trace deficit, edge tangents and cofactor peeling. Remark7, actual p.9, states that the old edge estimate fails for (3,3) at r15 and r16. Section8 explicitly distinguishes a separate density-16 technical result from the density15 and all-density questions. We import no computational certificates from the earlier work. We deliberately reuse the Hermite majorant, exact trace expansion, and general tangent idea, all credited. The new normalization (5), modified cancellation (12), tangent (20) combined with exact AMGM slack, scalar diagonal reduction (27) and uniform analytic proof (30)–(36) remove the barrier for every \(r\ge15\).

[2] *Open Problems in Numerical Linear Algebra*, MI-37, actual direct entry https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/matrix-inequalities-and-norms/MI-37/README.md , current status open, literature check December 30, 2026. Its precise question is the unrestricted total ones budget inequality (4) for every \(r\ge15\).

[3] H. Bruhn and D. Rautenbach, *Maximal determinants of combinatorial matrices*, Linear Algebra Appl. 553 (2018), 37–57, arXiv:1711.09935. Earlier sparse determinant bounds and density-three conjecture.

[4] I. Araujo, J. Balogh, and Y. Wang, *Maximum determinant and permanent of sparse 0–1 matrices*, Linear Algebra Appl. 645 (2022), 194–228, DOI 10.1016/j.laa.2022.03.020. Conjecture 1 in §6 records the Fano-plane bound; that antecedent and earlier bounds are credited.

[5] D. Scheinerman, *Maximal determinants of sparse zero-one matrices*, arXiv:1902.09644 (2019), and D. Semonsen, *An asymptotic determinant bound on 0–1 matrices with fixed row sums*, arXiv:2002.02482 (2020). Earlier sparse determinant bounds with different parameter restrictions and constants, discussed in [1].

The complete canonical own tree at 05064c80a65225e695a201fff9f56bf3ae26d3d4 was scanned by the director for Tripodo, SparseBinaryDeterminant, ProjectivePlaneDeterminant and Bregman determinant aliases, returning no matching packet. Direct current MI37 and the actual primary v2 were read, including the density-16 scope. On January 1, 2027, the live WRS index (14,045 entries) and AIRR index (5,298 entries) returned no relevant match to the Tripodo/projective-plane determinant/sparse binary determinant aliases. Current targeted searches returned the primary 2026 work but no matching all-density proof. Three independent readers (director, combinatorics, and prior-art auditor) reconstructed the entire 23,045-byte mathematical manuscript and reported no gap. The accompanying exact arithmetic stress diagnostic, `TripodoModifiedDegreeExactIdentityStress-20270101.js`, passes 648 rational identity checks; floating-point scalar checks are diagnostic only and are not premises of the analytic proof. The scope of the new proof is the general all-count bound for every integer \(r\ge15\), including all orders and all irregular degree distributions. No claim is made here about an optimal improved rate at nonexistent plane orders, an external peer review, or independent priority beyond the inspected sources.

