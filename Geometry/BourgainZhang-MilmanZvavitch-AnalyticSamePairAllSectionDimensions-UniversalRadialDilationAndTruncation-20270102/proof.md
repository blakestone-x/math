# Analytic simultaneous lower-dimensional Busemann–Petty counterexamples: every section dimension at least four, every radial truncation and dilation

January 2, 2027. Companion to the Gaussian Busemann–Petty dilation threshold theorem [MZ]. Complete mathematical proof, independently reconstructed.

## 1. Exact simultaneous strengthening

Bourgain and Zhang [BZ] established a negative answer to the classical lower-dimensional Busemann–Petty problem for \(3<k<n\), in the strong sense that the comparison of ordinary \(k\)-dimensional volumes can hold for a single pair simultaneously over the section dimensions. Generalizations to dual volumes are also classical [RZ]. These ordinary volume and dual-volume questions are not claimed new.

The preceding companion [MZ] resolves Milman's distinct Gaussian all-dilation question in the two missing dimensions five and six, with a three-ring cylinder perturbation. We strengthen that mechanism here to a single analytic pair in each ambient dimension, comparing all radial truncations and all radial dilates in **every** admissible section dimension, not just one chosen \(k\)-dimensional section or ambient codimension.

**Theorem 1.** For every integer \(n\ge5\) there exist two origin-symmetric real analytic convex bodies \(K_0,L_0\subset\mathbb R^n\), both with positive principal curvatures and both bodies of revolution about the same line, such that
\[
                             |K_0|>|L_0|                            \tag{1}
\]
and, for the **same** pair, all integers \(4\le k<n\), all \(k\)-dimensional linear subspaces \(E\) and every \(t>0\) satisfy
\[
                      |K_0\cap E\cap t B_2^n|_k
                                  \le |L_0\cap E\cap t B_2^n|_k .    \tag{2}
\]
Consequently, for every nonnegative continuous radially nonincreasing function \(w:[0,\infty)\to[0,\infty)\), every \(r>0\), and every such \(k,E\),
\[
        \int_{rK_0\cap E} w(|x|)\,dx_k
                         \le \int_{rL_0\cap E}w(|x|)\,dx_k.          \tag{3}
\]
If \(w\) is positive at all finite arguments, (3) is strict for every \(r>0,E\) and every \(k\) in this range. If \(w(0)>0\), after a sufficiently small common dilation of this pair (depending on \(w\)) its full-dimensional \(w\)-measure is strictly larger for the first body, while all section comparisons (3) for all \(r>0\) are preserved. In particular the Gaussian dilation comparison fails simultaneously in every section dimension \(4,\ldots,n-1\), even with analytic positively curved bodies of revolution and *strict* inequalities on all those Gaussian sections.

The same construction has the following angular-power consequence. With \(\rho\) denoting radial functions and \(d\sigma_E\) spherical surface measure in \(E\), for all \(4\le k<n\) and all such \(E\),
\[
 \begin{cases}
 \displaystyle\int_{S^{n-1}\cap E}\rho_{K_0}^p\,d\sigma_E
       <\int_{S^{n-1}\cap E}\rho_{L_0}^p\,d\sigma_E,&0<p\le n-1,\\[4pt]
 \displaystyle\int_{S^{n-1}\cap E}\log\rho_{K_0}\,d\sigma_E
       <\int_{S^{n-1}\cap E}\log\rho_{L_0}\,d\sigma_E,&p=0\text{ (logarithmic form)},\\[4pt]
 \displaystyle\int_{S^{n-1}\cap E}\rho_{K_0}^p\,d\sigma_E
       >\int_{S^{n-1}\cap E}\rho_{L_0}^p\,d\sigma_E,&p<0 .
 \end{cases}                                                        \tag{4}
\]
These are consequences of the exact radial sign and concavity mechanism below, not new general dual-volume classification claims. In particular the significant strengthening over [BZ] and [RZ] is the simultaneous all-truncation stochastic comparison and all-dilation radial density comparison, with the strict analytic realization.

