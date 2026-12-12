# Why the collision parameter doubles

Use the notation of [the full-shape proof](../packed-matrix-uniform-1126/theorem.md). In a uniformly sampled packed nonnegative matrix of total $n$ with $n/(8\log n)\le k\le m\le n$, let $D$ count entries equal to two. Uniformly over these dimensions,
$$
d_{\rm TV}(\mathcal L(D),{\rm Pois}(\rho_k\rho_m))=o(1),
\qquad \Pr(\text{any entry exceeds two})=o(1).
$$
The same total variation assertion holds for $n$ minus the number of occupied cells. The parameter can grow like $\log^2 n$. This is **absolute** probability control, not a relative estimate for the zero-collision event when its probability vanishes.

### Two sources of collisions

Choose uniformly a pair consisting of an assignment of $n$ labels to cells covering both axes and a permutation of the labels fixing this assignment. Every orbit contributes exactly $n!$ pairs by orbit-stabilizer, so its matrix is uniform. Given the permutation, each of the two axes independently uses a uniform onto map from its $N$ cycles. Put $r=n-N$ and $\lambda=\rho_k\rho_m/2$.

The proof of (2) in the main note gives $d_{\rm TV}(\mathcal L(r),{\rm Pois}(\lambda))=o(1)$. Indeed before normalizing, the weights relative to the identity through $R=\lceil\log^3 n\rceil$ and the weights $\lambda^r/r!$ are squeezed between the same two exponential series up to factors $1+O((R+1)^2/n)$, and the upper and lower series sums differ by $o(e^\lambda)$. The tails beyond $R$ are negligible. Given $r\le R$, the permutation is uniform among those with $n-r$ cycles. The probability it consists of just fixed points and transpositions is
$$
\frac{(n)_{2r}}{2^r r!\,E_r}=1-O((R+1)^2/n)
$$
by the elementary symmetric estimate, where $(n)_j$ is falling factorial. Thus $r$ already accounts for one asymptotic Poisson contribution.

### Conditional degrees

For each feasible $N=n-r$, $0\le r\le R$, the sizes of the rows of the cycle assignment are positive Poisson occupancies conditioned on sum $N$ as in the main note (deterministic ones if $N=k$). The same holds independently for the columns. With probability $1-o(1)$ uniformly, both maximum degrees are at most $\Delta=\lceil\log^2 n\rceil$ and
$$
U=\sum_i d_i(d_i-1)=N\rho_k+O(n^{3/4}),\qquad
W=\sum_j b_j(b_j-1)=N\rho_m+O(n^{3/4}),
$$
where $d_i,b_j$ denote the two degree lists. Indeed the tilted parameter $y$ for the first axis is at most $8\log n$ and differs from $\rho_k$ by at most $2R/k$. Before conditioning the mean of $U$ is $Ny$. The positive Poisson law is stochastically increasing in its parameter by likelihood ratios, so the cutoff tail and discarded second moment are smaller than every inverse power of $n$ by comparison with parameter $8\log n$ and the factorial tail. Hoeffding on the independent truncated terms in $[0,\Delta^2]$ gives a failure bound $2\exp(-c n^{1/2}/\Delta^4)$ before conditioning. Conditioning costs at most $O(\sqrt n)$ by [the local estimate](../packed-matrix-uniform-1126/saddles.md). The argument for columns is identical.

### Matching bound

Given those lists, identify cycles with the $N$ distinct row stubs, grouped into rows. Match them to the $N$ distinct column stubs by a uniform bijection $\pi$. Let $Y$ be the number of unordered pairs of cycles sharing a cell. Its conditional mean is
$$
\nu=\frac{UW}{2N(N-1)}=\lambda+o(1)
$$
on the preceding good event. The last error is $O(n^{-1/4}\log n+\log^2 n/n)$. We give a direct bound for Poisson approximation, conditional on any such lists.

