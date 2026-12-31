# Uniform growing-chain resonance law in a Diophantine Aubry--André regime

This strengthens the fixed-finite-size mean-return and scaled-time results in the preceding *Resonant-pair return laws: linear strong-coupling deficit and finite-time crossover in the Aubry--André relative-coordinate model*. It retains the explicit uniform phase and starting-site ensemble. The result gives a joint increasing-size, strong-coupling regime with an explicit sufficient rate, not an infinite-volume-first asymptotic or an optimal range of rates.

## 1. Statement

Fix irrational $\beta$ with a Diophantine bound
$$\|k\beta\|_{\mathbb R/\mathbb Z}\ge c_\beta k^{-\tau},\qquad k\ge1,$$
where $c_\beta>0$ and $\tau\ge1$. For $R\ge2$ consider the open path Hamiltonian
$$H_{\lambda,R}(\phi)=\operatorname{diag}_{1\le i\le R}\cos(2\pi\beta i+\phi)+\lambda T_R,$$
where $T_R$ is nearest-neighbor adjacency (or its negative; either sign is gauged to the other). Let $Q_R(\lambda)$ denote the Cesàro return probability averaged over a uniform phase and uniform start site, and $P_R(s/\lambda;\lambda)$ the corresponding instantaneous return with normalized evolution time $s/\lambda$. Write $F(s)=\int_{\mathbb R}\sin^2(s\sqrt{1+x^2})/(1+x^2)\,dx$ as in Theorem 2 of the companion.

**Theorem.** For some positive constants depending on $\beta,\tau$ and on a fixed time bound $S$ (for the dynamical assertion), for all $R$ sufficiently large and all positive $\lambda$ with $\lambda R^{9\tau+12}\le c_0$,
$$\left|\frac{1-Q_R(\lambda)}{\lambda}-\frac{R-1}{R|\sin(\pi\beta)|}\right|
\le C(R^{-1}+\lambda R^{9\tau+12}), \tag{A1}$$
and uniformly over $0\le s\le S$,
$$\left|\frac{1-P_R(s/\lambda;\lambda)}{\lambda}-\frac{2(R-1)}{\pi R|\sin(\pi\beta)|}F(s)\right|
\le C_S(R^{-1}+\lambda R^{9\tau+12}). \tag{A2}$$
Consequently for every joint sequence with $R\to\infty$ and $\lambda R^{9\tau+12}\to0$, the normalized static defect tends to $1/|\sin(\pi\beta)|$, and the normalized dynamic defect converges to $2F(s)/(\pi|\sin(\pi\beta)|)$ uniformly on compact scaled-time intervals.

The bounds also imply the corresponding bulk momentum-averaged coefficients of the companion under the joint condition $R=R(\Delta)\to\infty$, $(2J/\Delta)R^{9\tau+12}\to0$. The physical observation time remains fixed or in a compact interval for the dynamic coefficient. No claim is made for coupling-independent thermodynamic limits, or after taking the thermodynamic limit first.

## 2. Uniform geometry of the diagonal crossings

