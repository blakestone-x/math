# No nonintegral rational zeros in every full-row Teichmüller branch at large depth

Let \(p\) be odd, \(1\le a<p\), \(P=p^q,\ U=P/p,\ R=2^{a(P-U)}\). Given any residue exponent \(0\le e<p-1\), consider the full-row interpolant
\[
 S_{P,e}(z)=\sum_{j=0}^{aP-1}\omega\!\left(\binom{aP-1}{j}\right)^e
             \left\langle\binom{aP-1}{j}\right\rangle^z,\qquad
 \Delta_e=S_{P,e}-R^zS_{U,e}.
\]
For each fixed \(p,a\), **every** branch has no nonintegral rational zero in \(\mathbb Z_p\) at all sufficiently large depths. The earlier nonzero character-sum hypothesis on \(C_e=\sum_{i=0}^{a-1}\binom{a-1}{i}^e\bmod p\) is removed, including the irregular even branches. This concerns ordinary rational exponents with nontrivial denominator, not integer exponents.

Write \(j=iP+k\) and \(T_i=\binom{a-1}{i}\). All row entries are units and Lucas gives reduction \(T_i(-1)^k\). At any \(z\in\mathbb Z_p\), the signed/weighted coefficient on a prime-valuation support reduces to the sum of \(T_i^e(-1)^{ek}\) over that support. All the primes below are chosen absent from the parent and normalization, with \(\ell\nmid p-1\) and \(\ell^2>aP-1\). The prime number theorem supplies all the primes in the fixed-ratio open intervals for all sufficiently large depths, and then the last two conditions are automatic. The [previous full-row theorem](full-row-rational-isolation-760.md) already covers \(a=1\) and covers all odd branches with \(C_e\ne0\) using its prime just below \(P\).

## Near the whole row: every even branch and even-multiplier odd irregular branches

For \(a\ge2\), choose \((a-1)P<\ell<aP\) and put \(\delta=aP-\ell\). Since \(\lfloor(aP-1)/\ell\rfloor=1\), the valuation-one support is exactly \([\delta,\ell)\); all others have valuation zero. The parent ends before \(\ell\). The interior blocks are fully present and the two outer blocks each contribute \(P-\delta\) terms. For even \(e\), each inner block contributes \(P T_i^e=0\bmod p\), and the outer weights are 1. Hence the support sum is \(-2\delta\equiv2\ell\ne0\bmod p\), without any condition on \(C_e\). For odd \(e\) and even \(a\), \(\delta\) is odd, so the outer blocks contribute zero by alternation and the interior contributes \(C_e-2\). In particular this suffices when \(C_e=0\). For odd \(e,a\), the same support sum is \(C_e\), already covered unless it vanishes.

## A prime just below \(aP/(a+1)\): odd irregular branches with odd multiplier

Suppose \(a\ge3\) and \(a,e\) are odd, with \(C_e=0\bmod p\). Choose
\[
             \frac{(a-1)P}{a}<\ell<\frac{aP}{a+1}.
\]
This window has positive fixed relative width. Its lower endpoint exceeds \(aP/p\): odd \(a<p\) implies \(p\ge a+2\), and \((a-1)/a>a/(a+2)\). Thus the prime is absent from the parent. Set \(\Delta=aP-(a+1)\ell\), a positive odd integer. The bounds give \(0<\Delta<P-\ell<\ell\) and \(\lfloor(aP-1)/\ell\rfloor=a+1\). By Legendre, valuation zero occurs exactly on the disjoint windows
\[
                  [j\ell,j\ell+\Delta),\qquad 0\le j\le a+1,
\]
and valuation one elsewhere. This is the usual single-floor carry test: \(v_\ell=0\) precisely when the residue of the child index modulo \(\ell\) is at most \((aP-1)\bmod\ell=\Delta-1\).

The first and final windows lie in the outermost blocks; both have even local start and odd length, thus signed coefficient \(+1\) each. For each \(1\le j\le a\), the entire window lies inside block \(j-1\). Indeed \(j\ell>(j-1)P\) follows from \(\ell>(a-1)P/a\), and \(j\ell+\Delta<jP\) from \(\Delta<P-\ell\). Its local start is odd because \(j\ell-(j-1)P\) is odd, so its signed contribution is \(-T_{j-1}^e\). The total valuation-zero coefficient is \(2-C_e\bmod p\). The entire row has coefficient \(C_e\) because every full block has odd length. Thus the valuation-one coefficient is \(2C_e-2=-2\bmod p\), as required.

## Kummer conclusion

For a nonintegral rational \(z=m/d\in\mathbb Z_p\) in lowest terms, the discrepancy writes \(L_0+x_\ell^m L_1\) over the cyclotomic field with the principal \(d\)-th power radicals of all other primes adjoined, and \(L_1\ne0\) by the preceding signed sums. The earlier Kummer character argument in batch 760 excludes \(x_\ell^m\) from that field: a monomial of the same character would force \(d\mid e_\ell\) by valuing a \(d\)-th power at \(\ell\), where \(e_\ell=1\) or \((\ell-1)\ell^{v_\ell(d)-1}\) because \(\ell\nmid p-1\). Both contradict \(d>1\). The normalizer and parent do not contribute any \(\ell\)-radical in our windows.

The [checker](verify-all-full-row-primes-775.js) verifies both support identities and reduced character sums on literal Legendre valuations, including the irregular families; the all-depth-from-a-threshold conclusion is analytic, not extrapolation.


The [recorded replay](verify-all-full-row-primes-775.out) includes counts and explicit examples in each previously exceptional class.
