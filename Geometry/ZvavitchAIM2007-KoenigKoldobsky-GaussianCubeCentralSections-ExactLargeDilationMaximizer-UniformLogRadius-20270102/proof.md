# A uniform logarithmic radius for exact maximal Gaussian cube sections: quantitative strengthening of Eriksson's eventual-diagonal theorem

January 2, 2027. Complete quantitative proof, independently reconstructed; exact qualitative prior explicitly credited.

## 1. The historical Gaussian cube question and the new regime

Let \(B_\infty^n=[-1,1]^n\), and let \(\gamma_E\) be the standard Gaussian probability measure on a Euclidean linear subspace \(E\), with density \((2\pi)^{-\dim E/2}\exp(-|x|^2/2)\) against its intrinsic Lebesgue measure. Let \(u\in S^{n-1}\). We study
\[
                   G_{n,r}(u)=\gamma_{u^\perp}(rB_\infty^n\cap u^\perp).
                                                                         \tag{1}
\]
The extremal-normal question appears as Problem 15 of the 2007 AIM Fourier/convex geometry workshop list [AIM07], attributed to Artem Zvavitch. It also appears in the actual Zvavitch paper [Z], §3, and in the related 2013 AIM sections-of-convex-bodies list [AIM13], Problem 1.5.

A classical result of Barthe–Guédon–Mendelson–Naor [BGMN, Theorem 10] is the upper bound
\[
 G_{n,r}(u)\le
   \gamma_{n-1}\left(r\sqrt{\frac{n}{n-1}}\, B_\infty^{n-1}\right).
                                                                         \tag{2}
\]
It is not generally the exact maximum among hyperplanes at finite \(r\). Zvavitch [Z, §3, printed p. 6] observed that the main-diagonal section has inradius \(\sqrt{n/(n-1)}\), whereas Ball's Lebesgue-volume-maximizing two-coordinate section has inradius \(1\) for \(n\ge3\). The Gaussian large-deviation principle implies asymptotic sharpness of (2) and failure of the two-coordinate optimizer at sufficiently large dilations. This does not show that the full diagonal is an exact maximizer at any finite radius: neither convergence of maximizing directions nor strict optimality of the leading exponential rate proves finite-radius strict optimality.

The small-dilation maximization result of König–Koldobsky [KK] for two-coordinate directions is a distinct antecedent. The Eskenazis–Nayar–Tkocz survey [ENT, pp. 7–8] reports a precise small threshold \(t_0=1.253\ldots\) for its side-one cube normalization, and explicitly says the sharp upper bounds beyond that threshold were not known there. We do not strengthen their small-radius theorem or decide the intermediate regime. The qualitative large-radius problem has also been answered very recently: Eriksson [E], Theorem 1.5(iii) and §7.3, proves an eventual exact unique signed main-diagonal maximizer for each fixed dimension \(n\ge3\), with a threshold depending on \(n\). His proof already uses leading coordinate-tail probabilities and a Hessian bound on joint tails. We explicitly credit that exact theorem and core strategy; the contribution here is the dimension-uniform quantitative threshold \(C_0\sqrt{\log(n+1)}\), a quantitative stability gap, and direct derivative estimates that give the required absolute constants. The two new quantitative ingredients are global two-tail localization instead of a single largest-tail test, and uniform semiconvexity estimates in a fixed Gaussian frame on a larger squared-coordinate simplex neighborhood.

**Theorem 1.** There exists an absolute constant \(C_0<\infty\) such that for every integer \(n\ge3\) and every real
\[
                           r\ge C_0\sqrt{\log(n+1)},                 \tag{3}
\]
the unique maximizing directions for (1), up to independent signs of coordinates, are the full main diagonal:
\[
                \max_{u\in S^{n-1}}G_{n,r}(u)
                       =G_{n,r}\big((1,\ldots,1)/\sqrt n\big),
 \qquad |u_1|=\cdots=|u_n|=1/\sqrt n
                  \quad\text{at equality}.                         \tag{4}
\]
For unit-side cubes the corresponding side-dilation parameter is twice \(r\). For \(n=2\) the full diagonal already maximizes for every \(r>0\), because the centered line section has length \(2r/\max(|v_1|,|v_2|)\) for its unit direction vector \(v\), uniquely longest at diagonal directions.

