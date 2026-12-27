# Adversarial review of the complex isometric constructions

26 December 2026. I checked odell-hilbert.md and odell-complex.md against the complex-field version of the individual-accuracy compact model, the index convention and the phase obstruction in the Odell manuscript. **Both drafts pass the mathematical checks.** The infinite-dimensional positive result uses complex linear quotient maps even though the individual lifts are nonlinear in \(x\). This distinction and the use of the open ball are essential. I give an extension of the Hilbert construction to complex \(\ell_p\) below.

## Exact Hilbert conclusion

1. For the norming vector \(t\) of \(b\) with \(b(t)=1\) and the phase \(\zeta\), \(\|x-\zeta t\|^2=\|x\|^2+1-2|b(x)|\le2g\) whenever \(g<1\). The map \(\psi\) is the metric projection to the closed disk applied to \(2z\), so is 2-Lipschitz globally.
2. In the finite discretization \(w+w(t)a\) has norm at most \((3/2)(1+\rho/4)<2\). A net vector within \(\rho/1000\) of it satisfies \(\|v-w\|<\rho\), \(|v(t)|\ge3/4-\rho/1000\), and \(\|w/w(t)+a\|\le2+\rho/4\). Subtracting \((w/w(t)+a)v(t)\) from \(v\) gives the quoted error estimate. Real separation in the finite-dimensional tangent works since for any nonzero real functional of norm one some tangent vector of norm \(\rho/4\) attains \(-\rho/4\), so one listed normalized difference has negative value. The zero-dimensional tangent has the same conclusion directly. Only the near-\(w\) part of the menu is normalized.
3. The \(\pi_m\) sum to one. Minimality gives \(\|b_{\ge N_m}\|>D_m\), including \(N_m=1\). Repetition or eventual stabilization of indices gives zero blocks. The evaluations \(u(t),z_m(t)\) are the squared block norms. The sum of \(\beta_m\) is \(U+\sum_m\|z_m\|^2=1\). The upper estimate on \(L_m\) follows by multiplying (2) by \(D_{m-1}\).
4. The two menus can be fixed independently of \(b\). For all allowed \(v_0\), \(|v_0(t)-U|\le\eta\), \(|v_0(t)|/U\le1+2\eta\). Thus \(w_m\) is inside the norm constraint and \(|w_m(t)|>3/4\). One has \(|v(t)-L_m|\le(L_m/U)\eta+\rho_m<3\eta\). For \(l>0\), \(|\phi(z)-1|\le2|z-l|/l\), proving the stated phase estimate. Also \(\|v-b\|\le D+\eta+2\cdot10^{-7}+\rho_m<3\cdot10^{-7}\). Hence \(\|v/v(t)-b\|<10^{-5}\) by division and \(|v(t)-1|\le\|v-b\|\). Conditional normalization by \(w_m(t)=v_0(t)L_m/U\) gives exactly the two terms in (3). The \(m\)-probabilities do not depend on \(v_0\). The measures have total variation one since the full labels are retained and equal labels have equal phases.
5. On the phase region the raw \(\psi\) values equal \(\phi\) for \(v,v_0\). The normalized difference \(a\) annihilates \(t\), so \(|a(x)|\le10^{-5}\sqrt{2g}\). The segment for Taylor expansion stays beyond radius \(1/2\). Real linearity of the differential suffices for vanishing of the averaged first derivative since \(\mathbb E a=0\). Differentiating \(z/|z|\) twice gives the crude bound \(6/|z|^2\). The remainder is at most \(12\cdot10^{-10}d^2\). At \(g=0\) the estimate is exact.
6. Each head family has index at most two and the total compactum at most three. For fixed \(x\), only finitely many head labels can be nonzero since the inclusive tails vanish and there are finitely many marks per head length. At a head the difference tends uniformly to zero as \(m\to\infty\). For bounded \(m\), sufficiently large \(N_m\) fails the last tail test, and bounded \(N_m\) leaves finitely many nondecreasing index lists and net vectors. This proves continuity also for \(x\) on the closed unit sphere.
7. On the actual labels the head test passes since \(d\le D/\sqrt8\). If \(i\) is the first failure, then \(d\ge(1-\kappa)D_i\) and \(D_{i-1}=D_i/\sigma\le1.01 d\). Every outcome for a given \(b\) uses the same tail-index sequence. Exactly the outcomes with \(m\ge i\) are modified. The phase factors in the measure remain unchanged and have modulus one. The \(\rho_m\) contribution is bounded by \(4\eta D_i^2\) and the scalar terms by \(8\sum_{m\ge i}|z_m(x)|\). On coordinates \(\ge N_i\), the total before the factor eight is bounded by \(\|b_{>N_{i-1}}\|\|x_{\ge N_i}\|\le\kappa D_{i-1}D_i\) using disjointness. The open integer interval \((N_{i-1},N_i)\), when nonempty, has \(b\)-norm at most \(\sqrt{D_{i-1}^2-D_i^2}=\kappa D_{i-1}\). Its \(x\)-norm is at most \(D_{i-1}+d\). Their sum is below \(6\kappa d^2\). Together with the Taylor error these bounds give at most \((4\eta(1.01)^2+48\kappa+12\cdot10^{-10})d^2<g/16\) for positive \(g\), and no failure is possible at \(g=0\).
8. The residual on the enlarged test space is a linear functional of norm at most \(2^{j-1}+\sum_{i<j}2^{j-1-i}=2^j-1\). Each earlier compact layer has finite index and is countable metric, hence its \(C(K_i)\) is finite dimensional or isomorphic to \(c_0\). The finite sum with the Hilbert part has Szlenk index at most \(\omega\). In the isomorphic model with dual \(\ell_2\oplus_2\ell_1\), complementary coordinate tails have square of the norm at most that of the whole norm minus that of the head, since \((a+b)^2\ge a^2+b^2\). A point violating the claimed radius drop has a finite head large enough to force all points in a sufficiently small weak-star neighborhood to have tail norm at most \(\epsilon/2-\eta\) for some \(\eta>0\). Also require diameter of the heads below \(2\eta\). The point is deleted. The one-accuracy lemma thus applies at every required scale. The finite product and subsequent closed subset retain finite height. Restriction to the closure of used atoms is legitimate and retains the total variation.
9. For fixed \(b,x\), the scalar \(s\) is independent of the atom in the third factor. From \(\big||a|-|b(x)|\big|\le e_j\), positivity of \(s\) implies \(g<1.201T_j\) and \(s<1\) implies \(g>0.999T_j\). This validates the looser constants and the one-transition rule, even with arbitrary choices across layers. The clipped row differs from \(\operatorname{clip}(2r_{j-1})\) by at most \(10\eta_j+2e_j=3e_j\), using the mass estimate.
10. The initial phase error gives the geometric sum \((2^j-1)g/16\). The reference scalar \(1-2^jg\) stays positive on this run. When the first \(s<1\) occurs after a full step the preceding gap is at least \((15/16)0.45\tau>0.4\tau\). At \(j=1\) use \(g\ge0.45\tau\) directly. The clipped candidate has gap at least \(0.8\tau-3e_j>0.7\tau\). A positive phase fraction separately gives a gap at least \((15/16)0.9\tau>0.7\tau\). Convexity of the disk handles the transition. During further clipping above \(3/4\) the gap grows by at least \(3/2\) since the accumulated lower bound dominates \(6e_j\). Once at most \(3/4\), two more steps put the modulus below \(1/2\) and all following bounds are \(3e_j\). For \(\|x\|<1\) the initial run and transition are uniformly bounded over \(b\) by \(g\ge1-\|x\|>0\). All late outputs at used labels tend uniformly to zero, and continuity extends this to their closures. Boundary vectors are only needed one layer at a time.
11. The one-point extension of the sum of the compact levels has at most one point at derivative \(\omega\). The operator \(A\) is complex linear and contractive since the pairing uses a complex measure acting by integration on complex functions. The residual identity gives \(AH(x)(b)=b(x)\). Pullback of the isometric evaluation copy and division by the kernel give an isometric quotient norm by open-ball scaling. Mazurkiewicz–Sierpiński and initial-segment retraction supply the isometric ambient inclusion. Infinite-dimensional sharpness follows from the finite-head argument over complex scalars as well.

