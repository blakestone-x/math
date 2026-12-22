# A certified positive sign for the isolated averaged difference of the two branching twins

This result concerns the **isolated** coefficient in 4341,
\[
 \mathcal C=\bar\beta_A-\bar\beta_B+\lambda_A-\lambda_B-\log_2(D_A/D_B),
\]
not the true next-order selected speed, which still requires the corresponding finite-population quantitative accounting. We prove the explicit lower bound \(\mathcal C>0.00044455\).

The [certified packet-depth comparison from 4343](../4343-certified-packet-depth/theorem.md) gives \(\lambda_A-\lambda_B>0.08950975\). We sharpen the interpolation of the already independently replayed [513-phase derivative comparison](../4361-certified-beta-and-shrinking-palm/beta-gap.md). Its certified gap values at the phase grid are strictly bigger than .032437000. Write \(q(x)=(1-\phi(2^{-x}))/2^{-x}\), \(t=2^{-x}\mathscr D\), and \(g(t)=1-(1+t)e^{-t}\). Direct differentiation gives
\[
 q''(x)=(\ln2)^2\,2^x E[g(t)-t^2e^{-t}].
\]
Since \(0\le t^2e^{-t}\le2g(t)\) by \(e^t\ge1+t+t^2/2\), and \(0\le q'(x)\le2\ln2\) by the Lipschitz proof of 4361, we have \(|q''(x)|\le(\ln2)q'(x)\le2(\ln2)^2<1\). For the uniform phase limit of \(q(n+z)-n-z\) this gives the same linear interpolation error bound \(d^2/8\) on intervals of length d, by the standard quadratic barrier for a twice differentiable function with second derivative at most one in absolute value, then uniform convergence. For the difference of two phases the bound is \(d^2/4\). The 513 grid maximal interval \(d<3/1024\) thus yields the pointwise and mean lower bound
\[
 \bar\beta_A-\bar\beta_B> .032437000-\tfrac14(3/1024)^2 > .0324348 .
\]
This uses the independent replay of the lower-density exact checker and a sharper analytic interpolation, not uncontrolled numerical smoothing. \(\bar\beta_A-\bar\beta_B+\lambda_A-\lambda_B>.12194455\).

We now prove
\[
 D_A<4.08508,\qquad D_B>3.75537098,\qquad D_A/D_B<1.08780<2^{0.1215}.
\tag{1}
\]
All three numerical inequalities have exact comparison checks in the companion geometric-tail arithmetic script.

## 1. Terminal occupation bound via a shifted positive moment

Write \(g_{j,n}=2^jP(M_n\ge j)\) at aligned parity. The positive-moment/Poisson theorem 4346 remains valid after translation of its half-line endpoint from zero to any integer \(-a\): at fixed even T define \(U_j=\sum_{n\ge T,n\equiv j}g_{j,n}\), \(f_j=1_{j\ {\rm even}}g_{j,T}\), and \(E_j=\sum_{n>T,n\equiv j}e_{j,n}\). With \(m_T=\sup_j f_j\), set \(P_T^{(-a)}=\sum_{j>-a}(j+a)f_j\). The weighted defect estimate from that theorem, \(E_j\le(7/2)2^{-j} m_T(U_{j-1}+U_{j+1})\), also holds for negative j: the bound on a single child success is still \(2^{1-j}m_T\), even if it exceeds one. The half-line solution on j≥−a is
\[
U_\ell=U_{-a}+2\sum_{j>-a}\min(\ell+a,j+a)(f_j-E_j).
\]
The finitely many extra negative-j terms have finite occupations by Mallein's terminal bound with a fixed negative shift for sufficiently large n; the positive tail is summable as in 4346. As \(\ell\to\infty\), \(U_\ell\to D\). Dropping the nonnegative defect first bounds every \(U_\ell\le U_{-a}+2P_T^{(-a)}\) on that half-line. Substituting in the defect estimate and summing the geometric weights gives
\[
 (1-28\,2^a m_T)(U_{-a}+2P_T^{(-a)})\le D\le U_{-a}+2P_T^{(-a)}.
\tag{2}
\]
In particular, at a=0 the right side is the earlier upper positive-moment formula. At \(a=5\) the lower side improves the lower B estimate: \(P_T^{(-5)}\ge P_T^{(0)}+5\sum_{j>0}f_j\).

