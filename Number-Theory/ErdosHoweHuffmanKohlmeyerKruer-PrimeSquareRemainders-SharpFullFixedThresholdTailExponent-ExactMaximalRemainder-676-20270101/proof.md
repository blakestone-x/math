# The complete fixed-threshold tail scale for Erdős's normalized prime-square remainders, including the maximal value

January 1, 2027

## Abstract

In 1979 Erdős asked about prime-square remainders and introduced \(\varepsilon_n=\min_{p\le\sqrt n}(n\bmod p^2)/p\). Howe, Huffman, Kohlmeyer and Kruer (Hexagon 2611.00750v1, November 11, 2026) established that the number of integers in \((X,2X]\) with \(\varepsilon_n\ge1\) has order \(X/\log X\), answering the original prime-square representation question negatively. We extend their method to a complete fixed-threshold scale:
\[
\#\{X<n\le2X:\varepsilon_n\ge t\}\asymp_t X(\log X)^{-t}
\qquad(0<t\le3/2).
\]
For \(t>3/2\) there are no such large integers. In particular the exact maximal value \(3/2\) is attained infinitely often, with count of order \(X/(\log X)^{3/2}\). This proves the sharp literal limsup for Erdős's printed definition. The new difficulty above \(t=1\) is that both the highest prime band's simple union estimate and a medium-prime correlation product used in the earlier proof cease to suffice. We extend the separated-frequency argument just past exponent \(1/4\), use two separated outer bands with a rigorously positive margin even at \(t=3/2\), and insert an extra intermediary scale in the correlation product. The remaining Selberg and averaged-sieve steps are adapted from the earlier work with complete parameter and residue-size checks. We claim no first solution of the \(t=1\) representation problem.

## 1. Source and statement

Write \(r_p(n)=n\bmod p^2\in\{0,\ldots,p^2-1\}\). For \(n\ge4\), define
\[
\varepsilon_n=\min_{p^2\le n} r_p(n)/p .
\]
The exact 1979 author scan, P. Erdős, *Some unconventional problems in number theory*, Acta Math. Acad. Sci. Hungar. 33 (1979), printed p. 77, Eq. (8) and the paragraph following it, https://www.renyi.hu/~p_erdos/1979-23.pdf (PDF page 7), directly states the representation question and this normalized remainder definition. The representation problem asks if \(\varepsilon_n<1\) always holds for sufficiently large \(n\) (#676). The printed further speculation of an infinite limsup cannot hold literally for the displayed definition, since prime 2 always gives \(\varepsilon_n\le3/2\) for \(n\ge4\). We do not infer an alternative unstated definition. The exact question of approaching or attaining the natural maximum is answered here.

The exact prior result is W. Howe, G. Huffman, J. Kohlmeyer and L. Kruer, *Infinitely Many Exceptions to a Prime-Square Representation Problem of Erdős*, Hexagon 2611.00750v1, November 11, 2026, https://hexagonmath.org/pdf/2611.00750v1, Theorem 1.1. Their actual full nine-page proof, Sections 2–4, was directly read. It proves the assertion for \(t=1\) by separated-prime blocks and a short averaged small-prime sieve. We credit their entire underlying architecture. The new results are the all-threshold exponent, including the exact maximal-atom endpoint; the new proof changes are marked in the sections below.

For real \(t>0\), let
\[
 E_t(X)=\#\{n\in\mathbb Z:X<n\le2X,\ \varepsilon_n\ge t\}.
\]

**Theorem.** For each fixed real \(0<t\le3/2\), there are \(c_t,C_t>0\) and \(X_t\) with
\[
 c_t X(\log X)^{-t}\le E_t(X)\le C_t X(\log X)^{-t}
 \qquad (X\ge X_t). \tag{1}
\]
For \(t>3/2\), \(E_t(X)=0\) whenever \(X\ge4\). In particular
\[
 \limsup_{n\to\infty}\varepsilon_n=3/2,\qquad
 \#\{X<n\le2X:\varepsilon_n=3/2\}\asymp X(\log X)^{-3/2}. \tag{2}
\]
The constants need not be uniform in \(t\) approaching zero, and no leading multiplicative constant or pointwise asymptotic is asserted. The \(t=1\) instance is exactly the prior theorem; the companion fine-scale Poisson law addresses a different threshold tending to zero.