## Additional negative and positive examples

1. The Minkowski unit set is closed as the sublevel of a supremum of continuous nonnegative partial sums. It is convex and circled, contains a neighborhood by geometric domination, and is bounded by the constraints on the \(y\)-components and on the two scalar coordinates. For the latter, alignment to within \(\pi/n\) yields \(|a+z_n b|\ge (|a|+|b|)(1-C/n^2)\), also when one component vanishes. If \(|a|+|b|\ge1\), subtracting \(\delta_n y_{n,z_n}\) still leaves length at least \(1-o(\log n/n)\). Its \(2n\)-th power is bounded below by \(n^{-o(1)}\), eventually at least \(n^{-1/2}\). This proves the strict cylinder condition. The bound \(\|y\|_\infty\le2\) and closedness identify the set as the closed unit ball of its equivalent gauge.
2. On the open cylinder, all late arguments have a uniform gap from modulus one in a small complex neighborhood of any fixed point of the underlying real space. For the \(y\) variables this uses the \(c_0\) condition and uniform continuity of the family of coordinate functionals. Holomorphic extension treats a scalar linear form and its conjugate as separate real-linear forms before complexifying, so there is no antiholomorphic dependence on the complexified variables. The tail is bounded by a multiple of \(\sum n r^{2n}\) with \(r<1\). Every unit point has \(F=1\) by radial continuity. The radial derivative is positive by at least one nonzero term and all derivative contributions nonnegative. The real-analytic implicit function theorem applies to \(F(x/t)=1\). Since the family of all the scalar forms separates points, strict convexity of the scalar powers makes \(F\) strictly convex on every nontrivial segment in the unit ball. The midpoint lies in the cylinder, so its strict inequality gives gauge strictly below one.
3. The proposed lifts in the \(c_0\) part have finite support and initial cost at most \(\sum_{n\ge N}n(n^{-8}+4^{-n})\). The tail \(\sum_{n>M}n(|a|+|b|)^{2n}\) tends to zero, proving metric surjectivity by open-ball scaling. For a finite-dimensional target of complex dimension \(d\), an \(n^{-2}\)-net in the dual ball has cardinal \(O_d(n^{4d})\) by real dimension \(2d\) and a volume argument. A norming vector in the dual ball is approximated there with evaluation at least \((1-1/n^2)\|x\|\) in modulus. The same strict cylinder argument and lift estimate apply with the displayed larger logarithmic coefficient, since the new power bound is \(n^{-8d-8}\). A metric quotient of a metric subquotient remains a metric subquotient by taking inverse images. The existing \(\ell_1^2\) obstruction therefore rules out the claimed analytic strictly convex example, which has index \(\omega\) by equivalence to \(c_0\).
4. In the finite-dimensional positive result, normalizing the finite net on the tangent is valid exactly as in the Hilbert proof. For \(\epsilon\le1/16\), the estimates \(\|u_v-b\|\le2\epsilon/(1-\epsilon)<3\epsilon\) and \(|b(x)|\ge3/4\) keep the segment outside radius \(1/2\). The norming-point curvature condition applied to \(\overline\zeta x\) bounds the squared displacement by \(g/c\). Exact normalization cancels the first derivative of the phase, and the constants in the Taylor estimate are uniform. The residual functions of \(x\) need not be continuous, but all belong to a fixed finite-dimensional subspace of bounded functions generated by the coordinate functionals and earlier output entries. Boundedness in that finite-dimensional space gives the finite-cell partition jointly with \(b\), without a measurability hypothesis.
5. The two branch thresholds \(9\cdot 2^{-j}/64\) and \(7\cdot 2^{-j}/64\) follow by the triangle inequality for the representative. Once in the second branch one cannot return to the first. At entry, the preceding gap is at least \((15/16)7/128>3/64\) if there was an earlier phase step, or \(7/128\) directly at the first layer. The clipped error is bounded by \(2\epsilon_j+2\cdot 2^{-j-8}<2^{-j-6}\). The resulting gap grows by at least \(3/2\) in the indicated regime. For each input of norm below one, every sufficiently late cell uses the clipped output, including entries of zero row weight, and those outputs converge uniformly to zero. Thus the lift lies in \(c_0\), and the open-ball argument is valid.