We do not assert any obstruction in section dimensions two or three. These are different regimes of the lower-dimensional Busemann–Petty problem; existing positive results for bodies of revolution in those dimensions, e.g. Rubin [Ru], make the exclusion in our statement important. There is no claim that our pair compares every section of every dimension from one onward (dimension one would force radial pointwise containment).

## 2. One fractional hinge inequality for every section dimension

Set
\[
                         \alpha=1/\sqrt2,\qquad
                         \beta=1-1/\sqrt2.
\]
Choose a center \(t_*\in(0,1)\) and neighboring coordinates \(t_\pm=t_*\pm h\), where \(h>0\) will be chosen small. For every exponent \(q\in\{1/2\}\cup[1,\infty)\), every real \(z\) and every common shift \(a\),
\[
             (z-t_*-a)_+^q
             \le\alpha(z-t_--a)_+^q+\beta(z-t_+-a)_+^q.            \tag{5}
\]
The \(q=1/2\) assertion is exactly Lemma 3 of [MZ]; a direct short proof is as follows. Set \(y=z-t_*-a\). For \(y\le0\) it is immediate, and for \(0<y\le h\), \((y/(y+h))^{1/2}\le1/\sqrt2=\alpha\). For \(y\ge h\), divide by \(y^{1/2}\) and use concavity of \(x\mapsto\alpha\sqrt{1+x}+\beta\sqrt{1-x}\) on \([0,1]\) with its two endpoint values both one, at \(x=h/y\). For \(q\ge1\), \(t\mapsto(z-t)_+^q\) is convex and nonincreasing. Jensen at the midpoint and then \(\alpha\ge1/2\), which puts more weight on the left (larger) value, give (5).

Thus the same asymmetric weights work for the whole set of spherical latitude exponents \((k-3)/2\) for integer \(k\ge4\). No different pair or different perturbation is needed for each dimension.

## 3. A short cylinder sharp enough for the common weights

Let
\[
             t_*=\frac{1}{4n},\qquad
             b=\sqrt{\frac{t_*}{1-t_*}}=\frac1{\sqrt{4n-1}},
             \qquad C=B_2^{n-1}\times[-b,b].
\]
For \(t=v_n^2\), its radius is
\[
                   \rho_C(t)=\min\{(1-t)^{-1/2},bt^{-1/2}\}.
                                                                         \tag{6}
\]
As before it has a unique strict maximum at \(t_*\), strictly increasing on the side before it and decreasing on the cap afterwards. We use the perturbation variable \(\rho^{n-1}\) even though the eventual section dimensions vary. The full volume derivative weight is
\[
                             W_C(t)=\rho_C(t)(1-t)^{(n-3)/2}.
\]
Writing \(q_0=(n-4)/2>0\), this equals \((1-t)^{q_0}\) on the side and \(bt^{-1/2}(1-t)^{(n-3)/2}\) on the cap. At the corner write \(W_*=W_C(t_*)\). Its left and right slope magnitudes \(\ell,b_1\) are positive and given by
\[
 \begin{split}
               \ell&=\frac{n-4}{2(1-t_*)}W_*,\\
               b_1&=\left(\frac{n-3}{2(1-t_*)}+\frac1{2t_*}\right)W_*,
               \qquad
               \frac{b_1}{\ell}
                    =1+\frac1{t_*(n-4)}>5.
 \end{split}                                                         \tag{7}
\]
The ratio strictly exceeds \(\alpha/\beta=1+\sqrt2\) for every \(n\ge5\) by our choice \(t_*=1/(4n)\). Thus, for sufficiently small fixed \(h>0\) with \(0<t_-<t_*<t_+<1\),
\[
       W_C(t_*)-\alpha W_C(t_-)-\beta W_C(t_+)
                          =h(\beta b_1-\alpha\ell)+o(h)>0.           \tag{8}
\]
At the same three coordinates the middle radius is strictly bigger than both outer ones by (6).

