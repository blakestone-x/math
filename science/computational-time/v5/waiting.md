# The large-dimensional speed of an arbitrary convex cone order

**Candidate theorem.** A single cap volume predicts the asymptotic length of the longest chain, to relative error of sharp order $1/(D^2\log^2 D)$ uniformly over all proper cones and endpoints in high dimension. For homogeneous cones the error is small enough to distinguish even the closest alternatives to the Lorentz cone and the coordinatewise order. The proof uses a constrained family of chains in independent Poisson slabs. Sharp Young convolution bounds control collisions of chains after a split.

## 1. Result and scope

Let $K\subset\mathbb R^D$ be a closed, convex, pointed cone with interior. Write $x<y$ when $y-x\in\operatorname{int}K$. Fix $v>0$ and normalize Lebesgue measure so $|(0,v)|=1$. For $n$ independent uniform points of $(0,v)$ let $H_n$ be their largest chain cardinality. This is exactly the minimum number of batches if every predecessor must finish first. Define
$$
 C=\min_{\ell(v)=1,\ \ell\in\operatorname{int}K^*}
       |\{x\in K:\ell(x)\le1\}|,\qquad a=C\frac{D!}{D^D}.
$$
Here $K^*$ consists of the linear functionals nonnegative on $K$. Let $\mathrm e$ denote Euler's number.

**Theorem 1.** For each fixed $D,K,v$, $H_n/n^{1/D}$ converges in probability and mean to a positive deterministic constant $c$. There are absolute constants $A>B>0$ and $D_0$ such that whenever $D\ge D_0$,
$$
 \exp\left(-\frac{A}{D^2\log^2 D}\right)\le\frac{c}{\mathrm e\,a^{1/D}}\le\exp\left(-\frac{B}{D^2\log^2 D}\right).   \tag{1}
$$
The weaker bound $c\le\mathrm e\,a^{1/D}$ holds in every dimension. The estimate takes the large-sample limit first. No practical size of $D_0$ is claimed.

**Theorem 2.** For all sufficiently large $D$, among proper homogeneous cones of dimension $D$, the Lorentz cone $L_D$ uniquely minimizes $c$, and the orthant $O_D$ uniquely maximizes it, up to invertible linear maps. Homogeneity means transitivity on the interior under linear cone automorphisms. In particular
$$
 \begin{aligned}
 \mathrm e-c(O_D)&=\Theta(1/(D^2\log^2 D)),\\
 c(L_D)&=2\exp\left\{\frac{\log(\pi D/2)}{2D}+\frac1{12D^2}-\Theta(1/(D^2\log^2 D))\right\}.
 \end{aligned}                                              \tag{2}
$$
In particular $c(L_D)>c(L_{D+1})$ eventually. The drop of $\log(\pi D/2)/(2D)$ over one dimension is asymptotic to $(\log D)/(2D^2)$, which dominates the absolute correction in (2).

For every such fixed dimension and fixed inequivalent competitor the expectation comparison is strict for all sufficiently large samples. For any constant strictly between their limiting speeds the two probabilities of exceeding that constant times $n^{1/D}$ tend to zero and one respectively. These comparisons concern the bulk height. They do not by themselves give the Stone conjecture at every deadline.

Longest-chain limit theorems in this setting have a substantial history [1,2]. The limit $\mathrm e$ for the orthant is classical. The targets here are the uniform remainder, the dependence on cap volume, and the resulting comparison. A prior draft, height.md, gives different finite inequalities via volumes of chains. Only the last section uses the structure theory of homogeneous cones.

## 2. Normalization and a first moment bound

The admissible functionals with $\ell(v)=1$ have compact closure in $K^*$ because $v$ is interior. The integral
$$
       \int_K \exp(-D\ell(x))\,dx
         =|\{x\in K:\ell(x)\le1\}|D!/D^D
$$
diverges at the boundary of that slice. Indeed there is a nonzero ray annihilated by a boundary functional, and infinitely many disjoint translates of a small interior ball along this ray. Fatou's lemma gives divergence on approach. The minimum exists in the interior. Fix a minimizing $\ell$. Differentiating the integral along functionals vanishing on $v$ shows that the probability density
$$
 p(x)=a^{-1}\exp(-D\ell(x))\mathbf1_K(x)