At \(T=4,000,000\), the validated finite terminal profiles give these conservative enclosures:
\[
P_{A,T}^{(0)}<2.00964,\quad
P_{B,T}^{(0)}>1.87474,\quad
\sum_j f_j^B>0.00075527,\quad m_T^B<0.000000458.
\tag{3}
\]
Since \(f_j^B\le\min(m_T^B,2^j)\), the sum over \(j\le0\) is at most \(22m_T^B+2^{-21}<0.000012\) (partition at −21). Formula (2), with \(1-28\cdot32m_T^B>0\), gives
\[
D_B>(1-28\cdot32\cdot.000000458)
[2(1.87474)+10(.00075527-.000012)]
=3.755370983249126\ldots .
\tag{4}
\]

## 2. Explicit A time-tail bound

We need \(U_{A,0}<.0658\). At the earlier time \(t_1=200000\), validated moments obey \(M_0=\sum_j g^A_{j,t_1}<.003588\) and \(M_1=\sum_j j_+g^A_{j,t_1}<1.9462\). Use the backward heat comparison from 4346 for even n≥T, stopping at the lower wall \(-a\), \(a=\lceil(3/2)\log_2 n\rceil\). The wall contribution is at most \(n^{-3/2}\). Here \(n-t_1=m\) is even. The exact central binomial estimate \(p_{2k}(0)\le1/\sqrt{\pi k}\) (Wallis bound) gives \(\max_jp_m(j)\le\sqrt{2/(\pi m)}<(4/5)m^{-1/2}\), since \(\pi>25/8\). In the reflected half-line kernel, telescope the adjacent binomial differences, as in 4329, to obtain the sharpened envelope \(p_m^+(x,y)\le (8/5)xy\,m^{-3/2}\). It follows that
\[
 g_{0,n}^A\le n^{-3/2}+\frac85 a(M_1+aM_0)(n-t_1)^{-3/2}.
\tag{5}
\]
Instead of coarse doubling here the companion BigInt checker sums even n in intervals \([x,y)\), starting x=T and using even \(y=x+2\lceil x/128\rceil\) until x≥\(T2^{40}\). On each interval a is at most the least integer A with \(2^{2A}\ge y^3\), found exactly by integer multiplication. There are exactly \((y-x)/2\) even points, and \(n-t_1\ge x-t_1=u\). Replace \(\sqrt u\) by its positive integer floor, computed by exact integer square root, giving an outward rational upper bound for the total second term on each interval. Every rational increment is rounded up to grid denominator \(10^{15}\).

For the remaining tail, put \(u=x-t_1\), A the least integer with \(2^{2A}\ge(2u+t_1)^3\). On \(u2^\ell\le n-t_1<u2^{\ell+1}\) there are \(u2^\ell/2\) even points and \(a\le A+2\ell\). Replacing the kernel coefficient \(8/5\) by 2 in (5) gives upper bound
\[
\frac1{\sqrt u}\sum_{\ell\ge0}2^{-\ell/2}(A+2\ell)[M_1+(A+2\ell)M_0]
\]
for this remaining second-term tail. Bound the three sums with ratio \(0.71>1/\sqrt2\) by \(3.45,8.45,50\), respectively for coefficients \(1,\ell,\ell^2\) (elementary geometric identities, also in 4329). Again floor the square root and round up. The whole first-term sum is bounded by \(T^{-3/2}+T^{-1/2}\) by even-time integral comparison. The exact code gets total upper enclosure \(0.065696241019593<.0658\). From the a=0 upper side of (2), (3) gives \(D_A<2(2.00964)+.0658=4.08508\). Together with (4) this proves the ratio upper in (1). Finally \(\ln 2>.69314\) follows from the first five positive terms of \(2\operatorname{arctanh}(1/3)\). Using the first four positive terms of the exponential series gives \(2^{0.1215}>1.08786227>1.0878\), as checked by exact rational products. Combined with the sharpened phase and packet-depth lower bounds, this proves \(\mathcal C>0.00044455\).

