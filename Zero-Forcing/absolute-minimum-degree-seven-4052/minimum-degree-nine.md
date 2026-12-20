# Minimum degree nine suffices for all zero-forcing coefficients

Let \(G\) be a nonempty finite simple graph on \(n\) vertices, and let \(z(G;k)\) count initial blue \(k\)-sets that color all vertices under ordinary zero forcing. **Theorem.** If the minimum degree of \(G\) is at least nine, then
\[
 z(G;k)\le z(P_n;k)\qquad(0\le k\le n).
\]
There is no connectedness or maximum-degree condition. [The companion degree-seven theorem](theorem.md) is stronger; the proof here gives an alternative for the high-degree range using 2-domination. This replaces a growing degree threshold by a uniform one for large orders. The earlier [minimum-degree-two reduction](../degree-two-reduction-fifth-sixth-coefficients-4043/theorem.md) therefore confines any smallest-order counterexample to [Boyer et al.'s conjecture](https://arxiv.org/abs/1801.08910) to a connected graph whose **minimum** degree is in \(\{3,4,5,6,7,8\}\). It does not bound the maximum degree and does not settle those remaining cases.

## 1. A small fort handles high densities

A fort is a nonempty vertex set that no vertex outside it meets in exactly one neighbor. Every seed avoiding a fort fails, since there can be no first force into it. In fact, choose a random white set \(W\) with independent inclusion probability \(u=171/500\), and adjoin every vertex outside \(W\) with at most one neighbor in \(W\), obtaining \(F\). Every vertex outside \(F\) has at least two neighbors in \(W\subset F\). The output is nonempty, since \(W=\varnothing\) gives \(F=V(G)\).

The probability of having at most one white neighbor decreases with the degree, by coupling nested binomial samples. Accordingly,
\[
 n^{-1}\mathbb E|F|
 \ \le\ u+(1-u)^{10}+9u(1-u)^9
 \ <\ 429/1000.
\]
The final inequality is rational, checked in [check.cjs](check-degree-nine.cjs). Fix an outcome no larger than the mean. For \(k/n\ge429/1000\), this fort has size at most \(k+1\), so at least \(\binom{n-k-1}{k}\) seeds fail, the count required by the path formula. Here and below a path failed count with too few available vertices is zero. This is the usual probabilistic alteration for a 2-dominating set, used here as a fort; see [Bujtás and Jaskó](https://real.mtak.hu/90073/) for context on 2-domination. The argument only needs the explicit bound above.

## 2. Avoid initial actors as grouped events

Let \(r=k/n<p\). Sample the blue set by independent Bernoulli-\(p\) inclusion. At a vertex of degree \(d\), the event that the vertex and at least \(d-1\) of its neighbors are blue is increasing and has probability
\[
 a_d(p)=p^d[d-(d-1)p].
\]
Every actual first actor satisfies this stronger certificate. Conversely, a set that avoids the certificate at every vertex cannot make any first force. The probability \(a_d\) decreases with \(d\), since \(a_d-a_{d+1}=d p^d(1-p)^2\). By Harris's inequality applied to the decreasing avoidance events, the probability of avoiding every certificate is at least \(\exp(-nC(p))\), where \(C(p)=-\log(1-a_9(p))\). Grouping the certificates by actor before applying Harris is important here.

Write \(q_k\) for the uniform \(k\)-slice avoidance probability. Uniform slices couple by prefixes of a uniform permutation, so their avoidance probabilities decrease with size. If \(X\) is the Bernoulli sample size, the Bernoulli avoidance probability is at most \(q_k+\Pr(X<k)\). The binomial Chernoff bound yields
\[
 q_k\ \ge\ e^{-nC(p)}-e^{-nD(r\Vert p)},\qquad
 D(r\Vert p)=r\log(r/p)+(1-r)\log((1-r)/(1-p)).
\]
Since \(k<n\) in this argument, the avoidance event implies failure. No monotonicity of stalledness is used.

## 3. Exact path exponent and two rational windows

For \(0<r<1/2\) the fraction of failed path seeds is
\[
 \prod_{i=0}^{k-1}\frac{n-k-1-i}{n-i}\ \le\ e^{-nE(r)},\qquad
 E(r)=(1-2r)\log(1-2r)-2(1-r)\log(1-r).
\]
Indeed let \(f(t)=\log((1-r-t)/(1-t))\). The logarithm of the \(i\)-th factor is at most \(f((i+1)/n)\) (its denominator is at least the corresponding denominator of that ratio). The decreasing \(f\) makes the right Riemann sum at most \(n\int_0^r f(t)\,dt=-nE(r)\).

The function \(E\) increases, while \(D(r\Vert p)\) decreases for \(r<p\). In each of the following windows, both \(E(a)-C(p)\) and \(D(b\Vert p)-C(p)\) exceed \(1/150\):

| Density interval \([a,b]\) | \(p\) | First margin, approximately | Second margin, approximately |
|---|---:|---:|---:|
| \([1/12,1/4]\) | \(37/100\) | \(0.00680094999\) | \(0.03196924126\) |
| \([1/4,429/1000]\) | \(31/50\) | \(0.02870733565\) | \(0.01829463281\) |

For \(n\ge105\), \(e^{-n(E-C)}+e^{-n(D-C)}<2e^{-7/10}<1\): the cubic partial sum for \(e^{7/10}\) already exceeds 2. It follows that \(e^{-nC}-e^{-nD}>e^{-nE}\), giving the comparison throughout these windows. The exact inequalities are checked by [check.cjs](check-degree-nine.cjs): rescale each argument into \([1,2]\) by powers of two, bound the logarithm by the first 34 terms of the atanh series plus a rational tail, and round outwards.

For \(n\le105\), Curtis et al.'s [minimum-degree bound, Proposition 1.6](https://arxiv.org/html/2208.12899) gives every \(k\le (2dn)^{-1/d}n\) at minimum degree \(d\ge9\). This covers the whole needed window, because \(18\cdot105\cdot429^9<1000^9\) and \(d(429/1000)^d\) decreases for integer \(d\ge9\). The [linear sparse bound](../linear-coefficient-band-min-degree-three-4045/theorem.md) covers \(0<k\le n/12\) independently of the order. Finally \(k=0\) is immediate. \(\square\)

**Prior bounds and verification.** The all-rank corollary of [Curtis, Gan, Haddock, Lawrence and Spiro](https://arxiv.org/html/2208.12899) assumes \(d\ge\log_2 n+2\log_2\log_2 n\), which remains stronger at orders where its degree requirement is below nine. The uniform bound here uses a grouped initial-certificate estimate, entropy at fixed seed size, and a fort to handle the high-density window. Targeted prior-art check: December 20, 2026 UTC; no claim of priority. A separate cold audit reconstructed the estimates and verified the exact margins. Internal review is not external peer review.