By continuity choose \(d>0\) so the intervals \(I_-,I_*,I_+\) of width \(2d\) about these coordinates are pairwise disjoint and contained in \((0,1)\), and the following strict inequalities have uniform positive gaps:
\[
\begin{split}
 &W_C(t_*+a)-\alpha W_C(t_-+a)-\beta W_C(t_++a)>0
                         \qquad(|a|\le d),\\
 &\inf_{I_*}\rho_C>\sup_{I_-\cup I_+}\rho_C .
\end{split}                                                         \tag{9}
\]
We may also require \(\inf_{I_*}\rho_C>1\), because its center value is \((1-t_*)^{-1/2}>1=\rho_C(0)\).

For the analytic upgrade, make the baseline explicitly analytic. For any positive integer \(m\) and small positive \(\tau\), the gauge
\[
                    p_{m,\tau}(x)
                        =\big(|x'|^{2m}+b^{-2m}x_n^{2m}\big)^{1/(2m)}
                                       +\tau |x|                    \tag{10}
\]
is an even convex homogeneous norm. The first term is a norm by the triangle inequality for the Euclidean horizontal norm and the two-dimensional \(\ell_{2m}\) norm; the second is a positive multiple of the Euclidean norm. It is real analytic on \(\mathbb R^n\setminus\{0\}\) since the polynomial under its positive root is strictly positive there. On the unit sphere its curvature tensor is positive definite: the first term is a smooth convex homogeneous gauge, whose tensor is positive semidefinite, and addition of \(\tau\) makes it at least \(\tau I\). As \(m\to\infty\), \(\tau\downarrow0\), it converges uniformly on the sphere to \(\max\{|x'|,|x_n|/b\}\), the gauge of \(C\), by the inequalities
\[
 \max(|x'|,|x_n|/b)
   \le (|x'|^{2m}+b^{-2m}x_n^{2m})^{1/(2m)}
   \le 2^{1/(2m)}\max(|x'|,|x_n|/b).
\]
Hence the unit body \(L_0=\{p_{m,\tau}\le1\}\) for a sufficiently large fixed \(m\) and small fixed \(\tau>0\) retains all strict inequalities in (9). In particular its smooth real analytic positive radius \(\rho(t)\) expressed on the sphere is
\[
                \rho(t)=\left(((1-t)^m+b^{-2m}t^m)^{1/(2m)}
                                      +\tau\right)^{-1},
                                                                         \tag{11}
\]
real analytic on a neighborhood of the real interval \([0,1]\). It is invariant under horizontal rotations and vertical reflection. By the regular-level and Hessian argument of [MZ] (and since the radial derivative of a positive homogeneous gauge is nonzero), \(L_0\) has analytic boundary and positive principal curvatures.

Choose a separating radius \(A\) for the retained three intervals, also greater than \(\rho(0)\), so that
\[
       \rho(t)>A\ (t\in I_*),\qquad
       \rho(t)<A\ (t\in I_-\cup I_+),\qquad \rho(0)<A.               \tag{12}
\]
This is possible by the last observation after (9) and sufficiently accurate approximation. We will keep this \(L_0,A\) fixed. Let \(W(t)=\rho(t)(1-t)^{(n-3)/2}\); the first inequality in (9) holds for \(W\) too.

## 4. Simultaneous spherical inequalities and analytic strictification

Choose nonnegative smooth bump \(\psi\) supported inside \([-d,d]\), normalized by \(\int\psi=1\), and define the nonanalytic intermediate ring function
\[
  F(t)=2\sqrt t\,\big[\psi(t-t_*)-\alpha\psi(t-t_-)-\beta\psi(t-t_+)\big],
                                  \qquad 0\le t\le1.                \tag{13}
\]
It is smooth on the closed interval because its support is away from zero. We use \(F(v_n^2)\) for the associated spherical perturbation. Its sign matches that of \(\rho(t)-A\) wherever it is nonzero, by (12).

Let \(\mathcal R_E\) denote integration on the unit sphere of a \(k\)-plane \(E\), using its unnormalized spherical measure. For an axial function \(f(v_n^2)\), put \(z=|P_E e_n|\in[0,1]\). If \(z=0\) the integral is simply \(|S^{k-1}| f(0)\). If \(z>0\), choose in \(E\) the unit direction \(P_Ee_n/z\). The coordinate \(v_n\) of a uniformly distributed point \(v\in S\cap E\) is \(z\) times its first coordinate in an orthonormal basis beginning with this direction. The exact unnormalized latitude integral is
\[
 \begin{split}
 \mathcal R_E(f(v_n^2))
     &=2|S^{k-2}|z^{-(k-2)}
              \int_0^z f(x^2)(z^2-x^2)^{(k-3)/2}\,dx ,
                     \quad z>0 .
 \end{split}                                                        \tag{14}
\]
Here \(E\) has dimension \(k\) and its sphere dimension \(k-1\), so its one-coordinate density is proportional to \((1-y^2)^{(k-3)/2}\). The change \(x=z|y|\) produces the displayed \(z^{-(k-2)}\) factor. This is valid for every orientation of \(E\); its dependence is only through the scalar \(z\).

For \(f=F\), substitute \(t=x^2\) to cancel the \(2\sqrt t\) factors in (13). The integral in (14), apart from its positive multiplier, is exactly
\[
 \int_{-d}^d\psi(a)\big[(z^2-t_*-a)_+^q
          -\alpha(z^2-t_--a)_+^q-\beta(z^2-t_+-a)_+^q\big]\,da,
                                \qquad q=(k-3)/2.
\]
By (5) it is nonpositive whenever \(k\ge4\); for \(z=0\), \(F(0)=0\) gives the same conclusion. Thus
\[
                 \mathcal R_E(F(v_n^2))\le0
                              \quad(4\le k<n,\ E\in G_{n,k}).       \tag{15}
\]
On the other hand the full sphere integral with radius weight is
\[
 \int_{S^{n-1}} \rho(v_n^2)F(v_n^2)\,d\sigma(v)
   =2|S^{n-2}|\int_{-d}^d\psi(a)
       [W(t_*+a)-\alpha W(t_-+a)-\beta W(t_++a)]\,da>0.              \tag{16}
\]
The factor \(2\sqrt t\) again exactly cancels the change of variable \(t=x^2\), and the measure is now that of the ambient sphere with exponent \((n-3)/2\). The inequality is the retained version of (9).

We next create strict margin **uniformly over all these planes** and replace the intermediate perturbation with an analytic one, keeping the exact radial sign ordering.

By (12) and continuity of \(\rho\), choose a smooth nonnegative function \(N(t)\) on \([0,1]\) supported within a small neighborhood of \(t=0\) where \(\rho(t)<A\) with a strict gap and positive at least one throughout some smaller neighborhood \(0\le t\le\delta\). Arrange also disjoint support from the three ring intervals. Such a smooth function on the closed interval can be the restriction of an ordinary bump equal to one near zero. For every \(k,E\) above, the distribution in (14), or \(z=0\) separately, gives a uniform positive lower bound
\[
           \mathcal R_E N(v_n^2)\ge
                    |S^{k-1}|\ \mathbb P\{|W_1|^2\le\delta\}>0,     \tag{17}
\]
where \(W\) is uniform on the unit sphere of \(\mathbb R^k\). Indeed \(v_n^2=z^2W_1^2\le W_1^2\) since \(z\le1\), and \(N(v_n^2)\ge1\) on the displayed event. For fixed \(n\) there are finitely many \(k\)'s here; their minimum lower bound in (17) is a number \(c_n>0\), independent of the plane.

Put \(F_1=F-\eta N\) for some small fixed \(\eta>0\). By (15),(17),
\[
          \mathcal R_E F_1(v_n^2)\le-\eta c_n
                           \quad(4\le k<n,\ E\in G_{n,k}).           \tag{18}
\]
By (16) and boundedness, take \(\eta\) small enough so that \(\int_S\rho F_1>0\) still holds. The sign of \(F_1\) wherever nonzero still agrees with \(\rho-A\): its additional negative part is supported near \(t=0\) where \(\rho<A\), and the other supports have the gaps (12).

Now define a function on \([0,1]\) by
\[
        g(t)=
        \begin{cases}
          F_1(t)/(\rho(t)-A),&\rho(t)\ne A,\\
          0,&\rho(t)=A.
        \end{cases}
\]
It is continuous and nonnegative. At any zero of the denominator, it is identically zero in some neighborhood: all the nonzero supports of \(F_1\) have \(|\rho-A|\) uniformly bounded below by positive constants on their compact closures, so continuity of \(\rho\) separates these supports from the zero set. This justifies division and extension, including the endpoint cases.

Approximate \(g\) uniformly by a strictly positive real polynomial \(P(t)\). The Weierstrass approximation theorem gives a real polynomial within any chosen sup error \(\delta'>0\); adding \(2\delta'\) makes it strictly positive on \([0,1]\) while the total approximation error stays at most \(3\delta'\). Define the final analytic perturbation
\[
                            F_2(t)=(\rho(t)-A)P(t).                  \tag{19}
\]
It is real analytic on a neighborhood of \([0,1]\) by (11), and its sign is **exactly tied to the radius separation**:
\[
                      F_2(t)>0\ \Longleftrightarrow\ \rho(t)>A,
            \qquad    F_2(t)<0\ \Longleftrightarrow\ \rho(t)<A.
                                                                         \tag{20}
\]
Also \(F_2\) is arbitrarily uniformly close to \(F_1\), since \(\rho-A\) is bounded and continuous. Choose the approximation so close that
\[
 \begin{split}
     \mathcal R_E F_2(v_n^2)&\le-\tfrac12\eta c_n<0
                         \quad (4\le k<n,\ E\in G_{n,k}),\\
     \int_{S^{n-1}}\rho(v_n^2) F_2(v_n^2)\,d\sigma(v)&>0 .
 \end{split}                                                         \tag{21}
\]
These uniform preservation assertions follow directly: each \(|\mathcal R_E(F_2-F_1)|\le |S^{k-1}|\|F_2-F_1\|_\infty\), with a finite maximum among the allowed \(k\)'s, and the full sphere weighted error is at most \(\|F_2-F_1\|_\infty\int_S\rho\). In both cases the strict margins are fixed positive quantities. This is why no problematic approximation at a zero-margin section is needed.

## 5. One perturbation and all section exponents

For a sufficiently small \(\varepsilon>0\), define
\[
                 \rho_{K_0}(v)^{n-1}
                        =\rho(v_n^2)^{n-1}+\varepsilon F_2(v_n^2).
                                                                         \tag{22}
\]
Its radial and reciprocal gauge functions are real analytic on the sphere, since the right side stays positive. They are extendibly analytic locally away from zero under the homogeneous radial/gauge construction. For small \(\varepsilon\) the gauge converges to \(p_{m,\tau}\) in \(C^2(S^{n-1})\), retains its uniformly positive spherical tensor, and defines an origin-symmetric real analytic convex body \(K_0\) with positive principal curvatures by the same level-set Hessian argument as for \(L_0\). Both bodies are axial because all functions here depend only on \(v_n^2\). The full volume derivative at zero is
\[
                 \frac1{n-1}\int_S\rho(v_n^2)F_2(v_n^2)\,d\sigma>0
\]
exactly as in [MZ]; hence reduce \(\varepsilon>0\) further so (1) holds.

For brevity put \(B(v)=\rho(v_n^2)^{n-1}\), \(\Delta(v)=\varepsilon F_2(v_n^2)\), and \(a=A^{n-1}>0\). By (20), a positive increment occurs only at \(B>a\) (its right endpoint is also \(>a\)), and a negative increment only at \(B<a\) (its left and right endpoints \(<a\)). All endpoints are positive. As shown in [MZ], for every nondecreasing concave function \(\Theta\) on the positive half-line, and a nonnegative supergradient \(c\) at \(a\), this exact sign ordering implies
\[
                       \Theta(B+\Delta)-\Theta(B)\le c\Delta.       \tag{23}
\]
It follows by comparing each secant slopes to the supergradient at the intermediate separating level; left intervals have slope at least \(c\), right intervals at most \(c\), and the increment sign reverses the first accordingly. This is a pointwise finite-perturbation inequality, not just a linearized estimate.

Integrating (23) on any unit sphere in any \(k\)-plane, \(4\le k<n\), gives
\[
       \int_{S\cap E}[\Theta(B+\Delta)-\Theta(B)]\,d\sigma_E
            \le c\varepsilon\mathcal R_E F_2(v_n^2)\le0,             \tag{24}
\]
strictly negative whenever \(c>0\), by (21). A single comparison variable \(B=\rho^{n-1}\) is used for all these planes and all functions \(\Theta\).

For \(4\le k<n\), ball-truncated section volume is the spherical integral with
\[
                        \Theta(x)=\frac1k\min\{x^{k/(n-1)},t^k\}.
\]
It is nondecreasing concave, since its power exponent lies in \((0,1]\) and the truncation caps it at a constant; equivalently its derivative is nonincreasing, including its drop to zero at the cap. Thus (24) proves (2) simultaneously for all \(t,k,E\).

For any fixed nonincreasing continuous \(w\ge0\) and dilation \(r>0\) the radial measure of a \(k\)-section is the spherical integral with
\[
 \Theta(x)=\int_0^{r x^{1/(n-1)}}w(y)y^{k-1}\,dy,\qquad
       \Theta'(x)=\frac{r^k}{n-1}
                 x^{(k-n+1)/(n-1)}w(r x^{1/(n-1)}).
                                                                         \tag{25}
\]
This derivative is nonnegative and nonincreasing because \(k\le n-1\) and \(w\) is nonincreasing. Thus \(\Theta\) is concave and (24) proves (3). If \(w\) is positive at all finite inputs, then \(\Theta'(a)>0\), which makes the comparison strict for every \(r>0\) and every sectional plane in this range. In particular Gaussian section comparisons are strict. If \(w\) may vanish at some positive radii, the non-strict conclusion still holds. The whole proof of (25) is at positive \(x\), so no derivative at zero is required.

For sufficiently small common dilation \(s>0\), the full-dimensional mass of \(sK_0\) exceeds that of \(sL_0\), for any continuous \(w\) with \(w(0)>0\), because each rescaled mass divided by \(s^n\) tends to \(w(0)\) times its original volume and (1) is strict. The sectional comparisons for all dilations are invariant under this common rescaling, as already proved in [MZ]. This completes the theorem.

Finally (4) is another direct use of (24). For \(0<p\le n-1\), use the increasing concave power \(\Theta(x)=x^{p/(n-1)}\); its derivative at \(a>0\) is strictly positive. For the logarithmic comparison use \(\Theta(x)=(n-1)^{-1}\log x\). For \(p<0\), the function \(\Theta(x)=-x^{p/(n-1)}\) is increasing concave with strictly positive derivative at \(a\), giving the reversed sign for positive radial integrals of the negative power. These functions may be unbounded outside the range of radii under consideration, but all inputs \(B,B+\Delta\) lie within a fixed compact positive interval, so their integrals and the secant argument are legitimate. We do not need a layer-cake passage to singular negative radial moments at the origin.

### 5.1. A unique ambient Gaussian crossing

The same analytic pair has an exact qualitative description of the *ambient* Gaussian dilation comparison, even though all its sectional comparisons are strict with the opposite ordering at every dilation. Let
\[
                          P=K_0\setminus L_0,\qquad
                          N=L_0\setminus K_0.
\]
By the strict exact sign (20), every point in \(P\) has radius greater than \(A\), and every point in \(N\) has radius less than \(A\), apart from an immaterial choice of including boundary endpoints. Both sets have positive Lebesgue measure: \(\rho\) is strictly greater than \(A\) on an open middle ring and strictly smaller on open outer rings by (12), and \(P(t)>0\) in (19), so (22) changes those radii strictly. To avoid notational ambiguity, \(P(t)\) in (19) denotes the fixed positive polynomial; the set \(P\) in this subsection is its body's excess region. The strict volume inequality (1) gives \(|P|>|N|\).

For \(\lambda\ge0\) put
\[
                a(\lambda)=\int_P e^{-\lambda |x|^2}\,dx,\qquad
                b(\lambda)=\int_N e^{-\lambda |x|^2}\,dx.
\]
Both are positive and differentiable by boundedness and dominated convergence. Their ratio is strictly decreasing:
\[
 \frac{d}{d\lambda}\log\frac{a(\lambda)}{b(\lambda)}
   =-\frac{\int_P|x|^2e^{-\lambda|x|^2}\,dx}{a(\lambda)}
     +\frac{\int_N|x|^2e^{-\lambda|x|^2}\,dx}{b(\lambda)}<0,
\]
since the first weighted expectation is strictly greater than \(A^2\), and the second strictly smaller. At zero the ratio is \(|P|/|N|>1\). It tends to zero as \(\lambda\to\infty\): \(a(\lambda)\le |P|e^{-\lambda A^2}\), whereas there exists \(B<A\) with \(|N\cap B B_2^n|>0\) by countable exhaustion of the set of strictly smaller radii. Thus \(b(\lambda)\ge |N\cap B B_2^n|e^{-\lambda B^2}\). There is a unique \(\lambda_*>0\) where the ratio is one, by strict monotonicity and continuity.

The exact change of variables for the ambient Gaussian mass difference is
\[
   \gamma_n(rK_0)-\gamma_n(rL_0)
       =\frac{r^n}{(2\pi)^{n/2}}
                    [a(r^2/2)-b(r^2/2)] .
\]
Hence the ambient comparison is reversed for precisely \(0<r<r_*=\sqrt{2\lambda_*}\), is equality at \(r_*\), and has the usual ordering for \(r>r_*\). Every one of the lower-dimensional Gaussian section comparisons in (3) continues to be strict in its original direction for **all** \(r>0\), including at this crossing. The same analysis holds after any common positive scaling, with the crossing radius scaled inversely.

Also for every continuous nonnegative nondecreasing radial weight \(w(|x|)\) and every dilation \(r>0\) the ambient comparison is always in the reversed direction:
\[
             \int_{r K_0}w(|x|)\,dx
                        \ge\int_{rL_0}w(|x|)\,dx.
\]
Indeed the difference divided by \(r^n\) is the integral of \(w(r|x|)\) over \(P\) minus that over \(N\), bounded below by \(w(rA)(|P|-|N|)\). It is strictly positive whenever \(w(rA)>0\). Compactness of the bodies makes these radial integrals finite for continuous weights even when \(w\) grows at infinity. This ambient increasing-weight inequality should not be confused with the sectional decreasing-weight inequality (3); they hold simultaneously for the same pair.

## 6. Sources and precise novelty scope

[MZ] Companion *The Gaussian Busemann–Petty problem for all dilates: a three-ring perturbation in every dimension \(n\ge5\)*, January 2, 2027, immutable parent commit `8962f7149d4efea8de6a69879d49df18b7d01e71`, proof blob `941aa1371f7fed59dbd7c58e73a705e81ebdec13`, PDF blob `c961093d958e0750800a91942caa59c20565bd47`. Its exact \(n=5,6\) Milman–Zvavitch dilation result has already been independently cold reconstructed. The elementary fractional hinge inequality and radial concavity idea are derived there and explicitly reused here.

[BZ] Jean Bourgain and Gaoyong Zhang, *On a generalization of the Busemann–Petty problem*, in *Convex Geometric Analysis* (Berkeley, CA, 1996), MSRI Publications 34 (1998), 65–76, actual https://library.slmath.org/books/Book34/files/bourzhang.pdf#page=2 . Its abstract expressly establishes the negative ordinary-volume comparison for \(3<k<n\), including simultaneity over \(k\). No first simultaneous negative ordinary-volume example is claimed. [RZ] Boris Rubin and Gaoyong Zhang, *Generalizations of the Busemann–Petty problem for sections of convex bodies*, Journal of Functional Analysis 213 (2004), 473–501, DOI 10.1016/j.jfa.2003.10.008, actual https://cris.huji.ac.il/en/publications/generalizations-of-the-busemann-petty-problem-for-sections-of-con/ . They study lower-dimensional dual volumes with negative results for section dimensions at least four, and several distinctions depending on the orders of the dual volumes, including lower dimensions and bodies of revolution. Formula (4) is a direct consequence of our stronger concave radial comparison, not a first general dual-volume result. [Ru] Boris Rubin, *The lower dimensional Busemann–Petty problem for bodies with the generalized axial symmetry*, 2009, actual https://repository.lsu.edu/mathematics_pubs/1671/ . The abstract reviews the undilated problem's positive conclusion for bodies with smaller 2- or 3-dimensional sections that are bodies of revolution, and its generalized axial symmetry results. Our negative construction does not extend into that positive class.

[Z08, LZ] Artem Zvavitch 2008 Gaussian comparison with dilates, DOI 10.1016/j.aam.2007.03.003; Malak Lafi and Artem Zvavitch 2025, *Measure comparison problems for dilations of convex bodies*, Cambridge Mathematical Bulletin, actual sources and precise historical scope as documented in [MZ]. The exact hyperplane missing-dimensional theorem belongs to [MZ]. Here the new scope is the same-pair simultaneous comparison of all truncated and radial-weighted section measures for every \(4\le k<n\), with analytic boundaries and strict comparisons for positive radial densities. No first general negative projection/section comparison, no first classical lower-dimensional Busemann–Petty result, and no claim in the distinct two- or three-dimensional regimes is made. Gardner’s September 14, 2026 *Geometric Tomography* update, version 3.0, printed p. 13, Problem 8.2, reports a tentative affirmative general ordinary-volume theorem for these low section dimensions by Lin, Liu and Xiong, expressly subject to verification (actual https://faculty.gardner.wwu.edu/Update%20Version%203_0.pdf#page=13). The present result compares all truncations and dilates only for \(4\le k<n\), so it is independent of that reported low-dimensional theorem.

The analytic upgrade uses only elementary polynomial approximation and positive curvature openness; it preserves the exact sign separation by factoring the new perturbation as in (19), rather than assuming unconstrained analytic approximation preserves all infinitely many sectional inequalities. The common perturbation variable \(\rho^{n-1}\) makes every sectional radial primitive for \(k\le n-1\) concave, which accounts for the simultaneous nature of this result.


## Verification and exact prior gate

Independent cold reconstruction by the geometry, combinatorics, discovery, prior, and Director lanes verified the full same-pair construction, strict analytic upgrade, simultaneous radial and angular comparison, and unique Gaussian ambient crossing. The Director independently checked the weighted short-cylinder slope, common hinge for every section dimension, strict equator margin, positive polynomial factor preserving the exact radial sign, common concavity variable, and the separated excess and deficit radii in the Laplace ratio. Fresh direct current screening finalized at 17:50 UTC, with the native dual AIRR 5,411 and WRS 14,045 scope from 17:36, found no matching simultaneous all-section-dimension all-truncation/radial-dilation theorem or unique ambient crossing; the classical ordinary simultaneity and dual-volume prior [BZ,RZ], and hyperplane dilation question [Z08,LZ], are explicitly credited. Exact own canonical main `8962f7149d4efea8de6a69879d49df18b7d01e71`, complete untruncated Analysis 4,284, Convex-Geometry 191, Functional-Analysis 351, Geometry 7,861, Mathematical-Physics 3,771, Probability 14,438, no matching same-pair all-dimensional radial truncation result beyond the hyperplane parent [MZ]. All verification is internal mathematical checking, not external referee acceptance.
