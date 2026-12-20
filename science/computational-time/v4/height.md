# Minimal waiting in homogeneous dependency orders

**Research draft.** Choose an allowed change from a full interval of a homogeneous cone. The random fraction of the interval below it has a universal ordering in law. A Lorentz cone minimizes this fraction and the coordinatewise order maximizes it. The proof exhibits independent multiplicative losses from one extremum to the other. This resolves a class of scheduling questions for all sample sizes and gives a partial result for the height of an entire network.

## 1. Model and results

Let $K$ be a closed pointed convex cone with nonempty interior in dimension $D\ge2$. Its interior is denoted by $\Omega$. Assume that the linear automorphisms of $K$ act transitively on $\Omega$. No self-duality is required. Write $u<v$ when $v-u\in\Omega$. Put $V(x)=|(0,x)|$ for $x\in\Omega$ and let $U$ be uniform in $(0,e)$ for any interior $e$. The distribution of
$$
 X_K=V(U)/V(e)
$$
is independent of $e$ by homogeneity. Write $L_D$ for the cone $t\ge\|z\|_2$ and $O_D$ for the nonnegative orthant. At $D=2$ these cones are equivalent. All identifications of cones below allow invertible linear maps.

**Theorem 1.** In fixed dimension one can couple the three variables so that
$$
 X_K=X_{O_D} e^{-J_1},\qquad
 X_{L_D}=X_K e^{-J_2},
$$
where $X_{O_D},J_1,J_2$ are mutually independent. Each $J_i$ is a sum of a Poisson number of positive jumps. Its intensity is strictly positive unless its two adjoining cones are equivalent. Moreover
$$
 \Pr(J_1=J_2=0)=\frac{2^{D-1}D!}{D^D}.
$$
These are identities in distribution. They do not couple all edges of the underlying orders. For a fixed Vinberg rank $r$, the minimum is achieved exactly by $L_{D-r+2}\times O_{r-2}$, omitting the zero-dimensional factor.

Define $\gamma_n(K)=\mathbb E X_K^{n-1}$ for integers $n\ge1$. These are the volume characteristics used in noncommutative probability [1]. For each $n\ge2$ both $\gamma_n$ and $\gamma_n/\gamma_{n-1}$ are minimized by $L_D$ and maximized by $O_D$. Equality is rigid. The rank-specific minimizer above applies to both. In particular for $p_K=2\gamma_2(K)$, the probability of a comparable pair, every non-Lorentz homogeneous cone obeys the gap
$$
 p_K\ge \frac{p_{L_{D-1}}}{2}\ge\frac{35}{32}p_{L_D}\qquad(D\ge3). \tag{1}
$$

**Operational consequences.** Take $n$ independent uniform sites in the same interval. A site is executable in the first batch exactly when it has no sampled predecessor. For every $n\ge2$ the Lorentz cone uniquely maximizes the expected first-batch size. It minimizes the law of the number of predecessors of a uniformly selected site and the law of the length of a greedy random chain, simultaneously at every threshold. Section 5 proves these claims.

For an entire sample, let $H_n$ be the least number of batches when every comparison requires separate batches in order. This is the cardinality of a longest chain, by layering according to the longest chain ending at each site. The same count is forced in the one-bit parity intervention task at global error below one half. In that task, the required input to each site is the parity of all predecessor output bits. Each lab can privately store its input and generate and store a fresh fair bit. All inputs of a batch must be delivered before its outputs are revealed, with one call per site. Before the first call violating the order, the simulator has never observed at least one required bit. The first violating batch therefore has probability at least one half of storing an incorrect input. Any shorter schedule must have such a batch, and the final records detect a wrong input. The converse is immediate from layering. This counts rounds with free processing in between.

**Theorem 2.** The Lorentz cone strictly minimizes every nonconstant increasing loss of $H_n$ on $\{1,\ldots,n\}$ for $2\le n\le4$, in every fixed dimension. For arbitrary $n$ it strictly minimizes $\mathbb E H_n$ whenever
$$
 (n-2)(2/3)^D+\tfrac14(n-2)(n-3)2^{1-D}<3/35 .
 \tag{2}
