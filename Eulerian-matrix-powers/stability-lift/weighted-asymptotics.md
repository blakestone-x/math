# Weighted edge laws and a uniform bulk count for the Eulerian square

Let A(n,k), E_n(x), and m(t)=∫₀¹t^v dv=(t−1)/log t (with m(1)=1) have their usual meanings. Define the degree-n weighted square
$$
 P_{n,\lambda}(x)=\sum_{k=1}^n A(n,k)\lambda^{n-k}E_k(x),
 \qquad \lambda\ge0.
$$
At λ=1 this is the ordinary matrix square and at λ=0 it is E_n. Its zero at x=0 is simple; all other zeros are zeros of the weighted quotient P_{n,λ}/x. This note extends the existing [fixed-rank edge laws](../edges.tex) and [square Cauchy count](../square-rate.tex) to weights. It does not assert that every zero is real.

**Fixed extremes.** Uniformly for λ in any compact subinterval of (0,∞), each fixed number of the largest and smallest nonzero roots by modulus is eventually simple and negative. The j-th smallest nonzero root is asymptotic to
$$
 -\left(\frac{m(j/\lambda)}{m((j+1)/\lambda)}\right)^{n+1}.
$$
For the largest roots, put a=s+1, b=s+2, q=a/b, c=q^s and d=λ/a. Let −t₁,−t₂ be the roots of
$$
 L_{s,\lambda}(w)=1+(c+d)w+qcdw^2,
 \qquad 0<t_1<t_2.
$$
The descending modulus ranks 2s+1 and 2s+2 are asymptotic to −q^{-n}/t₁ and −q^{-n}/t₂. In particular the two largest roots are asymptotic to
$$
 -\frac{1+\lambda+\sqrt{1+\lambda^2}}2\,2^n,
 \qquad
 -\frac{1+\lambda-\sqrt{1+\lambda^2}}2\,2^n .
$$

## Proof of the extreme-root laws

For an upper edge coefficient write the two deficits i and j−i, where i is the outer deficit. The reversed coefficient is
$$
 b_{n,j}(\lambda)=\sum_{i=0}^j \lambda^i A(n,n-i)A(n-i,n-j).
$$
By Eulerian symmetry and the increasing-run injection A(N,k)≤k^N, each term is at most λ^i [(i+1)(j−i+1)]^n. For fixed j the classical explicit Eulerian formula makes this term asymptotic to λ^i (j−i+1)^{-i} [(i+1)(j−i+1)]^n as n→∞, uniformly on compact λ intervals. The product is maximal exactly at i=s for j=2s, at i=s,s+1 for j=2s+1, and at i=s+1 for j=2s+2. The three constants after removing their exponential factors are
$$
 C_0=\lambda^s/a^s,\qquad
 C_1=\lambda^s/b^s+\lambda^{s+1}/a^{s+1},\qquad
 C_2=\lambda^{s+1}/b^{s+1}.
$$
Dividing by C₀ gives 1, c+d and qcd.

Let M_j=max_i (i+1)(j−i+1). The quantity M_j q^j has its maximum exactly at j=2s,2s+1,2s+2. For larger j its successive ratios are at most a(a+2)/(a+1)^2<1, because the ratios of consecutive M_j decrease blockwise. Also b_{n,j}≤(j+1) max(1,λ)^j M_j^n. Thus on any bounded w-disc the further terms after reversing x and scaling its reciprocal to q^n w are bounded geometrically, uniformly for compact λ intervals; the finitely many earlier terms are exponentially smaller. Dividing by C₀(M_{2s}q^{2s})^n gives the locally uniform limit w^{2s}L_{s,λ}(w). The discriminant of L is (c−d)^2+4(1−q)cd>0, with both roots negative. In fact L(−1/c)<0 and L(−1/d)<0, while L(−1/(qc))=L(−1/(qd))=1−1/q<0; hence t₂/t₁>1/q. Rouché's theorem on the two root neighborhoods and on intervening circles counts the normalized root at each of these exact modulus ranks. There is exactly one root in each real-centered neighborhood, so conjugation invariance makes it real and simple.

At the lower edge, let a_{n,j}(λ) be the coefficient of x^j in P_{n,λ}. The same injection gives a_{n,j}(λ)≤λ^n E_n(j/λ). For fixed j≥2, explicit inclusion–exclusion of the inner Eulerian number gives
$$
 a_{n,j}(\lambda)=\lambda^n E_n(j/\lambda)
  +O_j\big((n+1)^j\lambda^n E_n((j-1)/\lambda)\big),
$$
and equality holds in the first term at j=1. The sum–integral estimate in the existing edge law gives E_n(y)=n!m(y)^{n+1}(1+O((\log y)/\sqrt n)) for y≥1, with equality at y=1. For y<1 use E_n(y)=y^{n+1}E_n(1/y) and m(y)=y m(1/y). Thus at fixed j, a_{n,j}~λ^n n!m(j/λ)^{n+1}; and the analogous upper bound with a fixed constant holds for every j≤n when λ ranges over a compact positive interval, since the relevant absolute logarithms are O(log n). Here m is strictly increasing, and strictly log-concave since its integral formula gives strict concavity. For ρ=m(j/λ)/m((j+1)/λ), the sequence m(k/λ)ρ^k peaks exactly at k=j and j+1, and its successive ratios after the peak are bounded away from one uniformly on compact weight intervals. Thus
$$
 \frac{P_{n,\lambda}(\rho^{n+1}w)}
 {\lambda^n n!\,(m(j/\lambda)\rho^j)^{n+1}}
 \longrightarrow w^j(1+w)
