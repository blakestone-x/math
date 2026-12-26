# Brownian cover-return local times are cyclically stationary: proof of Pitman's Conjecture 27 by a Floquet identity

**Audit status (26 December 2026).** Three separate cold mathematical audits passed; see the three audit reports. Original frozen audited source SHA256: `82f52d62be179734287e68e6f56822b56aa28707b95cb22dc97fd8c9346293b9`. This editorial status update does not alter the mathematical proofs; no external peer review or settled novelty claimed.

Candidate complete affirmative answer to Jim Pitman, *Cyclically stationary Brownian local time processes*, Probab. Theory Related Fields 106 (1996), 299–329, DOI 10.1007/s004400050066, https://link.springer.com/content/pdf/10.1007/s004400050066.pdf. The direct publicly available Berkeley technical report 425 (June 1995), https://statistics.berkeley.edu/sites/default/files/tech-reports/425.pdf, contains the same numbered Question 26, Conjecture 27, and Eqs. (84), (87), (88), pp.31–33 (printed report), and §7 Open Problems item 1. The published version pp.323–325 identifies the same open problem. Question 26 asks cyclic stationarity of the local-time field on the circle at its first return to the starting point after the cover time. Conjecture 27 explicitly asks that Eq. (88), established there for measures supported at most two points or uniform on a single subinterval, hold for **every finite positive measure**. We prove precisely that formula in full generality, and also an immediately following conjectural identity involving Eq. (84), using classical Feynman–Kac/Dirichlet ODE and Floquet tools. We credit Pitman's general integral expression (87), Bessel identities and anticipated answer, not claim a new formula independent of his prediction. The new argument evaluates his integral exactly and supplies all-measure extension. No novelty claim for the underlying ordinary differential equation method.

Prior gate, 26 December 2026: exact DOI GitHub search in blakestone-x/math before development returned zero. Direct report and published source read, as well as Evans–Pitman 1997 PTRF subsequent discussion (maintains the conjecture). Conventional searches for author/title, Conjecture 27, Question 26, first-zero-after-cover, Floquet local time and indexed aiXiv/WRS/Hexagon/AI Proof Watch terms returned the original/source works, author bibliography, 1997 follow-up and related local-time studies but no matching resolution. Comprehensive current specialist priority is provisional; no first-priority assertion or external acceptance.

## 1. Statement

Let \(W_t\) be standard real Brownian motion started at zero, and \(W_t^\circ=W_t\bmod1\) its projection onto the circle \(\mathbb T=\mathbb R/\mathbb Z\), with jointly continuous circular occupation local time \(L_t^\circ(x)=\sum_{k\in\mathbb Z}L_t(x+k)\) in the standard occupation-density normalization. Put
\[
C=\inf\{t:\max_{s\le t}W_s-\min_{s\le t}W_s=1\},\quad
T_*=\inf\{t\ge C:W_t^\circ=0\},\quad
T_\pm=\inf\{t:|W_t|=1\}.
\]
All times are almost surely finite; in particular \(C\le T_\pm\), and \(T_*\le T_\pm\) since the latter is a return after cover. For every finite nonnegative Borel measure \(m\) on the circle, define
\[
\beta(m)=\mathbb E e^{-\int_{\mathbb T}L_{T_\pm}^\circ(x)m(dx)}\in(0,1].
\]
Then the exact identity is
\[
\boxed{
\mathbb E e^{-\int_{\mathbb T}L_{T_*}^\circ(x)m(dx)}
=\frac{\beta}{1+\beta}\left(1+\frac{\beta}{\sqrt{1-\beta^2}}\operatorname{arctanh}\sqrt{1-\beta^2}\right).
}
\tag{1}
\]
At \(\beta=1\) the continuous limit on the right is 1. This is precisely source Eq. (88) for arbitrary finite positive \(m\); thus source Conjecture 27 holds, and Question 26 is affirmative. The whole random continuous field \(L_{T_*}^\circ\) is invariant in law under cyclic shifts.

In addition, writing \(\widetilde T\) for the first time the circular cover endpoint \(W_C^\circ\) is visited, the adjacent proposed identity in the paragraph after Conjecture 27 also holds for every finite nonnegative \(m\):
\[
\mathbb E e^{-\int_{\mathbb T}(L_C^\circ-L_{\widetilde T}^\circ)(x)m(dx)}
=\frac{\beta}{\sqrt{1-\beta^2}}\operatorname{arctanh}\sqrt{1-\beta^2}.
\tag{2}
\]
Again the right side is 1 at \(\beta=1\). This uses Pitman's formula (84). No nonzero-drift cover-return assertion is made; the problem in source §5 concerns standard driftless Brownian motion.

## 2. Dirichlet fundamental solution and source formula (87)