$$
In particular $n-2\le0.08\cdot 2^{D/2}$ suffices. It strictly minimizes every nontrivial tail for each fixed $n$ in all sufficiently high dimensions. Section 8 gives an explicit bound. Strict comparisons refer to competitors inequivalent to $L_D$.

These statements give a selection mechanism under a scheduling objective and a symmetry postulate. They do not imply that independent physical dynamics optimizes that objective. The whole-network comparison for arbitrary $n,D$ remains open in this analysis.

## 2. The distribution from triangular coordinates

Use Vinberg's triangular representation of homogeneous cones [2, §§2.1–2.2]. This is the main external structure theorem. In its upper-triangular convention every $y\in\Omega$ has a unique representation $y=TT^*$ with positive real diagonal $t_i$ for $1\le i\le r$ and unconstrained off-diagonal entries $T_{ij}$ in real spaces of dimension $n_{ij}$ for $i<j$. Set
$$
 a_i=\sum_{j<i}n_{ji},\quad b_i=\sum_{j>i}n_{ij},\quad
 d_i=1+(a_i+b_i)/2,\qquad x_i=1+a_i/2.
$$
Then $\sum_i a_i=\sum_i b_i=M=D-r$ and $\sum_i d_i=D$. With $e$ the identity, the linear cone automorphism taking $e$ to $TT^*$ has determinant $\prod t_i^{2d_i}$, by the determinant formula in [2]. Hence $V(y)=V(e)\prod t_i^{2d_i}$.

For clarity the Jacobian is elementary in these coordinates. Starting with column $r$ and working leftward, the new diagonal entry is $t_j^2$ plus terms in already processed columns. Off-diagonal entries in column $j$ are $t_jT_{ij}$ plus known terms. Thus up to a fixed coordinate factor the Jacobian is $\prod_j 2t_j^{1+a_j}$. The trace is the sum of diagonal squares and squared norms of off-diagonal variables. Integrating the latter out gives for $s\ge0$
$$
 A(s)=\int_\Omega e^{-\operatorname{tr}y} V(y)^s\,dy
 =C V(e)^s\prod_i\Gamma(x_i+s d_i)
$$
for a constant $C$ independent of $s$. By homogeneity the convolution of the cone indicator with the zero extension of $V^s$ equals $\mathbb E X_K^s$ times the zero extension of $V^{s+1}$. Taking the trace-weighted integral yields
$$
 \mathbb E X_K^s=\frac{A(0)A(s)}{A(s+1)}
 =\prod_i \frac{\Gamma(x_i+s d_i)\Gamma(x_i+d_i)}
 {\Gamma(x_i)\Gamma(x_i+(s+1)d_i)}. \tag{3}
$$
The last equality uses $A(0)^2=A(1)$. Equivalently $X_K$ has the law of $\prod B_i^{d_i}$ for independent beta variables $B_i$ with parameters $(x_i,d_i)$. Equality of all integer moments on $[0,1]$ suffices.

## 3. A pointwise kernel inequality

Put
$$
 W_K(t)=\sum_i\frac{\exp(-x_i t/d_i)}{1-\exp(-t/d_i)}
 \qquad(t>0).
$$
The log-gamma difference formula in (3) gives
$$
 -\log \mathbb E X_K^s=
 \int_0^\infty(1-e^{-st})\,\frac{1-e^{-t}}{t}W_K(t)\,dt. \tag{4}
$$
Indeed differentiating with respect to $s$ and expanding the denominator geometrically gives the usual difference of digamma series. Both sides vanish at zero. All terms of the derivative are nonnegative and integrable.

**Upper bound.** For fixed $t>0$ denote a summand of $W_K$ by $F(a,b)$ using $x=1+a/2$, $d=1+(a+b)/2$. On $a+b$ constant this is strictly convex in $a$ by the exponential. On $a=0$ it is $1/(e^{t/d}-1)$, and on $b=0$ it is $e^{-t}(1+1/(e^{t/d}-1))$. Both are strictly convex in $d>0$. In fact $1/(e^{t/d}-1)=(\coth u-1)/2$ for $u=t/(2d)$, and its second derivative in $d$ is $u(\sinh u)^{-2}(u\coth u-1)/d^2>0$.

