---
title: "Separable derangements and a conditioned Schröder spine"
subtitle: "Expert-review draft"
date: "18 December 2026"
documentclass: article
fontsize: 11pt
geometry: margin=1.0in
colorlinks: true
linkcolor: blue
urlcolor: blue
---

## Abstract

If \(q_n\) is the probability that a uniform separable permutation of size \(n\) has no fixed point, then
\[
q_n=\frac{C_{\mathrm{sep}}}{(\log n)^2}\left(1+O((\log n)^{-1/5})\right).
\]
The positive constant is \(C_{\mathrm{sep}}=\tfrac12 V(0)(1+1/P(0))\), where \(V\) is the uniquely normalized harmonic function of a killed displacement walk and \(P\) denotes its one-step survival probability. We prove the exact large-displacement occupation constant in the critical Boltzmann tree, the survival equivalent for the infinite killed spine, the transfer to the finite tree, and a total-variation limit for growing prefixes of the spine of a conditioned separable derangement. The constant is characterized, not numerically evaluated.

## 1. Background and combinatorial model

Vincent Vatter [1] asked about fixed-point-free elements of permutation classes. Robert Dougherty-Bliss, Alejandro B. Galván, Michaela A. Polley and David Shuster [2] developed finite diagonal recurrences and polynomial-time enumeration for separable derangements, established the exponential growth constant, and posed two asymptotic conjectures. Public proofs and a quantitative supplement on Cinna Davis’s research site [3–5] established vanishing of the ratio, refuted the power-law asymptotic in [2, Conjecture 14], and bounded the ratio between inverse powers of the logarithm. We use that work's spine and diagonal-occupation framework, and give the needed occupation estimates below. Specifically, the recurrence and second moment are from [3, 4], and the Green supersolution is from [5]. Our claims concern the specified exact equivalent and ancestry law, not first discovery of the tree model, the vanishing limit, or its logarithmic scale.

A separable permutation is generated from the singleton by direct and skew sums. At each nonleaf, recursively take its maximal direct- or skew-sum decomposition into indecomposable factors of that type. A permutation of size at least two cannot be both direct- and skew-decomposable (their first proper prefix sets would be incompatible); the maximal decompositions in either operation are unique by cutting at all permissible prefix sizes. The result is a rooted ordered Schröder tree (no unary vertices) with alternating internal signs \(+,-\). Conversely an alternating signed tree is recovered from its permutation by these maximal decompositions, since none of its internal children can decompose in the parent's operation. For \(n\ge2\) each unsigned tree yields exactly two permutations, one per root sign, so a uniform separable permutation has independent uniform root sign and uniform tree shape.

Let \(s_n\) count unsigned trees with \(n\) leaves, and \(S(z)=\sum_{n\ge1}s_nz^n\). Root decomposition gives \(S=z+S^2/(1-S)\), hence
\[
S(z)=\frac{1+z-\sqrt{1-6z+z^2}}4,\quad
\rho=3-2\sqrt2,\quad s=S(\rho)=1-1/\sqrt2 .
\]
The discriminant factors as \((1-z/\rho)(1-\rho z)\), so the binomial coefficient asymptotic at the unique nearest branch point gives
\[
s_n\rho^n = \frac{\sqrt{1-\rho^2}}{8\sqrt{\pi}}n^{-3/2}(1+O(n^{-1})).
\]
The critical Boltzmann tree has probability \(\rho^n/s\) for each shape of size \(n\). Equivalently it is an ordered Galton–Watson tree with \(p_0=\rho/s,\ p_1=0,\ p_k=s^{k-1}\) for \(k\ge2\), as follows either by root factorization or telescoping \(\sum_{v\ {\mathrm{internal}}}(k_v-1)=n-1\). Here \(\sum k p_k=1\). Let \(\kappa=\tfrac12\sum k(k-1)p_k=2\sqrt2-2\).

A **record** at a spine step specifies the arity \(k\), continuation index \(i\), and all \(k-1\) sibling shapes. In the independent infinite spine law, each \((k,i)\) has probability \(p_k\), and each listed sibling is independently Boltzmann. A prescribed finite sequence of records of total side size \(L_{\mathrm{rec}}\) has probability \(\rho^{L_{\mathrm{rec}}}\), since \(s^{k-1}\) cancels the sibling normalizations. At a positive node the child displacement (value minus position) shift is zero; at a negative node it is the sum of sizes of siblings to its right minus the sum to its left. Let \(J\sim\nu\) be this displacement of the continuation in a negative record. The records alternate signs, independently with the same unsigned law. Positive siblings are tested for a hit at the negative of the current cumulative displacement. If \(h_\pm(d)\) is the hit probability on diagonal \(d\) for a Boltzmann tree of sign \(\pm\), then the probability all side subtrees at a positive test miss is
\[
P(x)=\sum_{k\ge2}k p_k(1-h_-(-x))^{k-1}.
\]
The child sign of those subtrees is negative. Define \(Kf(x)=P(x)\mathbb Ef(x+J)\), with killing before the jump. The positive-root process starts at \(0\); the negative-root process starts with one ordinary negative record, hence at \(J\). One may append an unused jump after the last survival test; this leaves its survival probability unchanged.

## 2. Critical occupation and the Green function