The phase crossing set $\mathcal S_R$ consists of points $-\pi\beta(i+j)$ modulo $\pi$ for distinct sites, understood on the circle of circumference $2\pi$. It has at most $4R$ elements since sums range from $3$ to $2R-1$. Distinct points are at distance at least $cR^{-\tau}$ on the circle: for different sums this follows from $\pi\|(s-s')\beta\|$ where $0<|s-s'|<2R$, and the two different phases from the same sum are separated by $\pi$. Constants here and below may depend on the fixed Diophantine constant and exponent, but not on $R,\lambda$.

At a crossing $\phi_*= -\pi\beta s\pmod\pi$, all equal-level classes are reflected pairs of that sum or singletons. For two distinct levels (that is, sites in distinct classes), the diagonal difference has magnitude
$$2|\sin(\pi\beta(i-j))|\,|\sin(\pi\beta(i+j-s))|\ge c R^{-2\tau}. \tag{A3}$$
Both integers in the sine factors are nonzero and bounded in magnitude by $2R$. For every pair class, the magnitude of the derivative difference is $2|\sin(\pi\beta(i-j))|\ge cR^{-\tau}$. Adjacent pairs have the fixed positive slope $2|\sin(\pi\beta)|$.

For any noncrossing phase the smallest diagonal gap $\gamma_R(\phi)$ satisfies
$$\gamma_R(\phi)\ge cR^{-\tau}\operatorname{dist}(\phi,\mathcal S_R). \tag{A4}$$
Indeed the first sine factor in the ordinary pair-difference formula is at least $cR^{-\tau}$. The second is $|\sin(\phi+\pi\beta(i+j))|$, bounded below by a constant times the distance to its zero set, which is at least the distance to the complete crossing set. All assertions are uniform in sites.

## 3. Outer windows and inner cores

Choose
$$U=R^{2\tau+3},\qquad \eta=R^{-2}.$$
The assumption $\lambda R^{9\tau+12}\le c_0$ for sufficiently small $c_0$ ensures the crossing windows $|\phi-\phi_*|\le\lambda U$ are disjoint by their separation in Section 2. It also ensures $\lambda U$ is much smaller than the unperturbed level-class gap bound (A3), as used below.

The Weyl/projected eigenvector estimate (8) in the companion has constants independent of $R$ here, because the path adjacency norm is at most two and the estimate involves only the diagonal gap and that norm. Therefore any site return defect, instantaneous at any time or long-time, is at most
$$\min\{1,C\lambda^2R^{2\tau}/\operatorname{dist}(\phi,\mathcal S_R)^2\}.$$
The integral over the region outside all crossing windows is at most
$$C\lambda^2R^{2\tau}\frac{|\mathcal S_R|}{\lambda U}
\le C\lambda R^{2\tau+1}/U=C\lambda R^{-2}. \tag{A5}$$
For the intermediate integral bound, partition the circle according to its nearest crossing (ties are irrelevant), or bound the inverse square of the nearest distance by the sum of the inverse squares of distances to individual crossings. The integral of each inverse square over its complement of radius $\lambda U$ is $O(1/(\lambda U))$. The uniform phase factor $1/(2\pi)$ and the normalized site weights do not enlarge this estimate.

Within each crossing window set $\phi=\phi_*+\lambda u$. Discard the core $|u|<\eta$. Each actual defect is at most one, so the total lost phase integral is $O(R\lambda\eta)=O(\lambda R^{-1})$. The same estimate applies to the ideal pair return profiles, which are also in $[0,1]$.

## 4. Uniform first-order reduction on the remaining windows

For $\eta\le|u|\le U$, write
$$H_{\lambda,R}(\phi_*+\lambda u)=D_0+\lambda K+E,\qquad
K=uD'(\phi_*)+T_R,\quad\|K\|\le U+2,\quad\|E\|\le C\lambda^2U^2,$$
by the bounded second derivative of cosine. Let $\mathcal C$ be one equal-level class of $D_0$ (a singleton or a pair), with energy $v_0$, and write $P$ for its coordinate projection and $Q=I-P$. Let $g=cR^{-2\tau}$ denote the lower gap to other classes from (A3). Because $\lambda(U+2)+C\lambda^2U^2<g/4$, Weyl's eigenvalue bound identifies exactly $\dim\mathcal C$ perturbed eigenvalues in this cluster. For any of their unit eigenvectors $v$ and eigenvalues $\omega$, the complementary eigenvector equation and diagonal inverse show
$$\|Qv\|\le C\lambda U/g\le C\lambda U R^{2\tau}.$$
Project the equation back to the class, subtract $v_0$ and divide by $\lambda$. With $\nu=(\omega-v_0)/\lambda$,
$$\|(PKP-\nu)Pv\|\le \|K\|\|Qv\|+\|E\|/\lambda
\le C\lambda U^2R^{2\tau}=:e. \tag{A6}$$
The vector $Pv$ has norm at least $1/2$, so its approximate eigenvalue $\nu$ lies within $2e$ of the spectrum of $PKP$.

For singletons $PKP$ has a single eigenvalue. For a pair, its eigenvalue gap is
$$\sqrt{a^2u^2+4h^2},$$
where $a$ is the derivative difference and $h=1$ if the sites are adjacent and $h=0$ otherwise; the diagonal of $T_R$ is zero. For adjacent sites this gap is at least two. Otherwise it is at least $cR^{-\tau}\eta$, because $|u|\ge\eta$ and the slope bound holds. Denote the common lower bound by $b=cR^{-\tau}\eta$ (decrease $c$ if necessary). By our smallness assumption $e/b$ is arbitrarily small uniformly for large $R$. For pairs, the nearby first-order eigenvalue is unique and the component of $Pv$ in the other first-order eigendirection has norm $O(e/b)$ by (A6). Also the two perturbed eigenvectors must correspond to distinct first-order eigenvectors: otherwise both unit vectors, up to phases, would lie within $O(e/b+\|Qv\|)$ of the same single unit vector, contradicting their orthogonality. The singleton conclusion is immediate without a complementary first-order eigendirection. Thus every cluster eigenvector differs from its corresponding normalized $PKP$ eigenvector, extended by zero outside the class and phased suitably, by at most
$$C(\|Qv\|+e/b)\le C\lambda U^2 R^{3\tau}/\eta =:e_1. \tag{A7}$$
Eigenvalue shifts differ from the corresponding $PKP$ eigenvalues by at most $2e$.

For a coordinate start $i$, take its own class. The one or two spectral weights on its perturbed cluster therefore differ from the corresponding ideal first-order weights by at most $Ce_1$. Since the total ideal weight is one, the total actual weight outside the cluster is at most $Ce_1$, independently of the number of other clusters. The Cesàro return (sum of squared spectral weights) differs from the ideal pair/singleton return by at most $Ce_1$, using $0\le w\le1$ for each weight. The instantaneous return for time $s/\lambda$ is similarly close after removing the common scalar phase $e^{-isv_0/\lambda}$: the matched eigenvalue phases differ by at most $2S e$ for $0\le s\le S$, spectral weights contribute $O(e_1)$, and the total amplitude from all other clusters is bounded by their total weight $O(e_1)$. Squaring the amplitudes of modulus at most one gives a defect error at most $C_S e_1$.

Thus simultaneous disjoint pair crossings and nearby distinct phase crossings cause no additional difficulty in this regime: all estimates are uniform in $i,\phi_*,u$ and involve only (A3), the phase separation, and the finite hopping norm. Integrate the pointwise error over $O(R)$ windows of length at most $2\lambda U$. After division by $\lambda$ it is at most
$$C_S RUe_1\le C_S\lambda R^{3\tau+1}U^3/\eta
=C_S\lambda R^{9\tau+12}. \tag{A8}$$

## 5. Completing the estimates

The ideal first-order profile at any crossing is zero for singleton starts and nonadjacent pairs. For an adjacent pair it is exactly the two-state profile in (11) or (12) of the companion with $b=0$, $h=1$, and $|a|=2|\sin(\pi\beta)|$ independent of $R$. It is dominated by $C/(1+u^2)$ for every time parameter $s$. Restoring the discarded cores adds normalized error $O(R\eta)=O(R^{-1})$, and extending the ideal profiles from $|u|\le U$ to the entire real line adds error at most $CR/U=O(R^{-1})$ (even before the improvement from site averaging). The full integrated ideal profiles are exactly the coefficients in (13) and (15) of the companion, in normalized time and hopping units: $(R-1)/(R|\sin(\pi\beta)|)$ for the Cesàro return and $2(R-1)F(s)/(\pi R|\sin(\pi\beta)|)$ for the instantaneous return. Combining these with (A5), the discarded actual core error, and (A8) proves (A1)--(A2).

All bounds are uniform for $0<\lambda\le\lambda_{\max}$ satisfying the smallness condition and for $s$ in a fixed compact interval. In the source physical variables $\lambda=|J_\kappa|/\Delta$ and $s=|J_\kappa|t_{\rm phys}$, with $|J_\kappa|\le2J$. Multiply the estimates by $|J_\kappa|$, integrate the fixed momentum preparation, and use the exact no-defect case for $J_\kappa=0$. Under the joint condition in the statement, $R^{-1}+\lambda_{\max}R^{9\tau+12}\to0$. This yields the bulk limits of the two stated momentum coefficients.

The exponent $9\tau+12$ is only a sufficient coarse scale separation obtained by these deterministic estimates; no optimal exponent or infinite-volume-first theorem is claimed.
