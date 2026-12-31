# Exact critical-window score collisions and the arithmetic-dimension transition in random round-robin tournaments

Blake Stone — December 31, 2026

## Abstract

In an equally matched round-robin tournament, each unordered pair independently plays one game; the two players' scores in that game sum to one and have the same fixed marginal law. Malinovsky's latest work establishes the order of the largest distinct extreme score set for lattice score distributions and gives a nonlattice example with all scores distinct. We identify the exact critical-window law, including its constant, for every lattice score distribution, and prove a sharp all-score classification for every finite-support score distribution in terms of the rational dimension of its support differences. In the lattice extreme window, the numbers of tied pairs among the top and bottom ranks converge jointly to independent Poisson variables. For all ranks, rational dimension four gives a nondegenerate Poisson law, dimensions one through three give concentration of the diverging tie count, and dimensions at least five give no ties with high probability. These statements use finite-set conditioning to remove the mutual games of any fixed group of players, uniform local limit estimates, and factorial moments indexed by graphs of equal-score constraints. The dimension-four constant is invariant under the integer-coordinate basis chosen to encode the original real scores.

## 1. Model and statements

Let $X$ be a nondegenerate random variable supported in $[0,1]$, with the same law as $1-X$. On $n$ players label each pair $i<j$ by an independent copy $X_{ij}$ of $X$ and put $X_{ji}=1-X_{ij}$. The score of player $i$ is
\[
 S_i=\sum_{j\ne i}X_{ij}.
\]
In particular every player has the same score law, the sum of $n-1$ independent copies of $X$. Write $\mu=1/2$, $\sigma^2=\operatorname{Var}(X)>0$.

If $X$ has lattice support, let $h>0$ be its maximal span: its support is included in $b+h\mathbb Z$, with the integer differences of its support points generating $\mathbb Z$ after division by $h$. Necessarily this support is finite since $X$ is bounded. Set
\[
 a_n=(n/\log n)^{1/4},\qquad \kappa=\frac{h}{4\sigma}\sqrt{\frac32}.
\]
Rank scores in decreasing order, breaking ties in any fixed deterministic manner, and define $C_n^+(k)$ to be the number of unordered pairs among the first $k$ players having equal scores. Define $C_n^-(k)$ similarly by increasing rank order.

**Theorem 1 (extreme critical law).** For lattice $X$ as above and integer sequences $k_\pm/a_n\to c_\pm\in[0,\infty)$,
\[
 (C_n^+(k_+),C_n^-(k_-))
 \ \Longrightarrow\
 (\operatorname{Pois}(\kappa c_+^2),\operatorname{Pois}(\kappa c_-^2)),
\tag{1}
\]
with independent limits, including zero means. Consequently the exact critical probability that the largest $k$ scores are all distinct is $\exp(-\kappa c^2)$ when $k/a_n\to c<\infty$. For $k/a_n\to\infty$ that probability tends to zero. Analogous statements hold for the smallest ranks. For finite limiting thresholds, the joint probability of top and bottom distinctness tends to $\exp[-\kappa(c_+^2+c_-^2)]$.

For arbitrary finite support $D$ of $X$, define $r=\dim_{\mathbb Q}\operatorname{span}_{\mathbb Q}\{d-d':d,d'\in D\}$. Let $G$ be the additive subgroup generated over $\mathbb Z$ by these differences. It is free abelian of rank $r$ (a finitely generated torsion-free abelian group); choose a basis $g_1,\ldots,g_r$ of $G$ and one point $b\in D$. Define the integer vector $J(X)$ by the unique representation
\[
 X=b+\sum_{\ell=1}^r g_\ell J_\ell(X).
\]
The coordinates are real-valued integers and their support differences generate $\mathbb Z^r$. Put $Q=\operatorname{Cov}(J(X))$ and
\[
 \lambda_D=\frac{(4\pi)^{-r/2}}{2\sqrt{\det Q}}.
\tag{2}
\]
The matrix $Q$ is positive definite because the coordinate support has full affine dimension. A different $\mathbb Z$-basis applies a matrix in $\mathrm{GL}_r(\mathbb Z)$, with determinant $\pm1$; the covariance determinant and the constant in (2) are unchanged. Changing $b$ only translates coordinates.

