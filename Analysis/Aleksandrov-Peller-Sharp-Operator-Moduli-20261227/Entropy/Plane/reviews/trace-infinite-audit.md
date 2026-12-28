# Audit of the infinite rotating spectrum at prescribed Schatten scales

**Independent internal review, 28 December 2026.** I checked the proposed infinite extension conditional on the finite variation lemma in `rotating.tex` and the existing general Schatten upper estimates. I found no obstruction for any finite integer $N\ge2$. I give the extra argument for unrestricted dimension at the end, since rounding a bounded intertwiner of infinite rank does not directly control its Schatten error.

Write $q=1/(100d)$, $r_i=q^{i(i-1)/2}$, and $\rho_i=r_i^{-1}\sum_{j>i}r_j$. Thus $\rho_i\le q^i/(1-q)$ and $4d\sum_i\rho_i\le4dq/(1-q)^2<1/2$. Use the block $[L,2L)$ at every dyadic $L$, with direction period $m=\lceil L^{1-\alpha}\rceil$, $5/6\le\alpha\le1$. The planar chart may use the normalized vectors $(1,j/(10m))$, $0\le j<m$. This includes $e_1$ exactly once per period, has positive inner products, and has the required grid estimate.

## Spectrum, signs and packing

The map from the binary product to $E$ is continuous by uniform convergence. Strings differing first at bit $i$ have distance between $(1-\rho_i)r_i$ and $(1+\rho_i)r_i$. Hence the coding is injective and $E$ is compact and perfect. In any prescribed tuple with this spectrum, every open ball centered on the spectrum has infinite-rank spectral projection. Indeed there are arbitrarily many disjoint smaller open balls centered on distinct spectral points inside it, and all have nonzero projections.

Prescribe alternating signs at the successive $e_1$ visits across the entire sequence. For all other directions keep a signed vector sum zero with coefficients in $[-1,1]$, introducing each new coefficient at zero. Whenever more than $d$ coefficients are interior, move those along a dependence until at least one reaches an endpoint, then freeze each endpoint forever. In the infinite construction assign arbitrary signs at the end to coefficients which never freeze. At any finite prefix at most $d$ coefficients still had freedom when that prefix was processed. Their final changes cost at most $2d$. The prescribed signs add at most one. This argument does not require convergence of the fractional values. The function $f(x_\omega)=\tfrac12\sum_i s_i r_i\omega_i$ has Lipschitz constant at most $\sup_i(1+\rho_i)/(2(1-\rho_i))<1$.

For finite $N$ set $s=h/N^{1/p}$ with $N^{1/\infty}=1$. Assume $0<s\le D=\operatorname{diam} E$. Let $k$ be the last index with $r_k\ge s$, setting $k=1$ if $s>1$. Then $r_{k+1}<s$ and dropping bits after $k$ changes a point and each scalar Lipschitz value by at most $2s$. The packing estimate can lose one level at either end. For $k\ge2$ the $2^{k-1}$ strings supported in the first $k-1$ positions are $s$-separated. For $k=1$ use a diametral pair. Two strings agreeing through $k+1$ are closer than $s$, so $\mathcal P(E,s)\le2^{k+1}$. This gives $\log\mathcal P(E,s)\asymp k$ even when $s$ lies very close to a level.

## Upper estimate

For finite matrix differences use $X=I$, and for rotations use $S=T=A$, $X=U-I$. Then $\|X\|\le2$, $\operatorname{rank}X\le N$. Rounding both tuples to the first $k$ bits changes each $S_a X-XT_a$ and the analogous scalar expression in $S_p$ by at most $4s\|X\|_p\le8h$. Apply the skew-adjoint dilation with upper-right corner $X$ and lower-left corner $-X^*$ to the rounded direct sum. Its rank is at most $2N$. For selfadjoint coordinates the opposite corner is the adjoint of the desired one, so the input norm changes by the factor $2^{1/p}$. For complex scalar functions compression to the desired corner suffices. Finite rank and the finite rounded spectrum justify reduction to finite dimensions. The previous general estimates yield the rank and exponent caps and the full $k$ cap in the upper range.

For $1\le p\le2$ it remains to prove the improved bound when $p'\ge k^\alpha$. Use the finite construction of $B_i$, the ideal column $C_*$ and the actual column $T$ for this rounded spectrum. The coordinate tail bound now reads
$$
\|T-C_*\|_p\le2d\sum_{i=1}^k\rho_i\|B_i\|_p
\le4d\sum_i\rho_i\,\|C_*\|_p.
$$
This is absorbable independently of $k$. For a block $[L,2L)$ set $b=\min(k,2L-1)$. Its column equals $(E_{L-1}-E_b)C_*$, of norm at most $2\|C_*\|_p$. Use the variation lemma at the **full height $L$**, with unused terminal levels zero. One may label leaves by just these local bits, collecting the earlier prefixes and later bits in the leaf multiplicities and padding missing terminal bits by zero. Every global increment is supported on first difference at its corresponding local bit. This avoids assuming the chosen period satisfies the lemma for a very short last fragment. Since $m\le\lceil L^{1/6}\rceil$ and $p'\ge k^\alpha\ge L^\alpha\ge L/m$, the block costs $O(L^\alpha)\|C_*\|_p$. Geometric summation gives $O(k^\alpha)\|T\|_p$. Prefix constants bound the scalar commutator by a fixed multiple of $\sum_i\|B_i\|_p$. If $p'<k^\alpha$ the previous exponent estimate suffices. All additive rounding errors are absorbed since the desired minimum is bounded below by an absolute positive constant.

## Finite lower tests and amplification

