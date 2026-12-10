# Depth two: complete rational Franel roots through multiplier 101

Use the [full-row Teichmüller transfer](all-full-row-prime-isolation-775.md) with \(2\le a\le101\), odd prime \(p>a\), any branch \(e\bmod p-1\), and \(P=p^2,\ U=p\). There is no positive integer root \(m\ge2\). Coupled with the [third-depth theorem](resonance-third-depth.md), this gives the complete rational-zero classification for these multipliers at **every \(q\ge2\)**:
* \(0\) is a root exactly if \(e\) is odd or the even-branch cyclotomic sum \(\sum_{i=0}^{a-1}\omega(\binom{a-1}{i})^e\) vanishes. For odd \(a\) the even-branch possibility does not occur. This is a sum of Teichmüller lifts, not merely a residue test.
* \(1\) is a root exactly if \(\binom{a-1}{i}^{e-1}\equiv(-1)^{i(e-1)}\pmod p\) for every \(i\).

The zero and one criteria are [798](general-eventual-rational-798.md) and [805](uniform-integer-depth-two-805.md); [783](three-integer-roots-783.md) excludes negative integers and [802](odd-prime-windows-802.md) nonintegral rationals here. No irrational-zero statement, no claim about depth one, and no conclusion for all larger multipliers at depth two is made.

### Why a finite exponent band exhausts all primes at depth two

For even \(a\) the exclusion is already [805](uniform-integer-depth-two-805.md). At odd \(a=2b+1\), only the odd \(e-m\) parity and [807's prime-specific real sign vector](odd-signs-parity.md) can survive. Let \(j\le b\) be its last equal adjacent pair, \(R_j=a/[2j^{j/a}(a-j)^{(a-j)/a}]\), and \(G_m=\cos(\pi/(2m))\). The [tilted entropy proof](tilted-entropy-ceiling.md) requires \(G_m<R_j\). The two-sided resonance estimate (1) in [the third-depth paper](resonance-third-depth.md) was proved for every \(q\ge2\): the further \(q\ge3\) hypothesis there is first used to collapse the final exponent band to one exponent. At \(U=p\) its upper bound requires
\[
 a p\,\lambda_m<\log5000+\tfrac12\log(ap/m),\qquad
 \lambda_m=m\log(R_j/G_m)>0 .
\]
We do **not** restrict to the single top exponent at depth two. Instead, \(\lambda_m\) strictly decreases as real \(m\ge2\) increases: for \(x=\pi/(2m)\),
\(\lambda'_m=\log R_j-\log\cos x-x\tan x<0\), since \(-\log\cos x=\int_0^x\tan s\,ds<x\tan x\), and \(\log R_j<0\). Thus once some exponent fails the coarse bound \(a p\lambda_m<20+\log_2(ap)\) already at \(p=a+1\), all lower exponents fail there too. For each exponent the failure persists at all larger \(p\): when \(a p\lambda_m\ge20+\log_2(ap)\), the derivative of the left-minus-right difference is positive beyond that \(p\). A certified rational lower bound on \(a\lambda_m\) in place of its true value preserves this implication.

The [standalone checker](verify-second-depth.cjs) uses the outward-rounded 96-bit intervals, alternating Taylor cosine, Machin formula and positive atanh log series detailed in the third-depth paper. At each \((a,j)\) it finds the top entropy-admissible integer by strict interval tests, walks down the band, tests the monotonic stopping condition just proved, and constructs an exclusive prime cutoff for every remaining exponent by repeated doubling. The bit length of the positive integer \(ap\) bounds \(\log_2(ap)\) from above. Thus the cutoff is proved, not inferred from an arbitrary limit.

At every prime below the relevant cutoff, 807's depth condition \(j-1\equiv(ap-1)/2\bmod2\) and forced signs \(h_i^{\operatorname{oddpart}(p-1)}\bmod p,\ h_i=\binom{a-1}{i-1}\) are checked; a nonreal value or a different last equal pair excludes the profile. The checker reuses the prime's computed sign vector across band entries. On the remaining profiles it exactly compares the signed child and normalized parent modulo auxiliary primes using the two Lucas engines of the tilted entropy proof (Pascal/most-significant-digit prefixes versus factorial inverses/least-significant-digit recurrence). Indices are range-checked, and the normalizer exponent products are reduced modulo the auxiliary prime minus one before multiplying to keep all computations exact.

There are 1,275 last-block profiles and 1,449 band rows requiring prime tests. The maximum exclusive prime cutoff is 48,128 at \((a,j,m)=(93,46,146)\). Out of 127,286 prime profiles, 62,592 fail depth parity and another 36,803 fail the required sign vector. For the 27,891 remaining modular comparisons, survivor counts are 1,573, 144, 20, 4, 1, and finally zero at auxiliary primes 101, 103, 107, 109, 113, and 127. [Recorded output](second-depth.out); run `node verify-second-depth.cjs`, no packages or data inputs.