# Extension to every complex \(\ell_p\), \(1<p<\infty\)

**Theorem.** For every \(1<p<\infty\), complex \(\ell_p\) is complex linearly isometric to a subquotient of complex \(C[0,\omega^\omega]\). Its least ordinal is \(\omega^\omega\), even up to isomorphism. For every finite \(n\), complex \(\ell_p^n\) is complex linearly isometric to a subquotient of complex \(c_0\).

The main new issue is the case \(p>2\). Near a coordinate face, the norm deficit can be of order \(h^p\) rather than quadratic. A plain finite net in the dual can give a phase error too large compared with that deficit. A finite stochastic grid with exact normalization controls a weighted second moment, vanishing at every zero coordinate. All constants below in \(O_p(\cdot)\) or \(\lesssim_p\) are independent of dimensions, vectors and tolerance parameters.

### 1. A finite menu with coordinatewise bounds

Write \(q=p/(p-1)\). Pair functionals by \(b(x)=\sum_j b_j x_j\). For any \(n\ge1\) and \(0<\rho<10^{-3}\) there is a fixed finite menu in \(2B_{\ell_q^n}\) with this property. For \(\|w\|_q\le3/2\) supported through \(n\), \(t\in S_{\ell_p}\) and \(|w(t)|\ge3/4\), there is a random menu entry \(v\) satisfying
\[
 \|v-w\|_q\le \rho,\qquad
 \mathbb E\frac{v}{v(t)}=\frac{w}{w(t)},\qquad
 \mathbb E |v_j|\le C |w_j|,\qquad
 \mathbb E |v_j-w_j|^2\le C\left(\rho n^{-1/q}|w_j|+\rho^2 |w_j|^2\right).
 \tag{M}
\]
In particular \(w_j=0\) forces \(v_j=0\) surely.