Let \(Q(t)=S(\rho e^{it})\). In a negative record, summing over the numbers of siblings on either side gives \(\widehat\nu(t)=|1-Q(t)|^{-2}-1\). To see this, each sibling contributes \(S(\rho e^{\pm it})/s\), and \(p_k=s^{k-1}\) cancels the \(s\)'s; the pair of geometric series includes an empty pair, which is subtracted. The Puiseux expansion gives \(Q(t)=s-\tfrac14\sqrt{1-\rho^2}e^{-i\pi/4}\sqrt t+O(t)\) for \(t\downarrow0\). Put \(a=\sqrt{1-\rho^2}\); then \(1-\widehat\nu(t)=a\sqrt{|t|}+O(|t|)\). The law \(\nu\) has every nonzero integer in its support, already from binary records; hence the transform is bounded in modulus strictly below one on compact subsets of the punctured circle. In particular \(\sup_d\nu^{*j}(d)=O(j^{-2})\) by Fourier inversion. The Green function \(G=\sum_{j\ge0}\nu^{*j}\) has Fourier multiplier \((1-\widehat\nu)^{-1}\): finite sums are dominated by \(2/(1-\widehat\nu)\), integrable near zero. Subtracting the cutoff singularity \(a^{-1}|t|^{-1/2}\) leaves an absolutely continuous periodic remainder with integrable derivative, by the convergent Puiseux series. The cosine integral thus gives
\[
G(d)=c_G |d|^{-1/2}+O(|d|^{-1}),\qquad c_G=(a\sqrt{2\pi})^{-1},
\]
and \(G\asymp(1+|d|)^{-1/2}\) everywhere by positivity.

Write \(M_\pm(d)\) for the expected number of occupants of \(d\). Summing over the unique path to a leaf uses the size-biased step law: the two depths following each number \(j\) of negative steps both contribute \(p_0\nu^{*j}\) for positive root, while negative root contributes only once at \(j=0\). Thus \(M_+=2p_0G\), \(M_-=2p_0G-p_0\delta_0\). An ordered pair of distinct leaves on the same diagonal cannot separate at a negative node: for two consecutive children of sizes \(u,v\), the shifts differ by \(u+v\), whereas intrinsic ranges are bounded by \(u-1,v-1\). Pairs first separating at a positive node contribute \(2\kappa M_-^2\) at their local displacement, by independent children. Summing over the path to that node bounds the second factorial moment by \(2\kappa(G*M_-^2)(d)\). The convolution of \((1+|x|)^{-1/2}\) and \((1+|x|)^{-1}\) is \(O((1+|d|)^{-1/2}\log(2+|d|))\): divide into \(|x|\le |d|/2\), \(|d|/2<|x|\le2|d|\), and the remaining tail. Cauchy–Schwarz therefore gives
\[
h_\pm(d)\gg(\sqrt{1+|d|}\log(2+|d|))^{-1}.
\]

Let \(\psi(u)=\sum_{k\ge2}p_k[1-(1-u)^k]\) for \(0\le u\le1\), so \(0\le\psi(u)\le u-p_2u^2\). Negative child events are disjoint by the interval argument; at positive nodes they are independent. Consequently
\[
h_+=p_0\delta_0+h_--W,\quad h_-=p_0\delta_0+\nu*h_+,\qquad
W=\sum_{k\ge2}p_k[kh_--1+(1-h_-)^k].
\]
Here \(p_2h_-^2\le W\le\kappa h_-^2\), and Taylor gives \(W=\kappa h_-^2+O(h_-^3)\). Inversion of each permutation preserves root sign and negates displacement, so all these functions are even. The depth-truncated two-step iteration from zero of \(T(f)=p_0\delta_0+\psi(\min(1,p_0\delta_0+\nu*f))\) increases to \(h_+\): each iteration corresponds to allowing two more levels of candidate leaves, with the full sizes still used in negative shifts.

For the complementary upper bound we give the Green supersolution argument. For a sufficiently large fixed integer \(R\), let \(w_R(e)=c_R/(|e|\log^2|e|)\) on \(|e|\ge R\), zero otherwise, with total mass one; \(c_R\asymp\log R\). The function \(F_0=G-G*w_R\) satisfies
\[
 F_0(d)\asymp G(d)\min\{1,\log R/\log(2+|d|)\}>0.
\]
For \(|d|<R/4\), the convolution is \(O(c_R/(\sqrt R\log^2 R))\), at most an \(O(1/\log R)\) fraction of \(G(d)\). Otherwise put \(r=|d|\). The tail \(|e|>2r\) contributes \(G(d)\sum_{|e|>2r} w_R(e)\) plus an error \(O(c_R/(\sqrt r\log^2 r))\). The middle range \(r/2<|e|\le2r\) has the same absolute error by summing \(G\) over a range of length \(O(r)\). In the range \(|e|\le r/2\) pair the terms at \(e,-e\); the leading power's Taylor error is \(O(e^2r^{-5/2})\), and the Green remainder is \(O(r^{-1})\). Summing gives \(O(c_R/(\sqrt r\log^2 r)+r^{-1})\), uniformly smaller than the tail main term as \(R\) grows. This proves the displayed comparison.

Now \((I-\nu*)F_0=\delta_0-w_R\). Choose \(M\) so that \(MF_0(0)\ge1\) and \(Mw_R\le p_2(MF_0)^2\), possible since \(w_R/F_0^2\) is bounded. Set \(F=\min(1,MF_0)\). Where \(F=1\), \(T(F)\le1\). Else \(d\ne0\) and \(r_0=(\nu*F)(d)\le F(d)+Mw_R(d)\); if \(r_0\le F(d)\) then \(\psi(r_0)\le F(d)\), and otherwise \(\psi(r_0)\le r_0-p_2F(d)^2\le F(d)\). Thus \(T(F)\le F\). By iteration, \(h_+\le F\), and \(h_-\le 2h_+\) for large displacements since \(h_-\to0\) and \(h_--h_+=W\le\kappa h_-^2\) off zero. Together these bounds give \(h_\pm(d)\asymp(\sqrt{1+|d|}\log(2+|d|))^{-1}\).