$$
has mean proportional to $v$. Its level $s=\ell(x)$ has gamma law of shape $D$ and rate $D$ by slicing the cone, hence mean one. Its mean vector is therefore $v$, and given $s$ the conditional mean is $sv$ by scaling. The section at level one has centroid $v$.

Use $\preceq$ for the closed cone order. Every $x\in K$ satisfies
$$
                         x\preceq D\ell(x)v.                 \tag{3}
$$
In fact for any nonnegative functional on the unit section, let its maximum be $M$. The fraction with value at least $tM$ is at least $(1-t)^{D-1}$ by homothety toward a maximizer. Integrating gives mean at least $M/D$. Apply separation to get (3).

Consider a Poisson process of intensity $\lambda$ relative to the normalized volume. For $k$-chains above zero ending at level at most $T$, integration in successive increments and an exponential bound give expected count at most
$$
    \exp(kD)\left(\lambda \int_K e^{-(kD/T)\ell(x)}dx\right)^k
    =\left(\frac{\mathrm e(\lambda a)^{1/D}T}{k}\right)^{Dk}.
                                                                \tag{4}
$$
The count includes every chain in $(0,Tv)$. Ordered tuples use product intensity because Poisson factorial moments are powers of the mean. For any finite region this follows by conditioning on its point count, and all relevant tuples fit in a bounded cap.

For completeness, the limit follows from the subadditive ergodic theorem applied at intensity one to the negatives of heights on $(iv,jv)$ for integer $i<j$. Concatenation gives subadditivity with that sign, the Poisson process is stationary and ergodic under translation by $v$ (bounded observations eventually become independent), and (4) bounds expected height linearly. The limit is positive by concatenating nonempty unit intervals. Nested intervals cover noninteger $T$. Rescaling coordinates gives the limit $\lambda^{1/D}c$ per unit $T$ at general intensity. In a unit interval, couple the sample with independent Poisson counts of means $(1\pm\epsilon)n$ using prefixes of one independent sequence. Monotonicity, concentration of the counts and then $\epsilon\downarrow0$ give convergence in probability for fixed sample size. Formula (4) at $T=1,\lambda=n$ still bounds the binomial sample, since falling factorials are at most $n^k$. It gives uniform integrability and the preliminary upper bound $c\le\mathrm e\,a^{1/D}$.

### Counting distinct endpoints forces a strict deficit

Set $\lambda_0=\mathrm e^{-D}/a$ and work at this intensity. For $m=\lceil D\log^2 D\rceil$, count each Poisson point above zero once if it ends a chain of $m$ points starting above zero. Its mean counting density $Q_m(x)$ satisfies
$$
 Q_m(x)\le\min\{\lambda_0,\ e^{D(\ell(x)-m)}p_m(x)\},
$$
where $p_j$ is the density of a sum of $j$ independent increments of density $p$. Indeed the second bound counts every chain, as follows by multiplying the increment densities. The first counts every endpoint regardless of reachability. Equivalently $Q_m(x)$ is $\lambda_0$ times the probability of finding a chain of $m-1$ intermediate Poisson points strictly between zero and $x$. This insertion formula follows by conditioning on the point count in any bounded cap. Selecting one ordered tuple of $r$ distinct endpoints from a Poisson process leaves product intensity at these endpoints and an independent Poisson process for the rest under expectation. To see it directly, the factor $(n)_r$ in the count of choices turns the Poisson weight for $n$ into the weight for $n-r$ times the mean to power $r$.

The discounted integral $J=\int e^{-D(\ell(x)-m)} Q_m(x)dx$ is at most one by the second bound. In fact $J\le1-\eta$ for some absolute $\eta>0$ and all large $D$. Under $p_m$ the level is gamma $(mD,D)$, with probability bounded away from zero of exceeding $u=m+2\log D$, by the ordinary central limit theorem for a sum of $mD$ independent exponentials. Its mean is $m$ and standard deviation is $\sqrt{m/D}\sim\log D$. On this region the first bound gives a discounted contribution at most
$$
 e^{D(m-1)}\Pr\{\operatorname{Gamma}(D,D)>u\}
 \le \exp\{D(\log u-2\log D)\}=o(1),
