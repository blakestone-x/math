# Complete rational Franel classification at multiplier nine

Let \(p>9\) be prime, \(P=p^q,\ U=P/p\), \(q\ge1\), and use the full-row transfer \(\Delta_e\) of [batch 775](all-full-row-prime-isolation-775.md). At every prime, depth, and branch the rational zeros in \(\mathbb Z_p\) are exactly:
- \(0\) if and only if \(e\) is odd;
- \(1\) if and only if, with \(r=e-1\), \((8^r,28^r,56^r,70^r)\equiv((-1)^r,1,(-1)^r,1)\pmod p\).

Equivalently the root-one condition is \((-2)^r=7^r=(-5)^r=1\bmod p\). There is no claim about irrational zeros. Nonintegers are excluded by [batch 802](odd-prime-windows-802.md), negative integers by [batch 783](three-integer-roots-783.md), and the root-zero test is [batch 795](general-root-one-795.md) for odd multipliers.

## Four strictly ordered outer blocks force real phases

For positive integer \(m\) at \(T=U,P\) put \(N_T=9T-1,\ b_T(k)=2^{-N_T}\binom{N_T}{k}\), and \(s=e-m\bmod 2\). For \(1\le j\le5\), let \(D_j\) be the parent-minus-child normalized \(m\)-moment of the \(j\)-th length-\(T\) block, with local signs \((-1)^{sk}\) starting at local \(k=0\). Put \(c_{T,j}=b_T(jT-1)\) for \(j\le4\) and \(x_T=b_T(N_T/2)\). The phases \(w_j\) are the \((e-m)\)-th powers of the Teichmüller lifts of \(1,8,28,56,70\). By Lucas and reflection the zero equation is
\[
  2\sum_{j=1}^4 w_jD_j+w_5D_5=0.
\]
We claim that \(D_j>0\) for \(j\le4\), and moreover \(D_j>\sum_{i<j}D_i\) in all signed cases, and in unsigned cases with \(m\ge2\).

Indeed the tip ratios \(c_{T+1,j}/c_{T,j}\) are bounded above by
\[
 r_j=9^9/(512 j^j(9-j)^{9-j})<946/1000=r .
\]
After factoring out the slopes in the factorials, the numerator offsets are \(k/9\), \(0\le k<9\); the denominator offsets are \(k/j,\ 0\le k<j\), and \(k/(9-j),\ 1\le k\le9-j\). For \(0\le y<1\) the number of denominator offsets at most \(y\) is \(1+\lfloor jy\rfloor+\lfloor(9-j)y\rfloor\le1+\lfloor9y\rfloor\), the numerator count; thus each sorted denominator offset is at least its numerator partner. Also \(c_{T,j-1}/c_{T,j}\le(4/5)^T\) from adjacent ratios. Each increasing signed block sum lies between \((1-(4/5)^m)c_{T,j}^m\) and \(c_{T,j}^m\) (odd block length); unsigned sums are between \(c_{T,j}^m\) and \(Tc_{T,j}^m\).

For \(U\ge11\), write \(c_j=c_{U,j}\). In signed parity \(D_j>(19/100)c_j^m\) and \(\sum_{i<j}D_i<c_j^m/10\): use \(1-4/5-r^{110}>19/100\) and the geometric series with ratio \((4/5)^U\). In unsigned parity \(P r^{m(P-U)}\le121r^{110m}\) for \(m\ge1\) since \(P\ge11U\ge121\) and the geometric decay dominates the linear factor. This is less than 1 if \(m=1\), and less than \(1/100\) if \(m\ge2\). For \(m\ge2\) the preceding sum is at most \(U c_j^m(4/5)^{2U}/(1-(4/5)^{2U})<.09c_j^m\); the bound decreases from \(U=11\).

For \(U=1\) write \(h_j=(1,8,28,56)_j/256\) and \(c_j'=c_{11,j}\). Child tips decrease with width. The unsigned child mass of a left block is at most \(c_j'/(1-j/(9-j))<h_j\), by its geometric tail bound. For signed \(m=1\), \(h_j-\sum_{i<j}h_i>c_j'\). For either parity at \(m\ge2\), the child block magnitude is at most \((c_j')^{m-1}/2\) since that block lies strictly to the left of the central index. Literal binomial arithmetic gives \(h_j^2-\sum_{i<j}h_i^2>c_j'/2\) for all four \(j\). Dividing by \(h_j^m\), the ratios \(c_j'/h_j,h_i/h_j\) decrease under higher powers, proving the claim.

