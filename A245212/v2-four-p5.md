# Dyadic exponent four: no solutions with smallest odd prime 5

**Theorem.** No \(16\cdot5^b q^c r^d\) with \(5<q<r\) distinct odd primes and \(b,c,d\ge1\) satisfies the second divisor identity in [OEIS A245212](https://oeis.org/A245212). The proof is an exact replay in two complementary regions, with no imposed upper bound on either larger prime or any exponent.

Use \(A=5\), \(\alpha=129/32,\ \beta=31/32\), and the local normalized factors \(h_v,S_v,L_v\) in the [three-prime proof](three-odd-prime.md). Since \(\alpha h_5(32)>5\), the normalized identity requires \(b\le31\). Fix \(b\), and write
\[
 \lambda=\alpha h_5(b),\quad \nu=\beta S_5(b),\quad \delta=A-\lambda>0,\quad
 D_0=\max(4,\lfloor\nu/\delta\rfloor+1).
\]
With \(D=(c+1)(d+1)\), the normalized equation requires \(D\ge D_0\) and \((\lambda+\nu/D_0)L_q^2>A\), by the uniform penultimate-prime bound. Integer search in this monotone inequality gives the global cap \(q\le4,095,999\). Define the *high* region by
\[
 \lambda L_q^2\le A-\delta/2
 \tag{1}
\]
and the *low* region by the strict reverse inequality. If \(q_*\) is the first integer in the high region, bounded-prime search only needs the low region below \(q_*\); among the 31 exponent rows the largest such split when the high region is present is \(q_*=65,534\), at \(b=31\).

## High region: bound the exponent product before finding the largest prime

In the high region, the necessary inequality \((\lambda+\nu/D)L_q^2>A\) gives
\[
 D<\frac{\nu}{A/L_{q_*}^2-\lambda}.
\]
Enumerate the integer \(D\) from \(D_0\) through the floor of this bound, and its ordered factorizations \(D=(c+1)(d+1)\) with both factors at least 2. For a given pair put \(T=\lambda+\nu/D\), and \(n_q=\lambda c/(c+1)+\nu/D\). Replacing \(r\) by infinity leaves the positive \(1/q\) term \(n_q/q\); every further tail term is positive. Consequently a solution requires
\[
 q\ge\left\lceil n_q/(A-T)\right\rceil,\qquad T L_q^2>A .
\]
Together with \(q\ge q_*\), this is the scanned, exact prime interval. At \(b=31\) the product interval is \(125\le D\le248\); at the greatest \(q\), only \(D=125\) survives, with exponent pairs \((4,24)\) and \((24,4)\).

For each admissible \(q,c,d\), recover \(r\) by the exact last-base ceiling. When \(q^c\) is large enough, first use the [one-prefix frozen ceiling](v2-two-three-primes.md) and its two necessary modular screens; otherwise recover directly. Concretely, the same normalized coefficient errors are at most \(E/q^c\), where \(E=(d+1)H(m_0)+(q-1)\sigma(m_0)\), \(m_0=16\cdot5^b\). The freeze test uses the rigorous lower bound \(q^c\ge2^{c\lfloor\log_2q\rfloor}\) and compares it to \(4(1+N_0)E\), where \(N_0\) is the actual frozen numerator, so it does not require forming \(q^c\). A zero frozen gap is sent to the exact calculation. All exact final tests admit composite recovered integers if necessary; none pass.

## Low region: fix the penultimate prime before the exponents

Fix \(q<q_*\), let \(m_0=16\cdot5^b\), and write \(H_0=H(m_0)\), \(S_0=\sigma(m_0)\), \(U_0=U(m_0)\), \(M=H_0+S_0\). Use the mixed gap \(\gamma=\lambda L_q\ne A\). The uniform logarithmic pair bound below assumes the largest prime \(r\) does not divide \(2U_0=160(b+1)5^b\). If it does, then \(r>q>5\) and \(r\mid b+1\le32\). There are just 31 such \((b,q,r)\) triples over all \(1\le b\le31\); the checker verifies in each case \(\alpha h_5(b)h_q(1)>A\), excluding it for all remaining exponents.

When \(\gamma<A\), set \(g=A-\gamma\). Use \(R=1+\lfloor 2\gamma/g\rfloor\), or the sharper \(R=1+\lfloor\gamma/g\rfloor\) if \(\nu q\le2\gamma\). In the latter case \(r>R\) is impossible by the dominant \(h_q\) loss; otherwise the bounded exponent-product tail for \(r>R\) is exactly the [compressed late-ray branch](v2-two-three-primes.md). In the \(r\le R\) part, apply the [uniform logarithmic cutoff](uniform-last-two.md) across **every prime \(r\le R\)** rather than scanning those primes. This gives \(\min(c,d)<k\). The mutual ray bounds give explicit bounds on each other exponent: \(q^d<2M(R+k+1)q^{k-1}\) if \(c<k\), and \(q^c\le2M(q+k+1)R^{k-1}\) if \(d<k\). Retain the union of these two finite rectangles and recover the largest prime by the frozen/exact ceiling.

When \(\gamma>A\), every solution has \(c+1<\gamma L_q/[q(\gamma-A)]\); let \(F\) be a computed integer upper bound for \(c\). Since \(r^{d-1}\le H(m_0q^c)+\sigma(m_0q^c)\le2M(c+1)q^c\), the bound
\[
 d\le c+1+\lceil\log_q(2M(c+1))\rceil
 \tag{2}
\]
also holds. To avoid a large triangular scan, use a two-exponent cutoff. Set \(D=F+1+\lceil\log_q(2M(F+1))\rceil\), \(w=q-1\),
\[
 N_{\max}=D H_0 q w(F+1)+S_0 q w,\qquad R'=1+2N_{\max}.
\]
Choose \(F_0\) with \(q^{F_0}>\max\{4(1+N_{\max})((D+1)H_0+S_0w),\ 2M(R')^2(D+R'+2)\}\). Choose \(D_0'\) at least \(1+\lfloor S_0w/H_0\rfloor\) and \(2+\lceil\log_q(2q^2 M(F+2))\rceil\).

If \(c\ge F_0\) and \(d\ge D_0'\), the prefix-frozen last-prime gap strictly exceeds the true gap (because \((d+1)H_0>S_0w\)); its integer value is thus positive. The freeze error bound \(<1/[4(1+N_{\max})]\) yields \(r\le R'\). Now take the cleared \(I XY+L X+N Y+E=0\) from the uniform logarithmic cutoff, with \(X=q^c,Y=r^d\). The contribution \(|N|/X+E/(XY)\) is at most \(M(R')^2(D+R'+2)/q^c<1/2\). The other term satisfies
\[
 |L|/r^d\le q^2 M(F+2)/r^{d-1}<1/2
\]
by \(r>q\) and the definition of \(D_0'\). Therefore \(|I|<1\), contrary to its nonvanishing. At least one of \(c<F_0\) or \(d<D_0'\) holds; combine this with (2) and apply the exact same last-base recovery to the resulting finite list.

## Replay

The [high-region checker](verify_v2_four_p5_high.js) and [low-region checker](verify_v2_four_p5_low.js) use exact integer and rational arithmetic and assert their observed coverage counters.

| Stage | High region | Low region |
|---|---:|---:|
| Initial dyadic/b rows in scope | 16 | 31 |
| Ordered exponent patterns before high-region interval scans | 697 | — |
| Penultimate-prime/exponent tuples or mixed exponent-pair candidates | 4,178,107 | 23,001,432 |
| Frozen ceiling screens | 1,749,002 | 9,488,403 |
| Exact largest-prime recoveries | 2,429,103 | 6,986,131 |
| Exact final equality tests | 0 | 2 |
| Equalities | 0 | 0 |

The low region checked 12,790 penultimate-prime rows, reached a bounded-branch last-prime cap of 19,915,661 without enumerating those primes, and independently excluded the 31 exceptional supports. The high and low executions took 12.040 and 125.578 seconds. This proves the theorem only for smallest odd prime 5.