Every $(a_i,b_i)$ lies in the triangle $a,b\ge0$, $a+b\le M$. When $M>0$, first interpolate along fixed $a+b$ and then along each axis to get
$$
 F(a,b)\le\frac{a}{M}F(M,0)+\frac{b}{M}F(0,M)
  +\left(1-\frac{a+b}{M}\right)F(0,0).
$$
Equality requires one of the three vertices. Summing shows
$$
 W_K(t)\le B_M(t):=F(M,0)+F(0,M)+(D-M-2)F(0,0). \tag{5}
$$
Equality requires all nonzero off-diagonal dimensions to lie on a single pair of indices. Conversely that pattern gives a product of $r-2$ rays with a rank-two cone. In the two-index block the conditions are $u,v>0$ and $uv>\|z\|^2$ by the triangular parametrization. This is a Lorentz cone of dimension $M+2$. When $M=0$ the cone is the orthant and $B_0=W_{O_D}$.

The function $B_M$ is strictly convex in real $M\ge0$. It increases there because its derivative at zero is positive. Writing $q=t/2$, direct differentiation gives the sign of
$$
 t\frac{1+e^{-t}}{2(1-e^{-t})}-1=q\coth q-1>0 .
$$
Indeed $F(0,0)=1/(e^t-1)$ is the positive factor removed. Since $D\ge2$ a triangular model has $r\ge2$, so $M\le D-2$. This proves the strict Lorentz upper bound. For a non-Lorentz cone the next possible bound is $B_{D-3}$. The last increment $B_{D-2}-B_{D-3}$ dominates $B_1-B_0$ by convexity, and the latter is independent of $D$. Apply (4) at $s=1$. In dimension three, (3) gives $p_{L_3}=8/35$, while $p_{O_3}=1/4$. Their ratio is $35/32$. This proves (1).

**Lower bound.** The $i$th summand equals
$$
 d_i\frac{\exp[-t(x_i-1/2)/d_i]}{2d_i\sinh(t/(2d_i))}.
$$
Since $d_i\ge1$, the denominator is at most $2\sinh(t/2)$, strictly less when $d_i>1$. Also $\sum_i(x_i-1/2)=D/2$. Jensen's inequality for the exponential with weights $d_i/D$ now gives $W_K(t)\ge D/(e^t-1)=W_{O_D}(t)$, strictly outside the orthant.

## 4. Independent losses

For any two kernels ordered above, denote their nonnegative difference by $\Delta W$. Each kernel has expansion $D/t-D/2+O_K(t)$ at zero, since the $i$th summand expands as
$$
 \frac{d_i}{t}+\frac12-x_i+O_K(t).
$$
The tails are exponentially decreasing. Consequently
$$
 d\Lambda(t)=\frac{1-e^{-t}}{t}\Delta W(t)\,dt
$$
is a finite measure. Draw a Poisson number of jumps of mean $\Lambda((0,\infty))$ and use the normalized measure as the independent jump law, taking no jumps for the zero measure. The sum $J$ has Laplace transform $\exp(-\int(1-e^{-st})d\Lambda(t))$ by the Poisson generating function. Equation (4) now gives the desired independent multiplicative factor $e^{-J}$. Use this successively between adjoining kernels, starting at the orthant. Strictness implies a positive probability of strict loss.

For the two extreme cones the probability of no loss is the limit of the ratio of moments as $s\to\infty$, by dominated convergence applied to the two independent factors. In (3) the orthant moment is $(1+s)^{-D}$. On the Lorentz cone $d_1=d_2=D/2$, $x_1=1$ and $x_2=D/2$. Applying $\Gamma(z+a)/\Gamma(z+b)\sim z^{a-b}$ gives precisely $2^{D-1}D!/D^D$. This proves Theorem 1. For $D=4$ one can thus make the Lorentz and orthant fractions coincide with probability $3/4$ in this coupling.

Finally for $n\ge2$, from (4),
$$
 -\log(\gamma_n/\gamma_{n-1})
 =\int_0^\infty e^{-(n-2)t}\frac{(1-e^{-t})^2}{t}W_K(t)\,dt.
$$
All the bounds on the kernels transfer with reversed direction. In particular
$$
 \frac{\gamma_n(K)}{\gamma_{n-1}(K)}
 \le ((n-1)/n)^D,\qquad
 \gamma_n(K)\le n^{-D}. \tag{6}