To prove this put \(a=\rho/32\), \(h=a/(\sqrt2\,n^{1/q})\), and take all points of the complex rectangular grid of mesh \(h\) in the radius-two ball. Round real and imaginary coordinates of \(z\) independently to their adjacent grid values, by linear interpolation between the two choices. Denote the result by \(V(z)\). It has mean \(z\), distance at most \(a\) in \(\ell_q\) and
\[
 \mathbb E|V_j(z)|\le\sqrt2 |z_j|,
 \qquad
 \mathbb E|V_j(z)-z_j|^2\le\sqrt2 h |z_j|.
\]
Indeed a scalar grid interval does not straddle zero in its interior, so expectation preserves absolute values on it. The scalar interpolation variance is the product of the two distances to the endpoints, at most the mesh times the absolute value of the input.

Consider the nonempty compact convex real set
\[
    K=\{z:z(t)=w(t),\ |z_j-w_j|\le8a|w_j|\ \text{for all }j\}.
\]
For \(z\in K\) the rounded vectors have norms at most \(3(1+8a)/2+a<2\), are within \(13a<\rho\) of \(w\), and satisfy \(|V(z)(t)|\ge3/4-a>1/2\). Thus
\[
        F(z)=\mathbb E\left[\frac{w(t)V(z)}{V(z)(t)}\right]
\]
is continuous on \(K\), since interpolation probabilities on the finite menu are continuous. Entries with zero denominator never have positive probability on \(K\), so can be assigned arbitrary fixed output there. We have \(F(z)(t)=w(t)\) and
\[
 |F_j(z)-z_j|\le 2a\,\mathbb E |V_j(z)|
      \le 2\sqrt2 a(1+8a)|w_j|<8a|w_j|
\]
for nonzero \(w_j\), with equality to zero for zero \(w_j\). Consequently \(z\mapsto w+z-F(z)\) maps \(K\) continuously into itself. At a Brouwer fixed point \(F(z)=w\). Taking \(v=V(z)\) there proves the normalized identity and the first-moment estimate. The variance estimate follows by adding \(|z_j-w_j|^2\) to the interpolation variance, since the interpolation is unbiased. This proves (M) with absolute constants.