For $k\ge2$ use $\ell=\lfloor k/2\rfloor$. Then $r_\ell\ge2^\ell r_k\ge 2^\ell s$. For $\ell\ge2$, a whole dyadic block of length $L\ge\ell/4$ lies within the first $\ell$ bits. This supplies at least $\lfloor L/m\rfloor\ge L^\alpha/4$ visits to $e_1$. The sum over blocks also gives the corresponding upper bound, and bit one is itself an $e_1$ visit.

In the range $p\ge2$, take the first $t=\min(\lfloor\log_2 N\rfloor,\lfloor p\rfloor,\ell)$ bits, omitting an infinite cap. Let $P_i$ average over prefixes of length $i$, $T_i=2P_{i-1}-P_i$, and $J_i$ multiply by bit $i$. The matrix
$$
K=\sum_{i=1}^t s_i r_i^{-1}(2J_i-I)T_i
$$
is real skew because $T_i$ averages the opposite child. Its operator norm is at most $1/((1-q)r_\ell)$. The coordinate commutators have principal parts $\sum_i s_i u_{i,a}T_i$ with error bounded by $2\sum_i\rho_i$ in operator norm. On constants the eigenvalue is the signed sum, and on the Haar space at $j$ it is the signed tail after $j$ minus the $j$th term. The prefix bound controls both. The output principal part $\tfrac12\sum_i T_i$ has eigenvalue $t/2$ on constants and error at most $\sum_i\rho_i$. Since $2^{t/p}\le2$, the input norms in $S_p$ are bounded and the output has $S_p$ norm at least $ct$.

In the range $p\le2$, take $t$ to be the minimum of $\lfloor\log_2 N\rfloor$, $\lfloor p'\rfloor$ and the number of visits to $e_1$ through $\ell$. Vary just the first $t$ such bits. With $n=2^t$ and line coordinates $x$, use $K_{xy}=1/(n(x-y))$ off diagonal. The separation is at least $(1-\sup_i\rho_i)r_\ell$, so absolute row and column sums give $\|K\|\le C/r_\ell$. The only nonzero coordinate commutator has trace norm at most two. The slopes differ from the alternating half-sign by at most $\sup_i\rho_i/(1-\sup_i\rho_i)<1/50$. In the ideal output with entries $\pm 1/(2n)$ according to the first differing active bit, a normalized Haar vector at node $v$ gives diagonal magnitude at least $|v|/(4n)$. The first split contributes exactly this magnitude and the remaining alternating geometric sum has the same sign or is zero. The perturbation costs at most $|v|/(50n)$. Summing over the orthonormal Haar family gives trace norm at least $t/5$, hence $S_p$ norm at least $t/10$ by $2^{t/p'}\le2$.

In either case $t$ is comparable to the desired minimum. Use $M=\lfloor N/2^t\rfloor$ identical copies. Since $M\ge N/(2\cdot2^t)$ the rotation parameter
$$
\tau=c h/M^{1/p}\le 2c s\,2^\ell\le2c r_\ell
$$
is small enough for $\tau\|K\|\le1/2$ with a fixed $c$. The twice-integrated orbit estimate in $S_p$ gives remainder bounded by $\tau^2\|K\|\|[K,B]\|_p$ and the first-order upper bound is $\tau\|[K,B]\|_p$. Taking $c$ smaller if needed leaves input budget $h/2$, while the output over all copies is at least $c'ht$. The number of active dimensions is at most $N$. For $k=1$ repeat the two strings differing only at bit one, with angle of sine $c s$. They have distance one and function gap $1/2$. Since $D\le1/(1-q)$ and $2\lfloor N/2\rfloor\ge 2N/3$, this gives the required order $h$.

For exact $N$-dimensional tests pad by unchanged entries. For a prescribed tuple take $M$ orthogonal vectors in each of the small disjoint spectral neighborhoods. Round each neighborhood to its center, use the indicated rotation, then restore the original tuple. If $\|\Delta\|\le\epsilon$ is a rounding error, then
$$
\|U\Delta U^*-\Delta\|_p\le 2\epsilon\|U-I\|_p\le4\epsilon N^{1/p}.
$$
Choosing the neighborhoods sufficiently small after fixing the test preserves the input margin and the output lower bound.

## Optional unrestricted-dimension convention

For $N=\infty$, $p=\infty$ use $s=h$ and the ordinary theorem or its packing upper bound and the finite tests. For $N=\infty$, $p<\infty$ use $s=0$, interpreting the packing factor as infinite. At $p=1$ the lower tests at increasing finite ranks already make the supremum infinite. For $1<p<\infty$ the same argument gives a lower bound comparable to $h\max(p,p')$. Monotonicity for unrestricted differences uses the inclusion of all finite sizes.

For the last upper bound one cannot estimate the rounding errors by $s\|X\|_p$ for an arbitrary bounded $X$. Here is a direct alternative. Truncate at depth $k\to\infty$ and test the output with a fixed finite-rank matrix $V$. For each real scalar component and each coordinate, the multiplier $L_a^{(k)}$ of the rounded block formula satisfies
$$
\|L_a^{(k)} V\|_{p'}\lesssim_d\max(p,p')\|V\|_{p'},\qquad
\|L_a^{(k)} V\|_1\lesssim_d(1+k)\|V\|_1 .
$$
These follow from the individual multiplier bounds on finite spectra of at most $2^k$ points, using the finite reducing spans generated by both singular supports of $V$. Move the multiplier onto $V$ by trace duality. The true input commutator pairs with its $S_{p'}$ norm, and the rounding error in operator norm pairs with its $S_1$ norm at cost $O_d((1+k)r_{k+1}\|X\|\|V\|_1)$, tending to zero. The output converges in operator norm. Taking the supremum over finite-rank $V$ of unit $S_{p'}$ norm proves the required bound for arbitrary Hilbert spaces. For a complex function handle each real component separately.
