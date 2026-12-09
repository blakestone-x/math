# Prime isolation for every aligned Franel block, without the multiplier restriction

Let \(p\) be any odd prime, let \(a\ge3\) be any fixed positive integer, and put \(P=p^q,\ U=P/p\). For every sufficiently large depth \(q\), **no** normalized aligned odd block transfer has a nonintegral rational zero in \(\mathbb Z_p\). This holds for every depth \(q\ge1\) if \(a=3,4,5,6\). Unlike the earlier blockwise theorem, there is no condition \(a<p\); the top binomial used to normalize a block need not even be a \(p\)-adic unit.

In the block indexed by \(0\le i<a\) normalize by \(T=\binom{a-1}{i}\), and let
\[
 H_{P,i}(z)=\sum_{k=0}^{P-1}(-1)^k
       \left\langle \binom{aP-1}{iP+k}/T\right\rangle^z,\qquad
 R=2^{a(P-U)},\qquad D_i=H_{P,i}-R^zH_{U,i}.
\]
The ratios are units even if \(T\) is not: in fact
\[
 (-1)^k\binom{aP-1}{iP+k}/T
   =\prod_{1\le j\le iP+k,\ P\nmid j}(1-aP/j)
\]
is principal, because \(v_p(j)<q\) in this product. The same holds for the parent, with the empty-product interpretation at \(U=1\). Fermat gives that \(R\) is principal. Reflection identifies the two outer block interpolants because the parent and child widths are odd, both outer normalizers equal 1, and \(k\leftrightarrow P-1-k\) preserves parity.

## A prime near the whole child row: interior blocks and odd outer multipliers

Choose a prime \(\ell\in((a-1)P,aP)\) and put \(\delta=aP-\ell\), so \(0<\delta<P\). This prime exceeds \(aU-1\), \(a-1\), and \(p-1\), and \(\ell^2>aP-1\). There is only one term in Legendre's formula and \(\lfloor(aP-1)/\ell\rfloor=1\); thus \(v_\ell(\binom{aP-1}{j})=1\) exactly for the half-open interval \(\delta\le j<\ell\), and is zero otherwise. Every block \(1\le i\le a-2\) is contained in that interval. The sum of the signed principal-unit interpolation terms on that entire odd-length block reduces to 1 modulo \(p\) at any \(z\in\mathbb Z_p\). For \(a\) odd, \(\delta\) is even, so the first outer block has valuation-one support \(\delta\le k<P\) with even start and odd length and its signed sum is again 1. Reflection gives the other outer block.

## A prime near half the row: even outer multipliers

For even \(a\ge4\) choose \(\ell\in((a-1)P/2,aP/2)\). Again \(\ell\) exceeds \(aU-1,p-1,2\), and \(\ell^2>aP-1\). Now \(\ell>P\), \(\lfloor(aP-1)/\ell\rfloor=2\), and for \(0\le k<P\) the valuation-one support is \(aP-2\ell\le k<P\): subtract \(\lfloor k/\ell\rfloor=0\), and the floor of \((aP-1-k)/\ell\) is 2 below and 1 above the stated cutoff. Its start is even and its length odd, giving the same noncancellation. Reflection applies again.

For both intervals all the inequalities used above follow already from \(a\ge3,p\ge3,P\ge3\) and the stated interval. The prime number theorem supplies primes in both fixed-ratio intervals at all sufficiently large depths.

## Radical separation

If \(z=m/d\in\mathbb Z_p\) is a noninteger rational in lowest terms, then \(d>1\) and \(p\nmid d\). Let \(K=\mathbb Q(\mu_{\mathrm{lcm}(d,p-1)})\), and let \(x_\lambda\) be the principal \(d\)th root of \(\langle\lambda\rangle\) for each prime involved. Let \(E_0\) be the extension generated over \(K\) by the radicals other than \(x_\ell\). Over \(E_0\), the discrepancy is \(L_0+x_\ell^m L_1\) with \(L_1\ne0\) by the signed coefficient sum: removing its principal radical does not change its reduction modulo \(p\). The Kummer eigenspace argument in [batch 758](https://github.com/blakestone-x/math/blob/4bd74b1347f20408d46e2ffe5e690036d788eed4/Franel-prime-power-rows/odd-exponent-transfer/block-rational-isolation-758.md) shows \(x_\ell^m\notin E_0\). For completeness, otherwise a monomial \(B\) in the other radicals would have the same character, so \(x_\ell^m/B\in K\). The valuation of its \(d\)th power at \(\ell\) in \(K\) forces \(d\mid e_\ell\), by \((m,d)=1\). Since \(\ell\nmid p-1\), the cyclotomic ramification index is 1 if \(\ell\nmid d\) and \((\ell-1)\ell^{v_\ell(d)-1}\) otherwise, both impossible. The alternative quadratic case below uses the same character projection: \(x_\ell^m\) has nontrivial character over \(E_0\), distinct from its square as well as the trivial character, so the nonzero degree-one term cannot cancel.

## All depths for multipliers three through six

The multiplicative ratio of both intervals is \(a/(a-1)\ge6/5\). [Nagura's prime-interval theorem](https://doi.org/10.3792/pja/1195570997) applies once the lower endpoint is at least 25. The finite endpoint exceptions are directly checked as follows (each pair lists \(P,\ell\)).

- First interval: \(a=3\): \((3,7),(5,11),(7,17),(9,19),(11,23)\). \(a=4\): \((3,11),(5,17),(7,23)\). \(a=5\): \((3,13),(5,23)\). \(a=6\): \((3,17)\).
- Second interval: \(a=4\): \((3,5),(7,11),(9,17),(11,17),(13,23)\), with \(P=5\) remaining. \(a=6\): \((5,13),(7,19),(9,23)\), with \(P=3\) remaining.

In the \(a=4,P=5\) exception take \(\ell=3\), absent from the parent, \(R\), and \(p-1=4\). The five first-block entries are \(1,19,171,969,3876\), with \(\ell\)- valuations \(0,0,2,1,1\). The two degree-one terms have opposite signs and cannot cancel at a nonzero \(z\in\mathbb Z_5\), since their principal-unit ratio is \(\langle4\rangle=-4\ne1\) and the principal logarithm is injective on \(1+5\mathbb Z_5\). Project to the degree-one character. For \(a=6,P=3\), take \(\ell=17\) and entries \(1,17,136\) with valuations \(0,1,1\). Again the degree-one pair does not cancel because its ratio is \(\langle8\rangle=-8\ne1\) and the principal logarithm is injective on \(1+3\mathbb Z_3\). Reflection handles the other outer blocks.

The result concerns only nonintegral rational zeros; it does not classify zeros at ordinary integer arguments. The [numerical replay](verify-all-multiplier-primes-775.js) verifies literal Legendre valuations and noncancellation for selected profiles, but the theorem is proved from the exact intervals and Kummer separation.


The [companion full-row result](all-full-row-prime-isolation-775.md) removes the base character-sum condition in every branch when the multiplier is below the prime. The [blockwise replay](verify-all-multiplier-primes-775.out) lists the exact check counts and small exceptions.