### 2. Two consequences of the scalar Young defect

Fix \(b\in S_{\ell_q}\), set \(t_j=|b_j|^{q-2}\overline{b_j}\) for \(b_j\ne0\) and zero otherwise. Then \(t\in S_{\ell_p}\), \(b(t)=1\). For \(\|x\|_p\le1\) put \(g=1-|b(x)|\), \(\zeta=\phi(b(x))\), using any unit phase if \(b(x)=0\). The scalar defects
\[
    d_j=|x_j|^p/p+|b_j|^q/q-\Re(\overline\zeta b_j x_j)
\]
are nonnegative, with \(\sum_j d_j\le g\). For any coordinate set \(A\),
\[
 \begin{aligned}
     g &\ge \|b_A\|_q^q/q-\|b_A\|_q\|x_A\|_p,\\
     \|x_A\|_p^p &\lesssim_p g+\|b_A\|_q^q.
 \end{aligned}                                                     \tag{Y}
\]
The second follows by absorbing the product in the full defect bound with Young's inequality, retaining \(\|x_A\|_p^p/(2p)\).

For \(1<p\le2\), set \(N_b(a)=\|a\|_q\). For \(p>2\), restrict to functionals supported on the support of \(b\) and set
\[
          N_b(a)^2=\sum_{b_j\ne0}|b_j|^{q-2}|a_j|^2 .
\]
In both cases \(N_b(b)=1\), \(|a(t)|\le N_b(a)\), and
\[
          a(t)=0\quad\Longrightarrow\quad
                    |a(x)|^2\lesssim_p g\,N_b(a)^2.                \tag{C}
\]
For the proof use
\[
 d_j\ge c_p (|x_j|+|t_j|)^{p-2}|x_j-\zeta t_j|^2 ,
\]
with value zero when both vanish. This is the real two-dimensional convexity remainder for \(|z|^p/p\) based at \(\zeta t_j\). By homogeneity normalize the sum of the lengths to one. Away from equality of the two arguments the strict convexity remainder divided by the squared distance is positive on compact sets. Near equality both arguments are close to the same nonzero point of length \(1/2\), so a uniform lower Hessian bound along their segment applies. For \(1<p<2\), Hölder and \(\||x|+|t|\|_p\le2\) now give \(\|x-\zeta t\|_p^2\lesssim_p g\), and for \(p=2\) this is immediate. For \(p>2\), the weight in the defect dominates \(|t_j|^{p-2}=|b_j|^{2-q}\) at nonzero \(b_j\). Use weighted Cauchy–Schwarz on \(a(x-\zeta t)\) to give (C). The same inequality gives \(|a(t)|\le N_b(a)\) since \(\sum_{b_j\ne0}|t_j|^2 |b_j|^{2-q}=1\).

If \(|v(t)|\ge1/2\), then
\[
             N_b\left(\frac{v}{v(t)}-b\right)\le4 N_b(v-b),       \tag{N}
\]
by the triangle inequality and the bound on \((v-b)(t)\). In the weighted case this only concerns \(v\) vanishing at zero coordinates of \(b\).

### 3. The phase menu for infinite dimension

We prove the following replacement for (1) in the Hilbert draft. There are \(\gamma_p>0,\eta_0(p)>0\) such that for every \(0<\eta\le\eta_0(p)\) there is a countable compact metric space \(L\) of index at most three, outputs \(h(x)\in B_{C(L)}\) on the closed unit ball and complex measures \(\mu_b\) of norm one satisfying
\[
   |\mu_b(L)-1|\le10\eta,\qquad
   |\mu_b(h(x))-\phi(b(x))|\le g/16\quad(g\le\gamma_p).             \tag{P}
\]