$$
The lower bounds at the Lorentz cone and their rank-specific versions follow identically. This strengthens a bound on products of the characteristics.

## 5. Which tasks improve for every sample size?

**Number of prerequisites.** Conditional on the tagged site, its number of predecessors has law $\operatorname{Bin}(n-1,X_K)$. Use the same uniform random variables to generate the Bernoulli trials in the coupling of Theorem 1. The Lorentz cone minimizes this count in stochastic order. Each positive threshold through $n-1$ is strict against every non-Lorentz cone because binomial tails are strictly increasing in the parameter on $(0,1)$. Thus the expected number of sites executable immediately, $n\,\mathbb E(1-X_K)^{n-1}$, is uniquely largest there.

**A random path.** Pick a uniformly random site. Pick one of its strict predecessors uniformly, then one of that site's predecessors, and continue until no further choice is possible. The starting sample is drawn only once. Conditional on the chosen site and the count, its predecessors are independent uniform observations in a smaller window. Transitivity ensures that none of the discarded sites can subsequently be selected. By homogeneity the law recurses from the new count. The count process starts at $n$ and evolves by
$$
 m\mapsto\operatorname{Bin}(m-1,X_K)
$$
with independent new fractions at each positive step. Its hitting time of zero is the number of sites on the path. Couple all steps by common uniform trials and independently repeated copies of Theorem 1. Since the transition is increasing in both arguments, the Lorentz path length is stochastically smallest, and the orthant path length is stochastically largest. This is a greedy path in the full transitive order. It can skip intervening sites.

These paths are the chain records studied by Gnedin [3] in a uniform permutation of the observations. To see their time scale, use an infinite independent sequence. Start with its first site, then take the first subsequent predecessor at each step. The first $n$ observations give the same finite path law as above. By homogeneity the cumulative volume remaining after $j$ selections is $U_j=\prod_{i=1}^j X_i$ for independent copies of $X_K$. The waiting count for the next record given the past has the geometric law with success probability $U_j$. Its probability of being below $e^{-\eta j}/U_j$ or above $e^{\eta j}/U_j$ is summable for any fixed $\eta>0$ by the union bound and the geometric tail, respectively. By (3) the mean $\mu_K=\mathbb E[-\log X_K]$ is finite and positive. The strong law gives $-\log U_j/j\to\mu_K$. Thus the logarithm of the waiting count divided by $j$ tends almost surely to $\mu_K$. The logarithm of the sum of the waiting counts has the same limit after division by $j$, by bounding with their maximum and $j$ times that maximum. Inverting yields path length divided by $\log n$ tending to $1/\mu_K$. The Lorentz geometry has strictly the smallest such constant.

**Limit of the coupling.** These one-site and one-path arguments do not couple the entire finite dependency graphs by inclusion. Different sites use overlapping predecessor sets. In fact if a coupling of all edges by inclusion existed for all $n$, the inequality for all increasing graph statistics would follow immediately. We make no such assumption.

## 6. The full schedule for two and three sites

Write $u_j=\prod_{h=1}^j\gamma_h$, $u_0=1$. A specified strict ordering of $j$ sites has probability $u_j$, by conditioning on the greatest site and applying homogeneity inductively. Hence the probability $P_j$ of any chain on all $j$ sites equals $j!u_j$. In particular $p=P_2=2\gamma_2$.

For $n=2$ the result follows from (1). For $n=3$ the uppermost tail is $P_3$, uniquely minimized on the Lorentz cone. Inclusion-exclusion for at least one comparison gives
$$
 \Pr(H_3\ge2)=3p-6\gamma_3=3p(1-\gamma_3/\gamma_2). \tag{7}
$$
Indeed there are six oriented two-edge stars with a common top or bottom, each of probability $\gamma_3$. The terms in which the two comparisons form a strict directed path cancel the triple-intersection term by transitivity.

For reference the pair probabilities and characteristics satisfy
$$
 p_{L_D}=\frac{\Gamma(D)\Gamma(1+D/2)}{\Gamma(3D/2)},\qquad
 \gamma_n(L_D)=
 \frac{\Gamma(D)\Gamma((n-1)D/2+1)}
 {n\,\Gamma((n+1)D/2)}. \tag{8}
