# A three-logarithm upper bound in the large-product sector of OEIS A394435

Let S be sum of prime factors with multiplicity and P(n) the largest prime factor (P(1)=1). Fix 0<δ<1. Of the primes p≤X for which S(p−1)^2+S(p+1)^2 is a square, those satisfying
\[
 P(p-1)P(p+1)>p^{1+\delta}
\]
number \(O_\delta(X/(\log X)^3)\). In fact all nonaligned channels in that sector together contribute only \(O_{\delta,\epsilon}(X^{1-\delta+\epsilon})\), for every ε>0. Neither result asserts that the entire sequence is sparse or infinite. The condition on the product need not hold for both individual prime factors at exponent (1+δ)/2.

**Provenance.** [OEIS A394435](https://oeis.org/A394435) records the infinitude conjecture of Rudra Jadhav. The repository's [batch 977](../A394435-cofactor-channels-977/proof.md) already gave the fixed-cofactor reduction and fixed-channel logarithmic bound together with finite cap exclusions. Here we sum over growing, possibly unbalanced channels. Classical inputs are stated below; they are not new number theory.

### 1. Uniformly few nonaligned norm solutions

Work on T<p≤2T. Write p−1=Ar and p+1=Bs with r=P(p−1), s=P(p+1). Thus \(AB=(p^2-1)/(rs)<(2T)^{1-\delta}\). Neither residual prime is ≤T^δ/3 for sufficiently large T, since both are ≤2T+1. Write \(u=A S(A)-1,\ v=B S(B)+1,\ D=A^2+B^2,\ E=B^2u+A^2v,\ H=AB|u-v|\). Direct expansion for every admissible hypotenuse t gives
\[
 (Dp+E)^2-D(ABt)^2=-H^2.
\]
The variables and coefficients, including both real embeddings of \(\alpha=Dp+E+ABt\sqrt D\), have absolute values ≤(2T)^C for an absolute C: use S(k)≤k for k≥1, t≤S(p−1)+S(p+1)≤2p. In the nondegenerate case H>0 the norm also bounds each nonzero embedding below by (2T)^−C.

If D is square, factoring the difference of two squares gives at most \(2\tau(H^2)\) possible values of p (one signed divisor and its complementary factor determine Dp+E). If D is nonsquare, work in the **maximal** ring of integers of \(\mathbb Q(\sqrt D)\), so \(\alpha\) is integral even when D has square factors. Its principal integral ideal has norm H². By unique prime ideal factorization the number of ideals of norm m in any quadratic field is at most τ(m): over each rational prime with norm exponent e there are at most e+1 choices (split case), with at most one in the inert or ramified cases. For each ideal, ratios of two of its arising generators are units of norm +1, positive in the embedding with \(\sqrt D>0\) (take T large, both arithmetic legs positive; Dp+E=B²(p+u)+A²(p+v)>0). A positive real norm-one unit λ>1 has integer trace λ+1/λ≥3. Thus distinct arising generators with that ideal have logarithms separated by at least log((3+√5)/2); sorting and packing the bounded interval gives O(log T) per ideal, uniformly in the field. Unique representation in the basis 1,√D recovers p from each generator. The elementary divisor bound and H≤(2T)^C give \(O_\epsilon(T^\epsilon)\) values per H>0 channel. If H=0, positivity of the legs shows that the square test is possible only for square D. Call this latter case *aligned* (equivalently D square, A S(A)−B S(B)=2). There are \(O(T^{1-\delta}\log T)\) pairs in the cofactor product range by the harmonic sum. Absorb the logarithm in ε.

### 2. The aligned contribution, without assuming there are aligned pairs

For large T, p,r,s are odd primes, so A,B are even and gcd(A,B)=2. If D is square, A/2,B/2 are primitive Pythagorean legs. We will bound **all** prime triplets from square D under the cofactor product constraint and not assume or check alignment. For any fixed \(0<\eta<1/2\),
\[
 \sum_{A,B\ {\rm here}} (AB)^{-1+\eta}<\infty
\]
even with the product cutoff removed. Indeed, up to orientation the legs are \(m^2-n^2,2mn\), \(1\le n<m\), so their product is ≥\(2m^2n(m-n)\) and \(AB\le 8m^4\). Using \(\sum_{n<m}1/(n(m-n))=2H_{m-1}/m\) bounds the sum by a constant multiple of \(\sum_m m^{-3+4\eta}\log(2m)\).

The congruences p≡1 mod A and p≡−1 mod B give one residue class modulo \(L=AB/2\). In that progression write \(p=p_0+Lj\) for an interval of consecutive integers j of real length \(N=T/L\). For each prime \(\ell\ge5\) not dividing AB, the three forbidden zeros of \(p r s\) as functions of j are distinct residues, since they correspond to \(p=0,1,-1\bmod\ell\); all slopes are invertible. For squarefree d supported on these good primes the count in the combined forbidden residue classes is \(N\,3^{\omega(d)}/d+O(3^{\omega(d)})\) by CRT. Real length N in place of the exact integer count contributes only this same remainder.

For completeness we give the uniform sieve estimate used here. Set \(z=T^{\delta/20}\), \(g(\ell)=3/\ell\) on good primes ≤z and zero elsewhere. Selberg's upper-bound sieve ([Kevin Ford, *Sieve methods*, Theorem 4.1](https://ford126.web.illinois.edu/sieve2023.pdf)) with level \(z^2\) gives
\[
 S\le N/G+O\left(\sum_{d\le z^2}\mu^2(d)9^{\omega(d)}\right),\quad
 G=\sum_{d\le z}\mu^2(d)\prod_{\ell\mid d}\frac{g(\ell)}{1-g(\ell)}.
\]
The remainder is \(O(z^6)\) since on squarefree good d, \(9^{\omega(d)}\le d^2\); terms in the sieve error only need good d (or use \(9^{\omega(d)}\ll d^2\) for arbitrary squarefree d). All p,r,s exceed z for large T, so every admissible prime triplet is counted by this sieve.

Here \(G\gg_\eta(\log z)^3(AB)^{-\eta}\) uniformly. Take the Euler product over good primes \(\ell\le z^c\) of \(1/(1-3/\ell)\) with a small absolute c>0. Under its normalized multiplicative weights a prime is independently included with probability 3/ℓ, so the expected log d is \(\sum_{\ell\le z^c,\ {\rm good}}3\log\ell/\ell\le 4c\log z+O(1)\) by Mertens' prime sum. For c=1/20, Markov's inequality puts at least half the mass on \(d\le z\) for large z. Over all primes ≥5 up to \(z^c\) the Euler product is \(\gg(\log z)^3\) by Mertens' product formula, since \(1-3/\ell\le(1-1/\ell)^3\). Omitting prime factors of AB costs at most \(C_\eta(AB)^\eta\): eventually \((1-3/\ell)^{-1}\le\ell^\eta\), and the exceptional finite product is constant.

Now sum \(N/G\ll_{\eta,\delta} T(AB)^{-1+\eta}/(\log T)^3\) by the convergent primitive-leg sum. Even over all \(O(T^{1-\delta}\log T)\) cofactor pairs, the accumulated \(O(z^6)\) errors are \(O(T^{1-7\delta/10}\log T)\), negligible here. This proves the sector bound on each dyadic interval. Summing geometrically gives the assertions up to X (for the power bound one may take ε small enough that the exponent is positive). This neither requires nor implies the existence of any aligned pair.

**Reproduction.** The companion exact checker tests the norm identity independently of squareness, rational split factorization on synthetic cases, the ideal divisor-count inequality locally, and the CRT sieve residues directly. These are diagnostics; the asymptotic relies on the analytic proof, not any finite count.