Iterating the recurrence for \(h_+\) now gives \(h_+=2p_0G-G*W\): the residual \(\nu^{*j}*h_+\) tends to zero using the uniform local bound and \(h_+(d)\to0\). The preceding upper bound gives \(W(d)=O(1/(|d|\log^2|d|))\) at infinity. Dividing the Green representation by \(G(d)\) and taking \(|d|\to\infty\) gives \(\sum W=2p_0\). Indeed restrict to a finite set of \(e\) where the quotient \(G(d-e)/G(d)\to1\); outside that set and with \(|d-e|\ge |d|/2\) the quotient is bounded; the remaining interval near \(d\) contributes only \(O(1/\log^2|d|)\). The original ratio \(h_+(d)/G(d)\) tends to zero.

### The exact occupation constant

For integers \(r\ge3\) put \(A(r)=\sum_{|e|>r}W(e)\asymp1/\log r\). The saturated Green representation gives
\[
h_+(r)-G(r)A(r)
=\sum_{|e|\le r}W(e)[G(r)-G(r-e)]-\sum_{|e|>r}W(e)G(r-e).
\]
For \(1\le |e|\le r/2\), pair \(e,-e\). Taylor expansion of the leading Green power shows
\[
\left|G(r)-\frac{G(r-e)+G(r+e)}2\right|
\le C\big(e^2 r^{-5/2}+r^{-1}\big).
\]
The error on this range is \(O(r^{-1/2}\log^{-2}r+r^{-1})\): split the weighted sum \(\sum_{e\le r/2}e^2W(e)=O(r^2/\log^2 r)\) at \(\sqrt r\), and use \(\sum_e W(e)<\infty\) for the remainder. The term at \(e=0\) vanishes. For \(r/2<|e|\le2r\), use \(W(e)\le C/(r\log^2 r)\) and \(\sum_{|f|\le3r}G(f)\le C\sqrt r\) to bound both terms by \(O(r^{-1/2}\log^{-2}r)\). On \(|e|>2r\) sum \(C|e|^{-3/2}\log^{-2}|e|\) to get the same error. Therefore
\[
h_+(r)=G(r)A(r)+O(r^{-1/2}\log^{-2}r+r^{-1}).
\]
All errors are \(o(G(r)A(r))\), and \(W(r)=o(h_+(r))\) gives the same equivalent for \(h_-\).

It follows that \(W(r)\sim\kappa c_G^2A(r)^2/r\). Evenness gives \(A(r-1)-A(r)=2W(r)\) and the two-sided orders imply \(A(r-1)/A(r)\to1\). Thus
\[
\frac1{A(r)}-\frac1{A(r-1)}
=\frac{2W(r)}{A(r)A(r-1)}
\sim\frac{2\kappa c_G^2}{r}.
\]
Summing and using the preceding equivalent yields \(1/A(r)\sim2\kappa c_G^2\log r\).

The preceding bounds give the useful quantitative version. The displayed convolution error is \(O(1/\log r)\) relative to \(c_G A(r)/\sqrt r\), and \(W(r)=O(1/(r\log^2 r))\) is yet smaller. Hence
\[
 W(r)=\frac{\kappa c_G^2 A(r)^2}{r}\bigl(1+O(1/\log r)\bigr),\qquad
\frac1{A(r)}-\frac1{A(r-1)}
=\frac{2\kappa c_G^2}{r}+O(1/(r\log r)).
\]
Summing gives \(1/A(r)=2\kappa c_G^2\log r+O(\log\log r)\), and therefore
\[
 h_\pm(d)=\frac{1}{2\kappa c_G\sqrt{|d|}\log |d|}
 \left(1+O\!\left(\frac{\log\log|d|}{\log|d|}\right)\right).
\]
Because the arity law has finite factorial moments of every fixed order, \(P^{-1}-1=2\kappa h_-+O(h_-^2)\) at infinity. It follows that, for \(L(x)=\log(2+|x|)\) and \(b=(2c_G)^{-1}\),
\[
 P(x)^{-1}-1=\frac{2b}{\sqrt{|x|}L(x)}
 \left(1+O\!\left(\frac{\log L(x)}{L(x)}\right)\right).
\]
At finite \(x\), \(0<P(x)<1\): every displacement has positive occupation (also from the positive second-moment lower bound), while for \(d\ne0\) a singleton misses and for \(d=0\) the two-leaf negative tree misses; the binary arity term then gives a uniform positive lower bound on \(P\).

## 3. The logarithmic jump generator

With $a=\sqrt{1-\rho^2}$, the Puiseux expansion of the real even transform gives
$$\nu(k)=A|k|^{-3/2}+O(|k|^{-2}),\qquad A=\frac{a}{2\sqrt{2\pi}},\qquad |k|\to\infty.$$
To justify it, subtract $-a\eta(t)|t|^{1/2}$ with a smooth even cutoff equal to 1 near zero. The rest is smooth off zero and its local expansion is $1+b_1|t|+O(|t|^{3/2})$ with convergent one-sided Puiseux series to justify termwise derivatives. The second distributional derivative of the remainder is a finite signed measure (possible finite jump at zero of the first derivative, integrable $O(|t|^{-1/2})$ second derivative otherwise), so its coefficients are $O(|k|^{-2})$. For the leading term integrate once by parts in the positive-half cosine integral; the remaining leading sine integral is $a/(2\pi |k|)$ times $\int_0^\infty t^{-1/2}\sin(|k|t)\,dt$. Replacing the cutoff version with the displayed integral costs $O(|k|^{-2})$, since the away-from-zero difference vanishes near zero, tends to zero at infinity, and has integrable derivative. The other cutoff derivative term also costs $O(|k|^{-2})$. Rescaling and $\int_0^\infty t^{-1/2}\sin t\,dt=\sqrt{\pi/2}$ give the stated coefficient.