In any superincreasing case \(D_5\ne0\) at a zero, since no nonempty subsum of outer terms can vanish. For the same reason the entire five-term relation is irreducible: either a proper zero subsum or its complement would omit the center. [Mann's theorem](https://doi.org/10.1112/S0025579300005210) puts all five relative phases in \(\mu_{30}\). If a fifth-root factor occurs, group by the five powers of \(\zeta_5\) over \(\mathbb Q(\mu_6)\); its minimal polynomial there is \(1+X+\cdots+X^4\) (cyclotomic degrees). All five grouped coefficients are equal. If one is zero all are zero, contradicting irreducibility when there are two occupied groups. Otherwise each of the five groups contains exactly one term, forcing all rational coefficient magnitudes to coincide, impossible. Thus the ratios are in \(\mu_6\). Divide by the central phase and take imaginary parts; only the four outer terms contribute, with coefficients \(0,\pm\sqrt3/2\). Their strict ordering forces all four imaginary parts to vanish. Since \(w_1=1\) the phases themselves are all real.

For \(m=1\) the standard phases \(w_j=(-1)^{(j-1)s}\) give the ordinary constant unsigned total or the identically zero globally alternating total. In unsigned parity \(D_5=-2\sum_{j<5}D_j\), so positivity and strict convexity of the unit disk force every \(w_j=w_5=1\) at a zero. In signed parity subtract \(w_5\) times the ordinary globally alternating difference (zero); the remaining coefficients are \(2(w_j-w_5(-1)^{j-1})\), each \(0,\pm4\) by realness. Superincreasing magnitudes force all to vanish. This proves necessity and sufficiency of the exponent-one test.

## Depth one and unsigned higher depths for \(m\ge2\)

At depth one the minimum absolute numerators among the 16 possible real-twisted parent sums with common denominator \(256^m\) are \(66,34646,3103502\) at \(m=2,3,4\). The child absolute moment is at most \(x_P^{m-1}\le(9P)^{-(m-1)/2}\) by the usual central binomial successive squared-ratio bound. At \(m=2\), Vandermonde gives the sharper \(1/\sqrt{18P-1}\). Thus only primes below \(60000,61,17\) respectively need testing. At \(m\ge5\) the parent magnitude exceeds \((70/256)^m/4\), by the reverse triangle inequality at 5 and then by ratios, whereas the child is at most \(x_{11}^{m-1}<10^{1-m}\), strictly smaller.

For \(U\ge11\) unsigned, the ordinary full positive gap is at least \(x_U^m/[4(h+1)^2]\) where \(h=(9U-1)/2\), by the one-step adjacent-probability Jensen estimate of [batch 798](general-eventual-rational-798.md). Subtraction of the central phase times that gap leaves absolute error at most \(16U c_{U,4}^m\). The adjacent ratio product for \(c_{U,4}/x_U\) runs over \(i=1,\ldots,(U+1)/2\) with factors \((h-i+1)/(h+i)\); using \(h+i\le5U\) gives \(c_{U,4}/x_U\le\exp(-U/20)\). Hence \(1600 U^3e^{-mU/20}<1\) suffices. This holds for \(U\ge300,m\ge2\) or \(U\ge11,m\ge60\), by monotonicity from the endpoints. Test all 16 real signs in the remaining finite range.

There is also a direct analytic check of the entire higher-depth unsigned range. Let \(S_T=\sum_j b_T(j)^m\). Weighted Jensen gives \(S_U\ge(\sum_j b_U(j)^2)^{m-1}\), while \(S_P\le x_P^{m-1}\). Vandermonde and the central-probability ratio give
\[
 S_P/S_U\le ((2N_U+1)/(N_P+1))^{(m-1)/2}<\sqrt{2/11}<3/7.
\]
The central block's share of \(S_U\) is at least its share for \(m=2\), since every central probability exceeds every outer probability. The normalized squared probabilities are the hypergeometric law for drawing \(N_U\) items from a population of \(2N_U\) with \(N_U\) successes. Its variance is \(N_U^2/[4(2N_U-1)]\). Outside the central block the deviation from \(N_U/2\) is at least \((U+1)/2\), so Chebyshev bounds the squared-law tail by \(N_U^2/[(2N_U-1)(U+1)^2]\le9U/[2(U+1)^2]<2/7\) for \(U\ge15\). Literal sums give tail below \(2/7\) also for \(U=11,13\), the only smaller admissible higher-depth widths. Thus the modulus of the parent moment is greater than \(3S_U/7\) in unsigned parity by its central block against all others. It exceeds the entire child bound. The finite unsigned scan is therefore an independent redundant check of those profiles.

## Signed higher depths: the Fourier comparison

Let \(L\) be the ordinary globally alternating normalized parent-minus-child moment. At a zero,
\[
 w_5 L+2\sum_{j=1}^4(w_j-w_5(-1)^{j-1})D_j=0 .
\]
If no correction is nonzero, \(L\ne0\) by [batch 797](seven-complete-797.md)'s centered Fourier estimate, which applies to every even row index. Otherwise let \(j\) be the last nonzero correction. The signed combination \(E=|L|/4\) equals the magnitude of a sum of the \(D_i\) with coefficients \(0,\pm1\) ending with \(\pm D_j\). In fact
\[
 c_{U,j}^m/4<E<2c_{U,j}^m .
\]
For the lower bound use \(1-(4/5)^2-r^{220}\) on \(D_j/c_{U,j}^m\), and subtract at most \((4/5)^{22}/(1-(4/5)^{22})\) from earlier blocks. The upper bound follows by the same geometric series.

Write \(R_j=r_j^{1/9}\) and \(G_m=\cos(\pi/(2m))\). The binomial law tilted to success probability \(j/9\) has \(jU-1\) as a mode (because \((N_U+1)j/9\) is integral), of probability between \(1/(9U)\) and 1. Evaluating the ratio of the fair and tilted probabilities there gives
\[
 R_j^{N_U}/(72U)<c_{U,j}<R_j^{N_U},
\]
since the remaining factor is \((j/(9-j))^{1-j/9}\in(1/8,1)\). The normalized centered Fourier convolution estimates of batch 797 yield
\[
 |L|<2G_m^{mN_U},\qquad
 |L|>\frac{1}{m+1}\Bigl(\frac{\eta}{2\pi}\Bigr)^{m-1}
       \cos((\pi/m+\eta)/2)^{mN_U}.
\]
The latter follows by restricting running deviations to \([-\eta,\eta]\) at every step in the convolution integral, and using \(J_P\le \exp[-\pi^2(N_P-N_U)/(8m)]J_U\) for the nonnegative integrals at phase \(\pi\). These estimates use only the even row index, not its particular multiplier.

In the small-exponent ranges the following \(v\) is strictly greater than \(G_m/R_j\). At the listed parent width, \(144U v^{9U-1}<1\) and \((1+1/U)v^9<1\); thus for all larger \(U\) the Fourier upper bound gives \(|L|<2(c_{U,j}/2)^m<c_{U,j}^m\), impossible.

| \(j\) | \(m\) | \(v\) | first \(U\) |
|---|---|---|---|
|1|2|.9978|650|
|2|2|.833|12|
|3|2–4|.978|50|
|4|2–14|.99989|16000|

In the large-exponent ranges below, \(\eta/(2\pi)>1/K\) and \(Q<\cos((\pi/m+\eta)/2)/R_j\). At the listed width \(Q^{9U-1}>3K\). The Fourier lower bound then exceeds \(K3^m R_j^{mN_U}/(m+1)>8c_{U,j}^m\), again impossible.

| \(j\) | \(m\) | \(\eta\) | \(K\) | \(Q\) | first \(U\) |
|---|---|---|---|---|---|
|1|≥3|.03|210|1.21|12|
|2|≥3|.01|629|1.016|60|
|3|≥5|.01|629|1.0047|200|
|4|15–29|.004|1571|1.00047|2100|
|4|≥30|.02|315|1.0042|190|

The [rational constants checker](verify-nine-constants-803.cjs) uses alternating cosine Taylor bounds, \(333/106<\pi<355/113\), and integer powers throughout.

## Exhausting finite cases

For signed parity \(r=e-m\) is odd. Among real phases there is at most one vector at any prime: raise each base \(8,28,56,70\) to the odd part of \(p-1\). If one is not real, there is no possible vector; otherwise these are the only possible signs of the \(r\)-th powers. This follows by comparing the odd part of each multiplicative order with \(r\) and the odd part of \(p-1\); an order with 2-adic valuation greater than one cannot give a real sign at odd exponent. At each parent width only \(m<9U\lceil\log_2(18U)\rceil+2\) need be tested by [batch 801](bertrand-franel-801.md).

The [dual-engine finite checker](verify-nine-complete-803.cjs) exhausts 413,530 profiles: 194,176 depth-one, 56,608 unsigned higher-depth, and 162,746 signed higher-depth. It reduces the unnormalized child minus \(2^{9(P-U)m}\) times the parent modulo auxiliary primes. One engine uses Lucas factorial rows and bottom-up digit prefixes; the other uses Pascal rows and recursive most-significant-digit blocks. Local signs are restored on each block after summing signed global prefixes. Both engines have identical survivor counts at every prime: 28,455 at 101, 2,080 at 103, 353 at 107, 61 at 109, 21 at 113, 8 at 127, 3 each at 131, 137, 139, 149, then zero at 151. These are exclusion certificates (a single nonzero reduction suffices), not interpolation from examples. This completes the rational classification.

[Recorded replays](nine-complete-803.out).