Let $C_n=\sum_{1\le i<j\le n}\mathbf1_{\{S_i=S_j\}}$ be the number of tied pairs among all scores.

**Theorem 2 (arithmetic dimension).** For every nondegenerate finite-support score law,
\[
 \mathbb EC_n\sim\lambda_D n^{2-r/2}.
\tag{3}
\]
If $r\le3$, then $C_n/n^{2-r/2}\to\lambda_D$ in $L^2$. If $r=4$, then $C_n\Longrightarrow\operatorname{Pois}(\lambda_D)$, with convergence of every fixed factorial moment and ordinary moment. If $r\ge5$, then $C_n=0$ with probability tending to one. Thus the probability of no ties in the entire tournament tends respectively to zero, $\exp(-\lambda_D)$, or one in the three regimes.

The dimension-at-least-five conclusion also holds for arbitrary countably supported $X$ whose support differences span at least five rational dimensions, without any moment assumption on an integer encoding of the full support. The exact constants in (2)--(3) are asserted for finite support.

The source is Yaakov Malinovsky, *Distinct Extreme Scores in Random Round-Robin Tournaments*, arXiv:2603.06886v4, https://arxiv.org/pdf/2603.06886v4. Theorem 2.1 there proves distinctness of the top $k=o(a_n)$ (in a more general countable score model), and Theorem 4.1 proves necessity for lattice scores. Its proof expressly conditions on the mutual games of two, three or four players and applies Petrov's local expansion, then a second-moment argument. Example 4.2 uses $d$ independent games with rationally independent scoring weights and proves all-score distinctness for $d\ge5$ by a union bound. We credit all these results and the conditioning method. The new conclusions are the full limiting critical-window probability and joint Poisson law rather than order-only bounds, and the all-score dimension classification and exact constants for general finite support, rather than the source's particular example.

## 2. Conditioning on finitely many internal games

Fix a set $A$ of $v$ distinct players, where $v$ is fixed as $n$ grows. Condition on every game between two members of $A$. If $d_i=\sum_{j\in A\setminus\{i\}}X_{ij}$ is the resulting internal score, then
\[
 S_i=d_i+T_i,\quad i\in A,
\tag{4}
\]
where the $T_i$ are mutually independent sums of $n-v$ copies of $X$. Indeed the corresponding unordered external games are disjoint across the different players of $A$, even when an opponent outside $A$ is shared. The score marginal is the same regardless of the index order because $X$ and $1-X$ have the same law. The internal scores lie in $[(v-1)0,v-1]$. In the lattice case, $d_i\in(v-1)b+h\mathbb Z$ and $S_i\in(n-1)b+h\mathbb Z$, so every common target score in the full grid is admissible in each external lattice, subject to the finite sum's distribution. For the integer-coordinate model of Theorem 2, the corresponding shifts are bounded integer vectors (when the support is finite), with the same conditioning. Equality of total real scores is exactly equality of the coordinate sums because the $g_\ell$ are rationally linearly independent. The independent conditionals in (4) are the basic tool in both theorems.

We use the following standard factorial moment criterion, with a brief reminder of its justification. If integer-valued nonnegative $Z_n$ satisfy $\mathbb E(Z_n)_j\to\lambda^j$ for every nonnegative integer $j$, where $(z)_j=z(z-1)\cdots(z-j+1)$, then $Z_n$ tends in distribution to a Poisson variable of mean $\lambda$, with convergence of all fixed moments. Tightness follows from the first moment. Any subsequential limit has these moments by uniform integrability from the next higher moments, and its law is determined by them, since the Poisson distribution has a moment generating function finite in a neighborhood of zero. The same proof with mixed factorial moments gives independent Poisson limits for vectors when the limits factor into the respective powers; joint determination follows from the moment generating function of the independent Poisson vector (or by the same univariate criterion on mixed moments and all nonnegative linear projections). These are ordinary factorial moments, not factorial cumulants.

## 3. Uniform local estimates for the arithmetic score law