First let \(m(dx)=V(x)\,dx\) with \(V\) continuous, nonnegative and periodic of period 1, not identically zero. For \(a\le b\) write \(b_V(a,b)\) for the value at \(b\) of the solution
\[
y''(x)=2V(x)y(x),\qquad y(a)=0,\quad y'(a)=1.
\]
In this proof denote \(b(a,b)=b_V(a,b)\) and \(B(x)=b(x,x+1)>0\). By periodicity \(b(a+1,b+1)=b(a,b)\). For each \(a<b\), \(b(a,b)>0\) since the integral equation with nonnegative \(V\),
\[
y(x)=x-a+\int_a^x (x-s)2V(s)y(s)\,ds,
\]
has nonnegative successive approximations and \(y(x)\ge x-a\). Feynman–Kac on the interval \((a,b)\) gives the discounted exit probability to the right at interior \(x\) as \(b(a,x)/b(a,b)\). For the left it is \(b(x,b)/b(a,b)\): this follows by the determinant-one fundamental matrix, whose inverse's \((1,2)\)-entry is the negative of the forward entry. Equivalently \(x\mapsto b(x,b)\) solves the same ODE backwards with zero at \(b\) and derivative \(-1\). These solutions have the required boundary values; bounded-domain stopped Itô/Feynman–Kac proves uniqueness. The factors use \(2V\) because the generator is \(\frac12 d^2/dx^2\) and the local time normalization converts \(\int L_t^\circ V\,dx\) to \(\int_0^t V(W_s)\,ds\).

We translate the scalar \(\tau(m)\) from source Eqs. (29), (30), Remark 7 into this notation. In (29), the BESQ2 bridge from zero to zero has Laplace transform \(1/\tau(m)\); Remark 7 identifies that bridge with the local times of BES3 from the entrance zero until hitting 1. The BES3 process on \((0,1)\) is the Doob transform by \(h(x)=x\) of Brownian motion killed at the ends and conditioned to exit at 1. Thus for starting \(x>0\) its Laplace transform to hit 1 equals \(b(0,x)/(x\,b(0,1))\). Letting \(x\downarrow0\) gives \(1/b(0,1)\), also the entrance-zero transform (standard BES3 entrance continuity, or the bounded Feynman–Kac boundary solution for this diffusion). Consequently
\[
\tau(m)=B(0).
\]
One can independently check the translation by iterating the displayed Volterra equation at \(x=1\): the coefficients are \(2^n\) times the simplex-gap products with both endpoint gaps, exactly the series (30). No additional stochastic path decomposition beyond Pitman's own Eq. (87) is required.

For \(x\in(0,1)\), the source defines \(m_x\) as the translate by \(-x\) around the circle, \(m_{0x}\) and \(m_{x1}\) as the restrictions to the two subintervals pushed to the unit interval by linear scaling. The density of \(x\,m_{0x}\) on the unit interval is \(x^2V(xs)\); the density of \((1-x)m_{x1}\) is \((1-x)^2V(x+(1-x)s)\). Rescaling the ODE with initial derivative 1 gives exactly
\[
x\tau(xm_{0x})=b(0,x),\quad
(1-x)\tau((1-x)m_{x1})=b(x,1),\quad
\tau(m_x)=B(x).
\]
The endpoints of the integral are immaterial. In particular source Eq. (87),
\[
\mathbb E e^{-mL_{T_*}^\circ}
=\frac{1}{\tau(m)}\int_0^1
 \left[\frac{x\tau(xm_{0x})+(1-x)\tau((1-x)m_{x1})}{\tau(m_x)}\right]^2dx,
\]
is precisely
\[
F(V)=\frac1{B(0)}\int_0^1
\frac{(b(0,x)+b(x,1))^2}{B(x)^2}\,dx
=B(0)\int_0^1\frac{u(x)^2}{B(x)^2}\,dx,
\tag{3}
\]
where \(u\) is the solution of \(u''=2Vu\) on \([0,1]\) with \(u(0)=u(1)=1\), explicitly \(u(x)=(b(0,x)+b(x,1))/B(0)\). Likewise source Eq. (84) is
\[
G(V)=\mathbb E e^{-m(L_C^\circ-L_{\widetilde T}^\circ)}
=\int_0^1\frac{dx}{B(x)}.
\tag{4}
\]
These are direct rewritings of the given source expressions, with all interval scalings explicit. All quantities are positive and finite.

## 3. Elementary positive Floquet basis

The transfer matrix \(M(a,b)\) maps Cauchy data \((y(a),y'(a))^t\) to \((y(b),y'(b))^t\). It is real, has determinant 1 by zero trace of the first-order system, and composes along intervals. The monodromy \(M=M(0,1)\) has positive entries: its second column has positive first component and derivative at least 1 by the Volterra equation, and the first column (initial \(1,0\)) has positive first component and strictly positive derivative at 1 because \(V\ge0\) is not identically zero. Both diagonal entries are at least 1. Positivity of the off-diagonal entries and determinant 1 force the product of diagonal entries \(>1\), hence \(\operatorname{tr} M>2\). It has two real positive eigenvalues \(e^\kappa>1\) and \(e^{-\kappa}<1\), with \(\kappa>0\).

