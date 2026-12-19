# Primitive companion vectors remove the lower cutoff in the generator tail

December 19, 2026 UTC. Independently cold-audited. For \(G_b\) the minimal number of equations of a uniformly random primitive four-mark projective monomial curve, and \(N=N_b\) any real threshold with
\[
       N\longrightarrow\infty,\qquad
       \frac{\log(b/N)}{\log\log b}\longrightarrow\infty ,
\]
one has \(N\Pr(G_b>N)\to12/\pi^2\) along **all integer degrees**. In particular even arbitrarily slowly growing thresholds are covered, without the lower \(N A_b\to\infty\) condition of [3861](../prime-all-moving-generator-tails-3861/theorem.md). The factorization condition near the degree end is separate: at \(N=b/(\log b)^K\), the exact prime–primorial contrast of [3859](../universal-mesoscopic-generator-tail-3859/theorem.md) persists. The same order-distribution criterion in 3861 now holds with only \(N\to\infty\) and \(N/b\to0\) at its lower and upper ends, in addition to its stated no-atom and weak convergence assumptions.

The stronger remainder estimate underlying this is as follows. For the strict-split count \(B_b\) of [3844](../finite-degree-logarithmic-mean-3844/theorem.md),
\[
  \sup_b\mathbb E (G_b-B_b)^r<\infty \quad(1\le r<2),
 \qquad
 \lim_{\substack{b\to\infty,\ N\to\infty}}N\Pr(G_b-B_b>N)=0.
\]
In particular the complementary expectation is \(O(1)\), improving the bound in [3850](../exact-finite-degree-mean-3850/theorem.md).

## Primitive companion and counting by its order

Use the five integer coordinates of 3850. The companion vector \(z=(a_0 u-\sigma v)/m\) with \(u=m w+n v\) is **primitive in the congruence lattice**: its two basis coefficients are \(a_0,k\), where \(k=(a_0 n-\sigma)/m\) and \(a_0 n-mk=\sigma\in\{-1,1\}\). Their gcd is one. In each chart write \(z=(A,B)\), use \(U=C\sqrt b/m,\ S=\min(b,Cb/m)\), and impose \(s_0\le s\le S,\ |t|\le b\), with \(s_0\ge1\) a lower bound on the smallest gap in the original sorted marks. Each chart's \((s,t)\) change is unimodular modulo \(b\), so the original primitivity is also \(\gcd(s,t,b)=1\). The chart vector map preserves primitivity in its chart congruence lattice. In particular
\[
 |B|\le U,\qquad |A|\le C bU/s_0,\qquad
  sA+tB=b h,\quad |h|\le C U .
\]
Absolute constants in \(U,S\) can be enlarged to absorb these factors. The pair of interior failing coordinates outside the five charts has bounded \(m\) as in 3850.

For \(B\ne0\), write \((A,B)=g(a,c)\), with \(\gcd(a,c)=1\), \(c\ne0\). Since \((A,B)\) is primitive **in the congruence lattice**, \(g\) is exactly the order of \(as+ct\bmod b\): its least positive multiple in that lattice is \(g(a,c)\). Hence \(g\mid b\) and
\[
 |c|\le U/g,\quad |a|\le CbU/(s_0g),\quad
 as+ct=(b/g)h,\quad |h|\le C U,\quad \gcd(h,g)=1.
\]
Write the lattice parameter on this line as the integer coefficient of the primitive vector \((-c,a)\) in an integral Bézout basis, as in 3858. The primitivity condition on that coefficient is precisely being a unit modulo \(b/g\). The interval length in that coefficient (restricting to the box \(s_0\le s\le S, |t|\le b\) and allowing overcount) is bounded by
\[
       \min(S/|c|,\ 2b/|a|),
\]
using only the two coordinate ranges (when \(a=0\), use the first term). Divisor counting therefore bounds the number of allowed weights by the length times \(\varphi(b/g)/(b/g)\) plus an additive error \(O(\tau(b/g))\), independent of length.