$$
by the exponential moment bound for a gamma variable.

If height in $(0,Tv)$ is at least $rm$, mark the endpoints at every $m$th step. For any fixed strictly ordered list of these $r$ points, existence of the needed intervening chains between consecutive marked endpoints (starting at zero) is independent across gaps since their open intervals are disjoint. The marked points themselves cannot be used as intermediate points. The insertion formula thus bounds the probability by the integral of the product of $Q_m$ on the successive displacements, over total level at most $T$. This is at most
$$
                       e^{D(T-rm)}(1-\eta)^r .
$$
Taking $r/T$ tending to any number strictly above $1/(m-\log(1-\eta)/D)$ makes this bound vanish. Hence
$$
 \lambda_0^{1/D} c\le\frac{m}{m-\log(1-\eta)/D}.
$$
This proves the right side of (1). The endpoint discount argument also gives a strict deficit in any fixed dimension by taking, for example, $m=2$ and observing that the all-chain density then exceeds the endpoint density bound on an open set of sufficiently large intervals.

## 3. An exponential bound for rejoining a chain

With the notation just defined, the following inequality is central:
$$
      \int p_j(x)^2\,dx\ \le\ \lambda_0\rho^D,\qquad
      \rho=\frac{3\sqrt3\,\mathrm e}{16}<0.884,\qquad j\ge2. \tag{5}
$$
The $L^2$ norm is nonincreasing under convolution with a probability density. Use sharp Young convolution [3] for $p*p$ with exponents $4/3,4/3,2$. The dimension-one constant is $B_{4/3}^2$ where $B_r^2=r^{1/r}/(r')^{1/r'}$ and $r'=r/(r-1)$. Thus
$$
 \|p*p\|_2^2\le B_{4/3}^{4D}\|p\|_{4/3}^4
 =a^{-1}\left(\frac{(4/3)^{3/2}}{2}\,(4/3)^{-3}\right)^D.
$$
Here $\int p^r=a^{1-r}r^{-D}$. The constant is unchanged by a constant rescaling of Lebesgue measure. This proves (5). We also need decay for large $j$. Iterating sharp Young with input exponent $r=2j/(2j-1)$ and successive output exponents $2j/(2j-i)$ after $i$ factors makes all intermediate constants cancel. Thus
$$
 \frac{\|p_j\|_2^2}{\lambda_0}
 \le\left(\mathrm e B_r^{2j}r^{-(2j-1)}\right)^D
 =\left(\frac{\mathrm e}{\sqrt{2j}\,r^{(2j-1)/2}}\right)^D . \tag{5a}
$$
The unnormalized squared norm at $j=1$ is $\lambda_0(\mathrm e/2)^D$, exponentially too large. Common uninterrupted segments must be treated separately.

## 4. A narrow strip of paths with polynomial probability

