# A dyadic oscillation in the distinct-multiplicity diagonal of compositions

For a composition of \(N\), let \(C_j\) be its number of parts equal to \(j\).
Write \(L=\sum C_j\), \(S=\sum_{u\in\{C_j:C_j>0\}}u\), and \(R=L-S\).
Let \(T(N,k)\) count compositions with \(S=k\), and put
\(B(N,k)=\binom{N-1}{k-1}\), the count with \(L=k\).
These are [A400483](https://oeis.org/A400483) and the ordinary composition triangle.

**Diagonal theorem.** Let \(m=\lfloor\log_2 n\rfloor\), \(x=n/2^m\).
For independent \(Y_i\sim\mathrm{Pois}(x2^{-i})\), \(i\in\mathbb Z\), define

\[
 \mathcal R(Y)=\sum_{u\ge1}u\bigl(\#\{i:Y_i=u\}-1\bigr)_+,
 \qquad M(x)=\mathbb E\mathcal R(Y).
\]

Then \(M\) is continuously differentiable, \(M(2x)=M(x)\), and

\[
 \boxed{\displaystyle
 \frac{T(2n,n)}{B(2n,n)}=1-\frac{m}{n}\,xM'(x)+O(1/n).}
 \tag{1}
\]

The ratio tends to 1 **from both sides infinitely often**. In particular the
error is \(O(\log n/n)\) and not \(o(\log n/n)\).
Vladeta Jovovic's [A403228](https://oeis.org/A403228) already states the
ratio limit and \(T(2n,n)\sim4^n/(2\sqrt{\pi n})\) as formulas, not as open
conjectures. The point here is the signed oscillatory correction and a local
extension, not priority for the leading equivalent. The partition analogue
[A403226](https://oeis.org/A403226) has different weights.

**Local wedge theorem.** There is \(\eta>0\) such that for any fixed
\(1/2<b<1\), uniformly for \(p=k/N\in[1/2-\eta,b]\), writing \(q=1-p\),

\[
 \frac{T(N,k)}{B(N,k)}
 =\mathbb E (q/p)^{\mathcal R(Z)}+O_b((\log N)^4/N),
 \qquad Z_j\sim\mathrm{Pois}(kpq^{j-1}),\quad j\in\mathbb Z
 \tag{2}
\]

independently. The two-sided indexing matters. The expectation is invariant
under multiplying all intensities by \(q\), by reindexing. In particular the
ratio tends to 1 whenever \(k/N\to1/2\). On compact subintervals strictly
above (below) \(1/2\) in this wedge it stays uniformly below (above) 1:
two consecutive intensities lie in a fixed compact subset of \((0,\infty)\)
and their two counts equal 1 simultaneously with probability bounded below.

For context, geometric modeling of composition multiplicities appears in
[Hitczenko and Savage](https://doi.org/10.1137/S0895480199363155), and
large-part Poisson approximation appears in
[Bender, Canfield and Gao](https://arxiv.org/abs/1208.0870).
We give the estimates needed here, including the effect of fixing both
the size and the local statistic.

## 1. Cutting off the negligible configurations

All constants below may depend on fixed compact parameter intervals.
For independent positive geometric parts of parameter \(p\), the size-\(j\)
probability is \(pq^{j-1}\). Every ordered sample of length \(l\) summing to
\(N\) has probability \(p^l q^{N-l}\). Conditioning on the sum thus makes
it uniform. When \(p=l/N\) stays in a compact subset of \((0,1)\), the
probability of the conditioning event is of order \(N^{-1/2}\), by Stirling.

We need an elementary tail estimate. For either the unconditioned geometric
sample counts or independent Poisson counts with geometrically decreasing
means of ratio \(q\), the duplicate penalty has
\(\Pr(R\ge r)\le C e^{-cr}\) for \(r\ge1\), uniformly in the scale of the
means. This also holds on any finite interval of indices. Indeed, take
the heavy indices to have mean at least \(a r\), with small fixed
\(a>0\). All lighter counts together have mean at most \(ar/p\le r/4\)
and their sum is binomial or Poisson. Its chance of reaching \(r\) is
exponentially small. Except with probability \(O(e^{-cr})\), all heavy
counts are distinct and larger than every light count, as follows.

Choose \(\epsilon>0\) so that \((1+\epsilon)q<1-\epsilon\) uniformly.
Chernoff bounds at relative tolerance \(\epsilon\), summed over heavy
means increasing at least geometrically, give the required bound there.
If the last heavy mean is \(v\), the succeeding light means are at most
\(vq^s\), \(s\ge1\). For threshold \(w=(1-\epsilon)v\) the upper-tail
bound at mean \(u<w\) is
\(\exp[-w(\log(w/u)-1+u/w)]\). The bracket is positive at \(u=vq\)
and increases by at least a fixed positive constant per additional step
(use \(-\log q-(1-q)u/w\)). This proves the assertion; with no heavy
indices only the total light count is needed. These arguments work on
the full two-sided Poisson lattice, or one may increase finite intervals
and use monotonicity of the penalty. In particular it is finite almost surely.

The exact starting identity is

\[
 \frac{T(N,k)}{B(N,k)}
 =\sum_{r=0}^{N-k}\frac{B(N,k+r)}{B(N,k)}
   \Pr_{N,k+r}(R=r), \tag{3}
\]

where subscripts specify uniform fixed-size, fixed-length compositions.
The binomial ratio is at most \((q/p)^r\), by successive ratios.
For \(p\in[1/2-\eta,1/2]\) choose \(\eta<1/10\) sufficiently small that
\(\log(q/p)<c/2\) for the tail exponent on \([0.4,0.7]\).
Terms with \((k+r)/N>0.7\) are exponentially negligible by Stirling or
binomial entropy, since the entropy at 0.7 is strictly less than at 0.4.
For \(p\ge1/2\), the binomial ratios are at most 1 and the same entropy
argument discards \((k+r)/N>(1+b)/2\). For the remaining terms apply the
tail estimate at parameter \((k+r)/N\), paying at most \(O(\sqrt N)\)
for conditioning. Hence we may restrict (3) to \(r\le D\log N\) with
total error \(O(N^{-5})\) by taking \(D\) large enough. The corresponding
tilted Poisson tails are equally negligible (increase \(D\) if needed).

Fix \(J\) to be the first positive index for which
\(\lambda_J=kpq^{J-1}<A\log N\), with a sufficiently large constant \(A\).
Put \(t=q^{J-1}\), so \(J=O(\log N)\) and \(kt=O(\log N)\).
Use the **same** geometric parameter \(p=k/N\) for every remaining
sample length \(l=k+r\); by the binomial formula and Stirling the
conditioning probability is still of order \(N^{-1/2}\).
For these samples as well as the two-sided Poisson model:

* All counts at indices below \(J\) are distinct and larger than the
  counts at indices at least \(J\), except with arbitrarily small
  polynomial failure probability. Use the preceding separation proof at
  the actual last heavy mean, at least \(A\log N\); for samples the
  vector of means is scaled by \(l/k\), preserving the gap.
* For the tail vector \(y=(y_j)_{j\ge J}\), write
  \(K=\sum y_j\) and \(Q=\sum j y_j\). Except with arbitrarily small
  polynomial failure probability, \(K\le C\log N\) by a binomial or
  Poisson bound, and every occupied tail index is at most \(C\log N\)
  by summing its mean. Thus \(Q=O(\log^2 N)\).

Here and below choose the failure exponent after \(D\): for instance
\(20+2D\max(0,\log((1/2+\eta)/(1/2-\eta)))\) suffices before conditioning.
Choose \(A\), then \(C\), accordingly. We may therefore replace the penalty
by its tail-only value \(R(y)\) and restrict to the displayed small tail
vectors, with total error \(O(N^{-5})\) in (3). The same replacement in
bounded-\(r\) tilted Poisson sums costs as little. The high-probability
separation need not be imposed as an extra condition on the head once
the penalty has been replaced.

## 2. Local comparison of the tail vectors

Let \(H_s(z)\) be the probability that \(s\) geometric parts independently
conditioned to be less than \(J\) sum to \(z\), and \(P_k(N)\) the ordinary
geometric sum probability. Put \((l)_K=l(l-1)\cdots(l-K+1)\). For a tail
vector \(y\) define

\[
 A_l(y)=(l)_K\prod_{j\ge J}\frac{(pq^{j-1})^{y_j}}{y_j!}\,
 (1-t)^{l-K}H_{l-K}(N-Q).
\]

This is its joint probability with the sum event. The individual
contribution to (3) is exactly \((q/p)^r A_{k+r}(y)/P_k(N)\)
when \(R(y)=r\), because the geometric weight cancels.

For clarity, the local estimate used below for either truncated or
untruncated parts, with mean \(\mu\), variance \(v\), and third cumulant
\(\kappa_3\), is

\[
 H_s(s\mu+d)=\frac1{\sqrt{2\pi s v}}
 \left(1+\frac{C_0-\kappa_3d/(2v^2)-d^2/(2v)}s
 +O\left(\frac{1+|d|^3}{s^{3/2}}\right)\right). \tag{4}
\]

The argument is an integer, \(s\asymp N\), \(|d|=O(\log^2 N)\), and
\(C_0\) depends only on the law of one part, not \(s,d\).
Indeed moments of every fixed order are uniformly bounded and masses at
1 and 2 are bounded below, giving a Fourier modulus bound
\(\exp(-c u^2)\) on \([-\pi,\pi]\) by squaring the modulus. In inversion
set \(z=u\sqrt{s}\) and discard \(|z|>\log N\) at superpolynomial cost.
The remaining integrand divided by \(e^{-v z^2/2}\) is
\[
 1-i(dz+\kappa_3z^3/6)/\sqrt{s}
 +\{\kappa_4z^4/24-(dz+\kappa_3z^3/6)^2/2\}/s
 +O((1+|d|^3)(1+|z|^{12})/s^{3/2})
\]
by Taylor expansion of the centered log characteristic function and
exponentiation. The odd term integrates to zero; the second and fourth
Gaussian moments give the stated coefficients.

The truncated mean is \(1/p-(J-1)t/(1-t)\) by memorylessness, and the
variance differs from \(q/p^2\) by \(O(J^2t)\). Thus in (4) the head
shift is \(O(\log^2 N)\), and
\(H_{k+r-K}(N-Q)/P_k(N)=1+O(\log^4 N/N)\).
The ratio of \(A_{k+r}(y)/P_k(N)\) to the independent Poisson mass
\(\pi(y)\) with means \(\lambda_j\), \(j\ge J\), is that local ratio times
\[
 (k+r)_K k^{-K}(1-t)^{k+r-K}e^{kt}=1+O(\log^2 N/N)
\]
for the latter factor alone. Summing with \(r=R(y)\) costs no extra
logarithm, since the vectors are disjoint and the tilted Poisson moment
is uniformly bounded. This proves (2).

## 3. The cancellation on the diagonal

Set \(N=2n, k=n, p=q=1/2\). Up to \(O(n^{-5})\), the sum of
\(A_n(y)/P_n(2n)\) over the same small vectors with \(R(y)\le D\log N\)
is 1, by the bounds in Section 1. Subtract this exact baseline **before**
making a Poisson approximation. Put \(s=n-K\), \(d=2n-Q-s\mu\). Then

\[
 \frac{A_{n+r}(y)}{A_n(y)}
 =\frac{(n+r)_K}{(n)_K}(1-t)^r
   \frac{H_{s+r}(2n-Q)}{H_s(2n-Q)}.
\]

The first two factors together are
\(1+rK/n-rt+O(\log^4 n/n^2)\). In the last ratio (4) gives the correction
\[
 \frac1s\left(-\frac r2+
 \frac{\kappa_3r\mu}{2v^2}+\frac{r\mu d}{v}
 -\frac{r^2\mu^2}{2v}\right)+O(\log^8 n/n^{3/2}).
\]
Here \(C_0\) cancels to the indicated precision. We can use
\((\mu,v,\kappa_3)=(2,2,6)\) in these coefficients since the differences
are \(O(J^3t)\); retain the exact mean in \(d\), which is
\(2K-Q+n(J-1)t+O(\log^3 n/n)\).
Consequently
\[
 \frac{A_{n+r}(y)}{A_n(y)}-1
 =\frac{rW+r-r^2}{n}+O(\log^8 n/n^{3/2}),\qquad
 W=\sum_{j\ge J}(3-j)(y_j-n2^{-j}). \tag{5}
\]
Indeed \(\sum_{j\ge J}(3-j)n2^{-j}=n(2-J)t\).

Now replace the baseline mass in (5) by \(\pi(y)\) using Section 2;
the relative error \(O(\log^4 n/n)\) multiplies only a term of size
\(O(\log^3 n/n)\). Restore all Poisson vectors and the full two-sided
penalty \(\mathcal R\) at cost \(o(1/n)\) in (5). To see this, the
penalty has uniformly bounded moments of all orders; \(W\) has fourth
moment \(O(\log^6 n)\) by the Poisson cumulant formula
\(\mathbb EW^4=3(\sum(3-j)^2\lambda_j)^2+\sum(3-j)^4\lambda_j\).
Apply Hölder on the discarded events of Section 1, increasing \(D\)
at the outset if necessary. Since \(\mathbb EW=0\), we obtain
\[
 \frac{T(2n,n)}{B(2n,n)}-1
 =\frac1n\left[
 \sum_{i\ge J-m}(3-m-i)\operatorname{Cov}(\mathcal R,Y_i)
 +\mathbb E(\mathcal R-\mathcal R^2)\right]+o(1/n), \tag{6}
\]
where the indices now have means \(x2^{-i}\).

## 4. Differentiation and a certified sign change

Write \(\lambda=x2^{-i}\). Removing box \(i\) decreases the penalty by
\(\Delta_i=Y_i\mathbf1_{\{Y_i>0,\ Y_i=Y_j\text{ for some }j\ne i\}}\).
Hence its covariance with \(Y_i\) is that of \(\Delta_i\) with \(Y_i\),
which is \(O(\lambda)\) for \(\lambda\le1\). For independent Poisson
counts of means \(\lambda,\nu\), the expected positive matching value is
\[
 e^{-\lambda-\nu}\sum_{r\ge1} r\frac{(\lambda\nu)^r}{(r!)^2}
 \le\sqrt{\lambda\nu}\,e^{-(\sqrt\lambda-\sqrt\nu)^2},
\]
by bounding the subseries of \(e^{\sqrt{\lambda\nu}}e^{\sqrt{\lambda\nu}}\).
Summing over all smaller dyadic means gives at most
\(3\lambda e^{-\lambda/12}\); summing over larger means is also
\(O(\lambda e^{-c\lambda})\) for \(\lambda\ge1\), by applying the same
bound at each larger scale. Thus the probability of a positive match
is exponentially small for large \(\lambda\), and Hölder with the
fourth moments of \(Y_i\) gives exponential decay of the covariance.
All bounds hold for finite restrictions as well.

For a finite restriction, differentiating Poisson masses shows that
\(x\) times the derivative of the expected penalty equals the sum of
its covariances with the individual counts. Passing to the full lattice
is justified locally uniformly: the omitted low-mean penalties are
bounded in expectation by the sum of their means; omitted high-mean
matches have the exponential bound above. This gives uniform convergence
of the expected penalties and, by bounded fourth moments and truncation,
of each fixed-index covariance. The covariance bounds are summable even
after weighting by \(1+|i|\). Thus
\[
 D(x):=xM'(x)=\sum_{i\in\mathbb Z}\operatorname{Cov}(\mathcal R,Y_i)
\]
is continuous. Extending the lower limit in (6) to all integers costs
\(o(1)\) inside the brackets since the omitted means exceed \(A\log N\)
and grow geometrically. Reindexing proves \(M(2x)=M(x)\), and (6)
now gives (1).

For completeness the accompanying [integer certificate](certify.py)
rigorously separates two values:
\[
 2.0170599928\le M(1)\le2.0170599929,\qquad
 2.0170896320\le M(3/2)\le2.0170896321.
\]
It keeps \(-9\le i\le49\) and \(1\le r\le1600\). Adding omitted
small-mean boxes increases the expectation by at most
\(2x2^{-50}<3\cdot10^{-15}\); any match involving a larger omitted
box is charged to the larger mean of the pair. Summing
\(3\lambda e^{-\lambda/12}\) from \(\lambda\ge1024\) on dyadic scales
costs less than \(10^{-20}\), since the first bound is at most
\(3072\cdot2^{-85}\) and the ratio is less than 1/2. For the retained
means, the omitted large-count contribution is at most
\(\sum\lambda\Pr(\mathrm{Pois}(\lambda)\ge1600)\le1536e^{-200}\),
using \(\lambda\le768\) and the Chernoff exponent
\((1600-\lambda)^2/(2\cdot1600)\). For each retained value \(r\)
the summand is exactly
\(r(\sum_i p_{ir}-1+\prod_i(1-p_{ir}))\), where
\(p_{ir}=\Pr(Y_i=r)\). The code uses alternating Taylor bounds at
\(\lambda/1024\), ten squarings and outward integer rounding throughout.

Since \(M(2)=M(1)<M(3/2)\), the mean value theorem gives open intervals
of both derivative signs. Dyadic mantissas \(n/2^{\lfloor\log_2 n\rfloor}\)
visit each such interval at arbitrarily large scales, so (1) gives both
signs with deviations of order \(\log n/n\). In fact the limit points
of \(n(T(2n,n)/B(2n,n)-1)/\log_2 n\) are precisely the image of
\(-xM'(x)\) on \([1,2]\).

## Checks and scope

Run `python3 certify.py` and `python3 check.py` (standard library only).
With a local copy of [Heinz's table](https://oeis.org/A400483/b400483.txt),
`python3 check.py b400483.txt` also checks all 1,770 cells through row 58.
The finite composition checks are separate from the analytic proof;
the nonconstancy step uses the certified two-value separation above.
No assertion of a leading equivalent for the full lower triangle is made.
