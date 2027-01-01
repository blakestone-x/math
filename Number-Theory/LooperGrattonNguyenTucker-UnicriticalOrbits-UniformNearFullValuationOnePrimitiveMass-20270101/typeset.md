# Uniform near-full valuation-one primitive prime mass in unicritical orbits

Blake Stone — January 1, 2027. Conditional consequence of OpenAI family 383, the moving-binary-forms theorem.

## Abstract

Classical primitive-divisor results in arithmetic dynamics, including the conditional theorems of Gratton–Nguyen–Tucker and Looper, give new prime divisors occurring to valuation one at sufficiently late iterates. We prove a stronger logarithmic mass law, uniform over all non-postcritically-finite algebraic parameters of bounded degree in their generated fields. For fixed \(d\ge2\), the product of valuation-one primitive prime ideals of the \(n\)-th critical-orbit term of \(X^d+c\) carries asymptotically its entire absolute logarithmic height, uniformly as \(n\to\infty\). We use the reported moving-binary-forms inequality of OpenAI, December 11, 2026, at one fixed iterate degree chosen from the requested accuracy. This removes coefficient-uniformity loss as \(c\) varies; elementary height growth and modular first returns then make the nonprimitive contribution negligible. The deduction is conditional on that reported theorem and does not assert an independently verified proof of abc or a first primitive-divisor existence theorem.

## 1. Statement and historical antecedents

Fix integers \(d\ge2\) and \(E\ge1\). Let \(c\) range over algebraic numbers of degree at most \(E\), with the natural parameter field
\[
 K=\mathbb Q(c),\qquad e=[K:\mathbb Q]\le E,
\]
such that the critical orbit of \(f_c(X)=X^d+c\) is infinite. Write
\[
 a_n=f_c^n(0),\qquad n\ge1,
 \quad H_c=1+h(c),
\]
with \(h\) the absolute logarithmic Weil height. Infinite orbit implies in particular that \(a_n\ne0\) for all \(n\ge1\): a return to the initial value 0 would make the sequence periodic.

For a finite prime ideal \(\mathfrak{p}\) of \(K\), write \(v_{\mathfrak{p}}\) for its integral normalized valuation. Call it a valuation-one primitive prime at \(n\) if
\[
 v_{\mathfrak{p}}(a_n)=1,\qquad
 v_{\mathfrak{p}}(a_j)\le0\quad(1\le j<n).
\]
Define the normalized logarithmic mass
\[
 Z_n(c)=\frac1e
 \sum_{\substack{\mathfrak{p}:\ v_{\mathfrak{p}}(a_n)=1\\
 v_{\mathfrak{p}}(a_j)\le0\ (1\le j<n)}}
 \log N\mathfrak{p} .
 \tag{1}
\]
For rational \(c=a/b\) in lowest terms with positive denominator \(b\), the terms have reduced expressions \(a_n=A_n/b^{d^{n-1}}\). Then \(\exp Z_n(c)\) is exactly the product of rational primes occurring to exponent one in \(A_n\) that divide no earlier numerator. Negative signs of early orbit values cause no difficulty.

**Theorem.** Assume the reported Theorem B (Moving binary forms) of OpenAI, *The abc conjecture*, December 11, 2026, for all fixed degrees over fields of bounded degree. Then
\[
 \sup_{\substack{[\mathbb Q(c):\mathbb Q]\le E\\
 f_c\ {\rm has\ infinite\ critical\ orbit}}}
 \left(1-\frac{Z_n(c)}{h(a_n)}\right)\longrightarrow0
 \qquad(n\to\infty).
 \tag{2}
\]
For sufficiently large \(n\) the denominator is positive uniformly in the parameters. Equivalently, for every \(\epsilon>0\) there exists \(N(d,E,\epsilon)\) such that for every such \(c\) and \(n\ge N(d,E,\epsilon)\),
\[
 (1-\epsilon)h(a_n)\le Z_n(c)\le h(a_n).
 \tag{3}
\]
Every sufficiently late term therefore has a valuation-one primitive prime (and one whose residue characteristic does not divide any prescribed finite set of rational primes), uniformly over these algebraic parameters. More substantially, the product of their norms to the power \(1/e\) is at least \(\exp((1-\epsilon)h(a_n))\). The conclusion is about logarithmic mass, not the number of prime divisors.

