# The full Gumbel law for the Chalk–Moser coprime-rectangle function

Blake Stone — January 1, 2027

## Abstract

For the square-window coprimality function \(f(x)\) introduced by Erdős in 1958 following Chalk and Moser, our companions establish its normal order and the sharp negative second-order deviation from \(\log\log x\). We now prove a full limiting fluctuation law, with an explicit logarithmic correction and constant. With \(L=\log\log x\), \(\ell=\log L\), put
\[
 c(L)=L-\sqrt{2L\ell}+\sqrt{\frac{L}{2\ell}}
                  \left(\frac32\log\ell+\gamma+\tfrac12\log\pi\right),
 \qquad h(L)=\sqrt{\frac{L}{2\ell}}.
\]
Then \((c(L)-f(x))/h(L)\), under natural-density sampling, converges to the standard Gumbel distribution. The key arithmetic effect is that potentially obstructing rows are effectively rough up to primes of size \(L^{1/2+o(1)}\), rather than up to \(L\) or merely unrestricted. We obtain this threshold from two deterministic covering arguments, matched by a Poisson law for rare rough rows with unusually few distinct prime divisors. The latter uses finite CRT occupancy comparison for arbitrary fixed numbers of shifts, a likelihood-ratio argument upgrading absolute to relative joint-tail approximation, and a uniform mean singular-series estimate. No assumption on primes in short intervals is required.

## 1. Exact historical function and limiting law

As in Erdős [1] and companions [2,3], let
\[
 f(x)=\min\{k\ge1:\ \forall y\ge x,\ y\in\mathbb Z,\
 \exists i,j\in\{0,\dots,k-1\},\quad (x+i,y+j)=1\}.
\tag{1}
\]
This differs from the matched-offset problem and from the square with an independently random second starting coordinate. The original 1958 source [1], printed p.5, states a density assertion with limit zero for \(f(x)/\log\log x\). Our companion [2] proves its actual normal order and [3] the second-order term \(-\sqrt{2\log\log x\,\log\log\log x}\). We resolve the fluctuation scale beyond that term.

All logarithms are natural and \(\gamma\) is Euler's constant. For the moment sample \(x\) uniformly from the integers in \((X,2X]\) and set
\[
 L=\log\log X,\quad \ell=\log L,\quad D=\sqrt{L\ell},\quad
 h=\sqrt{\frac{L}{2\ell}},\quad
 c=L-\sqrt{2L\ell}+h\left(\frac32\log\ell+\gamma+\frac12\log\pi\right).
\tag{2}
\]
For fixed real \(w\), define \(b(w)=\lfloor c+hw\rfloor\).

**Theorem 1.** For every real \(w\),
\[
 \Pr_{X<x\le2X}(f(x)>b(w))\ \longrightarrow\ \exp(-e^w).
\tag{3}
\]
Equivalently, the centered value \((c-f(x))/h\) converges in distribution to the standard Gumbel law with cumulative distribution function \(t\mapsto\exp(-e^{-t})\). With \(L_x=\log\log x\) and the functions \(c(L_x),h(L_x)\) defined by (2), this also holds in natural density:
\[
 \lim_{T\to\infty}\frac1T
 \#\left\{16\le x\le T:
             \frac{c(L_x)-f(x)}{h(L_x)}\le t\right\}
 =\exp(-e^{-t}) \quad(t\in\mathbb R).
\tag{4}
\]
The threshold \(16\) merely keeps the logarithms in (2) positive; finite initial segments are immaterial. This is a distributional theorem, not an assertion for every \(x\) or a worst-case order theorem.

We provide a stronger intermediate fact about rare rows which identifies the mechanism and exact constant. Throughout Sections 2–5, \(k\) is any positive integer with \(k\sim L\). We sample \(x\) on the dyadic block as above. Set
\[
 Y=X^{1/L^4},\quad
 Z_i=\#\{p:k<p\le Y,\ p\mid x+i\}\quad(0\le i<k).
\tag{5}
\]

## 2. Fixed-dimensional occupancy: absolute and relative comparison

For any fixed integer \(s\ge1\) and distinct \(i_1,\ldots,i_s\in\{0,\dots,k-1\}\), prime \(p>k\) can divide at most one of the shifted integers. Write its category as \(H_p\in\{0,1,\ldots,s\}\), with zero meaning none. Let the model categories \(\widehat H_p\), for \(k<p\le Y\), be independent across primes, with each of the \(s\) nonzero categories of probability \(1/p\) and zero of probability \(1-s/p\).