In addition to (4), one obtains an explicit coarse stability bound. With \(s_i=u_i^2\), \(\bar s=(1/n,\ldots,1/n)\), there is an absolute \(c>0\) such that, throughout (3),
\[
 G_{n,r}(\bar u)-G_{n,r}(u)
    \ \ge\ c r^3 e^{-6r^2/7}
           \min\left\{|s-\bar s|^2,\frac1{n^2}\right\},
              \qquad \bar u=(1,\ldots,1)/\sqrt n.                   \tag{5}
\]
The exponent and radius scale in these estimates are sufficient ones. We do not claim a sharp transition radius, the order-optimal dependence of that radius on dimension, or the full maximizing-normal classification for intermediate radii.

The proof is based on controlling the second variation of a Gaussian union of tail events. Its leading sum has an explicitly positive Hessian in the squared normal coordinates. Correlated intersections of two or more exceptional coordinate events have much smaller probability. Crucially, it is not enough to bound their probabilities: we bound the Hessian of a smoothed remainder uniformly in smoothing scale by Gaussian integration by parts, without differentiating a degenerate full-dimensional covariance density. The resulting second-difference inequality passes to the actual nonsmooth union probability.

## 2. Squared coordinates and a globally small remainder

By sign invariance put \(u_i=\sqrt{s_i}\), where
\[
             \mathcal D_n=\{s\in[0,1]^n:\sum_i s_i=1\}
\]
is the simplex of squared normal coordinates. Let \(X\) be a centered Gaussian vector in \(\mathbb R^n\) with covariance \(I-uu^T\), equivalently a standard Gaussian in \(u^\perp\). Define
\[
 \begin{split}
 U_r(s)&=\mathbb P\{\max_i|X_i|>r\}=1-G_{n,r}(u),\\
 S_r(s)&=\sum_i f_r(s_i),\qquad
    f_r(t)=2\overline\Phi\big(r/\sqrt{1-t}\big)\ (0\le t<1),
              \qquad f_r(1)=0.
 \end{split}                                                         \tag{6}
\]
Here \(\Phi\) is the standard one-dimensional Gaussian cdf, \(\overline\Phi=1-\Phi\), and \(\varphi(x)=(2\pi)^{-1/2}e^{-x^2/2}\). A coordinate \(X_i\) has variance \(1-s_i\); if this is zero its tail probability is exactly zero, as represented in (6). Thus \(S_r(s)=\sum_i\mathbb P\{|X_i|>r\}\).

For distinct \(i,j\), for any signs \(\sigma,\tau\in\{-1,1\}\), the scalar \(\sigma X_i+\tau X_j\) is centered Gaussian with variance at most \(2\), since the covariance \(I-uu^T\) is an orthogonal projection (operator norm at most one). The event \(\sigma X_i>r,\ \tau X_j>r\) implies \(\sigma X_i+\tau X_j>2r\). The elementary exponential Gaussian tail bound then gives
\[
          \mathbb P\{\sigma X_i>r,\ \tau X_j>r\}\le e^{-r^2};
\]
this is still true if the variance is zero, when the event is empty. Summing the four signs gives a uniform two-tail estimate on the **whole** simplex:
\[
                         \mathbb P\{|X_i|>r,\ |X_j|>r\}
                                      \le4 e^{-r^2}.                 \tag{7}
\]
The union bound and the first Bonferroni lower bound consequently yield
\[
                   S_r(s)-2n(n-1)e^{-r^2}\le U_r(s)\le S_r(s).
                                                                         \tag{8}
\]
No density for the pair, hence no inverse covariance estimate or nondegeneracy, is needed here.