Choose \(\kappa>0\) small, \(\kappa<1/(2q)\), \(\kappa^q\le1/2\), and set
\[
 \sigma=(1-\kappa^q)^{1/q},\qquad B=(1-\sqrt\sigma)^{-1},
 \quad D_m=D\sigma^m\ (m\ge0),\quad
 \pi_m=B^{-1}\sigma^{(m-1)/2}\quad(m\ge1).
\]
Choose \(D\in(0,1)\) sufficiently small after \(\kappa\), with \(BD<10^{-3}\), \(D^q<1/10\). Set \(\gamma_p=D^q/(4q)\). In particular \(D_0=D\). The remaining choices of smallness will be clear below.

Let \(N_m\) be the least positive integer with \(\|b_{>N_m}\|_q\le D_m\), so \(\|b_{\ge N_m}\|_q>D_m\). Define
\[
 u=b_{\le N_0},\quad U=\|u\|_q^q,\quad
 z_m=b_{(N_{m-1},N_m]},\qquad
 L_m=U+\|z_m\|_q^q/\pi_m,\qquad \beta_m=\pi_m L_m .
\]
Then \(u(t)=U,\ z_m(t)=\|z_m\|_q^q,\ \sum_m\beta_m=1\), and
\[
 \frac{\|z_m\|_q}{\pi_m}\le BD\,\sigma^{(m-1)/2},\qquad
 \frac{\|z_m\|_q^q}{\pi_m^2}\le B^2D^q\sigma^{(m-1)(q-1)}.           \tag{B}
\]
In particular \(0.9<U\le L_m\le1+BD\).

Take \(v_0\) by (M) with \(w=u,n=N_0,\rho=\eta\). Independently take \(m\) with probabilities \(\beta_m\). Given \(v_0,m\), use (M) in \(n=N_m\) coordinates with
\[
   w_m=v_0+\frac{v_0(t)}{U\pi_m}z_m,\qquad
   \rho_m=\eta\pi_m D_m^q
\]
to select \(v\). We may assume \(\eta<10^{-4}\). Indeed \(w_m(t)=v_0(t)L_m/U\), \(|v_0(t)-U|\le\eta\), and (B) keeps both menus in their permitted norm and evaluation ranges. Each outcome satisfies
\[
 \|v-v_0\|_q\le2BD\,\sigma^{(m-1)/2}+\rho_m,\qquad
 \|v-b\|_q,\|v_0-b\|_q<1/100,\qquad
 |\phi(v(t))-1|\le10\eta .
\]
The last follows from \(|v(t)-L_m|\le2\eta+\rho_m\) and \(L_m>0.9\). The same algebra as in (3) of the Hilbert draft gives
\[
 \mathbb E\left[\frac{v}{v(t)}\,\middle|\,m,v_0\right]
      =\frac{U}{L_m}\frac{v_0}{v_0(t)}+\frac{z_m}{\pi_m L_m},
            \qquad \mathbb E\frac{v}{v(t)}=b .                    \tag{A}
\]
No real phase interpolation is being used in this identity. It follows from exact complex means in (M).

The key estimate is
\[
 \mathbb E\,N_b\left(\frac{v}{v(t)}-b\right)^2
              \lesssim_p \eta +D^q+B^2D^q+(BD)^2 .                \tag{E}
\]
For \(p\le2\) use (N) and the deterministic bound \(\|v-b\|_q\le \eta+D+2BD+\rho_m\). For \(p>2\), both menus vanish on zero coordinates of \(b\) by (M). For the first menu, (M) gives
\[
 \mathbb E N_b(v_0-u)^2
   \le C\left(\eta N_0^{-1/q}\sum_{j\le N_0}|b_j|^{q-1}
                       +\eta^2\sum_{j\le N_0}|b_j|^q\right)
       \le C'\eta ,
\]
using \(\sum_{j\le n}|b_j|^{q-1}\le n^{1/q}\) by Hölder. Also \(N_b(b-u)^2\le D^q\), and
\[
 N_b(w_m-v_0)^2\le4\|z_m\|_q^q/\pi_m^2\le4B^2D^q .
\]
For clarity, in the next estimates \(m\) is fixed and the expectation includes \(v_0\). The first-moment part of (M) and the disjoint supports of \(v_0,z_m\) yield \(\mathbb E|(w_m)_j|\le C|b_j|/\pi_m\). Likewise \(\mathbb E N_b(w_m)^2\le C/\pi_m^2\), using the first menu's estimate and \(\|z_m\|_q^q\le1\). Applying (M) conditionally, then averaging,
\[
 \begin{aligned}
 \mathbb E N_b(v-w_m)^2
 &\le C\left(\rho_m N_m^{-1/q}
       \sum_{\substack{j\le N_m\\ b_j\ne0}} |b_j|^{q-2}\mathbb E|(w_m)_j|
                    +\rho_m^2\mathbb E N_b(w_m)^2\right)\\
 &\le C'\left(\rho_m/\pi_m+\rho_m^2/\pi_m^2\right)\le C''\eta .
 \end{aligned}
\]
Thus the estimates hold uniformly at every \(m\), despite the arbitrarily small coordinates and potentially unbounded dimensions. The triangle inequality in the weighted norm and (N) prove (E).

