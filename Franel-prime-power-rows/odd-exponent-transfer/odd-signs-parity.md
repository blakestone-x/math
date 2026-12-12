# Odd Franel multipliers: the only surviving sign vector, its depth parity, and prime density

Use the notation of [batch 805](uniform-integer-depth-two-805.md). Fix odd \(a=2b+1\ge3,\ p>a\) prime and \(q\ge2,\ U=p^{q-1},P=pU\). For \(1\le j\le b+1\) write \(h_j=\binom{a-1}{j-1}\), \(\nu=\operatorname{oddpart}(p-1)\), and \(s_j=h_j^\nu\bmod p\).

**Uniform exclusion test.** An integer \(m\ge2\) can be a zero only if **all** of the following hold:
1. \(r=e-m\) is odd; every \(s_j\) is \(+1\) or \(-1\); and \(h_j^r=s_j\bmod p\) for every \(j\).
2. The list \(s_1,\ldots,s_{b+1}\) has two adjacent equal signs. For the **last** such pair, at \(j,j+1\), one must have
\[
 j-1\equiv (a p^{q-1}-1)/2 \pmod 2 .
\]
These conditions are necessary, **not sufficient**. In particular at every prime \(p\equiv3\bmod4\), at least one entire parity of depths \(q\ge2\) is free of every integer root \(m\ge2\) on every branch. If no adjacent equal pair occurs, both parities are free. For \(p\equiv1\bmod4\) the test excludes either both parities or neither, independently of the branch when any sign is nonreal or the last equal pair fails the parity test. This concerns integer exponents, not a general rational classification outside the hypotheses of the earlier results.

### Why all surviving signed phases are real

Unsigned parity is already excluded in batch 805. In signed parity \(A_j(T)\) is the locally alternating sum in block \(j\) of the normalized binomials \(b_T(k)^m\) for \(N_T=aT-1\), starting with a plus sign. Put \(D_j=A_j(U)-A_j(P)\). For \(j\le b\), the parent last term is \(c_{U,j}^m\) in the notation of 805. The increasing parent binomials are convex across each of these outer blocks: the sign of \(\binom{N}{k-1}-2\binom Nk+\binom{N}{k+1}\) is that of \((N-2k)^2-(N+2)\), by division by \(\binom Nk\). Here \(k\le bU-1\) gives \(N_U-2k\ge U+1\), and \(U>a\), so this is positive. Nonnegative increasing convex sequences stay convex under the power \(m\ge1\). For an odd-length such sequence its alternating sum is at least half the sum of its endpoints: twice the alternating sum minus the endpoints is the sum of successive differences of paired increments, each nonnegative. The child alternating sum is positive and at most its last term by monotonicity. Thus
\[
 (1/2-e^{-U/2})c_{U,j}^m\le D_j\le c_{U,j}^m ,
\]
using the tip-decay inequality \(c_{P,j}/c_{U,j}\le e^{-(P-U)/(2a)}\le e^{-U/2}\) from 805. Successive earlier tips have ratio \(c_{U,j-1}/c_{U,j}\le(b/(b+1))^U<e^{-2}\), since \(\log((a+1)/(a-1))\ge2/a\). As \(U\ge5,\ e^{5/2}>10,\ e^2>7\), this implies the strict dominance \(D_j>2\sum_{i<j} D_i\) among the \(b\) outer blocks.

Write \(w_j=\omega(h_j)^r\), \(w_c=w_{b+1}\). Reflection at a root gives \(2\sum_{j=1}^b w_jD_j+w_cD_{b+1}=0\). Divide by \(w_c\), subtract the complex conjugate, and let \(j\) be the last nonreal phase ratio \(\zeta_j=w_j/w_c\), if one exists. The center has already disappeared. The algebraic integer \(\zeta_j-\zeta_j^{-1}\) is nonzero; its field norm is a nonzero ordinary integer, so one conjugate has magnitude at least 1. In this **same embedding** every earlier conjugate difference has magnitude at most 2, since its phase is a root of unity. Dominance contradicts the relation. Hence all relative phases are real; \(w_1=1\) then forces \(w_c\) itself real, and every \(w_j\) is a sign.

Since \(r\) is odd, a base of multiplicative order divisible by 4 cannot yield a sign. Otherwise, for \(h_j^r\) to be a sign the odd part of its order must divide \(r\); its sign then equals \(h_j^\nu\), because both exponents are odd multiples of that odd part. This proves (1), including uniqueness of the entire sign vector at each prime and multiplier.

### The last equal pair fixes the depth parity