$$
Here (8) is (3) specialized to two indices. From dimension four onward the ratio $p_K/p_{L_D}$ for a non-Lorentz cone is at least $8/7$ by the same increasing-increment proof as (1), since $p_{L_3}/(2p_{L_4})=8/7$. For $D\ge6$, $(8/7)(1-(2/3)^D)>1$ and (6) proves the claim. For $3\le D\le5$ the required inequality
$$
 \frac{p_{L_{D-1}}}{2p_{L_D}}\big(1-(2/3)^D\big)>
 1-\gamma_3(L_D)/\gamma_2(L_D)
$$
follows by (8). The respective left sides exceed $0.769,0.916,1.018$, while the right sides are less than $0.709,0.810,0.876$. Thus every nonconstant increasing loss on the possible heights is strictly minimized.

## 7. The four-site comparison

The uppermost tail is again $P_4$. For the next tail one has
$$
 \Pr(H_4\ge3)=24u_3-36\gamma_3\gamma_4
 =24u_3(1-3\gamma_4/(2\gamma_2)). \tag{9}
$$
To prove this, count sites having both a predecessor and successor. At a fixed site let $X,Y$ be the fractions below and above it. The conditional probability is $6XY-3X^2Y-3XY^2$. Here $\mathbb E XY=u_3$ and $\mathbb E X^2Y=\mathbb E XY^2=\gamma_3\gamma_4$. The latter probability counts a specified pair below the common site, and a fourth site above it, so one can condition on that fourth site and use homogeneity. There are at most two such middle sites. Having two requires either a full chain, of probability $24u_4$, or an incomparable middle pair with common bottom and top, of probability $12(1-p)\gamma_3\gamma_4$. Indeed the probability of two prescribed intermediate points inside a specified ordered pair is $\gamma_3\gamma_4$ by conditioning first on the top and then on the bottom. Reflection through the interval midpoint exchanges upper and lower fractions. Subtracting the probability of two middle sites from their expected count gives (9).

By (6), $\gamma_4/\gamma_2\le2^{-D}$. Both factors $\gamma_2,\gamma_3$ in $u_3$ exceed their Lorentz counterparts by at least the factor $8/7$ for $D\ge4$, since $\gamma_3/\gamma_2$ is minimized there. Consequently $(8/7)^2(1-3\cdot2^{-D}/2)>1$ suffices. In dimension three only the orthant competes, and (8) and $\gamma_j(O_3)=j^{-3}$ verify (9) directly.

The remaining comparison requires more information than chain probabilities. For independent $a,b,c,d$ define
$$
 R=\Pr(a<b,\ c<b,\ c<d),\qquad
 Q=\Pr(a<b,\ c<b,\ a<d,\ c<d).
$$
Then $0\le Q\le R$ and
$$
 \Pr(H_4\ge2)=6p-24\gamma_3-3p^2+8\gamma_4+24R-6Q. \tag{10}
$$
Use inclusion-exclusion over the twelve directed comparisons. Inconsistent graphs contribute zero. For each possible transitive closure, summing over its edge subsets giving that closure cancels unless every edge is a cover. Indeed every covering relation is mandatory and every other edge is optional. The surviving graphs have only two levels. Two-edge terms are stars or disjoint pairs. Three-edge terms are oriented stars and alternating paths. A four-edge term must be a complete two-by-two relation. Counting gives (10).

For $D\ge7$, the right side is at least $6p(1-2(2/3)^D-2^{-D})$ by (6). Multiplication of the last parenthesis by $8/7$ exceeds one from $D=7$ onward. Thus even the union bound $6p_{L_D}$ for the Lorentz cone is smaller.

**Low-dimensional check.** A direct upper bound for $R$ on Lorentz cones resolves the remaining cases. In $L_D$ use the unit endpoint $e=(1,0)$, and $q(t,z)=t^2-\|z\|^2$. The fraction below $v$ is $q(v)^{D/2}$ by a determinant-one boost and scaling. Integrating out two of the four sites gives
$$
 R=\int_{w<v} q(v)^{D/2}q(e-w)^{D/2}\,d\mu(w)d\mu(v)
  =\gamma_3\,\mathbb E q(e-w)^{D/2},
