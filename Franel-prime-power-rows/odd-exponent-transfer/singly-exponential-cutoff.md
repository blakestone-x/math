# An explicit singly exponential prime cutoff at every Franel depth

Fix \(a\ge2,\ Q=2^{a-1}\). At every prime
\[
                       p>a,\qquad p>Q^3/a ,
\]
and every depth \(q\ge1\), the only rational zeros of the [full-row transfer](all-full-row-prime-isolation-775.md) in \(\mathbb Z_p\) are the standard ones: \(0\) iff \(e\) is odd or \(\sum_{i=0}^{a-1}\omega(\binom{a-1}{i})^e=0\) as a cyclotomic integer in the even branch; \(1\) iff \(\binom{a-1}{i}^{e-1}\equiv(-1)^{i(e-1)}\bmod p\) for every \(i\). This is for **all** multipliers, not just primes or special prime-offset families. Neither sharpness of the explicit bound nor an absence of exceptions below it is asserted.

## Depth one

Multipliers \(2\) through \(35\) are already completely classified at all depths by the [2–12](depth-one-2-12.md) and [13–35](depth-one-13-35.md) certificates with their depth-two dependencies. Thus assume \(a\ge36\). Here \(p>Q^3/a>8a^2\), so the [large-prime first-depth theorem](large-prime-first-depth.md) applies. At odd multipliers in signed parity it forces separate vanishing at a higher integer, which is impossible by [the no-common-bisection theorem](no-common-bisection.md) with \(T=p\), even when the roots of unity are not initially real. This removes the final special-multiplier assumption from the [earlier elementary prime bound](signed-parent-families.md).

At all other higher integral candidates the phases are real and the child is nonzero. The prior modulus estimate gives \(p\le Q^{2m/(m-1)}/a\le Q^3/a\) for \(m\ge3\). For unsigned \(m=2\), the nonzero ordinary parent integer \(L\) is divisible by \(p\) since each unnormalized squared child block consists of \(p\) identical residues mod \(p\). The normalized child modulus is \(\le1/\sqrt{ap}\), so \(p^3\le Q^4/a\), implying \(p\le Q^3/a\). For even-multiplier signed \(m=2\) there is **no** \(p\mid L\) assertion: the two central half-block estimates give the normalized child modulus \(<3/(ap)\), while \(|L|/Q^2\ge1/Q^2\). Hence \(p<3Q^2/a<Q^3/a\). At \(1\) the standard test is necessary and sufficient except possibly signed even-multiplier exceptions requiring \(p^3\le9Q^2/a\), impossible because \(p>Q^3/a\ge Q^2,\ Q^4a>9\).

## Deeper depths without an unspecified large-prime threshold

Let \(U=p^{q-1},\ P=pU\), \(q\ge2\). An integral root \(m\ge2\) would have odd \(a\), signed parity, \(m<2a\) by [805](uniform-integer-depth-two-805.md) and [809](tilted-entropy-ceiling.md). By [the explicit prime-product criterion](quadratic-prime-region.md), it suffices that \(U\ge2^{24},\ p\ge40m\), and \(D=\prod_{(a-1)P<\ell<aP}\ell>2^{m(aU-1)}\). The elementary inequalities \(Q^3/a>2^{24}\) and \(Q^3/a>8a^2>80a\) hold for all \(a\ge36\); check at 36 and use the increase of \(8^{a-1}/a^3\). Also \(\log p>3(a-1)\log2-\log a>a-3/2>0.9a\).