Use coefficients equal to the probabilities multiplied by \(\overline{\phi(v(t))}\). For \(g\le\gamma_p\), the raw outputs \(\psi(v(x))\) agree with \(\phi(v(x))\), and the segment from \(b(x)\) to \(v(x)/v(t)\) stays at distance at least \(1/2\) from zero by the deterministic norm bound above. Apply Taylor's formula for \(\phi\) along this segment. The averaged first derivative vanishes by (A). Since \(a=v/v(t)-b\) satisfies \(a(t)=0\), (C) and (E) give
\[
 \left|\mathbb E\big[\overline{\phi(v(t))}\psi(v(x))\big]
                         -\phi(b(x))\right|
   \lesssim_p g\big(\eta+D^q+B^2D^q+(BD)^2\big).                  \tag{R}
\]

### 4. Compactification and tail costs

Use precisely the head-and-children compactum of the Hilbert draft with the menus (M) and the displayed norm bound on \(\|v-v_0\|_q\). They are finite at fixed coordinate length and tolerance. Include the entire record of \(N_0,\ldots,N_m\), and use the same measure coefficients just described. The variation is one, and the mass differs from one by at most \(10\eta\). Give the final added point value zero. Replace the head and all descendants by zero if
\[
                  \|x_{\ge N_0}\|_p\le\kappa D^{q-1}.
\]
Otherwise use \(\psi(v_0(x))\) at the head. At the child use \(\psi(v(x))\) if
\[
             \|x_{\ge N_l}\|_p>\kappa D_l^{q-1}\quad(1\le l\le m),
\]
and \(\psi(v_0(x))\) otherwise. The modified outputs are continuous by the same finite-label argument. The sup norm change at a fixed head tends uniformly to zero with \(m\), by the bound on \(\|v-v_0\|_q\). For bounded \(m\), the positive threshold at index \(m\) leaves only bounded \(N_m\) for any child differing from its head. There are only finitely many nonzero head families.

On actual labels, failure at any index \(i\ge0\) gives by (Y) on the inclusive tail and \(\|b_{\ge N_i}\|_q>D_i\),
\[
 g\ge (1/q-\kappa)\|b_{\ge N_i}\|_q^q
                         \ge D_i^q/(2q).                         \tag{F}
\]
Thus the head always passes when \(g\le\gamma_p\). If \(i\ge1\) is the first failure, then \(D_i^q\le 2qg\) and \(D_{i-1}^q\le 4qg\). Every outcome with \(m\ge i\), and no other, uses the head instead. Keeping the measure phases unchanged and using the 2-Lipschitz estimate for \(\psi\), the raw average changes by at most
\[
  \sum_{m\ge i}2\pi_m\left(2\rho_m+4|z_m(x)|/\pi_m\right)
                \le 4\eta D_i^q+8\sum_{m\ge i}|z_m(x)| .
\]
On coordinates \(\ge N_i\) the last sum before its factor eight costs at most \(\kappa D_{i-1}D_i^{q-1}\) by Hölder and disjointness. On the remaining interval \(A=(N_{i-1},N_i)\) the norm of \(b_A\) is at most \((D_{i-1}^q-D_i^q)^{1/q}=\kappa D_{i-1}\) by minimality, or zero when empty. By (Y), \(\|x_A\|_p\lesssim_p g^{1/p}\). This portion therefore costs \(\lesssim_p\kappa D_{i-1}g^{1/p}\lesssim_p\kappa g\), since \(1/p+1/q=1\). The total modification is bounded by \(C_p(\eta+\kappa)g\). This computation includes repeated block ends. At \(g=0\) no failure is possible by (F).