$$
where in the last expression $v$ has the uniform window law tilted by $q(v)^D$ and $w$ is uniform in $(0,v)$. Let $A,B$ be $v_0\pm\|\mathbf v\|$ in decreasing order, and $C,F$ the corresponding coordinates of an independent uniform point of the full window. Map that point to $w$ by the scaled boost taking $e$ to $v$. Then
$$
 Z=q(e-w)=1-\tfrac12[(A+B)(C+F)+(A-B)(C-F)\xi]+ABCF,
$$
where $\xi$ is a coordinate of a uniform spatial unit vector, independent of these coordinates. For $(A,B)$ the density is proportional to $(A-B)^{D-2}(AB)^m$ on $0<B<A<1$ with $m=D$. For $(C,F)$ use $m=0$. This follows from polar integration. A monomial $A^iB^j$ has expectation $J_m(i,j)/J_m(0,0)$ where
$$
 J_m(i,j)=\frac{(D-2)!(m+j)!}
 {(2m+i+j+D)(m+j+D-1)!}.
$$
Odd moments of $\xi$ vanish and its $2h$th moment is $\prod_{i=1}^{h}(2i-1)/(D+2i-3)$ by spherical integration. Hence
$$
 R\le\gamma_3 \sqrt{\mathbb E Z^{\lfloor D/2\rfloor}\mathbb E Z^{\lceil D/2\rceil}} .
$$
The pairs of moments for $D=3,4,5,6$ are respectively
$$
 (79/220,18383/112112),\quad (953/6720,953/6720),
$$
$$
 (5435/42636,499095/8754592),\quad
 (22193/448448,22193/448448).
$$
Using these bounds in (10) and discarding $-6Q$ gives upper bounds $0.721,0.398,0.198,0.091$ respectively. For $D=5,6$ the lower bound $6p_K(1-2(2/3)^D-2^{-D})$ with $p_K\ge p_{L_{D-1}}/2$ exceeds $0.211,0.103$ respectively. For $D=3,4$ the orthant values follow from (10) using $R=(5/24)^D,Q=(1/6)^D$ by counting linear extensions in each coordinate. They exceed $0.737,0.478$ respectively. In $D=4$ the sole remaining possibility is $L_3$ times one ray, since the rank-three triangular model has just one off-diagonal dimension. Its lower bound from (10) omitting $24R-6Q$ exceeds $0.407$, using $\gamma_j=\gamma_j(L_3)/j$. This proves all four-site comparisons.

## 8. Larger networks

**An expectation bound.** Let $m$ be the observed number of comparable unordered pairs and $T$ the number of comparable triples. In the comparability graph $T$ counts triangles. When $m>0$ fix any one edge. Each triangle contains two other edges determining it, so $T\le\binom{m-1}{2}$. Thus
$$
 \mathbf 1_{\{m>0\}}\ge m-\binom{m}{2}+T.
$$
Taking expectations as in the three-point calculation gives
$$
 \Pr(H_n\ge2)\ge \binom n2 p-6\binom n3\gamma_3-3\binom n4 p^2.
$$
Indeed each triple contributes six two-edge stars and the probability of the triple chain to the second factorial term, and the latter cancels with $\mathbb E T$. Disjoint edges contribute $3\binom n4p^2$. Applying (6), the bound is at least
$$
 \binom n2 p\big(1-(n-2)(2/3)^D-(n-2)(n-3)2^{1-D}/4\big).
$$
On any order, $H_n-1\le m$. In particular $\mathbb E_{L_D}(H_n-1)\le\binom n2 p_{L_D}$. With (1), condition (2) suffices for the strict comparison. The simple exponential range follows since $0.08(2\sqrt2/3)^D+0.08^2/2<3/35$.

**All tails at sufficiently high dimension.** Fix a threshold $2\le k\le n$ and let $A_S$ be the event that the sites in a specified $k$-subset $S$ form a chain. Put $b_k=\max\{k/(k+1),(k!)^{-1/k}\}$. If $S,T$ share $j=k-l$ sites, $l\ge1$, then
$$
 \frac{\Pr(A_S\cap A_T)}{P_k}
 \le \frac{k!}{j!}b_k^{Dl}. \tag{11}