Fix $\delta=1/100$ and put $R=(\log D)/16$. We now work with large $D$. Let $S_j$ denote the sum of the first $j$ independent gamma $(D,D)$ levels. For every fixed $b>0$ we can choose the same integers $k=k(D)\asymp D\log^3 D$ and an absolute $C_0$ independent of $b$, so that for all sufficiently large $D$ the event
$$
 \mathcal B=\left\{
 \begin{array}{ll}
 b\log D/D\le S_j-j\le R & (1\le j<k),\\
 0<S_k-k<1/D&
 \end{array}\right.                                         \tag{6}
$$
has probability at least $D^{-C_0}$, even with the additional requirements
$$
 |S_{i+l}-S_i-l|\le\delta
 \quad(0\le i<i+l\le k,\ l\le\sqrt D,\ S_0=0).               \tag{6a}
$$
The threshold in $D$ can depend on the fixed $b$.

Here are details for this small-deviation bound. Put $w=R/16$, $m=\lfloor w^2 D/1000\rfloor$, $r=\lfloor\log D\rfloor$, $k=mr+2$. Use $r$ independent blocks of $m$ levels as the middle $k-2$ increments. In each block, conditional on its total $t$, the partial sums divided by $t$ are independent of $t$ as a vector, by the gamma change to proportions. Whenever $|t-m|\le2w$, with conditional probability at least $1/2$ all partial sums deviate from their linear interpolant $jt/m$ by at most $w$. Indeed Kolmogorov's maximal inequality before conditioning bounds the probability that some centered partial sum exceeds $w/4$ in absolute value by $16m/(Dw^2)$. On the complementary event, deviations from the interpolant are at most $w/2$ and the total is at least $m-w/4$. Therefore with probability at least $1/2$ the normalized deviations are at most $w/[2(m-w/4)]$. Independence from the total proves the assertion for all the specified $t$.

The density of the block total, gamma $(mD,D)$, is bounded below by an absolute positive constant divided by $w$ on $[m-2w,m+2w]$ for large $D$. Indeed its value at the mean is asymptotic to $(2\pi w^2/1000)^{-1/2}$ by Stirling, and the log density ratio at offset $z$ equals $(mD-1)\log(1+z/m)-Dz$, bounded uniformly for $|z|\le2w$. Require the cumulative centered levels at each block endpoint to be in $[-w/2,w/2]$, and at the last to be in $[1/(4D),1/(2D)]$. Given any permitted previous endpoint, the interval of block totals achieving the next one lies in the stated density region. The interpolant bound shows that all centered levels then stay in $[-2w,2w]$. The joint probability is at least $c_0^r/(Dw)$ for an absolute $c_0>0$.

Any such sequence of middle increments can be cyclically shifted to begin after the minimum centered partial sum. All centered partial sums then lie in $[0,4w+1/(2D)]$. The probability of this latter property with the same final range is at least $c_0^r/(Dwmr)$ by invariance under cyclic shifts and a union bound. Independently prescribe the first centered increment in $[b\log D/D,(b\log D+1/8)/D]$ and the last in $[-b\log D/D,(-b\log D+1/8)/D]$. Each has probability at least $c_1/\sqrt D$ by the same density calculation, with $c_1$ absolute since $b\log D=o(\sqrt D)$. These events imply (6) and give a polynomial lower bound. The extra requirement (6a) removes superpolynomially little probability. Every length-$l$ block total has gamma $(lD,D)$ distribution. Its moment generating function gives a two-sided probability at most $2\exp(-D\delta^2/(4l))$ of an absolute deviation greater than $\delta$, by optimizing the exponential bound and using $0<\delta/l\le1/100$. Take a union bound over fewer than $k^2$ blocks. In what follows $\mathcal B$ includes (6a).

## 5. Restricted second moment

Choose $b=2C_0+40$, $\tau=b\log D/k$, and intensity $\lambda=\lambda_0 e^\tau$. Set $T=k+1/D$. Let $Z$ count all $k$-chains above zero in the slab $0<\ell(x)\le T$ whose successive levels satisfy (6) and (6a). All vertices of such chains lie in a bounded cap. With $s=\ell(x)$ the measure of an increment is
$$
           \lambda\mathbf1_K(x)\,dx
              =e^{\tau+D(s-1)}p(x)\,dx.
$$
Consequently
$$
      e^{\tau k}D^{-C_0}\le\mathbb E Z\le \mathrm e e^{\tau k}.
$$
We claim $\operatorname{Var}Z/(\mathbb E Z)^2=O(D^{-20})$.

In a pair of chains, the shared points must appear in the same relative order, though their ranks can differ. Distinct point contributions give exactly $(\mathbb E Z)^2$. In the remaining factorial moment expansion fix the nonempty lists of shared ranks $j_1<\dots<j_h$ and $j'_1<\dots<j'_h$, with $j_0=j'_0=0$. Integrate the first chain, and integrate the private points of the second chain holding the shared positions fixed. This is the Poisson product integral on all distinct labels. No additional multiplicity occurs because both chains are ordered. Put $m_i=j_i-j_{i-1}$, $m'_i=j'_i-j'_{i-1}$ and let $Y_i$ be the displacement between these successive shared positions, starting at zero. By (6a) each single step has level between $1-\delta$ and $1+\delta$. Thus $m_i=1$ exactly when $m'_i=1$ because two steps already take more level than any single step.

In the second chain, change each increment measure to $p$ as above. At a prescribed shared vertex the missing position integration removes a factor $\lambda$. The exponential factor from the whole trajectory is at most $\mathrm e e^{\tau k}$ by the final level bound. After taking out that bound retain the necessary strip and local constraints at the prescribed shared ranks, dropping the other restrictions. The second integral is at most
$$
                  \mathrm e e^{\tau k}
                  \prod_{i=1}^h \frac{p_{m'_i}(Y_i)}{\lambda}. \tag{7}
$$
Indeed an unconstrained segment of $m'_i$ increments with fixed endpoints integrates to the convolution density there, and the trailing increments integrate to one. For the first chain take out the same exponential bound and retain its strip indicators as needed.

If all $m_i=1$, this is a shared prefix. The product in (7) equals $e^{-\tau h-D(S_h-h)}$. For $h<k$ it is at most $D^{-b}$ by (6), and for $h=k$ it is also at most $D^{-b}$ by the choice of $\tau$.

Otherwise let $g\ge1$ count the gaps with $m'_i\ge2$. Rewrite the product in (7) exactly as
$$
 e^{-\tau h-D(\ell(\sum_i Y_i)-j'_h)}
 \prod_{i:\ m'_i\ge2}
    e^{D(\ell(Y_i)-m'_i)}\,\frac{p_{m'_i}(Y_i)}{\lambda_0}.
$$
Indeed the remaining factors at single steps are one by the definition of $p$. The prefactor is at most one by (6) on the second chain. The exponential on each gap is at most $e^{D\delta}$ if $m'_i\le\sqrt D$ by (6a), and at most $e^{DR}$ otherwise by (6). These bounds use only the fixed shared positions. We can now drop all strip conditions. Under the remaining first-chain product of $p$ measures, the displacements $Y_i$ are independent with respective densities $p_{m_i}$. For each short gap with $m'_i\ge2$ the expected factor is bounded using (5) and Cauchy–Schwarz by
$$
        e^{D\delta}\|p_{m_i}\|_2\|p_{m'_i}\|_2/\lambda_0
                  \le(e^\delta\rho)^D.
$$
For a long gap, (5) and (5a) give at most
$$
 \left(e^R\sqrt{\rho}\,\mathrm e^{1/2}(2\sqrt D)^{-1/4}\right)^D
 \le (0.95)^D
$$
eventually, since $e^R=D^{1/16}$. Both types of gaps thus cost at most $(0.95)^D$. For fixed $h$ the pattern is specified by the $g$ gap indices and the two lengths at each such gap, since all other lengths are one. The relative variance is therefore at most
$$
 \mathrm e^2D^{2C_0}\left(kD^{-b}
   +\sum_{g\ge1}(k+1)^{3g+1}(0.95)^{Dg}\right).
$$
This proves the claim since $k$ is polynomial and $e^\delta\rho<0.95$.

## 6. Concatenation and the direction of travel

In each successful slab choose a uniformly random counted chain, and let its final point be $x$. Move the reference origin to $Y=x+(T-\ell(x))v$. On failure take $Y=Tv$ and add no points. The next slab has deterministic level limits, relative to the original reference level, because $\ell(Y)=T$. The new reference is above the previous endpoint in the closed order. Conditional on the past the next slab is a fresh translated Poisson process. Thus these displacements and rewards are independent copies across slabs. Counted chains concatenate.

The direction of the mean needs care because a general cone can have few symmetries. Bias the law of a slab by $Z/\mathbb E Z$, still choosing a uniform counted chain. Then the selected chain has exactly the normalized first moment law. In increment coordinates its weighting relative to independent increments of density $p$ depends only on their levels. By the conditional means in Section 2 the biased mean of $Y$ is therefore $Tv$. For any nonnegative functional $f$ on the cone, $0\le f(Y)\le DT f(v)$ by (3), and the change in expectation is bounded by $DT f(v)\sqrt{\operatorname{Var}Z}/\mathbb E Z$. Thus for an absolute $C_2$,
$$
             \mathbb E Y\preceq (1+C_2D^{-9})Tv.
$$
The failure probability is $O(D^{-20})$ by Chebyshev.

For each fixed large $D$, the strong law over $s$ slabs now places the final reference strictly below $sT(1+C_2D^{-9}+\epsilon)v$ eventually for any $\epsilon>0$. This uses that $\epsilon v$ is interior. The concatenated chain has $sk(1-O(D^{-20})+o(1))$ sites. Divide by the endpoint scale, use the Poisson speed limit of Section 2 and let $\epsilon\downarrow0$ to conclude
$$
       \lambda^{1/D}c\ge\frac{k}{k+1/D}(1-O(D^{-9})).
$$
Since $\lambda^{-1/D}=\mathrm e\,a^{1/D}e^{-\tau/D}$ and $\tau=O(1/(D\log^2 D))$, this proves (1).

## 7. Separating the homogeneous cones

For any cone, write $V(y)=|(0,y)|$. Let $U$ be uniform in $(0,v)$ and $\gamma_j=\mathbb E V(U)^{j-1}$. For a homogeneous cone $T_0=V^{1/D}$ is smooth inside by triangular coordinates, and is concave by the inclusion of Minkowski sums of intervals and Brunn–Minkowski. Its tangent $\ell_0=d(T_0)_v$ has $\ell_0(v)=1$ and is strictly positive on the cone away from zero. Indeed $V(v+x)>V(v)$ for every nonzero $x\in K$ by strict inclusion with positive extra volume, and use the tangent upper bound. The minimizer of Section 2 is precisely $\ell_0$. To see this, the minimized exponential integral as a function of the endpoint scales by the Jacobian of each cone automorphism, just as interval volume does. Their ratio is therefore constant by transitivity. For arbitrary nearby $y$, testing the rescaled functional $\ell/\ell(y)$ gives $T_0(y)\le\ell(y)$, with equality at $v$. Differentiability identifies the tangent. Consequently
$$
       \lim_{j\to\infty} j^D\gamma_j
       =\lim_{j\to\infty}\int_{(0,jv)} V(v-x/j)^{j-1}dx
       =\int_K e^{-D\ell(x)}dx=a.                            \tag{8}
$$
The tangent upper bound supplies domination by $e^{-D\ell(x)/2}$ for $j\ge2$.

Here are the needed discrete gaps, including their dependence on the homogeneous-cone representation. In Vinberg's upper triangular coordinates [4], let $r$ denote the rank, $n_{ij}$ the dimensions of the off-diagonal blocks for $i<j$, $A_i=\sum_{j<i} n_{ji}$, $B_i=\sum_{j>i} n_{ij}$, $d_i=1+(A_i+B_i)/2$, $x_i=1+A_i/2$. Write $M=\sum_{i<j}n_{ij}=D-r$. The triangular map $y=RR^*$ from upper triangular elements with positive real diagonal $t_i$ has Jacobian proportional to $\prod t_i^{1+A_i}$ by eliminating columns from right to left. With identity endpoint its interval volume is proportional to $\prod t_i^{2d_i}$ by the triangular group determinant. Hence the trace Laplace integral of $V^s$ is proportional to $V(I)^s\prod_i\Gamma(x_i+s d_i)$ by the Gaussian integration of the off-diagonal variables. The convolution of the cone indicator and $V^s$ equals $\gamma_{s+1}V^{s+1}$ by homogeneity, using the zero extension. Taking trace Laplace transforms and normalizing at $s=0$ gives
$$
  \gamma_{s+1}=\prod_i
  \frac{\Gamma(x_i+s d_i)\Gamma(x_i+d_i)}
       {\Gamma(x_i)\Gamma(x_i+(s+1)d_i)},\qquad
  a=\prod_i\frac{\Gamma(x_i+d_i)}{\Gamma(x_i)d_i^{d_i}}.      \tag{9}
$$
The last formula follows from (8) and the gamma ratio asymptotic.

Define
$$
 W(t)=\sum_i F(A_i,B_i),\quad
 F(A,B)=\frac{e^{-(1+A/2)t/d}}{1-e^{-t/d}},
 \quad d=1+(A+B)/2.
$$
The difference of digamma functions in the derivative of (9) gives
$$
       -\log \gamma_{s+1}
       =\int_0^\infty (1-e^{-st})(1-e^{-t})W(t)\,\frac{dt}{t}.
                                                               \tag{10}
$$
Thus a positive gap of kernels implies the corresponding ratio of the larger moment to the smaller increases with $s$. To bound $W$ above note $F$ is convex on $A+B$ constant. It is also convex on either axis as a function of $d$, by strict convexity of $1/(e^{t/d}-1)$ with second derivative of sign $(t/(2d))\coth(t/(2d))-1>0$. Interpolating first between the two axes and then along them gives
$$
 W(t)\le F(M,0)+F(0,M)+(D-M-2)F(0,0)=:B_M(t).
$$
Here $A_i+B_i\le M$ and each of the two lists sums to $M$. The expression $B_M$ increases strictly in $M\ge0$ by convexity and its derivative at zero, of sign $(t/2)\coth(t/2)-1$. Rank two gives the Lorentz cone $uv\ge\|z\|^2$, $u,v\ge0$, and realizes $B_{D-2}$. Every inequivalent cone has $M\le D-3$. The increment $B_{D-2}-B_{D-3}$ dominates $B_1-B_0$, independent of $D$. Thus by (9) or (10),
$$
 \frac{a(K)}{a(L_D)}\ge \frac{a(O_3)}{a(L_3)}=\frac98,\quad
 \frac{\gamma_j(K)}{\gamma_j(L_D)}
 \ge \frac{\gamma_2(O_3)}{\gamma_2(L_3)}=\frac{35}{32}
 \quad (j\ge2).                                               \tag{11}
$$
Here $a(L_D)=2^{D-1}D!/D^D$ by slicing the ordinary double cone, and $a(O_D)=1$ by (9).

For the opposite gap write each summand of $W$ as $d_i e^{-t(x_i-1/2)/d_i}h(d_i)$ with $h(d)=1/(2d\sinh(t/(2d)))$ strictly increasing. Replacing $h(d_i)$ by $h(1)$ and using Jensen's inequality with weights $d_i/D$ gives $W\ge D/(e^t-1)=W_{O_D}$ since $\sum_i(x_i-1/2)=D/2$. Unless the cone is an orthant, at least one $d_i\ge3/2$. Its contribution to the excess is at least $(3/2)e^{-t}(h(3/2)-h(1))$. Integrating over $1\le t\le2$ in (10) at $s=1$ gives an absolute positive lower bound on $\log(a(O_D)/a(K))$ by (8) and monotonicity. Both gaps are therefore of order at least $1/D$ on the log speed scale, exceeding the uniform error in (1) for sufficiently large $D$. Stirling's formula gives (2).

**An extension and a limitation.** Even without homogeneity, $C\ge2^{D-1}$. At section level $t$ the interval slice has at most the smaller of the volumes of the two homothetic cone slices at levels $t,1-t$. Integrate $D C\min(t,1-t)^{D-1}$. Equality holds if the section centered at $v$ is centrally symmetric, and is necessary by the midpoint slice and continuity. For a cone with such a section, its defining functional is minimizing since the exponential integral is convex in the functional and the section's centroid gives stationarity. Thus every centrally symmetric section at its center gives the same estimate (2) as Lorentz within the stated expansion. Rigidity among arbitrary nonhomogeneous cones at a single window is not a conclusion.

## Sources and status

[1] B. Bollobás and G. Brightwell, [Box-spaces and random partial orders](https://doi.org/10.1090/S0002-9947-1991-0986685-9). The proof above gives the particular limit facts it needs using the subadditive ergodic theorem.

[2] B. Bollobás and P. Winkler, [The longest chain among random points in Euclidean space](https://doi.org/10.1090/S0002-9939-1988-0943043-6), Proceedings of the American Mathematical Society 103 (1988), 347–353.

[3] F. Barthe, [Optimal Young's inequality and its converse](https://arxiv.org/abs/math/9704210), for the sharp convolution inequality of Beckner and Brascamp–Lieb. The one-dimensional constant tensorizes by the usual iterated norm inequality.

[4] G. Garrigós and C. Nana, [Hilbert-type inequalities in homogeneous cones](https://webs.um.es/gustavo.garrigos/papers/GarrigosNana_HilbertIntegrals_revised_october2020.pdf), for the triangular representation and determinant formula.

This is a candidate proof for independent mathematical review. No claim of publication priority is made.