Consider the closed convex permutation-invariant neighborhood
\[
          \mathcal O_n=\{s\in\mathcal D_n:s_i\ge7/(8n)\text{ for all }i\}.
                                                                         \tag{9}
\]
Its center is \(\bar s\). Every \(s\in\mathcal O_n\) has
\[
 s_i\le 1-\frac{7(n-1)}{8n}\le\frac5{12},\qquad
                    1-s_i\ge\frac7{12} \quad(n\ge3).                \tag{10}
\]
Differentiate \(f_r(t)\) for \(t<1\):
\[
 \begin{split}
 f_r'(t)&=- r\,(1-t)^{-3/2}\,\varphi\!\left(\frac r{\sqrt{1-t}}\right),\\
 f_r''(t)&=\frac{r}{2(1-t)^{5/2}}\,
        \varphi\!\left(\frac r{\sqrt{1-t}}\right)
                     \left(\frac{r^2}{1-t}-3\right).
 \end{split}                                                         \tag{11}
\]
For \(r\ge2\) this second derivative is positive for \(0\le t<1\), and \(f_r'(t)\to0\) as \(t\uparrow1\). The continuous endpoint-value extension of \(f_r\) in (6) is therefore convex on the full interval \([0,1]\) (strictly convex, though we only need convexity globally). On the neighborhood (9), (10) gives an absolute lower bound
\[
 f_r''(s_i)\ \ge\ m_r,\qquad
             m_r=c_1 r^3 e^{-6r^2/7}, \quad r\ge2,                 \tag{12}
\]
where one can take \(c_1=(8\sqrt{2\pi})^{-1}\). Indeed \(r^2/(1-s_i)-3\ge r^2-3\ge r^2/4\), \((1-s_i)^{-5/2}\ge1\), and the exponential in the density is at least \(e^{-6r^2/7}\) by (10). Thus the Hessian of \(S_r\) on every affine tangent line to the simplex in \(\mathcal O_n\) is at least \(m_r\) times the squared Euclidean speed along that line. Its directional derivative at \(\bar s\) along each such line is zero, since every one-coordinate derivative in (11) coincides there. Consequently
\[
                 S_r(s)\ge S_r(\bar s)+\tfrac12 m_r|s-\bar s|^2
                            \quad(s\in\mathcal O_n).                 \tag{13}
\]

**Localization outside \(\mathcal O_n\).** For \(s\notin\mathcal O_n\), the line segment from \(\bar s\) to \(s\) first exits the neighborhood at a point \(s_*\in\partial\mathcal O_n\) with some coordinate \(7/(8n)\). This implies
\[
                             |s_*-\bar s|\ge\frac1{8n}.              \tag{14}
\]
By convexity of \(S_r\) on the full simplex and its minimum at \(\bar s\) (equivalently Jensen for \(f_r\)), its restriction to this segment is nondecreasing away from \(\bar s\). Thus (13),(14) give, even if \(s\) has vanishing coordinates,
\[
                       S_r(s)-S_r(\bar s)\ge\frac{m_r}{128n^2}.
\]
Using (8) on both points gives
\[
              U_r(s)-U_r(\bar s)\ge
                       \frac{m_r}{128n^2}-2n(n-1)e^{-r^2}.           \tag{15}
\]
For \(r\ge C\sqrt{\log(n+1)}\), with an absolute sufficiently large \(C\), the right side is at least \(m_r/(256n^2)>0\). To see it explicitly, the ratio of the error term to \(m_r/(256n^2)\) is bounded by an absolute constant times \(n^4 r^{-3} e^{-r^2/7}\), which is smaller than one under the stated radius bound upon increasing \(C\). No comparison of separate asymptotic rates for arbitrary directions is used. This proves quantitatively that every maximizing direction of (1) must lie in (9) for (3).

It remains to prove uniqueness of the minimum of \(U_r\) **inside** (9). Pointwise closeness (8) cannot accomplish this, since the gap in (13) tends to zero quadratically at the center. We now establish a uniformly small second-variation error.

## 3. A fixed Gaussian frame and uniform differential bounds

Put \(u_0=\bar u\). On a neighborhood of \(\mathcal O_n\) in the affine hyperplane \(\sum_i s_i=1\) where all coordinates are positive, define \(u(s)=(\sqrt{s_1},\ldots,\sqrt{s_n})\), a unit vector, and the orthogonal transformation
\[
 R(s)=2w(s)w(s)^T-I,\qquad
               w(s)=\frac{u(s)+u_0}{|u(s)+u_0|}.                     \tag{16}
\]
This symmetric orthogonal reflection satisfies \(R(s)u_0=u(s)\), since \(2(w\cdot u_0)w=u+u_0\). Its restriction maps \(E_0=u_0^\perp\) isometrically to \(u(s)^\perp\). We use a **fixed** standard Gaussian \(Y\in E_0\) and represent \(X(s)=R(s)Y\). Write
\[
                  X_i(s)=\ell_i(s)\cdot Y,\qquad
                 \ell_i(s)=P_{E_0}R(s)^T e_i\in E_0.               \tag{17}
\]
The \(n\) coefficients span a tight frame in \(E_0\): the covariance of the \(X_i(s)\)'s is \(I-u(s)u(s)^T\).

We require bounds along arbitrary affine unit-speed directions \(a=(a_i)\) in the parameter simplex, \(\sum_i a_i=0,\ |a|=1\). Primes in the next sections mean differentiation along \(s+ta\) at \(t=0\). Uniformly for \(s\in\mathcal O_n\),
\[
                             |u'|\le C\sqrt n,\qquad
                             |u''|\le C n^{3/2}.                    \tag{18}
\]
Indeed \(u_i'=a_i/(2\sqrt{s_i})\), \(u_i''=-a_i^2/(4s_i^{3/2})\), and \(s_i\ge7/(8n)\), \(\sum_i a_i^2=1\), \(\sum_i a_i^4\le1\). Since \(u(s)\cdot u_0>0\) on this neighborhood, \(|u+u_0|\ge\sqrt2\), and the first and second derivatives of the normalization \(x\mapsto x/|x|\) have bounded operator norms at such \(x\). For completeness the first derivative is \(|x|^{-1}v-|x|^{-3}x(x\cdot v)\), and the second consists of terms bounded in norm by \(C|x|^{-2}|v||z|\); these bounds follow directly by product differentiation. Thus
\[
                 |w'|\le C\sqrt n,\qquad |w''|\le C n^{3/2}.
\]
Differentiating \(2ww^T-I\) gives bounds \(C\sqrt n\) and \(C n^{3/2}\) on its first and second operator-norm derivatives. Equations (17) therefore imply
\[
 |\ell_i|\le1,\qquad
 |\ell_i'|\le C\sqrt n,\qquad |\ell_i''|\le C n^{3/2}.
                                                                         \tag{19}
\]
All constants denoted \(C\) here and below are absolute and may increase from occurrence to occurrence.

Also \( |\ell_i|^2=1-s_i\ge7/12\) by (10). Define the vector
\[
                              d_i=\frac{\ell_i}{|\ell_i|^2}\in E_0,
                                   \quad |d_i|\le\sqrt{12/7}<2.       \tag{20}
\]
When differentiating in \(Y\) at fixed \(s\), it satisfies \(D_{d_i}X_i=1\), \(|D_{d_i}X_j|\le2\), and \(|D_{d_i}X_i'|=|\ell_i'\cdot d_i|\le C\sqrt n\). This will allow integration by parts once to remove the apparent second derivative of a thin transition shell.

Finally, for distinct \(i,j\) the pair covariance is the matrix
\[
    B_{ij}=
      \begin{pmatrix}
      1-s_i&-\sqrt{s_i s_j}\\
      -\sqrt{s_i s_j}&1-s_j
      \end{pmatrix},\quad
      \det B_{ij}=1-s_i-s_j
               \ge\frac{7(n-2)}{8n}\ge\frac7{24}.                    \tag{21}
\]
Its eigenvalues are 1 and \(1-s_i-s_j\), both at most one and the latter bounded below as displayed. In particular every pair, unlike the entire \(n\)-tuple, has uniformly nonsingular covariance throughout this neighborhood. Our estimates never require an inverse of the full covariance matrix.

## 4. Shell and tail integral bounds without inverse full covariance

Fix a smooth nondecreasing \(b:\mathbb R\to[0,1]\) with \(b(t)=0\) for \(t\le0\), \(b(t)=1\) for \(t\ge1\), and a bounded derivative (one may use a standard smooth bump integrated and normalized on \((0,1)\)). For \(0<\eta\le1\) let
\[
                   F_\eta(x)= b\!\left(\frac{x-r}{\eta}\right)
                          + b\!\left(\frac{-x-r}{\eta}\right).
                                                                         \tag{22}
\]
For \(r\ge2\) the two transitions and positive regions are disjoint, so \(0\le F_\eta\le1\). It vanishes on \(|x|\le r\), equals 1 on \(|x|\ge r+\eta\), and \(F_\eta'(x)\) is bounded by \(C/\eta\) and supported in shells \(r\le|x|\le r+\eta\). Values for fixed \(x\) converge pointwise to \(1_{\{|x|>r\}}\) as \(\eta\downarrow0\), including \(x=\pm r\). We may also use the larger shell \(r-\eta\le|x|\le r+\eta\) for bounds, and the tail set \(|x|\ge r-\eta\).

For any \(s\in\mathcal O_n\), \(i\ne j\), equations (19)–(21) imply the uniform estimates
\[
 \begin{split}
 \mathbb E\!\left[(1+|Y|^3)|F_\eta'(X_i)|F_\eta(X_j)\right]
                                  &\le B_{n,r},\\
 \mathbb E\!\left[(1+|Y|^3)|F_\eta'(X_i)F_\eta'(X_j)|\right]
                                  &\le B_{n,r},
 \qquad
 B_{n,r}= C\big(n^{3/2}+(r+1)^3\big)e^{-(r-1)^2}.                  \end{split} \tag{23}
\]
Here is a complete derivation. Conditional on the pair \((X_i,X_j)=(x,y)\), the fixed-space Gaussian \(Y\) is the sum of its conditional mean \(L^T(LL^T)^{-1}(x,y)^T\), where the two-row matrix \(L\) has rows \(\ell_i,\ell_j\) in an orthonormal basis of \(E_0\), and a centered independent residual with covariance \(I-L^T(LL^T)^{-1}L\), an orthogonal projection of rank at most \(n-1\). This conditioning formula follows by orthogonally splitting \(E_0\) into the span of \(\ell_i,\ell_j\) and its orthogonal complement; the former is determined by the pair and the latter independent. By (21) the conditional mean norm is at most \(C\sqrt{x^2+y^2}\), since the least singular value of \(L\) is at least \(\sqrt{7/24}\). The third moment of the residual norm is at most \(Cn^{3/2}\): e.g., by Cauchy–Schwarz \(\mathbb E|Z|^3\le (\mathbb E|Z|^2\,\mathbb E|Z|^4)^{1/2}\) and the standard Gaussian moments for a rank-\(d\) projection are \(d\) and \(d(d+2)\). The conditional expectation of \(1+|Y|^3\) is therefore at most
\[
                        C(n^{3/2}+|x|^3+|y|^3).
\]
The pair density is at most \(C\exp(-(x^2+y^2)/2)\), since its determinant is bounded below by (21) and both eigenvalues at most one, so \(B_{ij}^{-1}\ge I\).

Now for the first integral in (23), \(x\) is confined to two thin intervals of total length at most \(4\eta\), with \(r-\eta\le|x|\le r+\eta\), and the absolute derivative factor is at most \(C/\eta\). The \(y\) variable is in \(|y|\ge r-\eta\). For \(A=r-\eta\ge r-1\ge1\), the elementary Gaussian tail bounds
\[
     \int_A^\infty e^{-t^2/2}\,dt\le A^{-1}e^{-A^2/2},\qquad
     \int_A^\infty t^3e^{-t^2/2}\,dt=(A^2+2)e^{-A^2/2}
\]
show that the integration in \(y\) costs at most \(C(n^{3/2}+(r+1)^3)e^{-A^2/2}\), and the shell in \(x\) supplies at most \(C\eta e^{-A^2/2}\) with its polynomial factor absorbed into the same bound (split the sum of the conditional moment terms before integration). The factor \(C/\eta\) cancels the shell length. The result is bounded by the first expression in (23). For the second integral both variables lie in shells of lengths \(O(\eta)\), each cancels its own derivative bound \(C/\eta\), and all moment and exponent estimates are the same. This proves (23). In particular the bounds are independent of \(\eta\) all the way to zero.

## 5. Uniform semiconvexity of the union remainder

Using the fixed Gaussian frame (17), set
\[
 \begin{split}
       U_{r,\eta}(s)&=\mathbb E\left[1-\prod_{i=1}^n(1-F_\eta(X_i))\right],\\
       S_{r,\eta}(s)&=\sum_i\mathbb E F_\eta(X_i),\\
       E_{r,\eta}(s)&=U_{r,\eta}(s)-S_{r,\eta}(s).
 \end{split}                                                         \tag{24}
\]
These are smooth along the affine parameter domain of positive coordinates (two derivatives would suffice). For each fixed \(\eta>0\), differentiation under the integral is justified by the uniform local bounds on the first and second derivatives of the smooth frame and of \(F_\eta\), and Gaussian polynomial integrability. The derivative bounds used in this step may depend on \(\eta\); we will remove that dependence by integration by parts.

Fix a unit-speed affine tangent direction \(a\) as in §3, and abbreviate \(F_i=F_\eta(X_i)\), \(F_i^{(1)}=F_\eta'(X_i)\), \(F_i^{(2)}=F_\eta''(X_i)\). Set
\[
                 C_i=\prod_{j\ne i}(1-F_j)-1.
\]
The inequalities \(0\le F_j\le1\) imply
\[
                        |C_i|\le\sum_{j\ne i}F_j.                    \tag{25}
\]
Differentiating (24) twice in the parameter direction \(a\) yields exactly
\[
 E_{r,\eta}''
  =\sum_i\mathbb E\big[(F_i^{(2)}(X_i')^2+F_i^{(1)}X_i'')C_i\big]
   -\sum_{i\ne j}\mathbb E\left[
       F_i^{(1)}F_j^{(1)}X_i'X_j'\prod_{h\notin\{i,j\}}(1-F_h)\right].
                                                                         \tag{26}
\]
The second sum uses ordered pairs, as required by differentiating the product. All products have magnitude at most one.

The terms involving \(F_i^{(1)}X_i''\), by (19) and (25), are bounded in absolute sum by
\[
              C n^{3/2}\sum_{i\ne j}
                      \mathbb E[(1+|Y|^3)|F_i^{(1)}|F_j]
                                \le C n^{7/2} B_{n,r}.
\]
Similarly the second sum of (26), using \(|X_i'X_j'|\le C n|Y|^2\) from (19), is at most \(C n^3 B_{n,r}\). The apparent single-shell second derivative in the remaining terms must not be bounded directly, since that would leave a factor \(\eta^{-1}\).

Instead fix \(s\) and \(i\), and use Gaussian integration by parts in the fixed space \(E_0\) and the direction \(d_i\) of (20). Since \(D_{d_i}X_i=1\),
\[
 D_{d_i}\big(F_\eta'(X_i)\big)=F_\eta''(X_i).
\]
With the Gaussian density \(\phi_{E_0}\), integration by parts on all of \(E_0\) gives
\[
 \begin{split}
  \mathbb E[F_i^{(2)}(X_i')^2 C_i]
  =-\mathbb E\Big[F_i^{(1)}
       \big\{(2X_i'D_{d_i}X_i'-(X_i')^2\,d_i\cdot Y)C_i
                       +(X_i')^2 D_{d_i} C_i\big\}\Big].
 \end{split}                                                         \tag{27}
\]
The integration is legitimate for fixed \(\eta>0\) since all functions are smooth in \(Y\), their relevant derivatives have at most polynomial growth there (with finite constants depending on \(\eta\)), and the Gaussian density gives vanishing boundary terms by standard smooth cutoff approximation or one-dimensional Fubini along \(d_i\). Equation (27) differentiates in **Gaussian-space coordinates only**, keeping all frame coefficients frozen; the parameter derivative \(X_i'\) is just a linear function of \(Y\) at that fixed \(s\).

The bounds (19),(20) give
\[
    |2X_i'D_{d_i}X_i'-(X_i')^2(d_i\cdot Y)|
                      \le C n(1+|Y|^3),\qquad
                            |X_i'|^2\le Cn|Y|^2.
\]
The derivative of the remaining product satisfies
\[
      |D_{d_i}C_i|
         =\left|-\sum_{j\ne i}F_j^{(1)}(\ell_j\cdot d_i)
                           \prod_{h\notin\{i,j\}}(1-F_h)\right|
                          \le2\sum_{j\ne i}|F_j^{(1)}|.
\]
Combining with (25), each term on the right of (27) is bounded by a sum of the thin-shell–tail or two-shell integrals in (23), times \(Cn\). Summing over \(i\) gives \(Cn^3 B_{n,r}\).

Putting all three bounds together, we have proved the uniform directional-Hessian estimate
\[
     |E_{r,\eta}''(s)|\le C n^{7/2}
                       \big(n^{3/2}+(r+1)^3\big)e^{-(r-1)^2}
                 \le D_{n,r}:=C n^5(r+1)^3 e^{-(r-1)^2}
                   \quad(s\in\mathcal O_n,\ |a|=1),                \tag{28}
\]
with an absolute \(C\) and no dependence on \(0<\eta\le1\). At boundary points of \(\mathcal O_n\) the frame and integrands extend to a neighborhood in the positive-coordinate affine simplex, so the derivative computations are justified there too. The inequalities are needed only along lines in this closed convex neighborhood.

In particular the restriction
\[
                     E_{r,\eta}(s)+\frac{D_{n,r}}2 |s|^2
\]
is convex on \(\mathcal O_n\): its second derivative along every affine parameter line is nonnegative, by (28) and scaling the unit-speed direction if needed. By (22), bounded convergence in (24) gives a pointwise limit for every \(s\),
\[
                     E_{r,\eta}(s)\longrightarrow U_r(s)-S_r(s).
\]
The convexity inequality survives pointwise convergence. Hence the exact union remainder, without any differentiability assertion at hyperplane-vertex transitions, satisfies
\[
                         U_r(s)-S_r(s)+\frac{D_{n,r}}2|s|^2
                              \quad\text{convex on }\mathcal O_n.    \tag{29}
\]
This is the required rigorous semiconvexity. In particular we have not assumed that the joint covariance of all \(n\) coordinates is nonsingular or that the actual union probability has two continuous derivatives.

## 6. Exact minimizer and stability

Compare (28) with (12):
\[
 \frac{D_{n,r}}{m_r}
       \le C n^5\left(\frac{r+1}{r}\right)^3
                         \exp(-r^2/7+2r-1).                         \tag{30}
\]
For \(r\ge28\), \(2r\le r^2/14\). The right side of (30) is then bounded by \(C' n^5 e^{-r^2/14}\), since \((r+1)/r\le3/2\) for \(r\ge2\). Therefore, by a sufficiently large **absolute** choice of \(C_0\), the radius condition (3) simultaneously implies \(r\ge28\), the global strict inequality following (15), and
\[
                                D_{n,r}\le m_r/2.
\]
For example it is enough to choose \(C_0\) large compared to \(28/\sqrt{\log4}\), \(\sqrt{14\cdot6}\), and the fixed logarithms of the absolute constants in (15),(30); none of these constants depends on \(n\). All polynomial powers of dimension in (28) were made explicit, so a universal threshold multiple of \(\sqrt{\log(n+1)}\) really suffices.

By (12), the function \(S_r(s)-\frac{m_r}{2}|s|^2\) is convex on \(\mathcal O_n\). Add this to (29) to deduce that
\[
                          U_r(s)-\frac{m_r-D_{n,r}}2 |s|^2
                            \quad\text{is convex on }\mathcal O_n.  \tag{31}
\]
This function is invariant under all permutations of the coordinates; the underlying Gaussian law (6) is transformed by a coordinate permutation when \(s\) is permuted. Average the convexity inequality over every permutation of any \(s\in\mathcal O_n\). Their average point is \(\bar s\); all their squared norms are \(|s|^2\). Equation (31) gives
\[
                    U_r(s)-U_r(\bar s)
                          \ge\frac{m_r-D_{n,r}}2
                                         (|s|^2-|\bar s|^2)
                          =\frac{m_r-D_{n,r}}2|s-\bar s|^2
                          \ge\frac{m_r}{4}|s-\bar s|^2.              \tag{32}
\]
We have used \(\sum_i s_i=\sum_i\bar s_i=1\), so the vector \(s-\bar s\) is orthogonal to \(\bar s\). Consequently \(\bar s\) is the unique minimizer on the whole closed neighborhood, including its boundary. The outside gap (15) is at least \(m_r/(256n^2)>0\), so it is the unique minimizer on the entire simplex. Since \(G_{n,r}=1-U_r\) and changes of coordinate signs do not change it, this proves (4). Combining (32) and the outside gap with the definition of \(m_r\) gives (5), for example with \(c=c_1/256\).

A simple additional consequence is the uniform sharp leading missing mass in this large-radius regime:
\[
  1-\max_u G_{n,r}(u)
   =2n\,\overline\Phi\!\left(r\sqrt{\frac{n}{n-1}}\right)
                         +O(n^2 e^{-r^2}),                          \tag{33}
\]
where the error in fact is nonpositive and bounded in magnitude by \(2n(n-1)e^{-r^2}\). This is just (8) evaluated at the now-proved exact maximizing diagonal, whose coordinate variances all equal \((n-1)/n\). For \(r\ge C_0\sqrt{\log(n+1)}\) with \(C_0\) increased if needed, the error is uniformly small relative to the leading term as \(r\to\infty\) along this regime, by the one-dimensional Gaussian lower tail bound \(\bar\Phi(t)\ge c t^{-1}e^{-t^2/2}\) for \(t\ge1\). The exact maximizing-direction theorem is stronger than this asymptotic statement alone.

## 7. Sources and exact scope

[AIM07] AIM workshop problem list, *Fourier analysis and convex geometry*, 2007, Problem 15, printed p. 5, actual https://aimath.org/WWN/fourierconvex/fourierconvex.pdf#page=5 . It asks for the normal maximizing the Gaussian measure of central cube sections of arbitrary dilates, and explicitly lists the upper bound (2). [AIM13] Patrick Spencer (compiler), *List of Proposed Problems for August, 2013 A.I.M. Meeting on Sections of Convex Bodies*, §1.5, printed p. 2, actual https://aimath.org/pastworkshops/sectionsconvexproblems.pdf#page=2 . Its broader cube section questions include Gaussian measures.

[Z] Artem Zvavitch, *Gaussian measure of sections of dilates and translations of convex bodies*, Advances in Applied Mathematics 41 (2008), 247–254, actual author's PDF https://www.math.kent.edu/~zvavitch/zvavitch_sections_translations_dilates.pdf#page=6, §3. We rely on the actual stated prior asymptotic sharpness observation, comparing the inradii \(1\) and \(\sqrt{n/(n-1)}\) and the exponential Gaussian large-deviation rates. It shows eventual failure of Ball's optimizer, not exact finite-large-radius optimality of the full diagonal. That inradius limit argument and (2) are expressly not claimed new by this work.

[BGMN] F. Barthe, O. Guédon, S. Mendelson, A. Naor, *A probabilistic approach to the geometry of the \(\ell_p^n\)-ball*, Annals of Probability 33 (2005), 480–513, actual Theorem 10 and preceding Gaussian cube comparison §3.3, https://projecteuclid.org/journals/annals-of-probability/volume-33/issue-2/A-probabilistic-approach-to-the-geometry-of-the-%E2%84%93pn-ball/10.1214/009117904000000874.pdf . Its upper bound (2) and minimum Gaussian cube section comparison remain distinct classical results.

[KK] Hermann König and Alexander Koldobsky, *On the maximal measure of sections of the n-cube*, in *Geometric Analysis, Mathematical Relativity, and Nonlinear Partial Differential Equations*, Contemporary Mathematics 599 (2012), 123–155; [ENT] Alexandros Eskenazis, Piotr Nayar, Tomasz Tkocz, *Extremal sections and projections of certain convex bodies: a survey*, actual https://www.math.cmu.edu/users/ttkocz/mypapers/mathematics/sec-proj-surv.pdf#page=8 , text at pp. 7–8. The survey describes the known exact small-Gaussian-dilation optimizer theorem and says sharp upper bounds beyond its stated threshold were not known there. This paper makes no new assertion about that already treated small regime.

[E] Lluis Eriksson, *Sharp Dimension-Free Upper Bounds and Phase-Transition Geometry for Gaussian Hyperplane Sections of the Cube*, December 2026 (December 14 working deposit), AIRR ARR-2026-3TSPHGNZ1V8Y7T9E, actual v1 PDF https://airr.science/papers/ARR-2026-3TSPHGNZ1V8Y7T9E/ARR-2026-3TSPHGNZ1V8Y7T9E-v1.pdf , Theorem 1.5(iii), §7.3 pp. 18–21. It proves eventual exact unique signed main-diagonal optimality for every fixed dimension, with a threshold \(b_*(n)<\infty\). The actual proof uses the same leading-union-tail/Hessian strategy. Its exclusion outside a small neighborhood uses a single-coordinate tail comparison and a dimension-dependent threshold \(r_1(n)\); its local Hessian estimates have dimension-dependent constants and the stated local sufficient radius includes \(\sqrt{5n}\). We found no \(O(\sqrt{\log(n+1)})\) uniform threshold there. The more favorable radius here comes from two-tail Bonferroni localization over the full parameter simplex and a fixed-space differentiation/one-integration-by-parts estimate on the joint-tail Hessian with explicit polynomial dimension dependence, followed by a semiconvexity limit. Thus the qualitative answer of [E] and the basic proof motif are prior, not claimed new. The quantitative strengthening (3),(5) and uniform derivative estimate (28) are the scope. Classical Gaussian conditioning, elementary Gaussian tail estimates, integration by parts and convexity are proved or recalled at the points of use. No numerical certificate, assumptions about generic normals, limit exchange into an exact optimizer, or conjectural regularity of Gaussian polyhedral section volumes is needed.


## Verification and source-screen record

Independent cold proof reconstruction by the geometry, combinatorics, discovery, prior, and Director lanes found no mathematical gap in the exact uniform theorem. The Director independently reconstructed the Bonferroni localization, marginal Hessian and uniform conditional Gaussian shell estimates, integration by parts, semiconvex limit, and strict symmetric minimization. Fresh current direct and native screening identified [E], whose actual fixed-dimension eventual result and same proof motif are expressly credited; the uniform logarithmic radius and gap are the distinct scope. Exact own canonical pin `8962f7149d4efea8de6a69879d49df18b7d01e71`, full untruncated Analysis 4,284, Convex-Geometry 191, Functional-Analysis 351, Geometry 7,861, Mathematical-Physics 3,771, Probability 14,438: no matching Gaussian cube uniform threshold proof. These are independent internal mathematical checks, not external referee acceptance.