Let $\ell(x)=\log(2+|x|)$, $J\sim\nu$ and $\Delta=\ell(x+J)-\ell(x)$. For $|x|\to\infty$,
$$\mathbb E\Delta=b|x|^{-1/2}+O(|x|^{-1/2-\gamma}),\qquad \mathbb E\Delta^2=O(|x|^{-1/2}),\qquad
b=2\pi A=\frac1{2c_G},$$
for example with $\gamma=1/32$. By evenness it suffices to prove this for integer $x>0$. For the first estimate, pair positive and negative $k$. For $k\le x/2$ the paired log difference has magnitude at most $C(k/x)^2$ by Taylor's theorem on the positive half-line. For $x/2<k\le2x$ the individual differences have magnitude at most $C+\log^+(x/(2+|x-k|))$, and for $k>2x$ at most $C+\log(k/x)$. Consequently the $O(k^{-2})$ kernel error sums to $O(x^{-1})$: on the middle interval use $\sum_{|j|\le x}\log^+(x/(2+|j|))=O(x)$ by elementary integral comparison. The same division, bounding *individual* small increments by $Ck/x$, middle squared-log sums by $O(x)$, and the large log-squared tail by integration, gives the second moment estimate from $\nu(k)\le C(1+|k|)^{-3/2}$.

For the first moment's main kernel, rescale $u=k/x$; multiplying by $\sqrt{x}$ gives the Riemann sum of $A u^{-3/2}\log|1-u^2|$ with mesh $1/x$, except that the two numerator log factors are actually $1+u+2/x$ and $|1-u|+2/x$, and denominator $(1+2/x)^2$. Write $\varepsilon=x^{-1/8}$ and exclude $u<\varepsilon$, $|u-1|<\varepsilon$, $u>\varepsilon^{-1}$. Both true sums and limiting integrals from these intervals are $O(\varepsilon^{1/2}\log x)$: use the small paired Taylor bound, the middle individual-log bound (there are $O(\varepsilon x+1)$ terms each $O(\log x)$), and the large paired logarithmic bound with integrable $u^{-3/2}(1+\log u)$. The corresponding exact integrals satisfy the same order by integrating the log singularity. On the remaining intervals, replacement of the regularized logs by the limiting expression contributes $O(x^{-1}\varepsilon^{-3/2})$ after summing: each log error is bounded by $C/(x\varepsilon)$ and the average of $u^{-3/2}$ for $u\ge\varepsilon$ is $O(\varepsilon^{-1/2})$. The limiting integrand's supremum and derivative are $O(x^{1/2})$ there: derivative terms are bounded by $C(\varepsilon^{-5/2}\log x+\varepsilon^{-5/2})$. Therefore the ordinary Riemann error over intervals of total length at most $x^{1/8}$, allowing partial mesh cells at their endpoints, is $O(x^{-3/8})$. This proves the claimed generator remainder with $\gamma=1/32$.

For its constant, integration by parts on the separated intervals $(0,1-\delta)$ and $(1+\delta,\infty)$, then continuation to $\delta\downarrow0$, gives
$$\int_0^\infty u^{-3/2}\log|1-u^2|\,du
=4\,\mathrm{PV}\int_0^\infty\frac{u^{1/2}}{u^2-1}\,du
=2\int_0^1\frac{t^{-3/4}-t^{-1/4}}{1-t}\,dt =2\pi.$$
Boundary terms at zero and infinity vanish; the two near-one boundary terms cancel in the limit, as their difference is $O(\delta|\log\delta|)$ up to an $O(\delta)$ term. Substituting $t=u^2$ and reflecting the above-one half by $t\mapsto 1/t$ gives the middle-to-final expression; cutoffs after transforms differ from symmetric by $O(\delta^2)$, which changes the principal value by $O(\delta)$. Finally let $t=s^4$, obtaining $\int_0^1(t^{-3/4}-t^{-1/4})/(1-t)dt=4\int_0^1(1+s^2)^{-1}\,ds=\pi$. Thus no special-function integral is needed.

## 4. The killed-spine harmonic function and survival

There is a unique real \(K\)-harmonic function \(V\) with \(V(x)/L(x)^2\to1\) as \(|x|\to\infty\). It is strictly positive, even, and \(V(x)=L(x)^2+O(L(x)\log L(x))\) at infinity. For each fixed starting state \(x\),
\[
 K^H\mathbf 1(x)=\frac{V(x)}{4(\log H)^2}
 \left(1+O_x\!\left(\frac{\log\log H}{\log H}\right)\right).
\]
The equivalent for any fixed starting law with finite \(L^2\) moment has the same prefactor with \(V(x)\) replaced by its expectation. For the particular starting law \(\nu\) the same relative error rate holds, as verified in §5. The notation \(\ell\) in the generator calculation denotes the same function as \(L\).

### Matching barriers and normalized harmonicity