We include proofs of the estimates needed below. First, let $Y$ have finite support in $\mathbb Z^r$ with support differences generating $\mathbb Z^r$ and covariance $Q\succ0$. Let $p_m(z)=\mathbb P(\sum_{j=1}^mY_j=z)$. Then
\[
 \sup_{z\in\mathbb Z^r}\left|m^{r/2}p_m(z)-
 (2\pi)^{-r/2}(\det Q)^{-1/2}
 e^{-(z-m\mathbb EY)^\top Q^{-1}(z-m\mathbb EY)/(2m)}\right|\to0.
\tag{5}
\]
For a self-contained proof, write $\varphi(t)=\mathbb E e^{it\cdot Y}$ on the torus $[-\pi,\pi]^r$. The modulus is one only at points with $t\cdot(y-y')\in2\pi\mathbb Z$ for every pair of support points, hence only at the origin on the torus by the generating assumption. Outside a fixed neighborhood of zero compactness gives modulus at most $\rho<1$. Inside it, the centered characteristic function has expansion $1-t^\top Qt/2+O(|t|^3)$ and modulus bounded by $e^{-c|t|^2}$ for some $c>0$. In Fourier inversion put $t=u/\sqrt m$, use dominated convergence against $e^{-c|u|^2}$, and note the inversion phase has modulus one independently of $z$. Comparing with the Fourier transform of the Gaussian density gives (5) uniformly. It follows in particular that $\sup_z p_m(z)=O(m^{-r/2})$, and the centered normalized sums converge weakly to $N(0,Q)$ by the same characteristic expansion.

For later use, if $Y_1,\ldots,Y_m$ have this law, fixed bounded integer vectors $d_1,d_2$ satisfy
\[
 \sum_z p_m(z-d_1)p_m(z-d_2)
 \sim (4\pi m)^{-r/2}(\det Q)^{-1/2}.
\tag{6}
\]
Apply (5) to the first factor uniformly and use the second factor as a probability mass; the expectation of the centered Gaussian function under the normalized sum converges to its Gaussian integral by weak convergence. Translating by bounded shifts adds $o(1)$ on the normalized scale. The integral is $(4\pi)^{-r/2}(\det Q)^{-1/2}$, obtained by integrating the square of the $N(0,Q)$ density. Uniformity holds over bounded shifts. More generally, for any fixed $j\ge2$ and bounded shifts, a product of $j$ such masses summed over $z$ is $O(m^{-r(j-1)/2})$ by bounding all but one factor by the supremum.

For the lattice extreme law, write $p_m(s)=\mathbb P(\sum_{j=1}^m X_j=s)$ on $mb+h\mathbb Z$. For any fixed $C<\infty$ and uniformly for grid points with $|z|=|(s-m\mu)/(\sigma\sqrt m)|\le C\sqrt{\log m}$,
\[
 p_m(s)=(1+o(1))\frac{h}{\sigma\sqrt m}\phi(z),
 \qquad \phi(z)=(2\pi)^{-1/2}e^{-z^2/2}.
\tag{7}
\]
Here the little-oh is relative. To verify it directly, use the real log moment generating function $K(t)=\log\mathbb E e^{tX}$. Since the support is bounded and nondegenerate, for $s/m$ in the indicated range there is a unique small real $t$ with $K'(t)=s/m$, by $K''(0)=\sigma^2>0$. Taylor expansion gives
\[
 t=\frac{s/m-\mu}{\sigma^2}+O((s/m-\mu)^2),\qquad
 m[t(s/m)-K(t)]=z^2/2+O((1+|z|)^3/\sqrt m).
\]
Under exponential tilting by $t$, the support and maximal span are unchanged, and the variance tends uniformly to $\sigma^2$. The argument for (5) in dimension one applies uniformly to all sufficiently small $t$: the characteristic functions and their derivatives depend continuously on $t$ and the compact away-from-zero modulus gap is uniform, as is the near-zero quadratic domination. At the tilted mean $s$, the centered inversion phase is one, so the tilted mass is $(1+o(1))h/(\sigma\sqrt m)$ uniformly for these $t$; equivalently apply (5) to $(X-b)/h$ and its continuously tilted law. Undoing the tilt gives (7) since $(\log m)^{3/2}/\sqrt m\to0$.

For every desired fixed $D_0>0$, a sufficiently large fixed $C$ also gives
\[
 \mathbb P\!\left(\left|\sum_{j=1}^m X_j-m\mu\right|
       > C\sigma\sqrt{m\log m}\right)=O(m^{-D_0}).
\tag{8}
\]
For example, expand $K(t)=\mu t+\sigma^2t^2/2+O(t^3)$ and apply exponential Markov at $t=\pm C\sqrt{\log m}/(\sigma\sqrt m)$. For bounded lattice $X$ this yields exponent $-C^2\log m/2+o(1)$ on either tail. Bounded internal shifts in (4) change standardized arguments by $O(\sqrt{\log n}/n+1/\sqrt n)$ for the range $O(\sqrt{\log n})$. Accordingly (7)--(8) imply the same relative point estimates using the full standardized argument $(s-(n-1)\mu)/(\sigma\sqrt{n-1})$ uniformly over all conditionings on a fixed number of players, since the Gaussian density ratio for those changes tends uniformly to one.

## 4. Deterministic extreme thresholds

Fix $c>0$ and set $k_0=c a_n$ as a positive real number. For large $n$ choose the unique $z_n>0$ with $\overline\Phi(z_n)=k_0/n$, where $\overline\Phi$ is the standard normal upper tail. Then $z_n\to\infty$ and
\[
 z_n^2\sim\tfrac32\log n,\quad
 \phi(z_n)\sim z_n k_0/n.
\tag{9}
\]
Indeed normal integration by parts gives $\overline\Phi(z)\sim\phi(z)/z$ and $\log(n/k_0)\sim(3/4)\log n$. Round $(n-1)\mu+\sigma\sqrt{n-1}z_n$ to a nearest grid point $t_n\in(n-1)b+h\mathbb Z$ (any rounding within $h$ is equivalent). For the top threshold use $I_n^+(c)=\{s\in (n-1)b+h\mathbb Z:s\ge t_n\}$. For the bottom threshold reflect about $(n-1)\mu$ to obtain $I_n^-(c)$. The reflected set lies on the same grid because the score distribution is symmetric; indeed if $b\in D$ and $1-b\in D$, then $1-2b\in h\mathbb Z$. Opposite thresholds for any two fixed positive $c$ are disjoint for large $n$.

Let $d\ge1$ be a fixed integer, and condition on the mutual games of $v$ fixed players as in (4), including $d$ designated players from this set. Uniformly in their internal shifts $d_1,\ldots,d_d$, the probability that all $d$ designated players have a common score in $I_n^+(c)$ is
\[
 H_{n,d}(c;d_1,\ldots,d_d)=
 \sum_{s\in I_n^+(c)} \prod_{i=1}^d
     \mathbb P(T_i=s-d_i).
\]
Using (7)--(8), we obtain
\[
 H_{n,d}(c;d_1,\ldots,d_d)
 =(1+o(1)) \left(\frac h{\sigma\sqrt{n-1}}\right)^{d-1}
 \int_{z_n}^\infty\phi(z)^d\,dz.
\tag{10}
\]
Here the grid step for the standardized argument is $\Delta=h/(\sigma\sqrt{n-1})$. Truncate the sum at a fixed sufficiently large $C\sqrt{\log n}$; the omitted sum of products is at most the probability of that far tail for one designated player, hence is $O(n^{-D_0})$ for any required $D_0$ chosen in (8). The error is negligible relative to the right side of (10), whose magnitude is a fixed power of $n$ times powers of $\log n$. In the remaining range all relative errors in (7) tend uniformly to zero. Monotonicity of $\phi^d$ on the positive axis bounds the Riemann sum's endpoint and rounding errors by $O(\Delta\phi(z_n-O(\Delta))^d)$ after multiplication by $\Delta$; compared with the integral, this is $O(\Delta z_n)=o(1)$ since
\[
 \int_{z_n}^\infty \phi(z)^d\,dz\sim \frac{\phi(z_n)^d}{d z_n}
\]
by the same normal tail asymptotic, applied after rescaling by $\sqrt d$. This proves (10), including $d=1$. Reflection gives the identical estimates for a bottom threshold with its own fixed $c$.

For convenience express the important asymptotic as
\[
 n^d H_{n,d}(c;d_1,\ldots,d_d)
 \sim \frac{k_0^d}{d}
       \left(\frac{h z_n}{\sigma\sqrt n}\right)^{d-1}.
\tag{11}
\]
In particular $n H_{n,1}\sim k_0$, $n^2H_{n,2}\to 2\kappa c^2$, and $n^dH_{n,d}\to0$ for every fixed $d\ge3$: since $k_0=c(n/\log n)^{1/4}$, the exponent of $n$ in the last expression is $(2-d)/4$, while the logarithmic factor is of order $(\log n)^{(d-2)/4}$. All asymptotics hold uniformly over the finitely many possible internal scores, or more generally over their bounded lattice range. This is the extra uniform precision beyond the order bounds used in the source's sharpness proof.

## 5. Joint Poisson counts above deterministic upper and lower thresholds

Let $W_n^+(c)$ count unordered tied pairs with their common score in $I_n^+(c)$, and let $W_n^-(d)$ count such pairs in $I_n^-(d)$ for a fixed positive $d$. We prove
\[
 (W_n^+(c),W_n^-(d))\Longrightarrow
 (\operatorname{Pois}(\kappa c^2),\operatorname{Pois}(\kappa d^2))
\tag{12}
\]
with independent limits, and convergence of mixed factorial moments.

Expand $\mathbb E(W_n^+(c))_j(W_n^-(d))_\ell$ for fixed $j,\ell\ge0$. Each summand is indexed by $j$ distinct unordered upper pairs in order, and $\ell$ distinct unordered lower pairs in order. A pair appearing in both lists contributes zero, since the thresholds are disjoint. The other summands define a simple finite graph whose edges are the listed pairs, marked by upper or lower. Any connected component containing both kinds of edge has probability zero, because along every edge the scores agree and the prescribed score sets are disjoint. Otherwise each connected component of size $b\ge2$ imposes precisely that its $b$ players have a common score in the same threshold.

Condition on all mutual games among the vertices of this finite graph. By (4), the external score sums are independent across its vertices, and events for its different connected components now factor, even if their prescribed common score values coincide in the same threshold set. The conditional probability for a component of size $b$ is therefore given by (10), uniformly in the shifts. For any fixed combinatorial pattern with $v$ vertices, the number of embeddings into the $n$ labelled players is $O(n^v)$. Multiplying the component probabilities and using (11), every pattern with a component of size at least three gives a contribution tending to zero; the components of size two have bounded factors $n^2H_{n,2}$. There are only finitely many patterns for fixed $j,\ell$.

The only surviving patterns are matchings of $j+\ell$ disjoint edges, because in a simple graph a two-vertex component has one edge. There are exactly $(n)_{2(j+\ell)}/2^{j+\ell}$ ordered lists of disjoint unordered edges with the specified first $j$ upper and next $\ell$ lower labels. Each upper pair's conditional probability is $(2\kappa c^2+o(1))/n^2$ and each lower pair's is $(2\kappa d^2+o(1))/n^2$, uniformly in all internal outcomes; independence of their external sums gives the product. Averaging over the internal outcomes and taking the limit gives mixed factorial moment $(\kappa c^2)^j(\kappa d^2)^\ell$. The criterion in §2 proves (12).

## 6. Replacing deterministic thresholds by exact ranks

Let $Z_n^+(c)$ be the number of players with score in $I_n^+(c)$. By (10) with $d=1$, its mean is $(1+o(1))c a_n$. Conditioning on the mutual game of two specified players and applying the one-player relative estimate to each external score, the two-player probability of both exceeding the threshold is $(1+o(1))(c a_n/n)^2$. Thus
\[
 \operatorname{Var}(Z_n^+(c))=O(a_n)+o(a_n^2)=o(a_n^2),
 \qquad Z_n^+(c)/a_n\to c
\tag{13}
\]
in probability. Reflection proves the same assertion for $Z_n^-(c)$. This argument does not require the negative-association theorem, which is also available in the tournament literature.

Suppose $k_+/a_n\to c_+>0$, and choose $0<\varepsilon<c_+$. The thresholds for $c_+-\varepsilon$ and $c_++\varepsilon$ respectively have, with probability tending to one, fewer and more than $k_+$ players. Their score sets are nested deterministically for large $n$. On this event all players in the higher threshold belong to the top $k_+$, and all of the top $k_+$ belong to the lower threshold. The conclusion holds regardless of deterministic tie breaking, since thresholds include entire score levels. Consequently
\[
 W_n^+(c_+-\varepsilon)\ \le C_n^+(k_+)\
 \le W_n^+(c_++\varepsilon).
\tag{14}
\]
The probability that the bounding variables differ is at most their mean difference, whose limit by (12) is $\kappa[(c_++\varepsilon)^2-(c_+-\varepsilon)^2]$. This tends to zero as $\varepsilon\downarrow0$. For the lower ranks use the reflected counterpart. Jointly the two sandwich events have probability tending to one, and the union of differences is controlled by the sum of their mean differences. This proves the joint convergence in (1), using (12) for the inner bounds and then continuity of Poisson distributions in their means. If a limiting $c_\pm=0$, use just the upper comparison with any fixed $\varepsilon>0$ and its mean $\kappa\varepsilon^2$; the corresponding count tends to zero in probability and the other coordinate is unchanged. The probability of no ties follows from integer-valued convergence, testing at a half-integer. If $k/a_n\to\infty$, for every fixed $c>0$ the top $k$ includes the top $\lfloor ca_n\rfloor$ eventually. The no-tie probability has limsup at most $e^{-\kappa c^2}$ by (1); letting $c\to\infty$ gives zero. This completes Theorem 1. We do not assert convergence of all rank-count moments, only the distributional statement there; factorial moment convergence was established for the deterministic threshold counts.

An equivalent statement is the distribution law of the first collision rank: if $R_n$ is the smallest rank at which a tie is included among the largest ranks (set $R_n=n+1$ if none), then
\[
 \lim_{n\to\infty}\mathbb P(R_n/a_n>x)=e^{-\kappa x^2},
 \qquad x\ge0.
\]
This is a Rayleigh-type survival law with the explicit score-law parameter $\kappa$. The first collision ranks at the upper and lower extremes converge jointly to independent variables with this survival function.

## 7. All-score arithmetic dimension: exact probability and concentration

Use the coordinate law $Y=J(X)$ in §1. It is an integer-valued law with support differences generating $\mathbb Z^r$, so §3 applies. For two fixed players, condition on their mutual game, and use the finite bounded coordinate shifts of (4). The probability of equality of their full scores is the convolution overlap (6) with $m=n-2$. Hence
\[
 \mathbb P(S_1=S_2)\sim A_r n^{-r/2},\qquad
 A_r=(4\pi)^{-r/2}(\det Q)^{-1/2}.
\tag{15}
\]
This gives (3), since $\lambda_D=A_r/2$.

For two disjoint pairs, condition on all internal games among their four vertices. Their external score equality probabilities factor and each has the uniform asymptotic $A_r n^{-r/2}$. Thus their joint probability is $(1+o(1))A_r^2n^{-r}$. For two different pairs sharing a vertex, the three players must share the same full score; by the product supremum bound following (6), its probability is $O(n^{-r})$. Expanding $C_n^2$ gives
\[
 \operatorname{Var}(C_n)
 \le O(n^{2-r/2})+O(n^{3-r})+o(n^{4-r}).
\tag{16}
\]
Indeed the diagonal terms are bounded by the mean, there are $O(n^3)$ ordered overlapping pairs and $O(n^4)$ disjoint ones; their covariance is $o(n^{-r})$ by the relative estimate. If $r\le3$, both explicit big-oh terms are $o(n^{4-r})$, proving $L^2$ convergence of $C_n/n^{2-r/2}$ to the constant in (2). In particular $C_n>0$ with probability tending to one. If $r\ge5$, its mean tends to zero and Markov's inequality proves no ties with high probability.

For $r=4$ expand the falling factorial $(C_n)_j$, indexed by $j$ distinct unordered pairs in order. As in §5, condition on all mutual games of the finite graph of pairs. A component of size $b\ge2$ imposes one shared coordinate-sum value, and by (6) and the supremum bound its conditional probability is $O(n^{-r(b-1)/2})$. Different components are conditionally independent. The number of embeddings of a fixed pattern with component sizes $b_1,\ldots,b_s$ is at most a constant times $n^{\sum b_i}$, giving total order
\[
 O\left(n^{\sum_i[b_i-2(b_i-1)]}\right)
 =O\left(n^{\sum_i(2-b_i)}\right).
\]
All patterns with a component larger than two vanish. For disjoint pairs, the conditional probabilities factor and each is $(1+o(1))A_4n^{-2}$ uniformly, so the $(n)_{2j}/2^j$ ordered embeddings give limit $(A_4/2)^j=\lambda_D^j$. All fixed factorial moments converge and the Poisson criterion from §2 yields the stated distribution and moments. This proves all finite-support claims.

## 8. Countable high-dimensional supports

Suppose now that the score law is arbitrary countably supported and its support differences span at least five rational dimensions. Choose six support points $b_0,\ldots,b_5$ whose five differences $b_i-b_0$ are rationally linearly independent. Their total probability $\theta$ is strictly positive. For the external sum of $m=n-2$ scores of one specified player, condition on the indicators of membership in this six-point subset, and on the actual values at all positions not belonging to it. Its remaining $M$ independent entries have the conditional six-point law. Here $M$ before conditioning is binomial $(m,\theta)$. Their real sum has maximal point probability $O(M^{-5/2})$ for $M\ge1$, by encoding the subset in $\mathbb Z^5$ as the support $\{0,e_1,\ldots,e_5\}$ and applying (5). Chernoff concentration gives $M\ge \theta m/2$ with complementary probability exponentially small in $m$ (for $\theta=1$, this is automatic). Averaging the conditional concentration bound proves
\[
 \sup_{s\in\mathbb R}\mathbb P(T_i=s)=O(n^{-5/2}).
\]
For two players, condition on their mutual match and the second player's complete external sum. The first external sum is independent, so the probability of exact equality of full scores is at most this supremum regardless of the arena shift. The expected number of tied pairs is $O(n^{-1/2})$. Markov gives all-score distinctness. This proof uses no finite covariance assumption on coordinates of the full support, which may have infinite rational rank or denominators. The exact count when rational rank is below five and the support is infinite is not in general determined by rank alone; we make no such claim.

## 9. Context and attribution

Malinovsky's v4 §4 proves the precise order-only lattice threshold by a two-moment bound using the same conditional external-sum structure, and Example 4.2 gives an independent multi-game rationally independent support with no ties for at least five types. Our theorem handles the finite-support model in complete generality, obtains the critical dimension-four probability, and makes the top/bottom lattice critical window exact. The conditioning trick, ordinary and tilted local limit methods, normal tail integration and factorial moment methodology are classical. Related random-graph degree distinctness has a long history; we expressly do not claim the first critical degree theorem for Erdős--Rényi graphs. The independence-after-conditioning used here is specific to independent unordered matches and is valid for equal-strength tournaments even though their scores are negatively dependent. Exact conditional probabilities in integer-coordinate supports are essential: simply applying a one-dimensional nonlattice central limit theorem to real scores does not recover exact equality probabilities.

Primary sources:

1. Y. Malinovsky, *Distinct Extreme Scores in Random Round-Robin Tournaments*, arXiv:2603.06886v4, https://arxiv.org/pdf/2603.06886v4, Theorem 2.1, Theorem 4.1 and Example 4.2. The directly examined version contains the lattice necessity argument by a second moment on a threshold strip and the nonlattice weighted-game example. Those antecedent results and method are explicitly credited.
2. Y. Malinovsky, *Extreme score distributions in countable-outcome round-robin tournaments of equally strong players*, Methodology and Computing in Applied Probability 28 (2026), 58, https://doi.org/10.1007/s11009-026-10291-w. Related extreme score distributions, rather than pair count at the growing collision threshold.
3. Y. Malinovsky and Y. Rinott, *On tournaments and negative dependence*, Journal of Applied Probability 60 (2023), 945--954. Negative dependence antecedent; not needed for the independent-conditioning variance proof.
4. V. V. Petrov, *Sums of Independent Random Variables*, Springer, 1975, Chapter VII (local expansions); the source itself cites Chapter VII, Theorem 13. Here the moderate-deviation relative expansion needed for the factorial moments is included directly.
5. B. Bollobás, *Degree sequences of random graphs*, Discrete Mathematics 33 (1981), 1--19, https://doi.org/10.1016/0012-365X(81)90253-3, and *Vertices of given degree in a random graph*, Journal of Graph Theory 6 (1982), https://doi.org/10.1002/jgt.3190060209. Classical degree-chain and repeated-value analogues in random graphs, distinct from the present tournament model.

The theorem concerns the score values in the fixed equally matched, independently played model, not arbitrary tournament preference or score dependence models. All constants use the given single-game score law; there is no claim about changing laws with $n$, arbitrary infinite support of small rational rank, or the law of spacing between scores when they are not tied.