## 3. Reproducible finite recurrence and directed error

The companion source check-D-ratio.cpp was evaluated on both laws using ordinary IEEE-754 binary64 (round-to-nearest, no fast-math or FMA contraction) with positive long-double moment sums. Compile, e.g.,
`g++ -O3 -march=native -ffp-contract=off -pthread check-D-ratio.cpp -o check-D-ratio`
then run `./check-D-ratio 4000000`. It evaluates the exact factorized success-polynomial recurrence of 4329 (not a simulation), clipping to \(0\le g_{j,n}\le\min(1,2^j)\) and omitting the boundaries at j=−80 and above the adaptive upper coordinate \(\sim11\sqrt n\). The omitted upper j are above \(11\sqrt n\), verified by integer-square assertions; the active endpoint for each parity never shrinks, also asserted. Unvisited upper array cells stay zero. The recurrence state uses separate alternating arrays and only the aligned parity. The omitted true lower values are bounded by \(2^{-80}\), and the omitted true upper values by \(e^{-121/2}<2^{-80}\) by the tilted simple walk Chernoff estimate of 4329. Initial data on the active range are exact dyadics; no nonzero initial positive sites are omitted.

Write u=\(2^{-52}\), \(\tau=2^{-1074}\) for binary64 machine spacing at one and smallest positive subnormal. We bound the per-step local error **proportionally to the input mass**. For clipped stored input b,d at one interior site, compute single-child probabilities B=4sb, D=sd with exact power of two s=2^{-j-1}; these are in [0,1] when interpreted exactly. Stored power s underflow costs at most \(\tau\); the product errors in B,D are each at most \(3u+8\tau\), even when s underflows. Powers above one are exact and at most \(2^{79}\) before the factor four; products B,D are bounded. In the factorized recurrence, \(H=-6+D(4-D)\) and \(P=4+DH\) have absolute errors at most \(64u+128\tau\) and \(128u+1024\tau\), respectively, by the product estimate and \(|H|\le6,|P|\le4\) for exact inputs. The remaining error terms carry factors b or d explicitly. For \(c_4=dDH/2\), the errors from D,H and the multiplications are bounded by \(128u\,d+2048\tau\). For \(BdP/2\), a bound of \(128u\,d+2048\tau\) follows from the B,P bounds. For \(dDP^2/2\), \(1024u\,d+16384\tau\) suffices using \(|P^2-P_{\rm fl}^2|\le (8+o(1))|P-P_{\rm fl}|\). Bright correction \(c b B\), with c=3/14 or 7/28, similarly costs less than \(16u\,b+128\tau\), including rounding c itself. All remaining operations are the bounded corrections and sums of these terms and the average \((b+d)/2\); each exact summand is bounded in absolute value by a fixed multiple of b+d. Conservatively the error before clipping, relative to the exact recurrence on the stored inputs, is at most
\[
4096u(b+d)+2^{20}\tau .
\]
Clipping does not increase error. The exact map output F(b,d) is at least \((b+d)/16\) by the union lower bound (sum of individual probabilities divided by the maximum eight children). Therefore this is relative error at most \(\varepsilon F+2^{-1000}\), with \(\varepsilon=65536u=2^{-36}\).