Historical antecedents must be distinguished carefully. Gratton, Nguyen and Tucker, *ABC implies primitive prime divisors in arithmetic dynamics*, arXiv [1208.2989](https://arxiv.org/abs/1208.2989), prove eventual existence of valuation-one primitive divisors for suitable fixed dynamics under abc. Holly Krieger, *Primitive prime divisors in the critical orbit of $z^d+c$*, proves uniform bounds on the cardinality of the ordinary Zsigmondy set for rational \(c\), independently of abc. Nicole R. Looper, *The abc-Conjecture implies uniform bounds on dynamical Zsigmondy sets*, [arXiv:1711.01507](https://arxiv.org/abs/1711.01507), actual Theorem 1.1, derives uniform bounds for integral unicritical families over a fixed number field, assuming abc and additionally a Height Uniformity Conjecture in degree two, and gives uniform bounds on associated stable arboreal indices. These prior works are not displaced. The present statement is a stronger near-full valuation-one primitive logarithmic mass, uniform in all bounded-degree algebraic parameters in their natural fields, including nonintegral parameters; the proof does not use a separate Height Uniformity hypothesis. We do not claim first primitive-divisor existence, first uniform Zsigmondy bounds, or any new unconditional arboreal-index theorem.

## 2. Reported moving input

We assume the exact primary statement of OpenAI, *The abc conjecture*, December 11, 2026, Theorem B, [manuscript](https://github.com/openai/math/tree/main/preprints/The-abc-conjecture-December-11-2026), actual [TeX statement and normalization](https://github.com/openai/math/blob/main/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L163-L188). For each fixed field-degree bound \(E\), form degree \(R\ge3\), and tolerance \(\eta>0\), it asserts a coefficient-uniform inequality
\[
 (R-2-\eta)h(P)\le
 N_K^{(1)}(F,P)+C_{E,R,\eta}(1+h(F)+\delta_K)
 \tag{4}
\]
for every number field \(K\) of degree at most \(E\), every squarefree binary form \(F\) of degree \(R\) over \(K\), and \(P\in\mathbb P^1(K)\) off its zero divisor. Here \(\delta_K=\log|\operatorname{Disc}K|/[K:\mathbb Q]\), and \(N_K^{(1)}\) counts each finite prime of contact once with weight \(\log N\mathfrak{p}/[K:\mathbb Q]\), after separately normalizing the point coordinates and form coefficients to local primitive tuples. The proof below uses (4) for one fixed \(R\) depending on \(d,\epsilon\), not for degrees growing with the orbit index. It does not assume that any separate classical abc machine formalization verifies (4).

## 3. Uniform elementary orbit-height estimates

### 3.1. Height recurrence

For any algebraic number \(x\),
\[
 |h(f_c(x))-d h(x)|\le h(c)+\log 2.
 \tag{5}
\]
The upper inequality follows from \(f_c(x)=x^d+c\), the lower from \(x^d=f_c(x)-c\), and the usual sum inequality. In particular, iterating (5) gives absolute constants depending only on fixed \(d\) such that
\[
 h(a_n)\ll_d d^{n-1} H_c \qquad(n\ge1).
 \tag{6}
\]
For any fixed \(\ell\ge1\),
\[
 |h(a_n)-d^\ell h(a_{n-\ell})|
 \le \frac{d^\ell-1}{d-1}(h(c)+\log2)
 =O_{d,\ell}(H_c),\qquad n>\ell.
 \tag{7}
\]

### 3.2. Uniform lower growth over bounded-degree parameters

We claim there are \(\gamma_{d,E}>0\), \(n_0(d,E)\) such that
\[
 h(a_n)\ge \gamma_{d,E}d^{n-1}H_c
 \qquad(n\ge n_0(d,E))
 \tag{8}
\]
for all parameters in the theorem. This can be proved directly in the unicritical family, without invoking a separate conjecture on canonical heights.

At every nonarchimedean place where \(|c|_v>1\), the ultrametric inequality gives
\[
 |a_n|_v=|c|_v^{d^{n-1}},\qquad n\ge1,
\]
since \(|a_1|_v=|c|_v\), and the \(d\)-th power thereafter dominates \(c\). At an archimedean place where the ordinary embedded complex modulus of \(c\) is at least 4, the triangle inequality gives \(|a_{n+1}|_v\ge |a_n|_v^d/2\) and \(|a_{n+1}|_v\ge|a_n|_v\) using ordinary moduli (with the complex-place weight applied in the global height). Consequently the ordinary logarithm satisfies
\[
 \log |a_n|_v\ge d^{n-1}\log |c|_v-
 \frac{d^{n-1}-1}{d-1}\log2
 \ge \tfrac12 d^{n-1}\log|c|_v .
\]
All local terms making up \(h(c)\) outside these two classes sum to at most \(\log4\), since they are archimedean positive logarithms less than \(\log4\) and the normalized archimedean weights sum to one. Thus
\[
 h(a_n)\ge \tfrac12 d^{n-1}(h(c)-\log4).
\]
This proves (8) for parameters with \(h(c)\) greater than a fixed absolute threshold, with a positive absolute lower constant relative to \(H_c=1+h(c)\).

There are only finitely many algebraic \(c\) of degree at most \(E\) and height below that threshold by Northcott's theorem. For each of these with infinite critical orbit, all \(a_n\) belong to the same field \(K\) and are distinct; Northcott's theorem therefore implies that their heights are unbounded. Choose one \(n_c\) at which \(h(a_{n_c})>(h(c)+\log2)/(d-1)+1\). Iterating the lower inequality in (5) from that point gives
\[
 h(a_{n_c+t})\ge d^t\left(h(a_{n_c})-
                    \frac{h(c)+\log2}{d-1}\right),\qquad t\ge0.
\]
This gives a positive bound of the form (8) for that parameter and all \(n\ge n_c\). The finite minimum of the positive constants and finite maximum of the thresholds, combined with the preceding large-height estimate, prove (8). No effective enumeration of these finitely many parameters is needed for the asserted existence of the uniform threshold.

### 3.3. Root discriminant of the generated field

Since \(K=\mathbb Q(c)\) and \([K:\mathbb Q]\le E\), we have
\[
 \delta_K=O_E(H_c).
 \tag{9}
\]
For completeness take a primitive minimal polynomial \(u_e\prod_{i=1}^{e}(X-c_i)\in\mathbb Z[X]\). Its Mahler measure is \(\exp(eh(c))=|u_e|\prod_i\max(1,|c_i|)\), so \(|u_e|\le\exp(eh(c))\) and each conjugate has modulus at most \(\exp(eh(c))\). The number \(\beta=u_e c\) is an algebraic integer generating \(K\) (its monic polynomial is obtained by rescaling the primitive minimal polynomial). Its distinct conjugates have moduli at most \(\exp(2e h(c))\). Thus the nonzero discriminant of the order \(\mathbb Z[\beta]\), the product of their squared pairwise differences, has logarithm \(O_E(H_c)\). It is the field discriminant times the square of the order index. Taking absolute values and dividing by \(e\) proves (9). This is also why we choose the generated field rather than claim a bound independent of any arbitrarily ramified extension containing \(c\).

## 4. A nearly full radical and valuation-one mass

Fix \(\epsilon>0\); we can take \(0<\epsilon<1\). Choose a fixed \(\ell\ge1\) such that \(q=d^\ell> (2+2\eta)/(\epsilon/2)\), with for example \(\eta=1/4\). In particular \(q\ge3\). Put \(g(X)=f_c^\ell(X)\), a monic polynomial of degree \(q\). It is squarefree: by the chain rule
\[
g'(X)=d^\ell\prod_{j=0}^{\ell-1} f_c^j(X)^{d-1}.
\]
If some root of \(g\) were also a root of \(g'\), its forward orbit would hit 0 at an index \(j<\ell\), then hit 0 again at \(\ell\), giving \(f_c^{\ell-j}(0)=0\). This contradicts infinite critical orbit.

Let
\[
F(X,Y)=Y\,Y^q g(X/Y).
\]
This homogeneous degree-\(q+1\) form is squarefree: the \(q\) finite roots of \(g\) are distinct and none is at infinity, so \(Y\) contributes exactly one additional distinct root. Its coefficient projective height satisfies
\[
h(F)=O_{d,\ell}(H_c).
\tag{10}
\]
Indeed every coefficient of the fixed iterate \(g\) is a fixed polynomial with integer coefficients in \(c\), by repeatedly forming \(g_{j+1}(X)=g_j(X)^d+c\); the usual local polynomial evaluation estimates bound the height of each by \(O_{d,\ell}(H_c)\), and summing finitely many such bounds controls their joint affine and hence projective height.

Evaluate (4) at \(P=(a_{n-\ell}:1)\), \(n>\ell\), where \(F(P)=a_n\ne0\). At every finite prime \(\mathfrak{p}\) with \(v_{\mathfrak{p}}(c)\ge0\), the entire orbit and all coefficients of \(g\) are integral there. The coefficient of \(X^qY\) in \(F\) is 1, so the local form and the point are separately primitive without rescaling. Contact occurs exactly when \(v_{\mathfrak{p}}(a_n)>0\). At any remaining finite prime \(v_{\mathfrak{p}}(c)<0\), the count contributes at most its single normalized prime weight, whose sum over such primes is at most \(h(c)\) by the finite-place part of \(h(c)\). In fact these primes have negative valuations throughout the orbit, but no exact description of their contact is needed. Define
\[
 R_n=\frac1e\sum_{v_{\mathfrak{p}}(a_n)>0}\log N\mathfrak{p},
 \qquad
 S_n=\frac1e\sum_{v_{\mathfrak{p}}(a_n)=1}\log N\mathfrak{p} .
\]
We have
\[
 N_K^{(1)}(F,P)\le R_n+h(c).
\]
Using (4), (9) and (10), with \(R=q+1\), gives the uniform radical bound
\[
 R_n\ge(q-1-\eta)h(a_{n-\ell})-O_{d,\ell,E,\eta}(H_c).
 \tag{11}
\]

Every prime with valuation \(r\ge1\) contributes two units to \(2R_n\). If \(r=1\) this equals \(r+1\); if \(r\ge2\) it is at most \(r\). Consequently
\[
 2R_n\le
 \frac1e\sum_{v_{\mathfrak{p}}(a_n)>0}v_{\mathfrak{p}}(a_n)\log N\mathfrak{p}+S_n
 \le h(a_n)+S_n.
 \tag{12}
\]
The second inequality uses the finite-place part of \(h(a_n^{-1})=h(a_n)\). Combining (11), (12) and (7),
\[
 S_n
 \ge (q-2-2\eta)h(a_{n-\ell})-O_{d,\ell,E,\eta}(H_c)
 \ge \left(1-\frac{2+2\eta}{q}\right)h(a_n)
       -O_{d,\ell,E,\eta}(H_c).
 \tag{13}
\]
By choice of \(q\) the coefficient is greater than \(1-\epsilon/2\). This use of a high **fixed** iterate is the quantitative amplification of the standard squarefree-radical inequality; uniformity in the moving coefficient is precisely where (4) is needed.

In the rational case one can make the primitive integral normalization entirely explicit: if \(c=a/b\) is reduced, \(g(X)=b^{-d^{\ell-1}}P_\ell(X)\) with \(P_\ell\in\mathbb Z[X]\), leading coefficient \(b^{d^{\ell-1}}\) and constant \(A_\ell\) coprime to \(b\). Thus \(Y(P_\ell)_{\rm hom}(X,Y)\) is primitive integral, and at \((A_{n-\ell},b^{d^{n-\ell-1}})\) its value is \(b^{d^{\ell-1}+d^{n-\ell-1}}A_n\); its radical counts exactly the primes of \(b\) and \(A_n\). This agrees with the more general local estimate used above.

## 5. Discarding the nonprimitive primes

If \(v_{\mathfrak{p}}(c)<0\), then \(v_{\mathfrak{p}}(a_n)=d^{n-1}v_{\mathfrak{p}}(c)<0\), by exact nonarchimedean escape; such a prime never contributes to \(S_n\).

For a prime with \(v_{\mathfrak{p}}(c)\ge0\), the orbit reduces to iteration of the polynomial on the finite residue field. Suppose \(v_{\mathfrak{p}}(a_n)>0\). This means the reduced orbit of 0 returns to 0 at time \(n\). If \(m\) is its first positive return, then \(m\mid n\): by deterministic iteration the return makes the initial orbit periodic of exact period \(m\). Thus \(m<n\) implies \(m\le n/2\). Every nonprimitive prime contributing to \(S_n\) already divides one \(a_m\) with \(1\le m\le n/2\). We therefore have the upper bound
\[
0\le S_n-Z_n(c)
 \le\sum_{1\le j\le\lfloor n/2\rfloor}
       \frac1e\sum_{v_{\mathfrak{p}}(a_j)>0}\log N\mathfrak{p}
 \le\sum_{1\le j\le\lfloor n/2\rfloor} h(a_j)
 =O_d(d^{n/2}H_c)
 \tag{14}
\]
by (6). We do not need a stronger rigid valuation-divisibility identity here; ordinary modular first returns suffice.

Combine (13) and (14):
\[
 Z_n(c)\ge(1-\epsilon/2)h(a_n)
          -O_{d,\ell,E,\eta}(d^{n/2}H_c).
\]
The lower growth bound (8) makes the last term \(O_{d,\ell,E,\eta}(d^{-n/2}h(a_n))\), uniformly in the allowed parameters. For all sufficiently large \(n\) it is at most \((\epsilon/2)h(a_n)\), proving the lower bound in (3). The upper bound is immediate since \(Z_n(c)\le S_n\) and the latter is at most the full finite-prime positive valuation mass, at most \(h(a_n)\). This proves (2)–(3).

If a fixed finite set of rational primes is forbidden, the normalized sum of weights of prime ideals over one rational prime \(p\) is at most \(\log p\), because \(\sum_{\mathfrak{p}\mid p}f_{\mathfrak{p}}\le e\). Removing all such primes from (1) costs at most the fixed sum of their logarithms. As \(h(a_n)\to\infty\) uniformly by (8), the same asymptotic mass statement holds after excluding these primes. In particular we may exclude primes dividing \(d\) whenever using the result in a dynamical Galois application.

## 6. Exact scope

The proof gives a uniform near-full logarithmic mass law, not merely a uniform existence of ordinary or valuation-one primitive divisors. It implies in particular that whenever \(c\) has bounded degree and infinite critical orbit, the normalized logarithmic norm of the product of all prime divisors occurring once, even without the primitiveness requirement, is asymptotic to the full absolute height, with the same uniformity. In the rational case this gives both \(\log|A_n|/h(a_n)\to1\) and saturation by primitive valuation-one primes in logarithmic mass.

The fixed-map conditional primitive-divisor machinery of Gratton–Nguyen–Tucker and Looper's uniform integral-map theorem are explicit antecedents. The new quantitative deduction uses (4), coefficient-uniform propagation at arbitrarily large but **fixed** iterate degree chosen for the error, bounded-degree field discriminant control, and the elementary canonical-height comparison in the special unicritical family. It does not claim to solve general dynamical Lang height conjectures, arbitrary nonunicritical maps, all possible starting points, sharp uniform thresholds, or uniform arboreal index classifications beyond earlier criteria. We do not claim the stated uniformity over arbitrary larger extension fields containing \(c\); such fields can have discriminants and ramification independent of the parameter.

All claims are conditional on the reported moving-binary-form inequality. A verification of a different classical abc statement alone does not certify this uniform input.
