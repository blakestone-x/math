# The rational roots on both exponent parities for the first two Franel multipliers

Let $p$ be odd, $P=p^q$, $U=P/p$, and $q\ge1$. As in the [full-row transfer](full-row-rational-isolation-760.md), for $a=1,2$ put
$$
S_{P,e}(z)=\sum_{j=0}^{aP-1}\omega\left(\binom{aP-1}{j}\right)^e
             \left\langle\binom{aP-1}{j}\right\rangle^z,\qquad
\Delta_e(z)=S_{P,e}(z)-2^{a(P-U)z}S_{U,e}(z).
$$
All binomial entries here are $p$-adic units, and the normalization $2^{a(P-U)}$ is principal. Use the $p$-adic exponential for the principal powers. Then the rational zero sets in $\mathbb Z_p$ are as follows.

| Multiplier | Odd branch $e$ | Even branch $e$ |
|---|---|---|
| $a=1$, $q=1$ | $\{0,1\}$ | empty |
| $a=1$, $q\ge2$ | $\{0,1\}$ | $\{1\}$ |
| $a=2$, every $q\ge1$ | $\{0,1\}$ | empty |

The odd columns are the already established [multiplier-one](transfer-rational-zeros.md) and [multiplier-two](multiplier-two-rational-all-odd-754.md) results. The even columns, including all integer arguments outside the interpolation class, are the new assertion. In particular, in the $a=1$, $p=3$, $q=1$ even case there are no roots at all in $\mathbb Z_3$, not merely no rational roots.

## Integer arguments on the even branch

Lucas gives $\omega(\binom{aP-1}{iP+k})=(-1)^k$ for $a=1,2$. Even $e$ thus assigns coefficient 1 to each principal power. For $a=2$ reflection identifies the two blocks, so it is enough to compare the first block. For $a=1$ compare the full row. At an integer $m$, the ordinary binomial power $m$ receives weight $(-1)^{km}$. In particular $m=0$ compares the unequal widths $P$ and $U$.

For positive $m$, let $c_{n,k}=2^{-n}\binom nk$ and $F_n(t)=\cos(t/2)^n$. Its centered Fourier coefficients are $c_{n,k}$. The normalization in $\Delta_e$ makes comparing the rows at $n=aP-1$ and $n'=aU-1$ exactly a comparison of the normalized power sums.

- For $a=1$, both row indices are even. The nonnegative $2\pi$-periodic kernels $F_n$ and $F_{n'}$ satisfy strict pointwise comparison almost everywhere, $F_n<F_{n'}$. For $m\ge2$, convolution preserves this strict comparison at every point: the convolution integral compares products of positive factors outside a null set. At $t=0$ this gives comparison of the unsigned sums. At $t=\pi$ it compares the absolute values of the alternating sums, since the phases $(-1)^{n/2}$ and $(-1)^{n'/2}$ are signs. The convolved values at these points are positive. For $m=1$ the alternating binomial sum is zero for positive row index but equals 1 for row index zero. Hence $1$ is a root exactly when $q\ge2$.
- For $a=2$, both row indices are odd. On $[0,\pi)$ use the even, $2\pi$-antiperiodic convolution on the $4\pi$ circle from the [odd multiplier-two proof](multiplier-two-rational-all-odd-754.md#positive-integer-arguments-by-a-positive-convolution-operator). It gives $F_n^{*m}<F_{n'}^{*m}$ for $m\ge2$ on this interval; for $m=1$ the strict comparison holds directly on $(0,\pi)$. The unsigned half sum is half the value at zero; the alternating half sum is the normalized integral of $F_n^{*m}(t)/(2\cos(t/2))$ on $[-\pi,\pi]$. For the latter identity, pair centered frequencies $\pm(j+1/2)$; the average of $\cos((j+1/2)t)/\cos(t/2)$ is $(-1)^j$ by the cosine sum identity and induction. The first-half index $P-1-j$ has that sign since $P$ is odd. This positive integral comparison works for odd $m$, including $1$; the unsigned comparison works for even $m$. Thus there are no positive integer zeros.

For $m=-s<0$, on either first half the reciprocal powers decrease from the endpoint to the center. When alternating, the $a=2$ child first block has value at least $1-(2P-1)^{-s}$ by consecutive pairs, and the $a=1$ child has value at least $2(1-(P-1)^{-s})$ by symmetry and pairing. To see the latter bound, write the sum as twice the alternating sum strictly before the center plus the signed center term; after the first pair, the remaining consecutive pairs are nonnegative and any final unpaired positive term immediately before a negative center dominates that center. For the single-term half before the center ($P=3$), compute $2-2^{-s}$ directly. The unsigned child is at least 1. The absolute scaled parent, restricting to its first block for $a=2$, is no more than $U/2^{as(P-U)}\le U/4^U\le 1/4$, using $P-U\ge2U$. This excludes negative integers.

## Nonintegral rational arguments on the even branch

For $a=1,P>3$ choose a prime $\ell\in(P/2,P)$ by Bertrand. This is odd, absent from the parent and normalization, and does not divide $p-1$ (at $q=1$ it exceeds $(p-1)/2$ and is not $p-1$). Exactly the child indices in $[P-\ell,\ell)$ have $\ell$-valuation one, and the others have valuation zero. The coefficient on that support reduces modulo $p$ to the **unsigned** count $2\ell-P\equiv2\ell\ne0$.

For $a=2$, instead choose an odd prime $\ell\in(P,2P)$ by Bertrand. In the first block exactly $[2P-\ell,P)$ has valuation one. This follows immediately from the single factorial floor, since $\ell>P$ and $\ell^2>2P-1$. The prime is absent from the parent and normalization, and does not divide $p-1$. The support count is $\ell-P\equiv\ell\ne0\bmod p$. Reflection lets us work with that first block.

In either case the [Kummer isolation argument](transfer-rational-zeros.md#nonintegral-rational-arguments) applies verbatim with this nonzero coefficient: for a reduced noninteger rational exponent $m/d\in\mathbb Z_p$, the polynomial is linear in the isolated $\ell$-radical, with a nonzero linear coefficient over the extension generated by the other radicals. The isolated power cannot lie in that field, since the valuation of a monomial of matching character would require $d$ to divide the cyclotomic ramification index at $\ell$, impossible for $\ell\nmid p-1$. For the one omitted bottom case $a=1,P=3$, the transfer is $2+x-x^2=(2-x)(1+x)$ with $x=(-2)^z\in1+3\mathbb Z_3$. Both factors are units, completing the result.

The [exact replay](verify-first-two-even-rational-781.cjs) checks 484 signed rational-power comparisons at integer arguments and 5,391 literal prime valuations. The theorem does not rely on a finite depth bound. The row-normalized comparison uses standard Fourier convolution; this note does not claim priority for that technique.
