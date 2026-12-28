# Operator and Schatten transfers on prescribed joint spectra

**Independent internal audit, 28 December 2026.** I checked the statements in `paper.tex` and the arguments in `upper.tex`, `scales.tex` and `schatten.tex`. I took the finite joint commutator theorem (Theorem 3) and the Caspers–Sukochev–Zanin (CSZ) theorem as inputs. I checked the latter's statement and symbol against the journal text, *Annales de l'Institut Fourier* 68 (2018), Theorem 1.2 and (2.7). I did not audit the proof of either input or search for priority.

**Verdict.** I found no counterexample or missing estimate in these deductions. In particular the logarithmic cap for small-rank perturbations survives interpolation, the simultaneous function survives insertion of overlapping tests, and the Schatten lower bound holds for the claimed range $2\le p\le\infty$. The generator can depend on $p,N$ and the tuple. The last result concerns ratios of commutators.

## 1. Block multiplier and upper estimate

The CSZ theorem gives weak $(1,1)$ for each individual real symbol $\phi_\ell$ on a commuting tuple. Its domain includes arbitrary finite matrices, with no skew or selfadjoint restriction on the input. The two spectra can overlap. In the direct sum the projection at a common point is $P_z\oplus Q_z$, so its upper-right corner yields exactly the stated rectangular action, with zero symbol at equality. The global infimum extension is finite, agrees on the compact union and has Lipschitz constant at most one.

Each block extraction $Y\mapsto P_zYQ_w$ is an orthogonal projection in Hilbert–Schmidt space. Consequently real symbols give selfadjoint maps for the Hilbert–Schmidt pairing. For $V=uv^*$, the expansion of $Z=L_\ell(V)$ has range in the span of $P_z u$ and initial space in the span of $Q_w v$. The rank is at most the smaller spectral cardinality, even for infinite spectral multiplicities. The weak norm in the unnormalized matrix trace gives $j s_j(Z)\le C_d$ with **one-based** indexing. Equivalently one may approach $j$ from below in the distribution parameter. Compression of $D_\ell$ between the two spans of the singular vectors suffices for the matrix trace inequality. This avoids any trace-class assumption on $D_\ell$ for unrestricted dimension.

In the rank case both terms in $D_\ell$ have rank at most $N$, so the harmonic sum stops at $2N$. In the dimension case it already stops at $N$. For $N=\infty$ the net cardinalities still bound the sum. The factor two inside the logarithm is absorbed by the additive one. A maximal $h$-separated net of each spectral container is sufficient. Rounding both tuples changes the input and output expressions by at most $2h\|X\|\le4h$ each, so the proof uses the finite harmonic estimate with input $5h$ and the actual net sizes at scale $h$. No comparison with packing at scale $5h$ is needed. For rotations $[A_\ell,U-I]U^*=A_\ell-UA_\ell U^*$ and the identical output formula applies. For complex $f$ one adds the real and imaginary estimates.

## 2. Control of the generator and construction of one function

The Fourier multiplier step uses the actual zero diagonal of a real skew-symmetric matrix. A general skew-adjoint matrix could carry a large imaginary diagonal. Here $a_\ell$ is smooth and supported in $1/2\le |z|\le2$. Under dilation its Fourier density has unchanged $L^1$ norm before multiplying by $2^{-k}$. Thus the density series converges absolutely in that norm. For $z\ne0$, the partial sum through $k=M$ equals
$$
\big(\chi(2^{-M-1}z)-\chi(z)\big)z_\ell/|z|^2.
$$
At $z=(x-y)/r$ with $|x-y|\ge r$, summing $b_\ell(z)(x_\ell-y_\ell)$ over coordinates gives $r$. Division by $r$ therefore recovers $K$ and yields $\|K\|\le C_d/r$.

For $j\ge1$ with $n_j\le |E|$, the strict separation in the coarse cover is essential. Fewer than $m=n_{j-1}$ centers suffice since $h_{j-1}$ is the maximum possible separation. In any one ball the disjoint open balls of radius $h_j/2$ around the fine points fit into a ball of radius $h_{j-1}+h_j/2$. This gives the stated packing inequality and for large $j$
$$
h_j/h_{j-1}\le 2/(m^{1/d}-1).
$$
A ball contains at least $m$ of the chosen $n_j=m^2$ points. In particular $m\le |F_j|\le n_j$. No estimate assumes nesting of these subsets. Starting at a dimension-dependent index, the displayed ratio is at most $1/2$, and all earlier ratios are at most one. Increasing the starting index $j_0$ further gives $8h_{j_0-1}\le D/4$ whenever a gluing step is needed, uniformly in $E$.

The two cone envelopes agree on $F_j$. After matching at one point, the maximum discrepancy there is at most twice the diameter, hence $4h_{j-1}$. Lipschitz continuity of the old function shows that the lower envelope is everywhere at most the old function plus this discrepancy, and the upper envelope is at least the old function minus it. Clamping therefore changes the function by at most that amount globally. The total change is at most $8h_{j_0-1}$ and the tail strictly after step $j$ is at most $8h_j$. This also proves uniform convergence on unbounded $\mathbb R^d$ in the sense of uniformly small differences. The tail costs at most $16h_j\|K_j\|$ in the old commutator. Its initial lower bound is at least $(c_d/2)\log n_j$, so one increase of $j_0$ suffices. Earlier small cases always retain the diametral gap $D/2$.

## 3. Ordinary perturbations and the prescribed tuple