Throughout the proof take \(X\) integer and \(\mathcal I=(X,2X]\cap\mathbb Z\). Fix \(t\) in the stated range. Define
\[
 l_p=\lceil tp\rceil,\quad g_p=l_p/p^2,\quad
 A_p(n)=1_{\{r_p(n)<l_p\}},\quad
 S_z(n)=\prod_{p\le z}(1-A_p(n)),\quad
 V(z)=\prod_{p\le z}(1-g_p).
 \tag{3}
\]
The use of the ceiling exactly encodes the strict inequality \(r_p(n)<tp\), including when \(tp\) is an integer. The endpoint \(p=2,t=3/2\) forbids precisely residues \(0,1,2\pmod4\), leaving residue 3. For all primes \(0<g_p<1\); indeed \(l_2\le3\), and \(l_p<p^2\) for \(p\ge3\). We have \(g_p=t/p+O(1/p^2)\), and \(g_p\ll_t 1/p\). The factors are uniformly bounded away from zero for this fixed \(t\) (even uniformly for \(0<t\le3/2\)). Mertens yields
\[
 V(z)\sim v_t(\log z)^{-t},\qquad v_t>0, \tag{4}
\]
because the difference of \(\log(1-g_p)\) from \(-t/p\) is summable. We use also the elementary bounds \(\pi(u)\ll u/\log u,\ \vartheta(u)\ll u\), and by partial summation \(\sum_{p\le u}(\log p)^j/p\ll_j(\log u)^j\) for \(j=1,2\).

For upper bounds, any \(n\in\mathcal I\) counted by \(E_t(X)\) must have \(S_z(n)=1\) if \(z^2<X\). For lower bounds, it suffices to find points avoiding every \(A_p\) with \(p\le2\sqrt X\), since every larger prime has \(p^2>2X\). This last stronger avoidance condition may unnecessarily forbid residues for some primes whose squares exceed \(n\); it is used only in the lower-bound direction.

## 2. Extended separated-prime estimate

The following lemma strengthens the exponent range of [HHKK, Lemma 2.1]. In their version the upper small-prime exponent is at most \(1/4\). The extra large-sieve spacing loss is explicitly retained here.

**Lemma 1.** Fix exponents \(0<a\le b<c\le1/2\) satisfying
\[
 c>b,\qquad c>5b-1. \tag{5}
\]
Let \(\mathcal P\) be any set of primes in \([X^a,X^b]\), and \(\mathcal Q\) any set of primes in \([X^c,2\sqrt X]\). Put
\[
 G(n)=\sum_{p\in\mathcal P}A_p(n),\qquad
 \lambda=\sum_{p\in\mathcal P}g_p,\qquad
 U(n)=1_{\mathcal I}(n)\prod_{q\in\mathcal Q}(1-A_q(n)).
\]
There is a fixed \(\delta>0\) depending on the exponents and \(t\) such that
\[
 \sum_nG(n)U(n)=\lambda\sum_n U(n)+O(X^{1-\delta}), \tag{6}
\]
uniformly in the two prime sets.

**Proof.** Choose fixed \(\eta\) with \(\max(b,5b-1)<\eta<c\), and a sufficiently small fixed \(\epsilon>0\) such that both \(\eta>b+\epsilon\) and \(\eta>5b-1+\epsilon\). Put \(H=\lfloor X^\eta\rfloor\), and let \(\nu_H(h)\) be a nonnegative smoothed probability supported on integer \(|h|\le H\), obtained by normalizing the samples of a fixed smooth compactly supported bump at \(h/H\). By repeated finite differencing,
\[
 |\widehat\nu_H(\theta)|\ll_j (1+H\|\theta\|)^{-j}
 \tag{7}
\]
for every fixed integer \(j\), with \(\|\theta\|\) distance to the nearest integer. To see it, the normalizing sum is \(\asymp H\), the \(j\)-th differences have total absolute mass \(O_j(H^{1-j})\), and multiplication by \((1-e^{2\pi i\theta})^j\) implements differencing. Combine with the trivial bound one.

The Fourier expansion of \(A_p\) modulo \(p^2\) has coefficients
\[
 \widehat A_p(k)=p^{-2}\sum_{r=0}^{l_p-1}e^{-2\pi i kr/p^2},\qquad
 \widehat A_p(0)=g_p,\quad |\widehat A_p(k)|\ll_t 1/p .
\]
Smooth \(G\) by the shifts \(\nu_H\). Its zero-frequency coefficient is \(\lambda\). Let \(D=X^\epsilon/H\). By (7), dropping all frequencies at distance \(>D\) from an integer incurs a pointwise error \(O_{j,t}(X^{2b-j\epsilon})\), since each prime has at most \(p^2\) frequencies with coefficients \(O_t(1/p)\) and \(\sum_{p\le X^b}p\ll X^{2b}\). Choose \(j\) fixed sufficiently large to make this error as small a negative power as needed.

For the remaining nonzero frequencies use signed representatives \(k/p^2\), \(0<|k|\le p^2 D<p\) for sufficiently large \(X\), since \(\eta>b+\epsilon\). They are reduced fractions of denominator \(p^2\), distinct across primes and numerators. Consequently their circular separation is at least \(X^{-4b}\). Their total coefficient-square mass after smoothing is at most
\[
 \ll_t \sum_{p\le X^b}p^2 D\,p^{-2}\ll_t X^bD .
 \tag{8}
\]
Terms with no retained frequencies contribute zero; the bound for a nonempty term uses the fact that the number of nonzero integers with \(|k|\le p^2D\) is at most \(2p^2D\).