For fixed real \(d\), put \(g_d(t)=t^2+dt\log t\) and \(F_d(x)=g_d(L(x))\). For \(t\ge\log 2\), \(g_d''(t)\) is bounded; Taylor's estimate with the two increment moments gives
\[
\mathbb E F_d(x+J)-F_d(x)
=\frac{b}{\sqrt{|x|}}\bigl[2L(x)+d(\log L(x)+1)+O_d(1)\bigr].
\]
Here \(g_d'(L(x))O(|x|^{-1/2-\gamma})=O_d(|x|^{-1/2})\). Writing \(l=L(x)\) and \(E(x)=O(\log l/l)\) for the relative killing error, the corresponding killing term is
\[
(P(x)^{-1}-1)F_d(x)
=\frac b{\sqrt{|x|}}\bigl[2l+2d\log l+2lE(x)+2d(\log l)E(x)\bigr].
\]
The last summand is \(o_d(\log l)\), and the implicit bound on \(2lE(x)\) is independent of \(d\). Taking \(D\) larger than this bound's constant makes \(F_D\) superharmonic and \(F_{-D}\) subharmonic for large \(|x|\). Since \(K1=P<1\), adding \(C\) to \(F_D\) and subtracting \(C\) from \(F_{-D}\) preserves the inequalities and can enforce both on the remaining finite core. Choose \(C\) so that the resulting functions \(F_+\), \(F_-\) satisfy \(F_-\le L^2\le F_+\), \(F_+>0\) everywhere. Although \(F_-\) may be negative in the core, it is bounded below.

Let \(T_R\) be the first alive arrival at \(|x|\ge R\), or infinity if none occurs. Give the cemetery point value zero for all functions. For \(|x|<R\), let
\[
V_R(x)=\mathbb E_x[L(X_{T_R})^2;T_R<\infty],
\]
and define \(V_R=L^2\) on \(|x|\ge R\). Set \(\delta_R=\min_{|z|<R}(1-P(z))\), which is at least \(c/(\sqrt R\log R)\) for all large \(R\), by the killing expansion at infinity and strictly positive finite-core killing. The survival probability while staying inside to time \(t\) is at most \((1-\delta_R)^t\). Optional stopping at the first exit or killing, truncated by time \(t\), shows \(F_-\le V_R\le F_+\) as \(t\to\infty\): inside residual terms vanish since the barrier values are bounded on the finite interval, and exit terms converge by monotone convergence after adding a fixed bound for negative values (or by absolute convergence using exit integrability from \(F_+\)). The stopped barrier inequalities therefore hold for all starts. The first-step identity gives \(K V_R=V_R\) in the interior.

Diagonal subsequence compactness, \(0\le V_R\le F_+\), and integrability of \(F_+(x+J)\) at every fixed start imply a harmonic limit \(V\) by dominated convergence. The matching barriers give the stated normalization and error at infinity. A large state has positive \(V\), so one-step access proves strict positivity everywhere. Evenness follows by symmetry (indeed every \(V_R\) is even).

For any other real harmonic \(U\) with the same normalization, \(|U|\ll1+L^2\). Optional stopping on a fixed ball gives \(U(x)=\mathbb E_x[U(X_{T_R});T_R<\infty]\); the residual inside term vanishes by geometric killing, and the exit expectation is absolutely integrable by \(F_+\). The same holds for \(V\). Uniformly on the outside of a large ball \(|U-V|\le\varepsilon V\), so \(|U(x)-V(x)|\le\varepsilon V(x)\). Sending first \(R\) large and then \(\varepsilon\downarrow0\) proves uniqueness and convergence of the full exhaustion \(V_R\) pointwise.

### Sharp exit and time survival

For \(|x|<R\), the same stopping identity gives \(V(x)=\mathbb E_x[V(X_{T_R});T_R<\infty]\). Put \(M=R(\log R)^{10}\). Uniformly over each live pre-exit state \(z\) with \(|z|<R\), the expected one-step \(V\)-weight delivered to \(|z+J|>M\) is \(O(M^{-1/2}(\log M)^2)\), by \(V(y)\ll L(y)^2\), \(|J|\ge M-R\), and the jump tail estimate summed with the logarithmic weight. The expected number of live pre-exit steps is at most \(1/\delta_R\); hence total exit weight beyond \(M\) is \(O((\log R)^{-2})\). On \(R\le |y|\le M\), the two barriers give uniformly
\[
V(y)=(\log R)^2\left[1+O\left(\frac{\log\log R}{\log R}\right)\right].
\]
Since \(V\) has a uniformly positive infimum, and exit weight beyond \(M\) controls the corresponding exit probability by \(\inf_{|y|>M}V(y)\gg(\log R)^2\), this proves uniformly for \(|x|<R\)
\[
e_R(x):=\mathbb P_x(T_R<\infty)=
\frac{V(x)}{(\log R)^2}
\left[1+O\left(\frac{\log\log R}{\log R}\right)\right].
\]

For the upper time bound take \(R_-=H^2/(\log H)^8\); survival with no exit by \(H\) is at most \(\exp(-\delta_{R_-}H)\ll \exp(-c(\log H)^3)\). Otherwise an alive exit has occurred, so the upper bound is \(e_{R_-}(x)+\exp(-\delta_{R_-}H)\). For the lower bound take \(R_+=H^2(\log H)^8\). An alive exit eventually, not by time \(H\), implies survival up to \(H\). The probability of an early alive exit is bounded by the probability of an early exit of the coupled unrestricted walk. For fixed start (indeed \(|x|\le R_+/2\)), the latter is \(O(H/\sqrt{R_+})\): a jump larger than \(R_+/2\) is union-bounded, and for all other jumps use the triangle inequality and Markov on their truncated absolute sum. This is \(O((\log H)^{-4})\). Both radii satisfy \(\log R_\pm=2\log H+O(\log\log H)\). Combining proves the claimed coefficient and error. The scaled survival probabilities are bounded by \(C V(x)+1\) for all starts: use the upper argument inside \(R_-\), and the trivial bound outside, where \(V(x)\gg(\log H)^2\). Dominated convergence thus handles random starting laws.

For any fixed integer \(k\) and any alive path \((x_0,\ldots,x_k)\) with \(x_0=x\), its probability conditioned on survival to \(H\) is its path \(K\)-weight times \(\mathbb P_{x_k}(\mathrm{alive\ at}\ H-k)/\mathbb P_x(\mathrm{alive\ at}\ H)\), which converges to the weight times \(V(x_k)/V(x)\). Harmonicity makes the limit a probability distribution corresponding to the Markov kernel \(K(x,y)V(y)/V(x)\). Pointwise convergence on the countable path space to a distribution of mass one gives total variation convergence.



## 5. Finite derangement asymptotic

Let \(q_n\) denote the finite derangement proportion. Then
\[
q_n=\frac{C_{\mathrm{sep}}}{(\log n)^2}\left(1+O((\log n)^{-1/5})\right),
 \qquad C_{\mathrm{sep}}=\frac{V(0)}2\left(1+\frac1{P(0)}\right)>0 .
\]
In particular the number of separable derangements satisfies
\[
 b_n\sim \frac{\sqrt{1-\rho^2}}{4\sqrt{\pi}}\,
 C_{\mathrm{sep}}\,\rho^{-n}n^{-3/2}(\log n)^{-2},
\]
using exactly two root signs for every \(n\ge2\) and the shape asymptotic in §1.

### 5.1. Full spine records and measurement at a random displacement

Keep all off-spine child trees in every recorded level of the independent infinite spine. In the positive-root case take the first \(H\) positive levels and their \(H-1\) preceding/interleaved negative levels. In the negative-root case take \(H\) of each. Stop immediately after recording the \(H\)-th positive level. Let \(A_H\) be the event that no side subtree at a recorded positive level hits global displacement zero. Let \(L_{\mathrm{rec}}\) be total recorded side leaves and \(D\) the sum of the negative increments, which is the shift of the deepest unrecorded subtree. Both root signs use the same notation separately. The deepest subtree is rooted at a negative level. Let \(B_{m,\pm}(d)\) denote the probability that the uniform \(m\)-leaf Schröder shape with prescribed root sign \(\pm\) has a point at displacement \(d\); a leaf's sign has no effect.

For the Boltzmann size law \(p_m=\rho^m s_m/s\), we have \(p_m\asymp m^{-3/2}\), where \(s_m\) counts Schröder shapes, \(s=1-1/\sqrt2\) and \(\rho=3-2\sqrt2\). Its displacement occupation is \(h_\pm(d)=\sum_m p_m B_{m,\pm}(d)\). By §2, the uniform bound \(h_\pm(d)\le C/[\sqrt{1+|d|}\log(2+|d|)]\) holds. Consequently for either root sign,
\[
\sum_{m=\lceil 2n/3\rceil}^{n}\ \sum_{|d|\le n} B_{m,\pm}(d)
\le Cn^{3/2}\sum_{|d|\le n}h_\pm(d)
\le \frac{Cn^2}{\log n}.
\tag{1}
\]
For the last inequality split the sum at \(\sqrt n\), bounding smaller terms by \(O(n^{1/4})\) using the inverse-square-root envelope and the rest by \(O(\sqrt n/\log n)\). The new point is to randomize both terminal size and displacement on a two-dimensional spread, so this average controls the suffix that remains after the survival event.

### 5.2. Two-dimensional concentration of late negative records

For \(M\) independent ordinary negative records, let \(Q_j\) be their respective total side sizes and \(J_j\) their signed increments. Then
\[
\sup_{l,d\in\mathbb Z}
\Pr\left(\sum_{j\le M}Q_j=l,\ \sum_{j\le M}J_j=d\right)
\le C M^{-4}.
\tag{2}
\]
Proof: at each record there is a fixed probability \(p_2>0\) of either binary category (arity two, spine child is respectively left or right). Conditional on a binary category, its sole sibling size \(N\) has the critical Boltzmann size law, and \((Q,J)=(N,+N)\) or \((N,-N)\), respectively. With probability \(1-O(e^{-cM})\) each category occurs at least \(c'M\) times by binomial Chernoff estimates. Condition on all arities and continuation indices and the whole nonbinary records. The remaining sibling sizes are independent, and the two binary subsums \(S_+\), \(S_-\) are independent. For the Boltzmann size law, \(\sup_k\Pr(N_1+\cdots+N_r=k)\le Cr^{-2}\): its characteristic function \(S(\rho e^{it})/s\), with \(S(z)=(1+z-\sqrt{1-6z+z^2})/4\), has modulus at most \(e^{-c\sqrt{|t|}}\) near zero by its one-sided Puiseux expansion, and uniformly less than one away from zero, since every positive integer has positive mass. Fourier inversion then gives \(O(r^{-2})\) by integrating \(e^{-cr\sqrt{|t|}}\). The integer linear map \((S_+,S_-)\mapsto(S_++S_-,S_+-S_-)\) is injective, irrespective of parity restriction. Multiply the two concentration factors and add the exponentially rare bad-category event. This proves (2).

### 5.3. Controlling side size and the terminal subtree

Let \(H=\lfloor\sqrt n/(\log n)^\delta\rfloor\), where later we take \(\delta=1/5\). Write \(h=\lfloor\sqrt H\rfloor\) and \(H_0=\lfloor H/2\rfloor\). Split records at the moment immediately after the \(h\)-th positive level. At a record the side size \(Q\) has tail \(O(u^{-1/2})\): given arity \(k\), union-bound the \(k-1\) siblings at size \(u/(k-1)\) and average the resulting factor \((k-1)^{3/2}\) under the size-biased arity law. The same tail gives \(\mathbb E[Q;Q\le u]\ll \sqrt u\), so \(m\) records have overflow probability \(O(m/\sqrt u)\) by a union bound and Markov on the truncated sum. The early records have total side size exceeding \(n/6\) with probability \(O(h/\sqrt n)\) by the critical side-size tail \(O(u^{-1/2})\) and truncation/union bound from the Boltzmann size tail and the offspring law. For the late records the corresponding unconditional probability is \(O(H/\sqrt n)\), and their side sizes are independent of \(A_h\). Therefore
\[
\Pr(A_H,\ L_{\mathrm{rec}}>n/3)\le C h/\sqrt n+C\Pr(A_h)H/\sqrt n
=O((\log n)^{-2-\delta}).
\tag{3}
\]
Here \(\Pr(A_h)=O((\log n)^{-2})\) for either root sign by the exact survival result (or its upper bound).

Now split instead immediately after the \(H_0\)-th positive level. Condition on that entire prefix and all later positive records. The late \(M=H-H_0\) negative records are independent of this conditioning and have the unaltered law, even though late positive *hits* could depend on their shifts. We do not condition on any of those later hits, and use \(1_{A_H}\le1_{A_{H_0}}\). The local bound (2) supplies a bound \(C H^{-4}\) on each atom of the total pair \((L_{\mathrm{rec}},D)\) under this conditioning, since other contributions are fixed. Specifically the negative records determine their own independent sum; the conditioned positive record descriptors are the whole raw side trees and arity/continuation indices, not their cumulative-shift-dependent hit outcomes. On \(L_{\mathrm{rec}}\le n/3\) we have \(m=n-L_{\mathrm{rec}}\in[2n/3,n]\) and \(|D|\le L_{\mathrm{rec}}\le n\). By (1), for the terminal sign (or indeed for either sign) it follows that
\[
\mathbb E\,[1_{A_H}1_{\{L_{\mathrm{rec}}\le n/3\}}B_{n-L_{\mathrm{rec}},-}(-D)]
\le C\Pr(A_{H_0})H^{-4}\frac{n^2}{\log n}
=O((\log n)^{-2-(1-4\delta)}).
\tag{4}
\]
The map \((l,d)\mapsto(n-l,-d)\) is injective; thus there is no unidentified multiplicity factor in (4).

### 5.4. Exact finite transfer and prefactor

Whenever \(L_{\mathrm{rec}}\le n/3\), the contracted terminal subtree has more leaves than every recorded sibling; therefore the specified record is realized at the unique recursively largest child of the finite tree. Its probability in the uniform shape of size \(n\) is exactly \(s_{n-L_{\mathrm{rec}}}/s_n\), whereas the corresponding independent infinite record has probability \(\rho^{L_{\mathrm{rec}}}\). Uniformity of \(s_n\rho^n=c n^{-3/2}(1+O(n^{-1}))\) gives a finite-to-infinite record ratio at least \(1-C/n\) throughout \(L_{\mathrm{rec}}\le n/3\). Conditional on these records, the remaining subtree is a uniform shape of its required size and sign by the same bijection.

At any recorded negative level, write \(L_{\mathrm{prev}}\) for side leaves consumed before this level, \(Q\) for current side leaves, and \(u\) for the size of any examined side sibling. Its shift from this node includes the continuing subtree of size \(n-L_{\mathrm{prev}}-Q\) with one sign, and all other sibling contributions have total absolute value at most \(Q-u\). The incoming shift has absolute value at most \(L_{\mathrm{prev}}\) and the examined child's intrinsic displacement at most \(u-1\). Its displacement from the global target is therefore at least \(n-2(L_{\mathrm{prev}}+Q)+1>0\) on the stated side-size event. Thus no recorded negative side subtree can hit. Positive side subtrees do not hit on \(A_H\), and the only remaining requirement is that the terminal residual misses \(-D\).

Write \(q_{n,\pm}\) for uniform finite derangement probability conditional on root sign. Combining the exact ratio lower bound, (3), and (4), for \(\delta=1/5\) we get
\[
q_{n,\pm}\ge(1-C/n)\,
[\Pr_\pm(A_H)-O((\log n)^{-2-1/5})].
\tag{5}
\]
The plus sign has initial displacement zero, the minus sign initial \(J\). By the spine survival result,
\(\Pr_\pm(A_H)=(\log n)^{-2} c_\pm[1+O(\log\log n/\log n)]\), with \(c_+=V(0)\) and \(c_-=\mathbb E V(J)\). The stated error for the initial \(J\) law follows from the time sandwich in §4: it is uniform relative to \(V(x)\) for \(|x|\le H\) (the two chosen radii exceed \(2H\) and \(\inf V>0\)), while the excluded initial tail has \(\mathbb E[V(J); |J|>H]\ll H^{-1/2}(\log H)^2\), using jump decay and the global upper domination. Here \(\log H=\tfrac12\log n+O(\log\log n)\).

For the opposite bound choose \(H'=\lfloor\sqrt n/(\log n)^4\rfloor\). The exact finite record ratio gives \(q_{n,\pm}\le\Pr_\pm(A_{H'})+O((\log n)^{-4})\). Indeed the finite probability of a hit among the recorded positive siblings is at least \((1-C/n)\Pr(A_{H'}^c,L_{\mathrm{rec}}\le n/3)\); its complement gives the inequality. Use the same survival equivalent with error and average the two signs, which have probabilities exactly \(1/2\) for \(n\ge2\). Harmonicity at zero gives \(\mathbb E V(J)=V(0)/P(0)\), proving the formula and error term. No numerical value of the harmonic constant is asserted.

## 6. Conditional ancestry of finite derangements

### Uniformly long prefixes of the infinite conditioned walk

Write \(K^V(x,y)=K(x,y)V(y)/V(x)\). The law under \(\mathbb P_x\) of the first \(k=k(H)\) steps conditioned on survival to \(H\) converges in total variation to the first \(k\) steps of the \(K^V\) chain, whenever \(k=o(H/(\log H)^6)\). The same is true of the full marked side records up to those steps, with the V-tilted initial law in the random-start case.

For fixed \(x\), put \(T=H-k\) and \(R=T^2/(\log T)^8\). The survival equivalent for time \(T\) from \(y\) in §4 is uniform relative for \(|y|\le R\): the upper no-exit term is exponentially small; the lower early-exit large-radius bound is uniform on \(|y|\le R\); and \(\inf V>0\). Globally the scaled survival is bounded by \(C V(y)+1\). The tail under \(K^V\) is bounded by
\[
\Pr_x^V(|X_k|>R)\le
\frac1{V(x)}\mathbb E_x[V(S_k);|S_k|>R]
\ll_x \frac{k(\log R)^2}{\sqrt R}.
\]
Here \(S_k\) is the unrestricted walk, and the last bound follows from the same one-big-jump union plus truncated absolute-sum Markov estimate \( \Pr_x(|S_k|>u)\ll k/\sqrt u\) for \(u\ge2(|x|+1)\), followed by integration against the logarithmic weight (and the endpoint contribution \(L(R)^2\Pr(|S_k|>R)\)). Thus the \(K^V\) tail is \(o(1)\). On each path the density of the conditioned prefix law relative to the \(K^V\) law is
\[
\frac{K^{H-k}\mathbf 1(X_k)/V(X_k)}{K^H\mathbf 1(x)/V(x)}.
\]
It is globally bounded, and on the complementary good event tends uniformly to one. This proves TV convergence. For random \(\mu\), conditional initial laws converge in TV to the \(V\)-tilted law by dominated convergence; truncate the \(V\)-tilted initial law to a fixed finite set and use the fixed-start assertion, which therefore in fact holds for every fixed \(\mathbb E_\mu V<\infty\). For marked prefixes the same endpoint density calculation applies; after a positive survival test each next negative shift is still generated by a full independent negative record before the \(V\)-tilt. Omitting one trailing unused negative record to align the \(H\)-th survival test has no impact when \(k<H-1\).

### Finite derangement ancestry

Take \(H=\lfloor\sqrt n/(\log n)^{1/5}\rfloor\). Under a uniform finite separable derangement conditioned on either root sign, the first \(H\) recorded positive levels and their intervening negative levels (or a cemetery descriptor if unavailable) are within \(O((\log n)^{-1/5})\) total variation of the independent infinite record law conditioned on \(A_H\). To verify: the finite prefactor lower proof shows that on good records the unnormalized finite derangement measure dominates the independent \(A_H\) measure multiplied by \(1-C/n\) and by the terminal residual miss probability. Truncating bad total side-size records and subtracting terminal-hit weight loses \(O((\log n)^{-2-1/5})\) in unnormalized mass. The exact prefactor theorem says both unnormalized total masses are \(c_\pm(\log n)^{-2}+O((\log n)^{-2-1/5})\). These bounds on the negative part of the signed difference and the total-mass difference bound the sum of its positive and negative parts by that same order. Normalize by masses bounded below by \(c(\log n)^{-2}\). This includes any finite mass where the record is unavailable. 

Consequently deeply growing prefixes of \(k=o(\sqrt n/(\log n)^{31/5})\) positive steps under the finite derangement converge in total variation to the marked Doob \(V\)-spine, conditional on either root sign. With no root sign conditioning the two limiting sign probabilities are \(P(0)/(1+P(0))\) for positive and \(1/(1+P(0))\) for negative, by \(c_-=c_+/P(0)\). The negative-root initial marked level is originally an independent negative record, \(V(J)\)-tilted and normalized by \(\mathbb E V(J)\). This is a conditional ancestry law, not a claim about a whole untruncated conditioned tree.


## References and scope

1. Vincent Vatter, [*An assortment of problems in permutation patterns: unimodality, equivalence, derangements, and sorting*](https://dmtcs.episciences.org/en/articles/17543), §4; arXiv:2602.16355.
2. Robert Dougherty-Bliss, Alejandro B. Galván, Michaela A. Polley, and David Shuster, [*Enumerating separable derangements*](https://arxiv.org/abs/2608.27583v1), arXiv:2608.27583v1 (2026).
3. Cinna Davis’s research site, [proof of the separable derangement limit](https://itsdavis.com/solved-conjectures/results/separable-derangements-limit/proof/), online proof.
4. Cinna Davis’s research site, [proof refuting the proposed power-law asymptotic](https://itsdavis.com/solved-conjectures/results/separable-derangements-asymptotic/proof/), online proof.
5. Cinna Davis’s research site, [logarithmic bounds for separable derangements](https://itsdavis.com/solved-conjectures/results/separable-derangements-limit/logarithmic-bounds/), online supplement. The occupation lower-bound scale and occupation-map approach were also explored by [the Omega Institute project](https://github.com/the-omega-institute/trureturing/issues/15063), as acknowledged in that supplement.
6. Earlier project versions: [sharp order and occupation equivalent](https://github.com/blakestone-x/math/blob/424480f1eeab89abf8615b97630007689d9ecba0/Derangement-limits/separable-sharp-logarithmic-derangements-3657/theorem.md), [exact finite prefactor and killed spine](https://github.com/blakestone-x/math/blob/1663e00d97c98e249d7fbecdbab3ed4abc43ecf1/Derangement-limits/separable-exact-derangement-prefactor-3663/theorem.md), and [growing conditioned ancestry](https://github.com/blakestone-x/math/blob/b7ee6b544b41e71403a46a79c3cf5ad23273eb74/Derangement-limits/separable-derangement-conditioned-ancestry-3667/theorem.md).

Primary records checked on December 18, 2026. No numerical value of \(C_{\mathrm{sep}}\), monotonicity of \(q_n\), or convergence of the entire conditioned tree is asserted. The present manuscript is not itself a Lean formalization or evidence of external peer review.
