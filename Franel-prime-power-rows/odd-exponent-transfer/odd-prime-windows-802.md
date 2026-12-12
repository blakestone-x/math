# All-depth exclusion of noninteger rational Franel roots up to multiplier 4,205,000

Use the full-row transfer \(\Delta_e\) of [batch 801](bertrand-franel-801.md), with \(p\) odd, \(2\le a<p\), \(P=p^q\), \(q\ge1\), and \(W=aP\).

**Theorem.** For every \(2\le a\le4{,}205{,}000\), every eligible \(p\) and every depth, no branch has a noninteger rational zero in \(\mathbb Z_p\). For general \(a\), the same holds whenever \(P>C a^{21/19}\), for an absolute constant \(C\); in particular it holds at every depth \(q\ge2\) for all sufficiently large \(p\), uniformly over all eligible \(a\). The explicit range combines analytic prime interval estimates and exact finite prime checks. Neither assertion classifies the possible integer roots.

## The prime windows

Even \(e\) is already covered at all multipliers by batch 801; multiplier two is covered by [batch 781](first-two-even-rational-781.md). Assume \(a\ge3\) and \(e\) odd, and abbreviate \(w_i=\binom{a-1}{i}^e\bmod p,\ C_e=\sum_i w_i\). We select a prime \(\ell\) absent from the parent and normalization, with \(\ell\nmid p-1\) and \(\ell^2>W-1\). As in [batch 775](all-full-row-prime-isolation-775.md), a nonzero sum of the Lucas phases \(w_{\lfloor j/P\rfloor}(-1)^{j\bmod P}\) on the valuation-one support suffices for Kummer isolation at that prime. Each window below ensures the size and absence conditions, since its left endpoint is at least \((a-1)P/2\), and the actual windows for \(a=3\) start at \(3P/2\).

- **Odd \(a=2b+1\).** Choose \(\ell\in(W/2,(b+1)P)\). The support \([W-\ell,\ell)\) lies inside the central block and has odd length. Its alternating sum is \(\pm w_b\).
- **\(a=2b\) with \(b\) even.** Choose \(\ell\in(bP,(b+1)P)\). The support \([W-\ell,\ell)\) consists of a reflected pair of fragments in the middle two blocks. Each has odd length and even local start: on the right the start is zero, and on the left the start is \((b+1)P-\ell\), even. The sum is \(2w_b\).
- **\(a=2b\) with \(b\) odd, \(b\ge3\).** There are two useful windows. For \(\ell\in((a-1)P,W)\), the two reflected end fragments of \([W-\ell,\ell)\) have even length and contribute zero. The full inner blocks give \(C_e-2\). For \(\ell\in((b-1/2)P,bP)\), write \(\delta=W-2\ell\), which is even and strictly between zero and \(P\). We have \(\ell>W/3\), and the first Legendre floors give support \([\delta,\ell)\cup[\ell+\delta,2\ell)\), reflected across the row. The first interval starts at even local offset in block zero; its first fragment has odd length. It contains all intermediate blocks and finishes with an odd fragment in block \(b-1\), since \(b-1\) is even and \(\ell\) is odd. Its sum is \(\sum_{i=0}^{b-1}w_i\). Therefore the full residue is \(C_e\).

In the third case \(C_e\) and \(C_e-2\) cannot both vanish. We need a prime from each of its two windows for a uniform conclusion in that case; for any individual branch only its corresponding nonvanishing window is necessary.

## Finding those primes

Every window has length at least \(P/2\), left endpoint \(x\ge(a-1)P/2\), right endpoint at most \(aP\), and relative width at least \(1/a\). Theorem 1 of [Baker–Harman–Pintz](https://doi.org/10.1112/plms/83.3.532) gives a prime in a left interval of length \(y^{21/40}\) ending at sufficiently large \(y\). Apply it at the window midpoint. The inequality \(P/4>(aP)^{21/40}\) and a sufficiently large midpoint both follow from \(P>C a^{21/19}\) with an absolute \(C\). This proves the uniform asymptotic assertion. The condition follows from \(P\ge p^2\) and \(a<p\) for all sufficiently large \(p\).

For the explicit bound, [Dusart, Proposition 5.4 and Corollary 5.5](https://doi.org/10.1007/s11139-016-9839-4) supply a prime above \(x\) and at most \(x(1+1/\log^3 x)\) when \(x\ge89{,}693\), or at most \(x(1+1/(5000\log^2 x))\) when \(x\ge468{,}991{,}632\).

1. For \(a\le599\) and \(x\ge89{,}693\), \(\log x>11\) makes the former interval strictly shorter than the required relative width.
2. For \(a\ge600\) and \(x<468{,}991{,}632\), the [prime-gap sieve](verify-prime-gap-802.cpp) verifies a consecutive prime gap of at most \(282\) across all relevant \(x\). This is below \(P/2>300\).
3. Above \(468{,}991{,}632\) we have \(\log x>19\), so the second Dusart bound covers \(a\le1{,}805{,}000\). If \(a>1{,}805{,}000\), then \(x\ge(a-1)(a+1)/2\) gives \(\log x>26\), covering \(a\le3{,}380{,}000\). If \(a>3{,}380{,}000\), the same bound gives \(\log x>29\), covering \(a\le4{,}205{,}000\). The strict logarithm bounds ensure the primes lie inside the open windows.
4. The [remaining finite search](verify-odd-window-small-802.cjs) checks all \(121{,}354\) windows with \(x<89{,}693\) from \(108{,}683\) profiles at \(3\le a\le599\). Only three required windows have no prime. The profile \((a,p,P)=(3,5,5)\) is covered by the [complete multiplier-three theorem](three-rational-complete-785.md). For \((45,59,59)\) use \(\ell=919\), and for \((46,59,59)\) use \(\ell=907\). Direct Legendre floors, with all powers \(\ell^2>aP-1\), give nonzero valuation-one coefficients for all 58 odd branch instances in these last two profiles.

The [shell verifier](verify-prime-shell-phases-802.cjs) independently checks the formulas on 56,896,889 literal array-index valuations and 106,365 odd branch coefficients in a bounded sample. The formulas and asymptotic claim are analytic.