For any finite $B\ge2$ the largest index with $n_j\le B$ satisfies $n_j\le B<n_j^2$. Hence $\log n_j>\tfrac12\log B$, and $1+\log B\le (1+1/\log 2)\log B$. With $B=\min(N,\mathcal P(E,h))$ this index exists for every $0<h\le D$, including $N=\infty$, and $h_j\ge h$. For bounded indices $B$ itself is bounded in terms of dimension.

The second derivative of the conjugation orbit has norm at most $2\|K\|\|[K,B_0]\|$ for a test matrix $B_0$. The integrated remainder thus costs at most $t^2\|K\|\|[K,B_0]\|$. The same choice of $t=c_0h$ gives the input margin and a relative error at most $1/2$ on the output, uniformly in the index. On a diametral pair the sine formula gives input at most $h/2$ coordinatewise and output at least $h/4$. The finite tests occupy at most $n_j$ dimensions, with repetitions of a point of $E$ allowed for padding.

Every open neighborhood of a joint spectral point has nonzero joint spectral projection by the support property. The span of selected unit vectors reduces the rounded tuple, even when the original tuple has no eigenvectors. The rotation extended by the identity has rank difference at most the number selected. Each norm of a difference changes by at most $2\epsilon$ upon restoring the original tuple, and $\epsilon$ may be chosen after the test, within both the disjointness and input margins. No common positive spectral radius is required. For normal operators the norms of the two real coordinate differences are bounded by the complex norm, which is at most twice their maximum. The lower bound with coordinate budget $h/2$ therefore gives the claimed result by packing monotonicity.

## 4. Schatten exponents and rank bounds

For a finite real symbol put $T(Y)=L_\ell(PYQ)$ for orthogonal projections of ranks at most $2N$. The harmonic estimate uses $\operatorname{rank}(PYQ)\le2N$ and bounds $T$ at infinity by $C_d(1+\log\min(N,|E|))$. The $S_2$ norm is at most one. Complex interpolation of this **fixed linear map** gives the same logarithmic upper bound for $2\le p\le\infty$. The projections may now be chosen for each input, with $P$ capturing its range and $Q$ its initial space, because the bound was uniform over the fixed choices. For $p\le2$ the adjoint map is $Y\mapsto P L_\ell(Y)Q$. Choose one pair of projections capturing the output commutator, of rank at most $2N$, and sum these compressed terms. A possible failure would be to interchange input and output localization without duality. The stated proof avoids this.

For the exponent bound, write $m_Z(t)=\#\{j:s_j(Z)>t\}$. The singular value inequality gives $m_{Z+W}(2t)\le m_Z(t)+m_W(t)$. The split at $t$ and the individual weak $(1,1)$ and strong $(2,2)$ estimates give exactly the distribution inequality in the text. Each input singular value $s>0$ contributes the two integrals
$$
s\int_0^s t^{q-2}\,dt=\frac{s^q}{q-1},
\qquad s^2\int_s^\infty t^{q-3}\,dt=\frac{s^q}{2-q}.
$$
For $1<q\le3/2$ the second denominator stays at least $1/2$ and $q2^q$ is bounded. Taking $q$-th roots gives at most $C_d/(q-1)$. Interpolation from $3/2$ to $2$ is uniform, and duality at $q=p/(p-1)$ gives $C_d p$ for finite $p\ge2$. At $p=1,\infty$ one uses just the logarithmic estimate. Splitting complex functions into real components preserves these conclusions up to a factor two.

For a finite joint spectrum the span of the spectral projections of $\operatorname{ran}K$ reduces $A$ and contains $\operatorname{ran}K$. Its orthogonal complement lies in $\ker K$ since $K^*=-K$. This justifies finite-matrix reduction. For arbitrary compact spectrum the rounded commutator errors with fixed $K$ have rank at most $2\operatorname{rank}K$ and tend to zero in operator norm, hence in each stated Schatten norm. Finite $N$ remains fixed throughout. At $N=\infty$ each admissible $K$ is still finite rank.

For the lower bound take $B=\min(N,|E|,e^p)$. When finite, $\log B=\min(p,\log\min(N,|E|))$, comparable to the claimed quantity because $B\ge2$. The test has at most $n_j$ dimensions. Thus each input norm is bounded by $2n_j^{1/p}\le2e$, and the output Schatten norm dominates the operator norm. For the pair test both singular values are the same absolute gap in each commutator, so the ratio is at least $1/2$ for every $p$. In transfer, the error is at most $2\epsilon(2n_j)^{1/p}\|K_j\|$ per commutator. This tends to zero for each chosen test. The nonzero output guarantees a nonzero denominator by joint functional calculus. When $N,|E|,p$ are all infinite one can use arbitrarily large finite indices to prove the supremum is infinite. There is no claim of one generator attaining infinity.

## Scope and wording

* It is the packing number **inside** the logarithm that is capped at $N$. The cap on the logarithmic term itself is $\log N$.
* The same scalar function works for the lower bound at every exponent $2\le p\le\infty$. Different tests may be used. No fixed-distance Schatten perturbation estimate is established here.
* For $p=1$ and both $N,|E|$ infinite the displayed upper bound is vacuous. Below two, the duality calculation for the upper estimate alone gives no simultaneous generator for a lower estimate in several variables.
* The positive diameter and $N\ge2$ assumptions matter for the two-point test. In the scale recurrence $m=n_{j-1}$ is used only for $j\ge1$.
