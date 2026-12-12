# Distinct distances on a line plus one point

Let f(m) be the minimum number of distinct positive distances determined by m points on a line and one point off the line. For every ε>0,

    3m/2 − O_ε(m^ε) ≤ f(m) ≤ m−1 + ceil(m/2).

In particular f(m)/m→3/2. More precisely, the deficit from the consecutive-line benchmark satisfies

\[
 m-1+\lceil m/2\rceil-f(m)=\exp\!\left(\Theta\left(\frac{\log m}{\log\log m}\right)\right)
\]

for all sufficiently large \(m\). This is a scoped theorem. No claim of priority is made.

**Proof.** Let A be the m line coordinates and d the number of distinct positive differences. If 2d+1>3m−4, then d>(3m−5)/2, which suffices. Otherwise the two-summand integer 3k−4 theorem applied to A and −A puts A, after similarity, inside {0,…,L}, where L≤2d+1−m≤2m−4. For real A use the evaluation argument from the [companion seven-anchor note](seven-collinear.md) with coefficient bound 2m in place of 10. The arithmetic progression bound here is cardinality |A−A|−m+1, hence span L≤|A−A|−m. The integer theorem is stated in Eq. (1) of [Grynkiewicz](https://doi.org/10.1016/j.jnt.2020.03.007).

Call an anchor a *hit* if its distance r to the off-line point (x,y) is already a difference in A. Every hit has positive integer r≤L. If fewer than two anchors are hit there is nothing to bound. Otherwise let a<b be hits of radii r,s. Subtracting the circle equations gives

    q=2(b−a),    X=r²−s²+b²−a²,    qx=X.
    N=q²y²=(qr)²−(qa−X)².

Thus N is a positive integer with N≤(2L²)²≤64m⁴. Every hit c with radius t gives the ordered positive integer factorization

    [qt−(qc−X)] [qt+(qc−X)]=N.

The first factor determines the second, and their difference determines c. Consequently the number H of hits is at most the divisor function τ(N). Uniformly for N≤64m⁴ this is O_ε(m^ε) for every ε>0: the elementary bound τ(N)≤C_δ N^δ follows by multiplying (v+1)≤p^(δv) for p≥2^(1/δ) and absorbing the finite products of maxima for the smaller primes. Take δ=ε/4.

A circle about the off-line point meets the line in at most two points. The m−H nonhits contribute at least (m−H)/2 distinct distances that did not exist on the line. Since d≥m−1, the lower bound follows. For the upper bound put m consecutive integers on the line and the off-line point over their midpoint at any positive height. It sees only ceil(m/2) distances. This proves the limit.

**Order of the deficit.** For the upper bound on the deficit, write \(N=\prod p^{a_p}\) in the argument above. For primes \(p\le\sqrt{\log m}\) there are at most \(\sqrt{\log m}\) factors \(a_p+1\), each \(O(\log m)\). Their contribution to \(\log\tau(N)\) is \(O(\sqrt{\log m}\log\log m)\). For larger primes, \(a_p+1\le2^{a_p}\), and \(\sum a_p\le 2\log N/\log\log m\). This proves the exponential-scale upper bound without a sharp divisor theorem.

For the opposite bound, choose odd squarefree \(N\le m-1\) as the product of the first \(t\) odd primes, with \(t\gg\log m/\log\log m\) possible for every large \(m\). Indeed the prime number theorem gives \(p_j=O(j\log j)\), so the product is \(\exp(O(t\log t))\). Put the anchors at \(0,1,\ldots,m-1\), and the off-line point at \((\lfloor(m-1)/2\rfloor,\sqrt N)\). It sees at most \(\lceil m/2\rceil+1\) distances (the extra one only when \(m\) is even). For each positive factor pair \(uv=N\) with \(u<v\), both factors are odd. The integer leg \((v-u)/2\) is at most \(\lfloor(m-1)/2\rfloor\), so it is the horizontal displacement of an anchor. Its off-line distance is the integer \((u+v)/2\le m-1\), already a line distance. Distinct unordered factor pairs give distinct sums since sum and product determine the pair. There are \(2^{t-1}\) such pairs, so the deficit is at least \(2^{t-1}-1\), proving the matching exponential scale.

**Erdős–Pach consequence.** An n-point set not wholly collinear with m points on one line has at least
     
    3m/2 − n(n−1)/(2(n+1)) − O_ε(m^ε)

distinct distances that occur at most n times. Indeed its entire spectrum contains the distances above, and each class with more than n pairs charges at least n+1 distinct unordered pairs. In particular if m≥(1/3+η)n for fixed η>0, the rare-distance count is at least (3η/2)n−o(n). If all n points are collinear, each fixed positive distance occurs at most n−1 times, so all at least n−1 classes are rare. The argument addresses a restricted class, not the full conjecture or the exact value of f(m).