$$
locally uniformly, by the same geometric comparison. Again Rouché gives the stated real simple root and exact rank, now counting the simple origin among the j smaller-modulus roots.

**Two interlacing consequences.** Consecutive rows interlace at any fixed number of outermost ranks, at both edges, for large enough n and uniformly on compact positive weight intervals. At the large edge each root magnitude grows by the limiting factor 1/q, and the within-group separation is strictly greater than this factor; adjacent groups are exponentially separated. At the small edge each rank shrinks by its factor ρ<1 in the next row, and distinct ranks are exponentially separated by strict log-concavity of m. This is only a fixed-extreme-rank statement, not full-row interlacing. On the other hand the weighted quotient P_{n,λ}/x and its reciprocal eventually **cannot** interlace at any fixed λ>0: the reciprocal's first two root magnitudes are of order 2^{-n}, while the original's first has base m(1/λ)/m(2/λ)>1/2, by the integral formula and 2^v<2 for v<1.

## Uniform bulk count up to weights n^{1−ε}

**Theorem.** Fix 0<ε<1. Uniformly for 0≤λ≤n^{1−ε} and every real interval J, the number of simple negative roots x of P_{n,λ} with −log(−x) in J is
$$
 n\int_J\frac{du}{u^2+\pi^2}
 +O_\varepsilon\!\left(n\sqrt{\frac{\log\log n}{\log n}}\right).
$$
In particular n minus the same error bound of its roots are simple and negative.

Write, as in the [square-rate proof](../square-rate.tex), ℋ_n(w)=Σ_{j=0}^{n-1} b_j w^j with b_j=(n−j)!A(n,j+1). That unweighted lemma gives all zeros of ℋ_n real negative. For any fixed δ>0 the factorial tilt bound actually holds throughout 0≤T≤n^{1−δ}:
$$
 \sum_{j\ge K_\delta n/\log n} b_jT^j\le e^{-c_\delta n}\mathcal H_n(T),
 \qquad T\mathcal H_n'(T)/\mathcal H_n(T)=O_\delta(n/\log n).
$$
At T=0 this is immediate. For T>0 let l=floor(n/(3 log n)). The explicit Eulerian formula gives A(n,l+1)≥(l+1)^n/2 for large n, because the remainder relative to the leading term is bounded by (1+e^{-n/(l+1)})^{n+1}−1=o(1). Use A(n,j+1)≤(j+1)^n and
$$
 \frac{(n-j)!}{(n-l)!}\le e^n n^{-(j-l)} \quad(j\ge l),
$$
which follows by bounding the partial sum of log(1−h/n) below by the full sum log(n!/n^n)≥−n. Hence the logarithm of b_j T^j/(b_l T^l) is at most log 2+n log((j+1)/(l+1))+n−δ(j−l)log n. With v=(j+1) log n/n this is at most n(log(3v)−δv+O_δ(1)), below −2n for v sufficiently large. Summation gives the tail; bounding j by the cutoff or by n in its two regions gives the derivative estimate.

Set x=−e^{-u}, s=1+e^{-u}, p=u+iπ, w=p/s and t=|w|. The existing Eulerian pole identity now gives the normalized closest-two contribution
$$
 2\operatorname{Re}\left(e^{-i(n+1)\arg p}
     \frac{\mathcal H_n(\lambda w)}{\mathcal H_n(\lambda t)}\right).
$$
Indeed the term b_{n-k} acquires precisely the factor λ^{n-k}; the denominator is (s/|p|)^{n+1}ℋ_n(λt). On |u|≤U, where U=η√(log n/log log n), one has λt≤n^{1−ε/2} for large n. The just-proved tilt bound and the same pole ratios in the square-rate proof give normalized error O_ε((1+U²)e^{-c_ε n/(1+U²)}). For completeness, the remote-pole ratios have maximum at most exp(−c/(1+u²)), their squared sum is O(1+u²), and in the main tilted range the pole exponent k+1 is n−O_ε(n/log n). The remaining tilted weight is exponentially small.

When λ>0 the roots of ℋ_n(λw) are −α for α>0. Its normalized amplitude factors as 1−r_α+r_α e^{i arg p}, where r_α=t/(t+α) and Σ r_α=O_ε(n/log n). Each factor has modulus ≥cos(arg p/2)≥c/(1+U); the factors with r_α≤1/4 have log loss and argument O(r_α), and there are O_ε(n/log n) other factors. Thus the amplitude has log modulus at least −O_ε(n log(U+2)/log n) and argument O_ε(n/log n). These claims are immediate at λ=0 with amplitude one. The same phase derivative formula as in the unweighted proof works for every scaled α: the derivative divided by π is (n+1)/(u²+π²) minus the sum of (1−αe^{-u})/((u+sα)²+π²). Each summand is at most 1/(u²+π²), because u²+π²+2u(1+e^u)>0. This gives strictly increasing phase uniformly. Choose η sufficiently small depending on ε so that the remote-pole error is smaller than this amplitude throughout the central window. The phase crossings at consecutive integer multiples of π give alternating signs and therefore at least n∫_J du/(u²+π²)−O_ε(n/log n) sign-changing roots in any subinterval of the window. The omitted Cauchy tails cost O(n/U). The total count and degree bound show that at most O_ε(n/U) of the sign-changing roots have higher multiplicity; applying the lower bound to the complement gives the matching upper interval count. This proves the theorem.