All implicit constants in this error and (R) depend only on \(p\). First choose \(\kappa\) so that its error is below \(g/64\), then \(D>0\) sufficiently small with \(B\) fixed so the \(D\)-terms in (R) cost less than \(g/64\), then \(\eta_0>0\) so the \(\eta\)-terms together cost less than \(g/64\). This proves (P) with room to spare, and exactness at zero deficit.

### 5. Reconstruction and finite dimensions

Use the reconstruction of the Hilbert draft with \(\tau=\gamma_p/2\), \(T_j=\tau 2^{-j}\), \(e_j=T_j/1000\) and \(\eta_j=\min(\eta_0,e_j/10)\). The phase estimate (P) is exactly its required input since \(1.3 T_j<\gamma_p\). Each successive test space \(Z\) is a finite maximum sum of \(\ell_p\) and finite-height \(C(K_i)\)'s. It has Szlenk index at most \(\omega\). Indeed an isomorphic model for \(Z\) uses the \(p\)-sum of \(\ell_p\) and a \(c_0\) space or a finite-dimensional space. In its dual with \(q\)-sum norm, complementary heads and tails have \(q\)-th powers of norms adding up to at most the \(q\)-th power of the full norm, by the corresponding scalar inequality on \(\ell_1\) lengths. As in the Hilbert case every \(\varepsilon\)-derivative loses at least \((\varepsilon/2)^q\) in the \(q\)-power of the bounding radius. All residual estimates are scalar and no other change is needed. Thus the complex linear isometry follows into a subquotient of \(C[0,\omega^\omega]\). Since complex \(\ell_p\) is infinite-dimensional reflexive, the complex finite-head obstruction at every smaller ordinal proves the least-ordinal claim.

For a fixed finite dimension we can take just one menu (M) at each desired accuracy, with \(w=b\). Then \(\mathbb E(v/v(t))=b\), the phase mass estimate holds, and
\[
             \mathbb E N_b(v/v(t)-b)^2\lesssim_p \rho
\]
by the head calculation used in (E). The same first-derivative cancellation and (C) prove the phase estimate \(\le g/16\) for \(|b(x)|\ge3/4\), once the parameter is sufficiently small. This applies also when \(p>2\). All label sets are finite. Use either the finite-cell proof of odell-complex.md or the reconstruction above, in which the successive enlarged test spaces are finite dimensional and finite dual nets suffice. The lift now belongs to the \(c_0\)-sum of finite coordinate spaces with their maximum norms, which is isometric to complex \(c_0\).

### Checks on the extension

* The finite menus use only \(n,p,\rho\). The auxiliary values \(w,t\), the Brouwer fixed points and the probabilities never occur in the topology of the labels. Conditional probabilities only need to be specified for a finite or countable set of choices at a fixed \(b\).
* For \(p>2\) the negative exponent \(q-2\) in the auxiliary norm is harmless exactly because (M) preserves zero coordinates. A deterministic nearest-net argument does not establish the weighted estimate. The first menu can produce entries large relative to very small \(b_j\). This is why the second menu's variance calculation averages over \(v_0\) and uses the first absolute moment from (M).
* The mass estimates can be made arbitrarily small independently of the fixed positive phase window. The positive real multiplier \(L_m/U\) never contributes an angle. Losing a fixed angle independent of \(\eta\) at this step would invalidate the scalar reconstruction.
* Only \(\ell_p\) with its canonical norm is addressed in this extension. Neither an arbitrary strictly convex renorming nor a general separable reflexive space is covered by the weighted defect proof.