The larger eigenvalue has an eigenvector with both coordinates positive (directly from the quadratic formula for a positive 2 by 2 matrix), giving a solution \(\phi_+\) positive and increasing on \([0,1]\). The smaller eigenvalue has eigenvector with first coordinate positive and second negative: since \(M_{11}\ge1>e^{-\kappa}\), solve its first row. Its solution \(\phi_-\) is strictly positive on \([0,1]\), because the endpoints are positive from the eigenvector relation; its negative part, if any, contradicts integration by parts in \(y''=2Vy\) on any component of negativity with zero endpoints. More formally that integral gives \(-\int(y')^2=\int2Vy^2\), forcing a zero solution there. Thus \(y\ge0\), and an interior zero would be a minimum with derivative zero, contradicting ODE uniqueness. Periodicity of the equation and uniqueness now extend these to strictly positive real solutions on the entire real line satisfying
\[
\phi_\pm(x+1)=e^{\pm\kappa}\phi_\pm(x).
\]
Their constant Wronskian in the convention
\[
W=\phi_+'(x)\phi_-(x)-\phi_-'(x)\phi_+(x)>0
\]
is positive by the initial derivative signs and nonzero independent eigenvectors. Across every base point \(x\), the monodromy \(M(x,x+1)\) is conjugate to \(M\) by the fundamental transfer from 0 to \(x\) (periodicity). Under a translation of \(V\), its monodromy is one of these matrices, hence \(\kappa\) is independent of the choice of origin.

The elementary Wronskian representation of the Dirichlet solution,
\[
b(a,b)=\frac{\phi_+(b)\phi_-(a)-\phi_-(b)\phi_+(a)}{W},
\]
has value 0 and first derivative 1 at \(b=a\). Therefore
\[
B(x)=\frac{2\sinh\kappa}{W}\phi_+(x)\phi_-(x).
\tag{5}
\]
Put \(p_+=\phi_+(0)\), \(p_-=\phi_-(0)\), and \(a=1/(1+e^\kappa)\), \(d=e^\kappa/(1+e^\kappa)\). Then
\[
u(x)=a\,\frac{\phi_+(x)}{p_+}+d\,\frac{\phi_-(x)}{p_-},
\tag{6}
\]
because \(a+d=1\), \(ae^\kappa+de^{-\kappa}=1\), and the Dirichlet boundary problem is unique.

## 4. Three elementary integrals and exact cancellation

Differentiating the ratios and log-ratio gives
\[
\left(\frac{\phi_+}{\phi_-}\right)'=\frac W{\phi_-^2},
\quad
\left(\frac{\phi_-}{\phi_+}\right)'=-\frac W{\phi_+^2},
\quad
\left(\log\frac{\phi_+}{\phi_-}\right)'=\frac W{\phi_+\phi_-}.
\]
Integrating from 0 to 1 and using the Floquet multiplier relations,
\[
\int_0^1\phi_-^{-2}dx=\frac{p_+}{Wp_-}(e^{2\kappa}-1),\quad
\int_0^1\phi_+^{-2}dx=\frac{p_-}{Wp_+}(1-e^{-2\kappa}),\quad
\int_0^1(\phi_+\phi_-)^{-1}dx=\frac{2\kappa}{W}.
\tag{7}
\]
Substitute (5) and (6) into (3). The first factor \(B(0)\) cancels one factor \(2\sinh\kappa/W\) from the denominator and supplies \(p_+p_-\); expanding the remaining squared linear combination and using (7) cancels every \(p_\pm,W\). Exactly,
\[
\begin{aligned}
F(V)
&=\frac{a^2(e^{2\kappa}-1)+d^2(1-e^{-2\kappa})+4ad\kappa}{2\sinh\kappa}\\
&=\frac{2(e^{2\kappa}-1)+4e^\kappa\kappa}
{(1+e^\kappa)^2\,2\sinh\kappa}\\
&=\frac{1}{1+\cosh\kappa}
\left(1+\frac{\kappa}{\sinh\kappa}\right).
\end{aligned}
\tag{8}
\]
The last line uses \(e^{2\kappa}-1=2e^\kappa\sinh\kappa\) and \(2e^\kappa/(1+e^\kappa)^2=(1+\cosh\kappa)^{-1}\). Equation (4) similarly gives immediately
\[
G(V)=\frac W{2\sinh\kappa}\int_0^1\frac{dx}{\phi_+\phi_-}
=\frac{\kappa}{\sinh\kappa}.
\tag{9}
\]
Both expressions are independent of origin, and in terms of a single monodromy trace. When \(V\equiv0\), \(B(x)=1\), \(u(x)=1\), \(F=G=1\), agreeing with the continuous limit \(\kappa\downarrow0\).

## 5. Identification with Pitman's \(\beta\)

By Feynman–Kac on \((-1,1)\), the discount until \(T_\pm\) has transform at zero
\[
\beta=\frac{b(-1,0)+b(0,1)}{b(-1,1)}
=\frac{2B(0)}{b(-1,1)}.
\]
Periodicity implies \(M(-1,1)=M^2\), where \(M=M(0,1)\). With our Cauchy-data convention its \((1,2)\)-entry is \(b(-1,1)\), and the corresponding entry of \(M\) is \(B(0)\). Determinant-one Cayley–Hamilton gives \(M^2-(\operatorname{tr}M)M+I=0\). Taking the off-diagonal entry yields
\[
b(-1,1)=(\operatorname{tr}M)B(0)=2\cosh\kappa\,B(0),\qquad
\beta=\operatorname{sech}\kappa.
\tag{10}
\]
This independently recovers cyclic invariance of this \(\beta\) for continuous potentials (source Prop. 1 and Eqs. (33), (35) already establish its general invariance). Also \(\sqrt{1-\beta^2}=\tanh\kappa\), \(\operatorname{arctanh}(\tanh\kappa)=\kappa\), and \(\beta/\sqrt{1-\beta^2}=1/\sinh\kappa\). Thus (8), (9) are exactly (1), (2) for continuous densities. The derivation of (8) is the missing all-potential evaluation in source Conjecture 27.

## 6. Finite nonnegative measures, point tests, and full process stationarity

Let \(m\) be any finite nonnegative Borel measure on the compact circle, including atoms and singular continuous parts. Approximate weakly by nonnegative continuous-density measures \(m_j\), for example convolution with a nonnegative periodic smooth approximate identity. The circular local-time fields at \(C,\widetilde T,T_*,T_\pm\) are continuous almost surely: all stopping times are finite and the real Brownian path on any finite interval has bounded range, so the periodized sum of continuous real local times is locally a finite sum and is periodic. For each such sample path, integration of the continuous fields against \(m_j\) converges to the respective integral against \(m\). The exponential discounts are bounded by 1, including for the difference \(L_C^\circ-L_{\widetilde T}^\circ\ge0\). Bounded convergence gives both left-side limits and \(\beta(m_j)\to\beta(m)\). This last value is strictly positive because its exponent is finite a.s., and the scalar functions in (1), (2) are continuous on \((0,1]\) with the stated value at 1. Therefore the formulas extend to all such measures. This covers the exact source meaning of finite measures (nonnegative) and does not require solving a distributional ODE at atomic masses.

Because \(\beta\) is invariant under rotation of a continuous potential by (10), weak approximation also gives invariance for all finite measures (or use source Prop. 1). It follows from (1) that for any finite set of locations \(x_1,\ldots,x_k\), any nonnegative weights \(q_i\), and any rotation \(y\),
\[
\mathbb E e^{-\sum_i q_i L_{T_*}^\circ(x_i)}
=\mathbb E e^{-\sum_i q_i L_{T_*}^\circ(x_i+y)}.
\]
The multivariate Laplace transform uniquely identifies each nonnegative finite-dimensional vector law. Thus all finite-dimensional distributions are rotation invariant. Since continuous functions on the circle have their Borel sigma-field generated by evaluation on a fixed countable dense set (sup-norm determined there), the entire random continuous local-time field is rotation invariant as asserted. This supplies an affirmative answer to Question 26 with the exact Conjecture 27 identity, not only two-dimensional distributions or subinterval occupations. Equation (2) simultaneously proves the auxiliary all-measure identity asked immediately after Conjecture 27.

## 7. Scope

This is a direct evaluation of a prior explicit Brownian Laplace functional, not a new proof of the prior Williams decomposition or of Brownian occupation-density continuity. Standard ODE, Feynman–Kac and Floquet tools are used with hypotheses stated. No prior claim is made about the already known invariant law at \(T_\pm\), source partial cases of (88), or the stationary field \(L_C^\circ-L_{\widetilde T}^\circ\) from source (83). Only the full evaluation (8)/(1), yielding Q26 and Conj27, and the auxiliary all-measure identity are new candidate contributions. The finite-cycle occupation vector asymmetry from the related Evans–Pitman 1997 paper is a distinct matter and compatible with this continuum stationarity. No assertion for nonzero-drift cover-return Brownian motion, arbitrary diffusion coefficients, higher-dimensional Brownian motion, or other stopping times. Mathematical audit, specialist priority and external expert review pending.