For clarity on accumulation of errors, the exact clipped update F is monotone, with each coordinate partial derivative bounded by 1/2 on its admissible domain, globally extended by clipping the inputs to that domain. It is also radially concave, so \(\,F(c b,c d)\le cF(b,d)\) when \(c\ge1\) and \(\,F(c b,c d)\ge cF(b,d)\) when \(0\le c\le1\): for a family, the probability of the union of independent child-success events whose probabilities increase linearly in c until clipped at 1 is a concave function along the ray (before the first saturation the second derivative is nonpositive, and at any saturation the derivative drops; the union is then constant if a child in that family has saturated). Averaging, scaling, and clipping the output to the admissible cap preserve these radial inequalities. Iterating monotonicity, the coordinate Lipschitz estimate, and these inequalities gives
\[
(1-\varepsilon)^n g_{j,n}-e_n\le \widehat g_{j,n}
\le (1+\varepsilon)^n g_{j,n}+e_n,\qquad
e_n=(1+\varepsilon)^n(2^{-80}+n\,2^{-1000}).
\]
The induction applies also to omitted sites because the lower-bound error allowance is at least their true cap; the approximate upper inequality there is automatic. For n≤4,000,000, \(e_n<2^{-78}\), \((1-\varepsilon)^n\ge1-n\varepsilon>.999941\), \((1+\varepsilon)^n\le1/(1-n\varepsilon)<1.000059\) by Bernoulli and geometric bounds. At n≤200,000 the lower factor exceeds .999997 and upper is less than 1.000003. Out-of-array true positive moments may be bounded directly by the Gaussian upper envelope \(e^{-j^2/(2n)}\) for \(j\) beyond the omitted endpoint: their sum weighted by \(j_+\) is \(O(n e^{-121/2})<10^{-18}\) at these horizons (a decreasing-integral comparison). Omitted negative tails are at most \(2^{-79}\). Summed interior additive errors are below \(10^{-14}\) even for the weighted first moment, as there are fewer than 23,000 coordinates with \(|j|<23,000\). Positive moment arithmetic itself involves fewer than 23,000 long-double additions and one multiplication per entry, with no cancellation; even binary64 precision would introduce relative error less than \(10^{-10}\) there.

The C++ candidate printed at 200,000 for A:
\[
\widehat M_0=0.003587166040212,\quad\widehat M_1=1.946136167417905 .
\]
At 4,000,000 it printed for A:
\[
\widehat M_1=2.009511039361957;
\]
and for B:
\[
\widehat M_1=1.874856738483759,\quad
\widehat M_0=0.000755324768329,\quad
\max\widehat g=0.000000457731007.
\]
The checker uses conservative floating assertions inside the broader strict analytical margins. For example the more relaxed \(\widehat M_1^A<2.009512\) at four million implies \(M_1^A<2.009512/.999941+10^{-10}<2.00964\), while \(\widehat M_1^B>1.874856\) gives \(M_1^B>1.874856/1.000059-10^{-10}>1.87474\). The other inequalities in (3) and the earlier \(M_0,M_1\) bounds follow identically, including the maximum by comparison at every site. The global error allowance is substantially narrower than each stated final bound.

The geometric-tail and final-ratio inequalities use exact BigInt calculations in check-D-ratio-tail.js. The existing 513-phase beta residual code in 4361 suffices using the sharper analytic curvature interpolation above. No uncontrolled numerical error is used for the mathematical sign. The conclusion is specific to the sequentially isolated reward coefficient; it supplies neither a fine-speed sign nor a claim that the fine-speed correction itself exists.

The relative floating error proof, shifted Poisson lower bound, Wallis reflection constant, directed geometric-tail calculation and coefficient comparison were independently audited; the exact rational tail checker was independently replayed.

The C++ guarded source was replayed to generation 4,000,000 with exit status 0 and all adaptive-boundary, same-parity monotonicity, and moment assertions passing. Independent cold audit reconstructed the relative error table and exact directed tail guards. The terminal-ratio arithmetic checker also passed independent exact replay. There is no claim that the sign transfers to the stationary next-order speed.