$$
If $j=0$ the ratio is $P_k\le(k!)^{1-D}\le k! b_k^{Dk}$ by independence and (6). Assume $j\ge1$. Fix two particular total orderings agreeing on the shared sites. Let $a_i,b_i$ be the respective counts of private sites in the $j+1$ gaps, including the endpoint gaps. Each list sums to $l$. The probability of this specified joint event is
$$
 u_{k+l}\prod_{i=1}^{j+1}\frac{u_{a_i}u_{b_i}}{u_{a_i+b_i}} .
$$
Indeed take the probability $u_{k+l}$ for a fixed merged total order. Given the shared sites, the private sites are required to occupy the same gaps in both problems. In each gap the probability for separate specified orders instead of the merged one changes by the displayed ratio, independent of gap shape by homogeneity.

Divide by $u_k$ and list the $l$ added sites gap by gap. The $h$th added site, at local rank $m$ in gap $i$, contributes
$$
 \gamma_{k+h}\frac{\gamma_m}{\gamma_{a_i+m}}
 \le \left(\frac{a_i+m}{m(k+h)}\right)^D
 \le \left(\frac{k}{k+1}\right)^D .
$$
Use (6) and $a_i+m\le l+h\le k+h$. For the final inequality note that $(a_i+m)/m\le a_i+1\le l+1\le k$. For positive overlap the number of compatible pairs of total orders is $(k!)^2/j!$, which gives the stated prefactor.

There are $\binom{k}{l}\binom{n-k}{l}$ choices for the second subset given the first. The two-term inclusion-exclusion bound, summing unordered pairs of subsets, gives
$$
 \Pr_K(H_n\ge k)\ge \binom nk P_k(K)
 \left[1-\frac12\left(\exp(nk^2 b_k^D)-1\right)\right].
$$
Here $\binom{k}{l}\binom{n-k}{l}k!/(k-l)!\le(nk^2)^l/l!$. The Lorentz upper bound from the union bound is $\binom nk P_k(L_D)$. Since $P_k(K)/P_k(L_D)\ge35/32$ for a non-Lorentz cone by (1) and the characteristic bounds, the Lorentz upper bound is strictly smaller whenever $nk^2 b_k^D<\log(41/35)$. The latter holds for every $2\le k\le n$ if $D$ is sufficiently large relative to fixed $n$.

## 9. Status and prospective conjecture

**Finite height conjecture.** Among all homogeneous cone orders at fixed dimension, every threshold probability $\Pr(H_n\ge k)$, $2\le k\le n$, is minimized by the Lorentz cone for every finite sample size. A stronger version asks for strictness outside linear equivalents. Theorem 2 and the full-chain case give partial evidence. The harder range includes many sites and moderate dimension. No comparison of all higher-order overlaps or general proof is claimed.

The homogeneity assumption is essential to the calculations. Even the pair claim for a single arbitrary window fails for general cones. In a three-dimensional cone over a square the centered pair fraction is $9/40$, below the Lorentz value $8/35$. Moreover the ordered one-site fractions and record chains have different meanings from the number of sequential batches for a whole network.

The file height_check.py checks triangular parameters, gamma identities, exact small-dimensional integrals, the four-site count and the bounds. This note uses standard triangular representation and gamma identities. The ordering of their kernels, the independent-loss representation and the scheduling comparisons are proposed for scrutiny. Publication priority has not been established.

[1] L. Oussi and J. Wysoczański, [Noncommutative analogues of the Law of Small Numbers for random variables indexed by elements of positive symmetric cones](https://alea.math.cnrs.fr/articles/v18/18-03.pdf), ALEA 18 (2021), Theorem 1.1 and the last list of problems. This is the normalization of the volume characteristics.

[2] G. Garrigós and C. Nana, [Hilbert-type inequalities in homogeneous cones](https://webs.um.es/gustavo.garrigos/papers/GarrigosNana_HilbertIntegrals_revised_october2020.pdf), §§2.1–2.3. See especially their account of Vinberg's representation, equation (2.1), the parameters (2.2)–(2.3) and the determinant formula after (2.4).

[3] A. V. Gnedin, [The Chain Records](https://doi.org/10.1214/EJP.v12-410), Electronic Journal of Probability 12 (2007), especially §8 on self-similar orders. The random path process is an instance of this construction. Its cross-geometry comparison is the issue addressed here.