Take \(x=(a-1)P,\ y=aP\). Both endpoints are composite and greater than \(3{,}594{,}641\). [Dusart, *Estimates of Some Functions Over Primes without R.H.*, Theorem 5.2](https://arxiv.org/pdf/1002.0442) gives \(|\vartheta(z)-z|\le z/(5\log^2 z)\) in that range. Therefore
\[
 \log D=\vartheta(y)-\vartheta(x)
     \ge P\left(1-\frac{2a-1}{5\log^2x}\right)>0.9P
     >m(aU-1)\log2,
\]
using \(\log x>0.9a,\ a\ge36,\ p>8a^2,\ m<2a\). Thus the finite criterion excludes every higher integer at every deeper width. This use of an explicit Chebyshev error is distinct from a prime-existence result in the interval; the full product is needed.

Finally [783](three-integer-roots-783.md) excludes negative integers. The test at zero is [798](general-eventual-rational-798.md), and [805](uniform-integer-depth-two-805.md) supplies the depth-two-and-higher test at 1. [802](odd-prime-windows-802.md) removes noninteger rationals through \(a=4{,}205{,}000\) for all \(q\). For larger \(a\), each of its required odd-branch intervals starts at \(x'\ge(a-1)P/2\ge p\); \(\log x'>0.9a>a^{1/3}\) and \(x'>89693\), so [Dusart's prime-existence bound as used in 802](odd-prime-windows-802.md) fits strictly inside all those windows. Even branches already follow from [801](bertrand-franel-801.md). This concludes the rational classification.

## Structural corollary at every prime, not just above the cutoff

At **any** hypothetical positive-integral Franel root \(m\ge2\), any depth, the unnormalized parent and child moments must both be nonzero. At \(q=1\) the signed case follows from [no common bisection](no-common-bisection.md). In **unsigned** parity the child cannot be zero even with arbitrary complex symmetric phases: its middle block (or middle two equal-phase blocks) holds strictly more than half of the unsigned squared probability mass at \(p>a\), by the central hypergeometric concentration in [805](uniform-integer-depth-two-805.md), and raising \(m\ge2\) only increases that concentration by monotone reweighting; the central coefficient cannot be canceled.

For \(q\ge2\) the only candidates are odd and signed; [814](second-depth-301.md) closes \(a\le301\) altogether, and for \(a>301\) one has \(p\ge307,\ m<2a,\ W=aU/m>p/2\). Suppose the two moments vanish. The left/right tip comparison at each separately zero width \(V=U,P\) gives \(c_V^m<J_V<5c_V^m\), as in [the first/last sign-run proof](first-last-sign-runs.md); the phases are real by 807. The explicit two-lift bound (3) of [the bisection proof](no-common-bisection.md), \(c_U/x_U\le R^{aU}\), and \(n_U=aU-1\ge2m,\ n_U\ge200\) yield
\[
 \exp(\lambda aU)>(2\alpha/5)\sqrt{\pi (aU-1)/(2m)}
                     \ge (2\alpha/5)\sqrt{W},
\]
because \(aU\ge3\). The [single-child Gaussian upper bound](first-last-sign-runs.md) gives \(\exp(\lambda aP)<2500\sqrt{pW}\). If \(m\ge8\), then \(2\alpha/5=6/25\), so \((6/25)\sqrt W>2\) at \(W\ge p/2,\ p\ge307\). At the minimum \(W=p/2\), \(2^p>2500p\) for all \(p\ge307\), and the ratio of the \(p\)-th power of the lower bound to the upper bound increases in \(W\). If \(m\le7\), then \(2\alpha/5=1/10\) but \(W\ge(302/7)p>40p\); at \(W=40p\) the base exceeds 2 and \(2^p>2500\sqrt{40}\,p\), still impossible. These contradictions show that both moments are nonzero, since their normalizations are equal at a root.

Thus for any actual higher root with odd \(a\) and signed parity at **any depth**, the universal outer window product satisfies \(D\le2^{m(aU-1)}\) without a cutoff on \(U,p/m\) or the phase conductor; otherwise the cyclotomic norm argument in the [prime-product sieve](quadratic-prime-region.md) would force a simultaneous zero. This corollary does not say normalized nonzero moments cannot coincide.

[Integer threshold checks](verify-singly-exponential-cutoff.cjs) / [output](singly-exponential-cutoff.out).