Let \(\mathcal L=1+\log_+(S/s_0)\), and ignore empty ranges \(S<s_0\) or \(g>U\). Summing the interval length first over \(a\), for fixed \(c\), costs
\[
 O\!\left(b\,\bigl[1+\log_+(US/(g s_0|c|))\bigr]\right).
\]
This follows by splitting the harmonic sum at \(|a|\) of order \(b|c|/S\). The case \(a=0\) occurs only for \(c=\pm1\) and adds \(O(b)\). Sum over \(1\le |c|\le U/g\), using \(\sum_{j\le Y}\log(Y/j)=O(Y)\), to obtain \(O(b U\mathcal L/g)\). The number of \(h\) levels is \(O(U\varphi(g)/g+\tau(g))\). Multiply the leading term by the totative fraction for the weight points and sum \(g\mid b\). Because
\[
 \frac{\varphi(g)\varphi(b/g)}{g b P_b}=W_b(g),\qquad
 \sum_{g\mid b}W_b(g)=1,
\]
the leading count, of order at most \(b U^2\mathcal L\), has **no loss of \(A_b^{-1}\)**. In detail \((\varphi(g)/g^2)(\varphi(b/g)/(b/g))=P_bW_b(g)\). Dividing by the total \(\gg b^2\) sample size gives \(O(\mathcal L/m^2)\).

For the level-count error, after dividing by the sample size we obtain
\(O((U/b)\mathcal L\sum_{g\mid b}\tau(g)/g)\).
For the point-count error, the number of available vectors at each \(g\) is
\(O((U/g)(1+bU/(s_0 g)))\), times \(O(U)\) actual \(h\)'s since \(U\ge1\) in the nonzero-\(B\) case. Multiplying by the error \(O(\tau(b/g))\), summing \(g\), and dividing by the sample size costs
\[
 O\!\left(\frac{\tau(b) U^2(1+\log b)}{b^2}
                   +\frac{\tau(b)U^3}{b s_0}\right).
\]
The \(B=0\) chart remains \(O(\tau(b)/(\sqrt b\,m))\) as in 3850. These are overcounts of possible weights, which suffice; at most twelve edges can occur per transverse \(m\).

## Tail bound for the complementary edges

For each transverse \(m\) separately, choose \(s_0(m)=\max(1,b/m^2)\). The probability of a smaller minimum gap is \(O(m^{-2})\), and it is zero when \(s_0(m)=1\). Since at most twelve edges have that transverse coefficient, this controls their unconditional expected contribution on the discarded weights. On retained weights \(\mathcal L=O(1+\log m)\), and
\(\tau(b)U^3/(b s_0(m))\ll\tau(b)/(\sqrt b\,m)\).
The other errors summed over \(m\) up to \(O(\sqrt b)\) are \(b^{-1/2+o(1)}\), using \(\sum_{g\mid b}\tau(g)/g\le b^{o(1)}\) and the harmonic bounds. Thus the expected number of edges with \(m>M\) is \(O((1+\log M)/M)+b^{-1/2+o(1)}\) for \(M\ge2\), without a restriction on the sampled weights. At most \(N/2\) edges have \(m\le \lfloor N/48\rfloor\), including bounded nonsplit and axis exceptions from 3858, for all sufficiently large \(N\). Markov gives the uniform bound
\[
 \Pr(R_b>N)\ \ll\ \frac{1+\log N}{N^2}
                         +\frac{b^{-1/2+o(1)}}{N},
            \qquad 2\le N\le C\sqrt b.
\]
Enlarge constants to cover bounded \(N\); above a fixed multiple of \(\sqrt b\) the probability is zero by 3858. This proves the scaled remainder assertion and also the uniform \(r\)-moment bound by summing the tail. Specifically the first term is summable against \(N^{r-1}\) for \(r<2\); the second contributes \(b^{(r-2)/2+o(1)}\) for \(1<r<2\), and \(b^{-1/2+o(1)}\log b\) for \(r=1\).

The strict-split comparison of 3860 required only \(N\to\infty,\ N/b\to0\) and the top order-distribution condition of 3859 or 3861. Those proofs did not require an arithmetic lower bound on \(N\) for \(B_b\). Inserting the new remainder estimate into the same \(B_b\)-versus-\(G_b\) sandwich removes that lower restriction, with the stated arithmetic hypotheses at the top. This conclusion uses the [uniform level estimate](../universal-mesoscopic-generator-tail-3859/theorem.md), not an exchange of limits. No external peer review or novelty priority is asserted.

Run **node check-primitive-companion.cjs** for 157,230 primitive companion witnesses and 786,150 exact order checks in all five charts. The analytic tail estimates do not follow from this replay.
