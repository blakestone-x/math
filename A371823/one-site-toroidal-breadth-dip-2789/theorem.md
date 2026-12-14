# A one-site dip in optimal toroidal permutation breadth (2789)

Let \(S(m)\) be the maximum, over permutations \(p_i\bmod m\), of
\[
     \min_{i\ne j}\big(\|i-j\|_m+\|p_i-p_j\|_m\big).
\]
This is the toroidal Manhattan spread used in interleaver theory, in contrast with the cylindrical breadth where the label coordinate does not wrap. Fix \(r\ge4\) and \(N=\lceil r^2/2\rceil\).

**Claims.**
1. \(S(N)=r\) but \(S(N+1)\le r-1\) for every \(r\ge4\).
2. In fact \(S(N+1)=r-1\) for every even \(r\), and for \(r=2t+1\) with \(t\not\equiv1\bmod3\).
3. \(S(N+2)=r\) for the two infinite families in the [irreducible-word theorem][examples]: \(r=2t\) with \(t\) even and \(r=2t+1\) with \(t\ge4,\ t\equiv1\bmod3\). (No claim of equality in the other congruence classes at \(N+2\).)

In particular the integer packing ceiling \(\lfloor\sqrt{2m}\rfloor\) is not attained at \(m=\lceil r^2/2\rceil+1\), for any \(r\ge4\); the maximum need not be nondecreasing as the circle grows.

**Proof of the upper bound and the dip.** Any toroidally separated word is cylindrically separated at the same breadth, since cyclic distance between labels is no greater than the ordinary difference. The [cylindrical minimum theorem][minimum] then shows that breadth greater than \(r\) is impossible at \(N,N+1,N+2\): the minimum size for \(r+1\) exceeds \(N+2\) for \(r\ge4\). That theorem gives toroidal separation at the threshold and proves \(S(N)=r\). At \(m=N+1\), a toroidal word of breadth \(r\) would be a cylindrical word of breadth \(r\); by the [even][even] and [odd][odd] one-extra-site classifications, the maximum label \(N\) would be adjacent in position to 0 (even \(r=4\) is exact finite audited in the even proof). Their labels 0 and \(N\) are also cyclically adjacent, so the toroidal breadth would be at most 2. This contradiction proves the dip. Part 3 follows from the explicitly toroidal constructions in [2784][examples] and the already proved upper bound.

**Proof of the asserted lower values at \(N+1\).** Use a linear word \(p_i=ai\bmod m\), choosing an invertible \(a\). It suffices at target \(d=r-1\) to check \(1\le j\le r-2\), because small cyclic label differences have such a forward representative up to reversal and all other differences alone are sufficient. For \(p_i=ai\), the shifted circular position norm is \(\min(aj-km,(k+1)m-aj)\) on any interval where \(k m\le aj\le(k+1)m\); after adding \(j\) the two affine terms can be bounded by their endpoint values.

* If \(r=2t\), then \(m=2t^2+1\). For \(a=2t-1\), \(aj<m\) for \(j\le t\), and \(m<aj<2m\) for \(t+1\le j\le2t-2\) when this interval is nonempty. On the first interval the affine terms have lower bounds \(2t,2t+1\), respectively. On the second they have lower bounds \(2t-1,8t-2\). For \(a=2t+1\), the first interval is \(1\le j\le t-1\), with lower bounds \(2t+2,2t+1\), and the second is \(t\le j\le2t-2\), with lower bounds \(2t-1,4t+2\). In both cases the gcd of \(a\) with \(m\) divides 3, from \(2m=4t^2+2\), and these two slopes cannot both be multiples of 3. Use an invertible one. Both valid ranges work also at \(t=2\) (ignore the empty range).
* If \(r=2t+1\), then \(m=2t^2+2t+2\). Take \(a=2t+1\). Since \(2m=a^2+3\), the gcd divides 3, and \(t\not\equiv1\bmod3\) makes \(a\) invertible. The first interval \(1\le j\le t\) has \(aj<m\), and the two affine lower bounds are \(2t+2,2t+2\); the second \(t+1\le j\le2t-1\) has \(m\le aj<2m\), and the lower bounds are \(2t,6t+4\).

Thus the constructed toroidal breadth is at least \(r-1\) in the asserted cases. The upper bound proves equality. \(\square\)

**Scope.** The missing odd residue class at \(N+1\) is not claimed. Linear permutations are only a construction here; the unavailable threshold \(r\) is excluded for arbitrary permutations. This is a discrete finite result, not a claim about ideal coding performance or priority. Primary context: [Takeshita][t] studies maximum-spread permutation interleavers and exact constructions at perfect-packing lengths; the proof above follows from the one-extra-site cylindrical rigidity rather than an algebraic restriction to permutation polynomials.

[minimum]: https://github.com/blakestone-x/math/blob/aee1735e7527683880680b994fc853d54c4f5fc8/A371823/minimum-cylindrical-breadth-and-insertions-2769/theorem.md
[even]: https://github.com/blakestone-x/math/blob/0ae33f067dd125dc9c31da8babca54dcbaf9b5ca/A371823/one-extra-even-cylindrical-breadth-2779/theorem.md
[odd]: https://github.com/blakestone-x/math/blob/33b7e4e4a4bf2399a25b3c3c1bc74fd2748f8e84/A371823/one-extra-odd-cylindrical-breadth-2783/theorem.md
[examples]: https://github.com/blakestone-x/math/blob/fe08969c0426117fb28ed810d4c2662932a4e413/A371823/irreducible-cylindrical-breadth-two-extra-2784/theorem.md
[t]: https://arxiv.org/abs/cs/0601048