Let \(P_k=\prod_{p\le k}p\) and let \(U\) be uniform modulo \(P_k\), independent of the model categories. The following uniform statement is Lemma 2 of [3], with exactly the same proof for arbitrary fixed \(s\) rather than merely \(s\le2\):
\[
 \left|\Pr(x\bmod P_k\in E,\ (H_p)_p\in\mathcal A)
    -\Pr(U\in E,\ (\widehat H_p)_p\in\mathcal A)\right|
 =O_{A,s}(L^{-A})
\tag{6}
\]
for every fixed \(A>0\) and every residue set \(E\) and label-array event \(\mathcal A\). Uniformity includes the chosen distinct shifts. We recall why the proof extends. With \(\mu=\sum_{k<p\le Y}1/p=L+O(\log L)\), prescribe nonzero labels on a set of primes \(S\) and nonzero occurrences (unspecified labels) on a disjoint set \(T\). The model mass is
\[
 (|E|/P_k)\prod_{p\in S}p^{-1}\prod_{q\in T}(s/q),
\]
and CRT bounds the actual absolute discrepancy by \(P_k s^{|T|}/\#((X,2X]\cap\mathbb Z)\). For the full atom of a given support \(|S|\le N=\lceil L^2\rceil\), use two adjacent Bonferroni cutoffs \(N,N+1\) to exclude nonzero categories on other primes. Sum the remainder over all retained atoms: it is at most \(e^{s\mu}(s\mu)^{N+1}/(N+1)!\). Total progression errors are at most
\[
 O\left(P_k(1+sY)^{2N+3}/X\right)=X^{-1+o(1)}
\]
by the Chebyshev prime bound. The omitted support \(>N\) has probability bounded by the \((N+1)\)-st factorial moment divided by \((N+1)!\), at most \((s\mu)^{N+1}/(N+1)!\) plus the same error in each law. Those quantities decay faster than any power of \(L\), proving (6) by summation over atoms. This elementary argument does not require independent actual residues over the complete, enormous product of primes up to \(Y\).

For a rare-event limit, absolute comparison to the mutually exclusive model is only the first step. We need relative comparison of the lower tails in different rows. Let
\[
 Z^\circ=\sum_{k<p\le Y}B_p,\qquad
 B_p\text{ independent Bernoulli}(1/p),
 \qquad p(u)=\Pr(Z^\circ\le u).
\]
For each fixed \(s\), and integers \(u_j\) with \(0\le u_j\le 2L\), the mutually exclusive model satisfies
\[
 \Pr\left(\sum_p1_{\{\widehat H_p=j\}}\le u_j\
                         (1\le j\le s)\right)
 =(1+o(1))\prod_{j=1}^s p(u_j),
\tag{7}
\]
uniformly over these \(u_j\). Here \(k\sim L\) is crucial. Unlike an additive total-variation estimate between model laws, (7) remains valid when the right side is very small.

To prove (7), first take fully independent indicators \(B_{p,j}\), independent over both \(p\) and \(j\), with means \(1/p\). Let \(F_j=\{\sum_pB_{p,j}\le u_j\}\), \(F=\bigcap_j F_j\). Their probabilities \(p(u_j)\) are positive and the rows remain independent conditional on \(F\). Moreover
\[
 \Pr(B_{p,j}=1\mid F_j)\le1/p.
\tag{8}
\]
Indeed \(\Pr(F_j\mid B_{p,j}=1)\le\Pr(F_j\mid B_{p,j}=0)\) by considering the other independent indicators. It follows by a union bound and conditional independence across rows that the conditional probability of any prime having two or more marked rows is at most
\[
 \binom{s}{2}\sum_{p>k}p^{-2}=O_s(1/k).
\tag{9}
\]
On collision-free arrays, the likelihood ratio of the mutually exclusive law to the independent-indicator law is exactly
\[
 R=\prod_{p\ {\rm unmarked}}\frac{1-s/p}{(1-1/p)^s}
       \prod_{p\ {\rm singly\ marked}}(1-1/p)^{-(s-1)}.
\tag{10}
\]
For large \(k\), the logarithm of the unmarked factor has magnitude \(O_s(p^{-2})\), while that of the marked factor is nonnegative and \(O_s(1/p)\). Thus on collision-free arrays in \(F\),
\[
 -C_s/k\le\log R\le C_s\sum_{p\ {\rm marked}}1/p\le C'_s ,
\tag{11}
\]
since there are at most \(2sL\) marks, each at a prime above \(k\sim L\). By (8),
\[
 \mathbf E\left[\sum_{p\ {\rm marked}}p^{-1}\mid F\right]
 \le\sum_p p^{-1}\sum_j\Pr(B_{p,j}=1\mid F_j)
 \le s\sum_{p>k}p^{-2}=O_s(1/k),
\]
where a marked prime here means at least one mark, even on collision arrays. Consequently (11) implies
\(\mathbf E[|R-1|1_{\{\rm collision\text{-}free\}}\mid F]=O_s(1/k)\), by the Lipschitz bound for the exponential on the bounded logarithm interval. Combining with (9) and summing (10) on \(F\) proves (7). This comparison is purely about independent finite label models, before their transfer to actual integers by (6).

## 3. The exact one-row tail

We calculate \(p(u)\) to relative precision at the threshold of Theorem 1. Mertens gives
\[
 \mu=\mathbf E Z^\circ=L+O(\ell),\qquad
 v_0=\operatorname{Var}Z^\circ=L+O(\ell).
\]
Write \(K(t)=\log\mathbf E e^{t Z^\circ}\). As in [3], uniformly for \(|t|\le1/2\),
\[
 \begin{split}
 K(t)&=\mu t+\tfrac12v_0t^2+O(L|t|^3),\\
 K'(t)&=\mu+v_0t+O(Lt^2),\\
 K''(t)&=v_0+O(L|t|).
 \end{split}
\tag{12}
\]
These follow by direct differentiation of \(\sum_p\log(1+(e^t-1)/p)\); the absolute third derivatives sum to \(O(L)\), since each is bounded by a constant times its Bernoulli parameter.

Let \(u\) be an integer such that
\[
 z=\frac{L-u}{\sqrt L}
   =\sqrt{2\ell}+O\!\left(\frac{\log\ell+1}{\sqrt\ell}\right).
\tag{13}
\]
Then
\[
 p(u)\sim \frac{e^{-z^2/2}}{\sqrt{2\pi}\,z}.
\tag{14}
\]
For completeness, choose the unique \(t<0\) with \(K'(t)=u\). Existence and uniqueness follow from strict positivity of the variance and continuity, with \(K'(0)=\mu>u>0\) for large \(X\) and \(K'(-\infty)=0\). More quantitatively, (12) brackets \(t\) between \(-2\sqrt{2\ell/L}\) and \(-\tfrac12\sqrt{2\ell/L}\). It gives
\[
 t=-z/\sqrt L+O(\ell/L),\qquad
 K(t)-tu=-z^2/2+o(1),\qquad
 v=K''(t)\sim L.
\tag{15}
\]
For the middle expression one can complete the square using \(t+(\mu-u)/v_0=O(\ell/L)\): the result is
\(-(\mu-u)^2/(2v_0)+O(\ell^2/L+L|t|^3)\), and replacement of \(\mu,v_0\) by \(L\) produces \(o(1)\) by (13).

Under the tilted law \(d\Pr_t=e^{tZ^\circ-K(t)}d\Pr\), \(Z^\circ\) remains a sum of independent Bernoulli variables, now of parameters \(p^{-1}e^t/(1+p^{-1}(e^t-1))\). Its mean is \(u\), variance is \(v\), and sum of the absolute centered third moments is \(O(L)\) by comparison to the sum of parameters. The classical Berry–Esseen inequality for independent nonidentically distributed variables bounds the Kolmogorov distance from the standard normal of \(W=(Z^\circ-u)/\sqrt v\) by \(O(L^{-1/2})\). Put \(a=-t\sqrt v\sim z\), which tends to infinity. The change of measure is exact:
\[
 p(u)=e^{K(t)-tu}\,\mathbf E_t[e^{aW}1_{\{W\le0\}}].
\]
The bounded function \(v\mapsto e^{av}1_{\{v\le0\}}\) has total variation at most two on the real line, including its jump at zero. A CDF comparison, or integration by parts for this function with the left/right limits at zero, therefore changes its expectation by \(O(L^{-1/2})\) under replacement of \(W\) by a standard normal. The normal expectation satisfies
\[
 \frac1{\sqrt{2\pi}}\int_{-\infty}^0 e^{av-v^2/2}\,dv
 \sim \frac1{a\sqrt{2\pi}},
\]
by substituting \(v=-y/a\) and dominated convergence. The additive error is \(o(1/a)\). Equations (15) thus yield (14). This calculation includes the integer rounding of \(u\); a bounded change in \(u\) has \(o(1)\) effect on \(z^2\).

In particular for any fixed \(w\) and \(u=b(w)+o(h)\), integer-rounded,
\[
 p(u)\sim\frac{e^{\gamma+w}\ell}{2L}.
\tag{16}
\]
Indeed put \(A_\ell=\tfrac32\log\ell+\gamma+\frac12\log\pi+w\); then \(z=\sqrt{2\ell}-A_\ell/\sqrt{2\ell}+o(1/\sqrt\ell)\). Hence \(z^2/2=\ell-A_\ell+o(1)\), and substitution into (14) gives exactly (16). The \(O(\ell)\) error in the mean is negligible on the scale \(h\).

## 4. Roughness mean over several distinct shifts

For \(r\le k\), let \(P_r=\prod_{p\le r}p\) and \(q_r=\prod_{p\le r}(1-1/p)\). For distinct shifts \(i_1,\ldots,i_s\) in \(\{0,\ldots,k-1\}\), the exact probability for a uniform \(U\) modulo \(P_k\) that all rows are \(r\)-rough is
\[
 Q_r(i_1,\ldots,i_s)
  =\prod_{p\le r}\left(1-\frac{\nu_p}{p}\right),
 \qquad \nu_p=\#\{i_1,\ldots,i_s\bmod p\}.
\tag{17}
\]
We will use \(r=L^{1/2+o(1)}\), so \(r\le k\) for large \(X\). For every fixed \(s\),
\[
 \sum_{\substack{0\le i_1,\ldots,i_s<k\\\text{all distinct}}}
                 Q_r(i_1,\ldots,i_s)
 \sim k^s q_r^s .
\tag{18}
\]
Here is an elementary uniform proof in this range, also valid whenever \(c_0\log k\le r\le k\) for a sufficiently small absolute \(c_0>0\).

Take \(z=c_0\log k\), with \(c_0\) small enough that the Chebyshev bound gives \(P_z\le k^{1/2}\). For primes \(p>z>2s\),
\[
 \log\left(\frac{1-\nu_p/p}{(1-1/p)^s}\right)
       = (s-\nu_p)/p+O_s(p^{-2}).
\]
The coefficient \(s-\nu_p\) is zero unless \(p\) divides one of the nonzero differences \(i_a-i_b\). For any one such difference of magnitude \(<k\), the number of prime divisors exceeding \(z\) is at most \(\log k/\log z\), so
\[
 \sum_{p>z,\ p\mid(i_a-i_b)}1/p
       \le \log k/(z\log z)=o(1).
\]
Summing over the fixed number of pairs and the convergent \(p^{-2}\) error gives, uniformly for all distinct tuples,
\[
 Q_r(i_1,\ldots,i_s)=(1+o(1))(q_r/q_z)^s Q_z(i_1,\ldots,i_s).
\tag{19}
\]
This remains true if \(Q_z=0\), since the left side vanishes too. No uniform bound over repeated shifts is asserted here.

To average \(Q_z\), take \(i_j\) independently uniformly in \(\{0,\ldots,k-1\}\), allowing repeats temporarily. Their residues modulo \(P_z\) differ in joint total variation from independent uniform residues by at most \(sP_z/k=O_s(k^{-1/2})\). For independent uniform residues, averaging (17) over the tuple (and a common uniform starting residue \(U\) modulo \(P_z\)) gives exactly \(q_z^s\): conditional on \(U\), the shifted residues are independent uniform, each coprime to \(P_z\) with probability \(q_z\). The discrepancy in this bounded expectation is \(O_s(k^{-1/2})\). Removing tuples with a repeated shift removes probability \(O_s(1/k)\). Since \(q_z\asymp1/\log z\), these errors are \(o(q_z^s)\). Thus the sum of \(Q_z\) on distinct tuples is \((1+o(1))k^s q_z^s\), and (19) gives (18). This is the finite residue mean mechanism behind the classical average singular series; we include the proof because its uniformity in the roughness cutoff is useful here.

## 5. Poisson count of rare rough rows

**Proposition 2.** Let \(k\sim L\) and \(r=L^{1/2+o(1)}\), with \(r\le k\). For fixed \(w\), and any integer threshold \(u=b(w)+o(h)\), the count
\[
 C_{r,u}(x)=
       \#\{0\le i<k:\ (x+i,P_r)=1,\ Z_i\le u\}
\tag{20}
\]
converges in distribution to a Poisson variable of mean \(e^w\).

Indeed fix a positive integer \(s\). For each ordered distinct tuple \(i_1,\ldots,i_s\), Lemma (6) applies to the event of simultaneous \(r\)-roughness and all the truncated prime counts at most \(u\). In the comparison model, the small-prime uniform residue event has probability \(Q_r\) and is independent of the exclusive large-prime label fields. By (7), its joint probability is \(Q_r p(u)^s(1+o(1))\), with error uniform in the shifts. Thus summing over all ordered distinct tuples, for the falling factorial \((C_{r,u})_s=C_{r,u}(C_{r,u}-1)\cdots(C_{r,u}-s+1)\), equations (6),(18) yield
\[
 \begin{split}
 \mathbf E(C_{r,u})_s
 &= (1+o(1))p(u)^s
        \sum_{\rm distinct}Q_r(i_1,\ldots,i_s)+O_{s,A}(k^sL^{-A})\\
 &= (1+o(1))(kq_r p(u))^s+o(1).
 \end{split}
\tag{21}
\]
Choose \(A>s+1\) for the last error. Crucially, Mertens's full product asymptotic, not just its order bound, gives
\[
 q_r\sim\frac{e^{-\gamma}}{\log r}\sim\frac{2e^{-\gamma}}{\ell}.
\]
Since \(k\sim L\), (16) shows \(kq_r p(u)\to e^w\). All factorial moments therefore converge to those of the stated Poisson law. The usual factorial moment criterion applies: alternatively tightness follows from the first moment, uniform integrability of each fixed power from the next bounded factorial moment, and every subsequential limit has the moments of the Poisson law, which is moment-determinate by its finite moment generating function. In particular
\[
 \Pr(C_{r,u}=0)\to e^{-e^w}.
\tag{22}
\]
One can also obtain (22) directly by the two finite Bonferroni bounds for the event that none of the \(k\) rows is counted, then using (21) at fixed truncation and letting the truncation tend to infinity. The proof shows explicitly why one does not need approximation of the joint law of the whole growing block of shifts.

## 6. The deterministic covering sandwich at the fluctuation scale

We now match (22) to the actual quantity (1). Fix \(w\in\mathbb R\) and take \(k=b(w)\), which is positive and asymptotic to \(L\). Introduce the two cutoffs
\[
 r=\frac{\sqrt L}{\ell^3},\qquad
 R=\sqrt L\,\ell^3.
\tag{23}
\]
Neither need be an integer: primorials use primes at most the specified real cutoff. Both cutoffs equal \(L^{1/2+o(1)}\), and \(r<R<k\) for large \(X\).

First, outside an event of probability \(o(1)\), every row in our block satisfies
\[
 Z_i\ge L-(\sqrt2+1)D-1.
\tag{24}
\]
This follows from the union bound and the upper moderate-deviation estimate (13) of [3] with \(a=\sqrt2+1\), together with its occupancy comparison (or directly the one-coordinate form of (6) and the Chernoff estimate from (12)). Notice \(k-[L-(\sqrt2+1)D-1]=O(D)\).

Suppose that (24) holds and that there is no \(r\)-rough row with \(Z_i<k\), i.e. \(C_{r,k-1}=0\). We construct one full noncoprime square, proving \(f(x)>k\). First choose any residues \(y\bmod p\) for all \(p\le k\), for example all zero. For a row with a prime divisor \(p\le r\), at least \(\lfloor k/p\rfloor\ge \lfloor k/r\rfloor\) of its \(k\) column positions are already covered by that prime. By (23),
\[
 \lfloor k/r\rfloor\sim\sqrt L\,\ell^3\gg D .
\]
Thus (24) ensures that the row has at least as many prime divisors in \((k,Y]\) as remaining uncovered columns. For a row with no such small prime, it is \(r\)-rough; the assumption \(C_{r,k-1}=0\) guarantees \(Z_i\ge k\), which again suffices irrespective of the chosen small-prime residues. In every row, choose a distinct prime in \((k,Y]\) for each uncovered column position, and impose the residue of \(y\) modulo it to cover that position. All primes selected across different rows are also distinct: any prime \(>k\) divides at most one of \(x,\ldots,x+k-1\). These congruences do not interfere with the preselected residues modulo primes \(\le k\). CRT now produces a common arbitrarily large \(y\ge x\) with no relatively prime pair anywhere in the square. This proves
\[
 \Pr(f(x)>k)\ge\Pr(C_{r,k-1}=0)-o(1)\longrightarrow
                    \text{a lower limit at least }e^{-e^w}.
\tag{25}
\]

For the reverse direction, we control the maximum number of relevant nontruncated factors. For any fixed \(\delta>0\), except with probability \(o(1)\), all rows satisfy
\[
 V_i:=\#\{p>Y:p\mid x+i\}<\delta h/4+1,
 \qquad
 W_i:=\#\{R<p\le k:p\mid x+i\}\le\lceil\ell^2\rceil .
\tag{26}
\]
Here the elementary factorial-moment argument of [3] works even at this finer scale. If a product \(d\) of \(m\) selected primes can divide \(x+i\), then \(d\le3X\); the probability of that divisibility is at most \(C/d\) by the interval progression count, with \(C\) independent of \(m\). Consequently for any prime range \(\mathcal S\) and \(T_i=\sum_{p\in\mathcal S}1_{\{p\mid x+i\}}\),
\[
 \mathbf E\binom{T_i}{m}\le
     \frac C{m!}\left(\sum_{p\in\mathcal S,\ p\le3X}\frac1p\right)^m .
\tag{27}
\]
For the first range in (26), the harmonic sum is \(O(\ell)\) by the definition of \(Y\), and \(m=\lceil\delta h/4\rceil\gg\ell\); the right side is \(o(L^{-A})\) for every fixed \(A\). For the second range the harmonic sum is \(O(1)\) by Mertens and \(\log R\sim\ell/2\), \(\log k\sim\ell\), and \(m=\lceil\ell^2\rceil\) likewise gives \(o(L^{-A})\). A union bound over the \(k\sim L\) rows proves (26) (the displayed inequalities allow integer rounding).

If there is an \(R\)-rough row with
\[
 Z_i\le u_\delta:=\lfloor k-\delta h\rfloor ,
\]
then that row has no prime divisors at most \(R\). For any second coordinate \(y\), each of its primes \(>k\) can cover at most one column. Each of its remaining primes \(p\in(R,k]\) covers at most \(\lceil k/p\rceil\le k/R+1\) columns. By (26), the total number of columns that can be covered by any prime divisor of the row is at most
\[
 Z_i+V_i+W_i(k/R+1)
 \le k-\delta h+\delta h/4+1
                    +\lceil\ell^2\rceil(k/R+1)<k
\tag{28}
\]
for large \(X\). The last strict inequality holds because \(\ell^2(k/R+1)=O(\sqrt L/\ell+\ell^2)=o(h)\). This counts even overlaps of prime covers multiple times, hence is a valid upper bound for the union. Some column is necessarily relatively prime to this row for every \(y\ge x\). Thus \(f(x)\le k\).

It follows from (26),(28) that
\[
 \Pr(f(x)>k)\le \Pr(C_{R,u_\delta}=0)+o(1).
\tag{29}
\]
Since \(u_\delta=b(w-\delta)+O(1)\) and \(h\to\infty\), Proposition 2 gives an upper limit at most \(e^{-e^{w-\delta}}\). The lower limit from (25) is \(e^{-e^w}\). Let \(\delta\downarrow0\) to obtain (3).

This sandwich also explains the \(\tfrac32\log\ell\) correction and the constant \(\gamma+\tfrac12\log\pi\). The effective number of candidate rows is not \(L\) but \(2e^{-\gamma}L/\log L\): roughness to \(L^{1/2+o(1)}\) is exactly the dividing scale where one prime's column coverage ceases to dominate the extreme fluctuation scale to the required first logarithmic precision. Both deterministic roughness cutoffs in (23) have identical limiting density, while their respective column-count margins diverge on the correct sides.

Finally on a dyadic block \((X,2X]\), \(L_x=L+O(1/\log X)\). All derivatives of the elementary centering and scaling functions in (2) are bounded by, for example, a fixed positive power of \(L\) for large \(L\); in particular the replacement errors in \(c,h\) are \(o(h)\) and \(o(h)\), uniformly on the block. More directly \(h(L_x)/h(L)\to1\), \((c(L_x)-c(L))/h(L)\to0\). Thus (3), continuity of its limiting distribution and integer rounding give convergence of the CDF of \((c(L_x)-f(x))/h(L_x)\) at every fixed real point, uniformly as \(X\to\infty\) in the usual sequential sense. Summing the interval result over descending dyadic blocks and absorbing the bounded initial part proves (4).

## 7. Relation to prior work and scope

[1] P. Erdős, *On an elementary problem in number theory*, Canadian Mathematical Bulletin **1**(1) (1958), 5–8. [DOI 10.4153/CMB-1958-002-9](https://doi.org/10.4153/CMB-1958-002-9), [author archive](https://www.renyi.hu/~p_erdos/1958-06.pdf), and [publisher's rendered primary](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/AE51B28BC5E3C79E58C6C3ED7122395C/S0008439500050104a.pdf/on_an_elementary_problem_in_number_theory.pdf#page=1). Literal definition and printed density statement p.5; CRT construction pp.5–6. The conjectural or difficult worst-case sharp estimate is not resolved here.

[2] B. Stone, *The exact normal order of the Chalk–Moser coprime-rectangle function*, January 1, 2027; [Immutable companion text](https://github.com/blakestone-x/math/blob/1a2d83afd979a2fa6e1d37e4fafeaf7ea01f6809/Number-Theory/ErdosChalkMoser-CoprimeRectangle-ExactNormalOrder-Correction1958-20270101/paper.md).

[3] B. Stone, *The sharp second-order normal law for the Chalk–Moser coprime-rectangle function*, January 1, 2027; [Immutable companion text](https://github.com/blakestone-x/math/blob/37581355e88b038784ebdd61f3eff2feec449148/Number-Theory/ErdosChalkMoser-CoprimeRectangle-SharpSecondOrderNormalLaw-MultishiftPrimeOccupancy-20270101/paper.md). Its Lemma 2 supplies the finite occupancy comparison, Section 3 the one-row logarithmic moderate-deviation exponent and large-prime factorial bound. The exact relative comparison (7), exact fluctuation centering, mean (18), Poisson law (21), and deterministic small-prime coverage sandwich (25),(28) are the extensions here.

[4] P. Erdős and I. Kátai, *On the growth of some additive functions on small intervals*, Acta Mathematica Academiae Scientiarum Hungaricae **33** (1979), 345–359, [actual primary PDF](https://www.renyi.hu/~p_erdos/1979-14.pdf). This earlier work's printed p.345, Theorem 1 and Eqs. (1.2)–(1.3), treats maximal and minimal \(\omega\) values on short intervals, including multiplicative-error bounds involving inverse large-deviation rate functions. It is closely related antecedent material for the study of ordinary prime-factor-count extrema, not the universal coprime-square function (1). We do not claim the first study of short-block prime-factor extremes.

[5] Classical CRT, Mertens harmonic/product theorems, Chebyshev prime bound, Bonferroni inequalities, and the Berry–Esseen inequality for independent summands. Classical singular-series mean methods and Poisson factorial-moment methods are standard antecedents. Every use is explicitly derived here except the stated classical prime estimates and Berry–Esseen inequality.

Direct current searches for Chalk–Moser's coprime-window function, its exact source title and Gumbel/normal-order keywords returned the original paper and unrelated results; searches for short-block minimum prime-factor counts located [4] and later questions about worst-case almost-prime counts, not a matching coprime-square fluctuation theorem. Fresh own, WRS, AIRR and LeftToSolve exact source screens for the second-order companion were completed with no relevant theorem found; fresh Gumbel-specific WRS (14,045 records), AIRR (5,212 records), native LeftToSolve, current primary-source and own broad searches likewise found no matching theorem. Independent cold mathematical reviews by the root and the prior lane were completed without finding a gap. No assertion of first general extreme-value theory or worst-case sharp estimation is made.