For completeness, a set of distinct circular frequencies with separation at least \(d>0\) satisfies, on each interval of length \(O(X)\),
\[
 \sum_n\left|\sum_\theta a_\theta e^{2\pi i n\theta}\right|^2
 \ll (X+d^{-1})\sum_\theta|a_\theta|^2 . \tag{9}
\]
Choose a nonnegative smooth majorant of the interval sampled at scale X; twice summing by parts bounds each kernel entry by \(O(X(1+X\|\theta-\theta'\|)^{-2})\). The frequency separation implies a row sum bound \(O(X(1+\sum_{j\ge1}(1+Xjd)^{-2}))=O(X+d^{-1})\), because in each circular direction at distance between jd and (j+1)d there are at most a bounded number of points. Expanding the square and using \(2|a_\theta a_{\theta'}|\le |a_\theta|^2+|a_{\theta'}|^2\) proves (9). This is the same proof as [HHKK, Lemma 2.1] but without normalizing away the \(d^{-1}\) term.

For \(d=X^{-4b}\), (8),(9) show that the centered smoothed sum \(G_H(n)-\lambda\) has mean-square numerator
\[
 \sum_{X-H\le n\le2X+H}|G_H(n)-\lambda|^2
 \ll_t (X+X^{4b})X^bD+O(X^{-2})
 =O(X^{1-\delta_1}) \tag{10}
\]
for some \(\delta_1>0\). Indeed the two powers relative to \(X\) are \(b+\epsilon-\eta<0\) and \(5b-1+\epsilon-\eta<0\). The discarded pointwise Fourier error is absorbed as above. This explicit second exponent is why the cutoff \(b>1/4\) is now available.

Enlarge/contract the ambient interval and every forbidden residue interval for primes in \(\mathcal Q\) by \(H\) at its endpoints, interpreted cyclically modulo \(q^2\), to obtain indicator functions \(U_-,U_+\) with
\[
 U_-(n-h)\le U(n)\le U_+(n-h)\quad(|h|\le H).
\]
A boundary change at prime \(q\) comprises \(O(H)\) residue classes, so its contribution in an interval of length \(O(X)\) is \(O(H(X/q^2+1))\). The total mass of \(U_+-U_-\), including ambient boundary error, is therefore
\[
 \ll H+H\sum_{X^c\le q\le2\sqrt X}(X/q^2+1)
 \ll H X^{1-c}=o(X) \tag{11}
\]
with a positive power saving because \(\eta<c\). All constants are uniform in prime sets and interval widths. For all sufficiently large \(X\) the enlarged/shrunk residue intervals are well-defined since \(l_q=O_t(q)\) and \(H=o(q)\). Also \(\lambda=O_{a,b,t}(1)\) by Mertens.

Using \(G\ge0\), multiply the pointwise comparisons, average over h and shift the summation variable; this gives lower and upper bounds on \(\sum_nG(n)U(n)\) by \(\sum_n U_\pm(n)G_H(n)\). By Cauchy–Schwarz and (10), either sum differs from \(\lambda\sum_n U_\pm(n)\) by \(O(X^{1-\delta_1/2})\). Equation (11) then replaces \(U_\pm\) by \(U\) in that main term with another positive power saving. This proves (6). \(\square\)

## 3. Large-prime avoidance all the way through the maximal threshold

We first establish a positive proportion that avoids all primes above \(X^{1/4}\), including at \(t=3/2\). The prior argument's simple union bound for the entire top band incurs loss \(t\log2\), greater than one at \(t=3/2\). The new separated outer-band construction repairs that obstacle.

Put
\[
 b=131/500=0.262,\qquad c=39/125=0.312 .
\]
In Lemma 1 take \(a=1/4\), and these \(b,c\); its condition holds since \(5b-1=0.310<c\). One can take \(\eta=0.311,\ \epsilon=0.00025\). Start by avoiding all primes \(X^c<p\le2\sqrt X\). A single prime has \(Xg_p+O(l_p)\) forbidden points in \(\mathcal I\), directly by residue count, and \(\sum_{p\le2\sqrt X}l_p=O_t(X/\log X)=o(X)\). Mertens and \(g_p=t/p+O(p^{-2})\) thus give at least
\[
 (1-\lambda_h-o(1))X,\qquad
 \lambda_h=t\log((1/2)/c),
\]
surviving points. Add all primes \(X^{1/4}<p\le X^b\) using Lemma 1. Their total reciprocal-type density tends to
\(\lambda_l=t\log(b/(1/4))\); the union bound on the conditional survivors costs at most their current count times \(\lambda_l+o(1)\), plus \(O(X^{1-\delta})\). Thus after these two separated bands the surviving count is at least
\((1-\lambda_l)(1-\lambda_h)X-o(X)\).
Finally remove the missing middle band \(X^b<p\le X^c\) by the absolute union bound, costing at most
\[
 \lambda_g X+o(X),\qquad \lambda_g=t\log(c/b).
\]
The resulting survival proportion is bounded below by
\[
 (1-\lambda_l)(1-\lambda_h)-\lambda_g-o(1). \tag{12}
\]

We verify (12) has a strictly positive, rationally certified margin at every \(0<t\le3/2\). The three logarithms are of \(131/125,\ 125/78,\ 156/131\), respectively for \(\lambda_l,\lambda_h,\lambda_g\). For any rational \(x>1\), setting \(y=(x-1)/(x+1)\) gives the exact bound
\[
 \log x = 2\sum_{j\ge0}\frac{y^{2j+1}}{2j+1}
 \le 2\sum_{j=0}^4\frac{y^{2j+1}}{2j+1}
           +\frac{2y^{11}}{11(1-y^2)} .
\]
For these three rational x's, substitution gives, respectively,
\[
 \tfrac32\log(131/125)<704/10000,\quad
 \tfrac32\log(125/78)<7075/10000,\quad
 \tfrac32\log(156/131)<2621/10000 .
\]
All comparisons are between explicit rational numbers obtained by the displayed finite sum and tail; for example they can be checked by cross-multiplication of positive rational denominators. Since \(t\le3/2\), each \(\lambda\) is bounded by its displayed constant and both \(1-\lambda_l,1-\lambda_h\) are positive. Therefore the margin in (12) is strictly greater than
\[
 \frac{9296}{10000}\frac{2925}{10000}-\frac{2621}{10000}
 =\frac{613}{62500}>\frac1{200}.
\]
For all sufficiently large \(X\), at least \(\gamma X\) points avoid all primes \(X^{1/4}<p\le2\sqrt X\), where we can fix \(\gamma=1/200\). This is the new top-band estimate.

We propagate it down to a small constant exponent. Put \(q=11/10\), \(d_t=1-t\log q\). Since \(t\le3/2\) and \(\log(1.1)<0.1\),
\[
 d_t>0.85>q^{-2}. \tag{13}
\]
For an integer \(J\ge1\) fixed before \(X\to\infty\), let \(c_j=q^{-j}/4\) for \(0\le j\le J\), and \(\alpha=c_J\). Choose a sufficiently small fixed \(\tau>0\), with \(1-\tau>1/q\), to be specified at fixed J. Starting with the survivors of the top-band construction, successively add prime blocks
\[
 X^{c_{j+1}}<p\le X^{(1-\tau)c_j},\qquad j=0,\ldots,J-1 .
\]
The previously imposed primes at each stage are all larger than \(X^{c_j}\). The new block has upper exponent \(b_j=(1-\tau)c_j\le1/4\) and separation from the prior lower exponent \(c_j\). Lemma 1 applies (here \(5b_j-1\le b_j<c_j\)). Its mean cost tends to \(t\log(q(1-\tau))<t\log q=1-d_t\), so each step loses at most the fraction \(1-d_t+o(1)\) of the previous survivors plus a power-saving error. There are only finitely many fixed stages. Their result is at least \(\gamma d_t^J X-o(X)\) survivors before the omitted bands are restored.

All omitted exponent gaps \(X^{(1-\tau)c_j}<p\le X^{c_j}\) have total reciprocal-type density tending to \(tJ[-\log(1-\tau)]\). Remove their forbidden points by an absolute union bound; the total floor error is \(o(X)\) as before. Choose \(\tau\), at fixed J, so that this last mean loss is less than \(\gamma d_t^J/4\). For sufficiently large X we obtain
\[
 \#\{n\in\mathcal I:A_p(n)=0\ \forall X^\alpha<p\le2\sqrt X\}
 \ge \tfrac12\gamma d_t^J X. \tag{14}
\]
The key quantitative relation for the later small-prime averaging is \(\alpha^2/d_t^J=(1/16)(q^{-2}/d_t)^J\to0\) as \(J\to\infty\). This is why the finer block ratio \(11/10\) is used (rather than the prior dyadic ratio).

## 4. Small-prime averages: first moment

We adapt [HHKK, Proposition 3.1 and Lemmas 3.2–3.3], writing the details because the local residue length, product exponent, and upper threshold change. Take \(\alpha>0\) fixed sufficiently small, put \(z=X^\alpha\), \(\eta=\alpha(1-\alpha^2)\), \(H=\lfloor X^\eta\rfloor\), and
\[
 B(n)=H^{-1}\sum_{j=0}^{H-1}S_z(n+j).
\]
We will prove, as \(X\to\infty\) with \(\alpha,t\) fixed,
\[
 \begin{split}
 \sum_{n\in\mathcal I}B(n)&\ge (1-C_{1,t}\alpha^2-o_{\alpha,t}(1))XV(z),\\
 \sum_{n\in\mathcal I}B(n)^2&\le (1+C_{2,t}\alpha^2+o_{\alpha,t}(1))XV(z)^2.
 \end{split} \tag{15}
\]
The constants outside the little-o terms are independent of sufficiently small \(\alpha\).

For the first moment, partition primes \(p\le z\) into blocks \(z^{2^{-j-1}}<p\le z^{2^{-j}}\), stopping at the first lower endpoint below 2. There are \(O(1+\log\log z)\) blocks. Their sums of \(g_p\) are bounded by a common constant \(C_{0,t}\), and their products \(V_j=\prod_{p\in\mathcal P_j}(1-g_p)\) are bounded below by a uniform \(v_{0,t}>0\), since \(-\log(1-g_p)\ll_t g_p\) and the local complements are bounded away from zero.

Let \(K_j(n)=\sum_{p\in\mathcal P_j}A_p(n)\), \(T=\lceil\log_2(1/\alpha)\rceil+L_t\), \(k_j=2T+2j\) with \(L_t\) a fixed sufficiently large integer, and use blockwise upper and lower Bonferroni polynomials
\[
 U_j=\sum_{i=0}^{k_j}(-1)^i {K_j\choose i},\qquad
 L_j=\sum_{i=0}^{k_j-1}(-1)^i {K_j\choose i}.
\]
They satisfy \(L_j\le 1_{\{K_j=0\}}\le U_j,\ U_j\ge0,\ U_j-L_j={K_j\choose k_j}\). As in the prior proof, telescoping products gives the exact lower bound
\[
 S_z(n)\ge\prod_j U_j-\sum_j(U_j-L_j)\prod_{i\ne j}U_i. \tag{16}
\]
Indeed replace each upper factor by the true indicator one at a time, using nonnegativity of all factors and bounding every loss by the corresponding difference times the remaining upper product.

Temporarily use independent Bernoulli variables at each prime with means \(g_p\). On a block, \(E U_j\ge V_j\), \(E(U_j-L_j)\le C_{0,t}^{k_j}/k_j!\le2^{-k_j}\) by choosing \(L_t\) sufficiently large, and \(EU_j\le V_j+2^{-k_j}\). Independence across blocks and \(V_j\ge v_{0,t}\) show that the expectation of the right side of (16) is at least
\[
 V(z)(1-O_t(\sum_j2^{-k_j}))=V(z)(1-O_t(\alpha^2)).
\]
For clarity the loss sum is bounded by \(V(z)\prod_i(1+2^{-k_i}/v_{0,t})\sum_j2^{-k_j}/v_{0,t}\).

Expand (16) into products of distinct \(A_p\). Any squarefree resulting modulus \(m\) satisfies
\[
 m\le z^{\sum_{j\ge0}k_j2^{-j}}=z^{4T+4}\le X^{1/4}
\]
for all sufficiently small \(\alpha\) (depending on \(t\)). Each coefficient has magnitude at most the number of blocks plus two, because each prime subset occurs at most once in each product of the displayed block polynomials. The CRT product indexed by m has uniform residue density \(\prod_{p\mid m}g_p\) modulo \(m^2\). Its sum over an interval of X integers differs from X times that density by at most \(m^2\), the total number of residue classes. The latter bound replaces the sharper m used in the prior \(t=1\) proof; it is adequate here. Hence the transfer error is \(O_t((1+\log\log z)\sum_{m\le X^{1/4}}m^2)=O(X^{3/4}(1+\log\log X))=o(XV(z))\) by (4). This proves the lower bound of (15) for \(S_z\). Translating the interval \(\mathcal I\) by any \(0\le j<H\) changes its sum by at most \(2H=o(XV(z))\), since \(0\le S_z\le1\), so averaging translates proves the bound for \(B\).

## 5. Uniform upper two-position sieve

For integer \(k\), let \(a_p(k)\) be the number of local forbidden residues shared by \(A_p(n)\) and \(A_p(n+k)\), and define
\[
 g_k(p)=2g_p-a_p(k)/p^2,\qquad V_k=\prod_{p\le z}(1-g_k(p)).
\]
These are respectively the union density and the pair-avoidance product. We have \(0<g_p\le g_k(p)\le 2g_p\ll_t 1/p\) and \(g_k(p)\le1\). For any integer interval \(\mathcal J_X\) of X points, we prove uniformly in k
\[
 \sum_{n\in\mathcal J_X}S_z(n)S_z(n+k)
 \le (1+C_t\alpha^2)XV_k+O(X^{3/5}). \tag{17}
\]
If some \(g_k(p)=1\), both sides are valid with the left zero. Otherwise set \(g(p)=g_k(p)\), extend multiplicatively to squarefree integers supported on p≤z, put \(q(p)=g(p)/(1-g(p))\) and likewise extend \(q\), and define \(R=\lfloor X^{1/10}\rfloor,\ G_R=\sum_{r\le R}q(r)\) over this support, with \(q(1)=1\).

This is the elementary Selberg upper sieve of [HHKK, Lemma 3.2], applied to the enlarged union sets. For completeness, let \(F_r(n)\) indicate that the local union event holds for every \(p\mid r\). For weights \(\lambda_r\) supported on squarefree \(r\le R\) with \(\lambda_1=1\), the square \((\sum_r\lambda_r F_r(n))^2\) majorizes the pair-avoidance indicator. The main term after summing is \(XQ(\lambda)\), where
\[
 Q(\lambda)=\sum_{r,s}\lambda_r\lambda_s g([r,s])
     =\sum_{u}\frac{y_u^2}{q(u)},\qquad
 y_u=\sum_{u\mid r}g(r)\lambda_r,\quad
 \lambda_1=\sum_u\mu(u)y_u.
\]
Here \(\mu\) is the Möbius function, and the second identity for Q follows from \(g([r,s])=g(r)g(s)/g((r,s))\) and \(1/g(d)=\sum_{u\mid d}1/q(u)\) for squarefree d. Möbius inversion proves the constraint identity. Choose \(y_u=\mu(u)q(u)/G_R\), giving \(Q=1/G_R\) and \(\lambda_1=1\). Explicit inversion gives
\[
 \lambda_r=\frac{\mu(r)}{G_R}\prod_{p\mid r}(1-g(p))^{-1}
                         \sum_{\substack{s\le R/r\\(s,r)=1}}q(s).
\]
Its magnitude is at most one, because the unsigned numerator equals \(\sum_{s\le R/r,(s,r)=1}\sum_{e\mid r}q(se)\), a subsum of \(G_R\) over distinct products \(se\le R\). All sums are within the stated support.

The CRT error for \(F_{[r,s]}\) is at most \([r,s]^2\le R^4\); there are at most \(R^2\) pairs r,s with \(|\lambda|\le1\). Hence the summed majorant is \(X/G_R+O(R^6)\). To relate \(G_R\) to \(V_k\), use independent Bernoulli variables \(Z_p\) with means \(g(p)\). The exact identity is
\[
 G_R V_k=\Pr\left(\sum_{p\le z} Z_p\log p\le\log R\right).
\]
The mean of this sum is \(O_t(\log z)\) and variance \(O_t((\log z)^2)\), by the prime-log reciprocal bounds and \(g(p)\ll_t1/p\). Thus its second moment is \(O_t((\log z)^2)\). Markov applied to its square shows the complementary probability is at most \(C_t\alpha^2\), since \(\log R\sim(\log X)/10\). Therefore \(G_R^{-1}\le (1+C'_t\alpha^2)V_k\) for sufficiently small fixed \(\alpha\). Since \(R^6\le X^{3/5}\), this proves (17). Constants near \(g(p)=1\) cause no problem: the exact Bernoulli identity and bound \(|\lambda_r|\le1\) hold for every \(g(p)<1\).

## 6. Averaging pair factors: the additional intermediate scale

We now prove the second moment of (15). Define the nonnegative local correlation factors
\[
 R_p(k)=\frac{1-g_k(p)}{(1-g_p)^2}
       =1+\frac{a_p(k)/p^2-g_p^2}{(1-g_p)^2},\qquad
 v_p(k)=(R_p(k)-1)_+ .
\]
They have period \(p^2\) and mean one for \(R_p\), since \(\sum_{k\bmod p^2}a_p(k)=l_p^2\), counting ordered pairs of local forbidden residues. Moreover
\[
 R_p(k)\le(1-g_p)^{-1},\qquad
 1+v_p(k)\le(1-g_p)^{-1},\qquad
 {\bf E}_{k\bmod p^2}v_p(k)\ll_t p^{-2}. \tag{18}
\]
The pointwise bound uses \(g_k(p)\ge g_p\); the mean bound uses \(v_p\le a_p(k)/(p^2(1-g_p)^2)\), whose mean is \(g_p^2/(1-g_p)^2\). These arguments work also when \(R_p(k)=0\).

Let \(w_H(k)=(H-|k|)/H^2\) for \(|k|<H\) and zero otherwise, the probability distribution of the difference of two independent uniform integers in \(\{0,\ldots,H-1\}\). It sums to one and is bounded by \(1/H\). We seek
\[
 \sum_k w_H(k)\prod_{p\le z}R_p(k)
 \le (1-\alpha^2)^{-2t}+o_{\alpha,t}(1). \tag{19}
\]
The original [HHKK, Lemma 3.3] treated \(t=1\). For \(t>1\) its first telescoping estimate with worst product through \(H^{1/4}\) would not be adequate. The new intermediate scale below removes that loss.

Choose a sufficiently small fixed positive constant \(c_0\), let \(y=c_0\log H\), \(M=\prod_{p\le y}p^2\le H^{1/4}\) by the Chebyshev bound, and \(P_0(k)=\prod_{p\le y}R_p(k)\). This product is nonnegative with period M and mean one by CRT. Residue probabilities of a uniform integer in \(\{0,\ldots,H-1\}\) are \(1/M+O(1/H)\) modulo M, and taking the difference of two such independent samples leaves the same per-residue error bound. Hence
\[
 \sum_k w_H(k)P_0(k)=1+O(M/H). \tag{20}
\]
Set
\[
 y_2=\exp((\log H)^{1/3}),\qquad y_1=H^{1-\alpha^2}.
\]
For fixed sufficiently small \(\alpha\) and large X we have \(y<y_2<y_1<z\). For \(y<p\le y_2\), the nonnegative function \(P_0 v_p\) has period \(M p^2\) and mean \(O_t(p^{-2})\) by CRT and (18). Using at most \(O(H/(Mp^2)+1)\) complete or incomplete periods on \(|k|<H\) and \(w_H(k)\le1/H\), its weighted average is bounded by
\[
 \sum_k w_H(k)P_0(k)v_p(k)\ll_t p^{-2}+M/H .
\]
By (4),(18),
\[
 \prod_{y<p\le y_2}(1+v_p(k))
 \le V(y)/V(y_2)\ll_t (\log y_2/\log y)^t
 \ll_t(\log H)^{t/3}.
\]
Telescoping this nonnegative product, the difference \(\prod(1+v_p)-1\) is bounded by the worst full product times \(\sum v_p\) (expand one new factor at a time). Therefore inserting this first range after \(P_0\) adds weighted mass at most
\[
 O_t\left((\log H)^{t/3}\big(y^{-1}+M y_2/H\big)\right)=o(1),
 \tag{21}
\]
since \(t/3\le1/2\), \(y\asymp\log H\), \(M\le H^{1/4}\), \(y_2=H^{o(1)}\). This is the decisive intermediary insertion.

For the remaining range \(y_2<p\le y_1\), the unconditional weighted mean of \(v_p\) is \(O_t(p^{-2}+H^{-1})\) by counting periods of length \(p^2\). The preceding product \(P_0\prod_{y<p\le y_2}(1+v_p)\), times the worst additional product \(\prod_{y_2<p\le y_1}(1+v_p)\), is pointwise at most \(V(y_1)^{-1}\ll_t(\log H)^t\) by (18),(4). Telescoping again gives additional weighted mass at most
\[
 O_t\left((\log H)^t\big(y_2^{-1}+y_1/H\big)\right)=o_\alpha(1), \tag{22}
\]
because \(y_2\) grows faster than every power of \(\log H\), and \(y_1/H=H^{-\alpha^2}\). Equations (20)–(22) and \(R_p\le1+v_p\) prove that the weighted average of the actual product through \(y_1\) is at most \(1+o_{\alpha,t}(1)\). All factors are nonnegative.

On the final range \(y_1<p\le z\),
\[
 \prod_{y_1<p\le z}R_p(k)\le V(y_1)/V(z)
 \sim (\log z/\log y_1)^t\to (1-\alpha^2)^{-2t}.
\]
Indeed \(\log H\sim\eta\log X\), \(\eta=\alpha(1-\alpha^2)\), and \(\log y_1=(1-\alpha^2)\log H\). Multiplying the pointwise final bound into the preceding nonnegative weighted average proves (19).

Expand \(B(n)^2\) using two shifts \(i,j\in\{0,\ldots,H-1\}\), and apply (17) to \(\mathcal I+i\) and \(k=j-i\), obtaining
\[
 \sum_{n\in\mathcal I} B(n)^2
 \le (1+C_t\alpha^2)X V(z)^2
        \sum_k w_H(k)\prod_{p\le z}R_p(k)+O(X^{3/5}).
\]
By (19), \((1-\alpha^2)^{-2t}=1+O_t(\alpha^2)\) for small \(\alpha\), and (4) makes the error \(o(XV(z)^2)\). This proves the second half of (15), including the required uniform quadratic dependence on \(\alpha\). Both new adaptations, the enlarged-residue CRT rounding and intermediary \(y_2\) scale, have now been fully accounted for.

## 7. Stable centers and completion of the fixed-threshold theorem

Choose \(\alpha=q^{-J}/4\) as in Section 3, with large fixed J to be specified. By (14) at least \((\gamma/2)d_t^J X\) points in \(\mathcal I\) avoid all primes \(z<p\le2\sqrt X\). For stability under the shifts \(0\le h<H\) used in \(B\), delete points near the endpoints of \(\mathcal I\) and points that meet any such forbidden residue interval expanded by H at both endpoints. The additional boundary loss is at most
\[
 O\left(H+H\sum_{z<p\le2\sqrt X}(X/p^2+1)\right)
       \ll HX^{1-\alpha}=o_\alpha(X)
\]
since \(\eta=\alpha(1-\alpha^2)<\alpha\). This estimate holds uniformly in \(t\) because it counts only expansion at the two endpoints of each residue interval, not its original width. Let \(U^*\) be the retained centers; for large X,
\[
 |U^*|\ge \rho X,\quad \rho=(\gamma/4)d_t^J,
\]
and for all \(n\in U^*,0\le h<H\), the point \(n+h\) lies in \(\mathcal I\) and avoids all primes \(z<p\le2\sqrt X\).

Now fix J sufficiently large so \(\alpha\) is in the small-sieve range and \(\max(C_{1,t},C_{2,t})\alpha^2\le\rho/16\). This is possible by (13) and the relation following (14). Next, with J and t fixed, send X large enough that all \(o_{\alpha,t}(1)\) errors in (15) are less than \(\rho/16\). Exactly as in [HHKK, Section 4], Cauchy–Schwarz gives
\[
\begin{aligned}
 \sum_{n\in U^*}B(n)
 &\ge\sum_{n\in\mathcal I}B(n)-
      \sqrt{|\mathcal I\setminus U^*|\sum_{n\in\mathcal I}B(n)^2}\\
 &\ge X V(z)\left(1-\rho/8-\sqrt{(1-\rho)(1+\rho/8)}\right)\\
 &\ge \rho X V(z)/8 .
\end{aligned} \tag{23}
\]
The last inequality follows from \(\sqrt{(1-\rho)(1+\rho/8)}\le1-\rho/4\) for \(0<\rho\le1\), verified by squaring the nonnegative sides.

Every term \(S_z(n+h)=1\) with \(n\in U^*,0\le h<H\) corresponds to an integer \(m=n+h\in\mathcal I\) that avoids all primes through \(2\sqrt X\), hence satisfies \(\varepsilon_m\ge t\). For each fixed \(m\) at most H pairs \((n,h)\) contribute this way. Consequently
\[
 E_t(X)\ge H^{-1}\sum_{n\in U^*}\sum_{h=0}^{H-1}S_z(n+h)
         =\sum_{n\in U^*}B(n)
         \ge \rho X V(z)/8\gg_t X(\log X)^{-t}
\]
by (4) and fixed \(\alpha>0\). For the upper bound use any sufficiently small fixed \(\alpha\) in (17) with \(k=0\), so \(S_z(n)^2=S_z(n)\), \(V_0=V(z)\). Every event counted by \(E_t(X)\) must satisfy \(S_z=1\); thus
\[
 E_t(X)\le (1+C_t\alpha^2)XV(z)+O(X^{3/5})
       \ll_t X(\log X)^{-t}.
\]
This proves (1). For real \(X\), replacing X by its floor changes the interval by at most two integers; the asserted scale diverges, so this makes no difference after adjusting constants. For \(t>3/2\) the prime 2 upper bound excludes all \(n\ge4\), and for \(t=3/2\) an event \(\varepsilon_n\ge t\) is exact equality, giving (2). \(\square\)

## 8. Comparison and scope

The theorem identifies the complete power of \(\log X\) for each fixed threshold in the entire possible positive range, including the natural maximal atom. It is not an asymptotic constant statement. The earlier [HHKK] fixed-threshold theorem \(t=1\) is fully preserved and credited: their separated-prime and averaged-sieve method is the underlying tool throughout. The specific innovations required for the extension are (i) retention of the \(X^{4b}\) spacing loss allowing \(1/4<b<c\) under \(5b-1<c\); (ii) the two separated outer-band choice and rational positive margin at the endpoint; (iii) finer geometric block spacing with survival power below 2; (iv) the enlarged residue count \(m^2\) in the first-moment CRT error; and (v) an extra intermediate scale in the pair-correlation average to retain quadratic \(\alpha^2\) loss for \(t>1\). The proof does not use or claim a novel consequence of a fixed-dimensional sieve with a growing dimension; the local forbidden masses satisfy the explicitly checked \(O_t(1/p)\) bounds.

The two fine-scale companion manuscripts analyze the typical regime \(t=O(1/\log\log X)\) and shifted laws, not fixed-threshold exceptional counts. Neither fixed-t asymptotic alone nor the compactly tested Poisson laws imply a uniform large-deviation formula for moving t; no such uniform interchange is made here.

References:
- P. Erdős, *Some unconventional problems in number theory*, Acta Math. Acad. Sci. Hungar. 33 (1979), p. 77 Eq. (8) and following paragraph, actual scan https://www.renyi.hu/~p_erdos/1979-23.pdf .
- [HHKK] W. Howe, G. Huffman, J. Kohlmeyer, L. Kruer, *Infinitely Many Exceptions to a Prime-Square Representation Problem of Erdős*, Hexagon 2611.00750v1, November 11, 2026, https://hexagonmath.org/pdf/2611.00750v1 . Actual Theorem 1.1 and Sections 2–4, including Lemmas 2.1, 3.2, 3.3 and Prop.3.1, directly verified as the exact antecedent at \(t=1\).
- The earlier fine-scale positive Poisson-cloud and deterministic-shift classification manuscripts, January 1, 2027, publication pins to be inserted. Their theorems concern a different threshold regime and are not assumed in this proof.

Final independent receipt: root, discovery and comb each cold HARD on the entire 30,893-byte mathematical core, reconstructing especially the extended large-sieve exponent, exact rational outer-band margin, added intermediary averaging scale and endpoint. Direct 1979 primary p. 77 and actual entire Howe–Huffman–Kohlmeyer–Kruer Hexagon2611.00750v1 retrieved and credited (only t=1). Current targeted searches found no exact all-threshold or maximal endpoint count; live WRS 14,045 and AIRR 5,298 prime-square remainder/residue/representation/#676 aliases yielded no matching record. Root complete canonical tree d707036 earlier yielded no exact match; latest independent own-tree check requested. Final frozen mathematical proof; no first t=1 claim, no uniform moving-threshold claim.

Immutable preceding marked-cloud paper: https://github.com/blakestone-x/math/blob/f3996246662108031f954624f698d320aff7b683/Number-Theory/ErdosHoweHuffmanKohlmeyerKruer-PrimeSquareRemainders-ExactMarkedPoissonCloud-SquarefreeAndTwoScaleShiftedMinima-676-20270101/paper.pdf .