If $\nu=0$ the conclusion is immediate. Otherwise fix a row pair $a,b$ in a common row (take its indices in increasing order) and **ordered** distinct column stubs $u,v$ from a common column. The event $\pi(a)=u,\pi(b)=v$ has probability $1/(N(N-1))$; $Y$ is the sum of the indicators of these events over all choices. Select such an index uniformly, independently of $\pi$. Swap the images at $a,A=\pi^{-1}(u)$ to obtain $\pi_1$, then at $b,B=\pi_1^{-1}(v)$ to obtain $\pi'$. The resulting matching is uniform conditional on that index being present. Indeed given a matching with both images prescribed, any $A$ among all indices and any $B\ne a$ reverse the two swaps uniquely. Thus, given the chosen index, $A,B$ are independent uniform on those respective ranges and independent of $\pi'$. The count $Y^*$ for $\pi'$ satisfies
$\mathbb E[Yg(Y)]=\nu\,\mathbb E[g(Y^*)]$.

Uniformly in the selected index,
$$
\mathbb E|Y+1-Y^*|=O(\Delta^2/N).
$$
To see this, charge every old collision touching $a,b,A,B$ and every new collision touching these indices except the one forced pair. In the old matching $A,B$ are among the two original preimages of $u,v$. A fixed row stub has expected incident collisions at most $\Delta^2/(N-1)$, and by symmetry the same holds for a fixed column stub. In the new matching the other partners of $a,b$ contribute at most $2\Delta^2/(N-2)$ in expectation. The remaining matching is uniform on $N-2$ stubs with degrees at most $\Delta$, so $\mathbb E Y^*=O(1+\Delta^2)$; the independent uniform indices $A,B$ contribute at most $4\mathbb E Y^*/(N-1)$.

For completeness this coupling bounds total variation by $2\nu\,\mathbb E|Y+1-Y^*|$. For an indicator $h$ let $P_t h(j)$ average $h$ at a sum of independent $\mathrm{Bin}(j,e^{-t})$ and $\mathrm{Pois}(\nu(1-e^{-t}))$ variables. This semigroup has derivative given by its generator $\nu(g(j+1)-g(j))+j(g(j-1)-g(j))$ on $g=P_t h$, by independent thinning over the next infinitesimal time step. Adjacent values of $g$ differ by at most $e^{-t}$ by coupling one extra Bernoulli trial. Taking expectation at $Y$ and using the displayed size-bias identity, the absolute value of the expected generator is at most $2\nu e^{-t}\mathbb E|Y+1-Y^*|$. Integrate from zero to infinity. Thus the error is $O(\Delta^4/N)=o(1)$. Poisson laws at parameters $\nu,\lambda$ differ in total variation by at most $|\nu-\lambda|$ by independent increments.

### Completion

The expected number of triples of cycles in a common cell is at most $O(N\Delta^2)\cdot O(\Delta^2/N^2)=o(1)$ by selecting a row triple and matching its images. Given the permutation, the $r$ distinguished transpositions are fixed cycles; by exchangeability of cycle labels, their chance of participating in any collision is at most $2r\nu/N=o(1)$ on the good degree event. Hence with probability $1-o(1)$ no cell exceeds two and $D=r+Y$. The conditional law of $Y$ is within $o(1)$ of the same $\mathrm{Pois}(\lambda)$ uniformly for feasible $r\le R$, after averaging over the degrees. Consequently the joint law of $(r,Y)$ is within $o(1)$ of two independent copies of $\mathrm{Pois}(\lambda)$; adding proves the theorem.


## Scope and replay

[Greenhill and McKay](https://arxiv.org/abs/0707.0340) use pairing models and switchings to count sparse nonnegative matrices with prescribed margins, including estimates for entries equal to two or three. The model in this note fixes shape and total weight but not the individual margins; the proof uses the concentrated random margins of the cycle assignment and separates its two sources of double cells. For the conditional bipartite pairing model, Poisson approximation for multiple edges is known from [Angel, van der Hofstad and Holmgren, Theorem 1.10](https://arxiv.org/pdf/1603.07172). The direct coupling here makes the dependence on the bounded random degrees explicit. The focus is combining this contribution with the stabilizer contribution in the uniform packed model; no exhaustive priority claim is made.

Run python3 collision-test.py for the checked orbit distribution and exact two-swap bijection on small permutations. Run python3 independent.py for literal cell enumerations and independent coefficient inclusion-exclusion for double-cell and triple-cell counts. The numerical distances are illustrations; uniform total variation follows from the proof.