Let \(L\) be the globally alternating full parent-minus-child normalized \(m\)-moment. The centered Fourier coefficients of \(f_T(\theta)=\cos(\theta/2)^{N_T}\) give the ordinary global alternating moment as \((-1)^{N_T/2}J_T\), where \(J_T=f_T^{*m}(\pi)\) with normalized Haar measure on the \(2\pi\)-circle. For \(m\ge2,\ 0<J_P<J_U\): the integrands are nonnegative because \(N_T\) is even, and increasing \(N_T\) strictly decreases them on a positive measure set of the integration domain (all input angles close to \(\pi/m\)). This is also [batch 797's Fourier comparison](seven-complete-797.md). It follows that \(L\ne0\) and \(\operatorname{sgn}L=(-1)^{N_U/2}\), irrespective of the child's center parity. Compare the weighted full moment difference \(F\) to the ordinary one by canceling the central block:
\[
 F=w_c(-1)^bL+2\sum_{i=1}^b \big(w_i-w_c(-1)^{b+i-1}\big)D_i .
\]
If the signs alternate throughout, there is no correction and \(F\ne0\). Otherwise the last equal adjacent pair, at \(j,j+1\), is exactly the last nonzero coefficient of the correction (everything after it alternates back from the center). At this last index \(w_j=-w_c(-1)^{b+j-1}\); all nonzero correction coefficients have the same absolute value, so the correction has sign \(w_j\) by the strict dominance. At a root the first term must have the opposite sign, giving (2).

If \(p\equiv3\bmod4\), the odd-part vector is just the Legendre symbols \((h_j/p)\). Its last equal pair is the largest \(j\le b\) with \((j(a-j)/p)=+1\), since \(h_{j+1}/h_j=(a-j)/j\). As \(p^{q-1}\bmod4\) alternates between 1 and 3, the parity on the right of (2) switches with every successive depth. Thus at least half the depths clear all higher integers simultaneously, without choosing \(e\) or \(m\) first.

### Guaranteed prime densities for fixed odd multiplier

Let \(t\) be the dimension over \(\mathbb F_2\) of the positive rational squareclasses spanned by \(h_1,\ldots,h_{b+1}\). For \(p\equiv1\bmod4\), a single nonsquare \(h_j\bmod p\) gives order divisible by 4 (indeed its order has the full 2-part of \(p-1\)). Hence such a prime clears **all** depths \(q\ge2\). These primes have density \((1-2^{-t})/2\) in the primes: adjoining their square roots and \(i=\sqrt{-1}\) gives an elementary abelian multiquadratic extension of rank \(t+1\), since the other squareclasses are positive. The prime Frobenius signs are equidistributed by the [abelian Chebotarev theorem](https://jmilne.org/math/CourseNotes/CFT.pdf) (equivalently the prime number theorem in arithmetic progressions applied to the independent quadratic characters). Finite exclusions \(p\le a\) do not affect density.

In fact \(t\ge\pi(2b)-\pi(b)\ge1\). For each prime \(b<\ell\le2b\), the valuations \(v_\ell\binom{2b}{k}\) on \(0\le k\le b\) are the step function switching from 0 to 1 at \(k=2b-\ell+1\), by the factorials. The distinct switch points give linearly independent valuation columns even modulo 2. Bertrand (with \(b=1\) direct) ensures at least one prime. In particular for **each** odd multiplier at least one quarter of all primes clear every depth \(q\ge2\) and every integer \(m\ge2\). Counting the two depth parities equally, at least \(3/4-2^{-(t+1)}\) of prime/depth-parity pairs are cleared: add the \(p=3\bmod4\) half-parity guarantee to the disjoint all-depth \(p=1\bmod4\) prime family. This lower bound tends to \(3/4\) as \(a\) grows; it is not a claim of that density for each depth separately.

An exact finite formula gives **separate** guaranteed bounds for each depth parity. Sample a uniform character \(\chi\) of the \(t\)-dimensional squareclass span. Put \(F_{b+1}=1\) and \(F_j=\Pr[\chi(i(a-i))=-1 \text{ for all }j\le i\le b]\). Each \(F_j\) is either zero (inconsistent affine system) or \(2^{-\operatorname{rank}}\); the classes \([i(a-i)]\) span the same space as the \([h_i]\) by the successive ratios. Then \(F_{j+1}-F_j\) is exactly the probability that \(j\) is the last plus. Conditional on \(p\equiv3\bmod4\) these characters are uniform by the same independence. Put \(H=b\bmod2\) for odd \(q\), \(H=(1-b)\bmod2\) for even \(q\). Combining the explicit prime sets above yields the guaranteed lower density
\[
 1-2^{-(t+1)}-\tfrac12\sum_{\substack{1\le j\le b\\ j-1\equiv H\bmod2}}(F_{j+1}-F_j)
\]
of primes with no higher integer root at **any** depth of the chosen parity. The lower bound measures sufficient exclusion sets, not the density of all actual root-free primes. For example at \(a=101,\ t=24\), the odd/even-depth bounds are respectively \(27961855/33554432\) and \(22369791/33554432\).

[Exact checker](verify-odd-signs-parity.cjs) and [replay](odd-signs-parity.out): 137,074 odd powers in 2,045 prime/multiplier profiles; 552 literal signed binomial moment profiles with exact orientation and dominance checks; squareclass rank calculations and binary-linear suffix formulas, independently compared to enumeration for ranks at most 13. No conclusion about existence on the profiles that survive.
