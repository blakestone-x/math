# What a finite depth measurement can reveal

Research draft, 19 December 2026. The results below concern finite-dimensional proper convex cones and independent affine-uniform samples. The proof separates two resources. A longest chain is a feature of one sampled order. A waiting count is the number of fresh proposals needed to exhibit a specified feature. Changing resources changes what a clock can estimate.

**Main findings.** A seemingly small change to a chain experiment gives exact finite calibration, including a median with a distribution-free confidence interval. With a fixed sample budget, every nonnegative local readout suffers worst-case bias of order $n^{-1/D}$. More fundamentally, the laws of all finite sampled orders determine the dimension, cone and interval up to one affine transformation. A single scale correction works for every finite order-based stopping experiment precisely on homogeneous cones. The proofs use no differentiable boundary, assumed metric or linear symmetry group.

## 1. The model

Let $K$ be a closed convex pointed cone with nonempty interior in a real vector space of dimension $D$. Write $x\prec y$ for $y-x\in\operatorname{int}K$. A window $W=(a,b)$ is the open order interval between strict endpoints. It is bounded, since an unbounded sequence in its closure would give a limiting unit vector in $K\cap(-K)$ after division by norm. Write $\mu$ for normalized Lebesgue measure on $W$. A target $J=(x,y)\subseteq W$ with strict endpoints has probability $p=\mu(J)$. Its volume duration, in units of the reference window, is $\tau=p^{1/D}$.

The normalized volume duration agrees with the calibrated limiting longest-chain duration on a homogeneous cone. Indeed any two such intervals are related by an affine order isomorphism with constant Jacobian. Conditional on the count of accepted points, the interior order has the same law in each interval. Since the longest-chain limit scales as the count to power $1/D$, the ratio is $p^{1/D}$. The chain limit itself is a separate result. None of the finite calibration formulas below requires its rate or constant. On a general cone the volume duration need not agree with a chain limit.

In the complex qubit example $W=(0,I)$ and $K$ is the cone of positive semidefinite two-by-two Hermitian matrices. Then $D=4$ and $p=(\det(y-x))^2$. In fact $Z\mapsto x+\sqrt{y-x}\,Z\sqrt{y-x}$ gives the interval isomorphism. For eigenvalues $\lambda_1,\lambda_2$ of the increment the real diagonal coordinates scale by $\lambda_1,\lambda_2$, and the pair of real off-diagonal coordinates scales in area by $\lambda_1\lambda_2$. Thus $\tau=\sqrt{\det(y-x)}$. Neither coordinates nor determinants are needed by a reader of the sampled order.

## 2. Measuring the first occurrence of depth

Generate independent uniform proposals in $W$. A detector inspects only the relative order of the points inside $J$ in arrival sequence. For example, it can trigger at the first occurrence of a chain of $k$ interior points in any causal order. There is no requirement that proposal index agree with causal order. Let $N$ be the number of accepted points at trigger and $T$ the total number proposed through the trigger. Stop only on an acceptance. The detector may use independent randomness and must ignore rejection locations and waiting counts in its decisions. Assume $1\le N<\infty$ almost surely and finite mean. For chain depth $k$ this follows by considering disjoint groups of $k$ acceptances. Each group has a fixed positive chance of hitting $k$ successive small ordered neighborhoods.

The accept/reject indicators are independent Bernoulli variables of parameter $p$, independent of the entire sequence of accepted locations in their own indexing. This follows by conditioning on indicator strings, or by generating the two independent location streams separately. Consequently, given the entire accepted sequence and detector randomness, $T$ is the trial of success number $N$, so that
$$
\Pr(T=t\mid N=n)=\binom{t-1}{n-1}p^n(1-p)^{t-n},\quad t\ge n,
\qquad \mathbb E T=\mathbb E N/p.
$$

**Proposition 1. Readout from trigger counts alone.** Suppose the detector needs the same distribution of accepted points $N$ in the target and reference. This holds for any such detector on a homogeneous cone. Take an independent full-window run giving $T_0$, where every proposal counts as accepted. The reader needs only $T,T_0$. Given these, draw independent $S,S_0$ from gamma distributions with the respective shapes $T,T_0$ and unit rate. Then
$$
R=(S_0/S)^{1/D},\qquad
\log R-\log\tau\ \stackrel{d}{=}\ -(\log R-\log\tau).
$$
The median of $R$ is exactly $\tau$. The full distribution of $R/\tau$ is independent of $p$ for a fixed reference and detector.

**Proof.** The conditional Laplace transform of $pS$ at $s\ge0$ is
$$
\mathbb E[(1+ps)^{-T}\mid N=n]=(1+s)^{-n}
$$
by the negative binomial sum. Thus $pS$ and $S_0$ are independent and identically distributed mixtures of gamma variables. Interchanging them negates the centered log ratio. All the mixtures have positive continuous densities on the positive half-line, so the median is unique. The gamma draws can be made *after* the proposal counts are recorded. They add no physical time variable.

From $b$ independent pairs, sort the $R$ values as $R_{(1)},\ldots,R_{(b)}$. The interval $[R_{(j)},R_{(b+1-j)}]$ has exact coverage $1-2^{1-b}\sum_{i=0}^{j-1}\binom bi$ by the binomial sign test. The unknown finite-depth distribution need never be fitted.

A deterministic statistic dispenses with the gamma randomness for inference about log duration. Let $H_j=\sum_{i=1}^j i^{-1}$, $H_0=0$. The conditional expectation of $\log S$ at $T=t$ is the digamma function $\psi(t)=H_{t-1}-\gamma$ by differentiating the gamma integral. Taking conditional expectations gives
$$
\mathbb E\left[\frac{H_{T_0-1}-H_{T-1}}D\right]=\log\tau .
$$
Exponentiating a noisy estimate of the logarithm need not give an unbiased duration. No limit in depth was used. For a calibrated homothetic half-interval in *any* cone the same formula estimates dimension directly by $\mathbb E[H_{T-1}-H_{T_0-1}]/\log 2=D$.

**Limits of this readout.** For any fixed $k\ge2$ a bounded $[0,1]$-valued estimator using only $T$ and arbitrary independent reference runs cannot have mean $\tau$ for all $p$ in dimension at least two. At $p=1$ it must return one almost surely. Every integer $n\ge k$ has positive probability as a full-window trigger count. To see this, choose $n-k+1$ mutually incomparable points in a small region, then $k-1$ points in successively ordered regions above all of them. Such incomparable sets are obtained on a hyperplane transverse to the cone, with strict noncomparability stable under small perturbations. Each prescribed finite configuration has positive probability. Thus the output must be one at every possible $T$, contradicting the desired mean for $p<1$. This explains the distinction between a calibrated median and a bounded unbiased arithmetic score.

## 3. An exact bounded score with the acceptance count

**Proposition 2.** Suppose the reader additionally sees $N$. Set $\alpha=1/D$. For $D\ge2$ the score
$$
Z=\prod_{j=N}^{T-1}(1-\alpha/j)
$$
is in $[0,1]$, including the empty product one. Its conditional mean given the entire accepted order and detector randomness is $p^\alpha$, even when the target has a different interior order distribution from the reference. In particular, stopping on depth does not bias the score. For $N=n$ its relative variance is
$$
\frac{\operatorname{Var}(Z\mid N=n)}{p^{2\alpha}}
={}_2F_1(\alpha,\alpha;n;1-p)-1 .
$$

**Proof.** With the rising factorial $(a)_j=a(a+1)\cdots(a+j-1)$, the weight at $T=n+j$ is $(n-\alpha)_j/(n)_j$. Multiplication by the negative binomial probabilities gives the binomial series $p^n\sum_j(n-\alpha)_j(1-p)^j/j!=p^\alpha$. For the second moment the series is $p^n{}_2F_1(n-\alpha,n-\alpha;n;1-p)$. Euler's hypergeometric transformation gives the formula. Alternatively, for the transformation integrate $(1-zt)^{-(n-\alpha)}$ against the beta density of parameters $n-\alpha,\alpha$ and substitute $u=(1-t)/(1-zt)$.

For $n>2\alpha$, the worst relative variance over $p>0$ is
$$
\frac{\Gamma(n)\Gamma(n-2\alpha)}{\Gamma(n-\alpha)^2}-1.
$$
The coefficients of the transformed series are nonnegative. At $1-p=1$ its sum is the beta integral of $(1-t)^{-\alpha}$ with parameters $\alpha,n-\alpha$. Thus when $N\ge k>2\alpha$ one may substitute $k$ for $n$ as a uniform upper bound by coefficientwise monotonicity. The bound is asymptotic to $\alpha^2/k$ by the gamma ratio expansion. Normalized mean-square accuracy can be increased by requiring larger depth, at a cost in proposals.

The fixed-success product above is the inverse-binomial fractional-power estimator from the group-testing literature [3]. Its use at an order-determined random success count follows by conditioning. The gamma construction has the fixed-success precedent [4]. A fixed number of acceptances would itself suffice for these volume estimates. In a homogeneous cone the full interior comparison array conditional on membership is ancillary for $p$. The calibrated information comes from the exposure needed to see the pattern.

## 4. The price of a fixed budget

**Proposition 3.** Let the sample budget be at most $n$. The experiment reveals membership of each proposal and all order information internal to the accepted subsequence. Consider any nonnegative estimator with finite expectations, possibly using independent reference runs and private randomness. In a homogeneous cone of dimension $D\ge2$, its maximum absolute bias for $\tau=p^\alpha$ over $0<p\le1$ is at least $c_\alpha n^{-\alpha}$. The ordinary plug-in score attains the matching upper rate $n^{-\alpha}$. Here one admissible constant is
$$
c_\alpha=\frac{(1/4)^\alpha-\kappa(1/2)^\alpha}{2+\kappa},
\qquad\kappa=\tfrac12 e^{1/4}<2^{-1/2}.
$$

**Proof.** Pad with unused proposals. Conditional on $m$ successes the positions of those successes are uniform and the accepted order is a reference order, independently of $p$. Therefore the mean is a Bernstein polynomial $g(p)=\sum_{m=0}^n a_m\binom nm p^m(1-p)^{n-m}$ with $a_m\ge0$. In particular no integrable estimator, even with signed outputs, is unbiased on the entire interval since a fractional power is not a polynomial.

Let $\epsilon$ be the worst bias. By continuity $a_0\le\epsilon$. At $p_1=1/(4n)$ and $p_2=1/(2n)$, the ratio of the first binomial mass to the second decreases with $m$. For $m\ge1$ it is at most
$$
\tfrac12\left(1+\frac{1}{4n-2}\right)^{n-1}\le\kappa.
$$
It follows that $p_1^\alpha-\epsilon\le g(p_1)\le\epsilon+\kappa(p_2^\alpha+\epsilon)$, proving the lower bound. The constant is positive because $\alpha\le1/2$.

For the plug-in estimate $(m/n)^\alpha$, concavity bounds the mean above by $p^\alpha$. When $np\le1$ this already suffices. Otherwise use $z^\alpha\ge(2-\alpha)z-(1-\alpha)z^2$ on $z\ge0$, from the tangent inequality for $z^{\alpha-1}$ at one. Substitution of $z=m/(np)$ bounds the bias by $(1-\alpha)p^\alpha(1-p)/(np)\le n^{-\alpha}$.

The lower bound concerns the specified local interface. It does not cover known matrix entries or comparisons of rejected proposals with other markers. A threshold with no deterministic cutoff trades the bias barrier for potentially large sampling cost. At $p=0$ no positive threshold is reached.

## 5. Reconstructing the cone from finite laws

A stronger question is when all these stopping calibrations can be universal. Let a *proper* cone have the properties at the start of this paper. A window and its cone are regarded as equivalent under affine maps that send the endpoints to the corresponding endpoints and carry the cone linearly onto the other cone.

**Theorem 4.** For windows of two proper cones, possibly of different finite dimensions, the following statements are equivalent.

1. The sampled partial orders of $m$ independent uniform points have identical distributions for every $m$.
2. There is an affine equivalence of the windows and cones.
3. All detectors which stop at a specified acceptance count $m$ if their first $m$ accepted points induce a prescribed order pattern, and one acceptance later otherwise, have equal expected accepted counts in the two windows.

The same statement holds with unlabelled patterns. Conditional on an unlabelled order type, every distinct labelling has equal probability by exchangeability. In particular a given cone admits one scale correction $p\,\mathbb E T$ independent of the chosen interval for every such detector if and only if its linear automorphisms act transitively on the interior, i.e. the cone is homogeneous. The quantifier concerns all these detectors, not the ordinary longest chain alone.

**Proof.** The expectation in item 3 is $m+1$ minus the pattern probability. Thus items 1 and 3 are equivalent. Affine equivalence preserves uniform probabilities by a constant Jacobian. It remains to prove that item 1 forces item 2.

*Recover a continuous comparison structure.* Couple two infinite independent-within-window samples so the labelled orders match exactly. The laws of their entire comparison arrays agree by their finite marginals. One may draw the common array first and then use regular conditional distributions of each sequence given that array, since the relevant spaces are standard Borel spaces. Each sequence is almost surely dense. For any two sampled points the normalized mass of the interval between them, their past and future masses and the following pseudodistance are recovered by relative frequencies among the remaining samples, simultaneously for all indexed pairs by the strong law.
$$
d(x,y)=\mu(P_x\triangle P_y)+\mu(F_x\triangle F_y),\qquad
P_x=\{z\in W:z\prec x\},\quad F_x=\{z\in W:x\prec z\}.
$$
The definitions extend continuously to the Euclidean closure of the window by dominated convergence, since translated cone boundaries have Lebesgue measure zero. The pseudometric quotient of that closure is compact. The past and future masses and the interval mass $v(x,y)=\mu(F_x\cap P_y)$ descend continuously to the quotient, since changing either set changes its mass or intersection by at most its symmetric difference.

The two masses are both positive exactly on the open window. There $d$ distinguishes points. In fact if the pasts have zero symmetric-difference mass, points of $P_x$ arbitrarily close to $x$ lie also in $P_y$ and conversely by positivity of open sets. Closedness gives $y-x,x-y\in K$, so $x=y$. The quotient topology on this interior agrees with its Euclidean topology, as any sequence converging to a singleton interior class has only its unique representative as a possible Euclidean subsequential limit. The matched dense samples therefore extend by completion to an isometry of the quotients, preserving the three mass functions. Restricting to the interiors yields a homeomorphism preserving $v$. In particular it preserves the strict order because $v(x,y)>0$ exactly when $x\prec y$.

*Recover dimension and midpoints.* For any strict $x\prec y$,
$$
\max_{x\prec z\prec y}\frac{\min(v(x,z),v(z,y))}{v(x,y)}=2^{-D},
\qquad \text{uniquely at }z=(x+y)/2.
$$
To see this, let $B_u=[0,u]$ be the closed order interval. For interior increments $u,w$, inclusion $B_u+B_w\subseteq B_{u+w}$ and Brunn–Minkowski imply
$$
|B_{u+w}|^{1/D}\ge |B_u|^{1/D}+|B_w|^{1/D}.
$$
Equality requires positive homothety of the two full-dimensional convex bodies [5]. Their least elements are zero and their greatest elements are $u,w$, so homothety requires positive collinearity of the increments. This proves the maximum and its uniqueness by taking $u=z-x$, $w=y-z$. In one dimension the assertion follows directly from lengths. The preserved masses now identify $D$ in both windows and the homeomorphism preserves every comparable midpoint.

*Recover affine structure.* By continuity the map is affine along every segment of interior cone direction. On a small ball in the open window, smooth each coordinate by convolution with a compactly supported mollifier of sufficiently small radius. The same midpoint equations hold locally on a smaller ball. Its smooth Hessian has zero quadratic evaluation on every interior cone direction and therefore vanishes, because that set of directions is open. Thus every smoothing is affine on the smaller ball. Passage to the limit preserves affinity, as affine coefficients are fixed by the values at $D+1$ affinely independent points. Local affine expressions agree on overlaps and the window is connected. The resulting single affine map has invertible linear part by openness of the image. Applying it and its inverse to sufficiently small displacements shows that the linear part maps the interior cones onto each other. Taking closures proves cone equivalence and maps the least and greatest elements of the closed windows to the corresponding endpoints.

Finally, any two interior increments of a fixed cone can be scaled and translated into a common reference window. Positive scalar multiples are cone automorphisms. Thus the interval equivalence for every such pair is precisely transitivity of the automorphisms on interior increments. This proves the theorem.

**One waiting-count law suffices in principle.** Enumerate all finite labelled patterns $P_i$ in increasing size, $i\ge1$, of sizes $m_i\le2i$. With probability $1/2$ stop at the first acceptance. With probability $2^{-i-1}$ choose pattern $i$, stopping at acceptance $2i$ if the first $m_i$ observations match it and at $2i+1$ otherwise. Only the final proposal count $T$ is released. From its exact distribution, $p=2\Pr(T=1)$, and then
$$
\Pr(T=t)=\sum_{j=1}^{t}\Pr(N=j)\binom{t-1}{j-1}p^j(1-p)^{t-j}
$$
recovers every mass of $N$ by triangular inversion, since the diagonal is $p^t>0$. The mass at $2i$ divided by $2^{-i-1}$ yields the probability of $P_i$. The mean accepted count is finite. This encodes a countable family of tests into one distribution, not a reconstruction from a single observed integer. The inversion may be extremely ill-conditioned.

## 6. A uniform finite consequence for shape

Fix $D$. Translate the bottom to zero, write the top as $u$, and choose linear coordinates so that the uniform distribution on the symmetric body $B=[-u,u]$ has covariance $I$. Write $S=\{\ell\in K^*:\ell(u)=1\}$ for the normalized dual base. Define the distance between two such pairs $(u,S)$ as the infimum, over a common orthogonal alignment of the second pair, of the sum of Euclidean displacement of $u$ and Hausdorff displacement of $S$. This is independent of covariance-normalized coordinates because an invertible linear map taking identity covariance to itself must be orthogonal.

**Corollary.** For each $\epsilon>0$ there exist finite $m$ and $\delta>0$, depending only on $D,\epsilon$, such that pairs at distance at least $\epsilon$ have $m$-point order laws differing by at least $\delta$ in total variation. The statement gives no practical bound on $m$.

**Proof.** The normalized family is compact. For a unit functional with positive maximum $h$ on $B$, symmetry and variance one give $h\ge1$. If $x$ attains the maximum, the image of the positive half-body by $y\mapsto(x+y)/2$ lies in $B$, has fractional volume $2^{-D-1}$ and functional values at least $h/2$. Thus $h\le R=2^{(D+3)/2}$. Hence the unit ball is contained in $B$ and $B$ is contained in the ball of radius $R$. The vector $u$ belongs to the boundary of $B$, so $1\le\|u\|\le R$.

By separation, $B=\{x:|\ell(x)|\le1\text{ for all }\ell\in S\}$ and its polar is the convex hull of $S\cup(-S)$. Hence $S$ lies in the unit ball and this convex hull contains the ball of radius $1/R$. Extract a convergent subsequence of $u$ and a Hausdorff-convergent subsequence of $S$ by compactness of nonempty compact subsets of a fixed compact ball. The limiting base is convex, spans the dual and lies in $\{\ell:\ell(u)=1\}$. It is exactly the normalized dual base for the proper cone given by the inequalities $\ell(x)\ge0$ over that base, by the bipolar theorem and closedness of its positive hull. The strict inequalities defining the windows, symmetric bodies and pair comparisons converge pointwise off the limiting boundaries by uniform convergence of the corresponding extremal linear values on bounded sets. These boundaries have Lebesgue measure zero. Dominated convergence on a common bounded region gives convergence of the covariance, volumes and each fixed finite order law. The limit is therefore again a normalized pair.

If the corollary failed, choose pairs at distance at least $\epsilon$ with their $m$-point order laws closer than $1/m$ for arbitrarily large $m$. Pass to convergent subsequences. Restricting to fewer points cannot increase total variation, so their limits agree in all finite laws. By Theorem 4 they are equivalent, and covariance normalization makes the equivalence orthogonal. This contradicts the positive distance. Independent blocks of $m$ points allow estimation of the finite pattern frequencies. No computationally efficient inversion follows from this compactness argument.

## 7. An explicit dimension bound from one finite order

The maximum of the smaller of the past and future counts is the classical midpoint-scaling statistic [1]. The next bound is uniform over proper convex cones. For $n\ge2$ independent uniform points in one open order interval, let
$$
M_n=\max_j\frac{\min(\#\{i:X_i\prec X_j\},\#\{i:X_j\prec X_i\})}{n-1}.
$$
Fix error probability $\delta\in(0,1)$ and $n>\log(2/\delta)$. Put
$$
\eta=(\log(2/\delta)/n)^{1/D},\quad L=((1-\eta)/2)^D,\quad U=2^{-D},
\quad b=\log(6n/\delta)/(n-1).
$$
With probability at least $1-\delta$,
$$
L-\sqrt{2Lb}\ \le M_n\le U+\sqrt{2Ub}+2b/3.
$$

**Proof.** For every candidate point at least one of its two true mass fractions is at most $U$ by the midpoint calculation. Conditional on that point, its corresponding count is stochastically bounded above by $\operatorname{Bin}(n-1,U)$. Bernstein's upper-tail inequality gives the displayed upper threshold except with probability at most $e^{-(n-1)b}$ per candidate. With probability at least $1-e^{-n\eta^D}$ some sampled candidate lies inside the homothetic central subinterval of width fraction $\eta$, whose mass is $\eta^D$. Each such candidate has both fractions at least $L$ by interval inclusion. Conditional on a specified candidate's location there, each count dominates $\operatorname{Bin}(n-1,L)$. The multiplicative Chernoff lower bound gives failure probability at most $e^{-(n-1)b}$ per side, with nothing to prove for a negative lower threshold. Take the union over all candidates before selecting one. The total failure probability is at most $3n e^{-(n-1)b}+e^{-n\eta^D}=\delta$. No independence of the candidates' scores is required.

Invert the bands over integer dimensions. At $n=65{,}536$ and $\delta=0.05$ the dimension-four band is $[0.03890909,0.06816471]$ to the shown precision. The lower endpoints for dimensions one through three are at least $0.10383$. All dimensions at least five have upper endpoint at most $0.035303$ by monotonicity. In particular, for any dimension-four cone in this model, the retained set is exactly $\{4\}$ with probability at least $0.95$. For an arbitrary unknown dimension the retained set contains the true dimension with probability at least $0.95$.

## 8. Reproduction and limits

The two programs start from real diagonal and complex off-diagonal matrix entries. They accept raw candidates precisely when the matrix and its complement are strictly positive. All data are synthetic. The same determinant formula used to predict the duration is absent from the depth-threshold and midpoint readouts. A positive-definiteness test is still needed to construct the order.

**Finite trigger trials.** Run the following command with Python 3 and NumPy.

~~~sh
python3 finiteclock_check.py --save regenerated.csv
~~~

The program records how many full-window draws are needed to see three comparable interior points in any order. It checks this first-trigger computation on selected examples by an independent topological height calculation. Each target run receives a fresh full-window reference run. The two-step route goes from zero through $\operatorname{diag}(0.9,0.1)$ to identity. The four-step route has equal-trace increments with diagonal entries $1/4\pm s$ and off-diagonal entries $\pm s\pm is$, $s=0.2/\sqrt3$. The sign triples for diagonal deviation, real and imaginary parts are $(+,+,+),(-,+,-),(-,-,+),(+,-,-)$. Each route has predicted duration $0.60$. Equal duration of the segments within each route permits pooling after multiplying each segment estimate by the number of steps. Exact median calibration does not generally extend to a sum of independent noisy medians on unequal segments.

| Route | Independent pairs | Target proposals | Median from triggers | Exact sign interval | Mean with acceptance counts |
|---|---:|---:|---:|---|---|
| Two steps | 320 | 741,830 | 0.60781 | [0.58715, 0.62314] at 96.16% | 0.59844 ± 0.00226 |
| Four steps | 640 | 23,167,156 | 0.59922 | [0.58729, 0.61226] at 95.63% | 0.60278 ± 0.00160 |

Errors on arithmetic means are one Monte Carlo standard error. The separate full-window runs used 17,775 proposals in total. Exponentiating the average log scores and multiplying by the number of segments gives 0.60079 and 0.60072 respectively. The raw table finiteclock.csv lists the route, segment and replication, total and accepted counts $T,N$, reference count $T_0$, randomized segment estimate $R$, deterministic segment log estimate and conditional arithmetic score $Z$. These are fresh trials using sequential access. They do not repair the original fixed-sample longest-chain ratios by reinterpreting the same data.

**Dimension.** Run the following commands with a C++17 compiler.

~~~sh
g++ -std=c++17 -O3 midpoint_check.cpp -o midpoint_check
./midpoint_check
~~~

All 2,147,450,880 unordered pairs of a fresh sample were tested, giving 217,767,467 comparable pairs. The selected point had 4,250 predecessors and 4,088 successors, yielding $M_n=0.0623788815$. The raw estimate $-\log_2 M_n$ was 4.002799. The confidence set above retained only dimension four. This check uses order information alone after constructing the sample. It identifies the dimension of the assumed uniform interval model, with no claim about the dimension of physical spacetime.

The precise measurement distinction matters. The order detector is allowed to acquire more samples until its trigger fires, which can be costly on small intervals. A chain of length three is not itself an accurate duration reading. The results identify geometry and calibration under stated assumptions. They do not establish that the detected chains are indispensable computations, that nature samples independent gates, or that actual time passes by executing those computations.

## Sources and precedents

1. [Causal-set midpoint scaling and dimension estimation](https://arxiv.org/pdf/gr-qc/0207103), section III. See also [Rideout and Wallden, finite-size corrections to longest-chain duration](https://arxiv.org/pdf/0810.1768), figures 2–5.
2. [Bombelli, statistical reconstruction of Lorentzian geometry](https://arxiv.org/abs/gr-qc/0002053) and [Janson, poset limits and exchangeable random posets](https://arxiv.org/abs/0902.0306). The reconstruction above uses convex interval volume to recover affine coordinates for arbitrary proper cones.
3. [Haber, Malinovsky and Albert, sequential estimation in group testing](https://arxiv.org/pdf/1608.02241), Lemma 4.1 and section 6.4. The fixed-count product in Proposition 2 is the complementary form of their estimate, based on DeGroot's earlier inverse-sampling theorem.
4. [Huber, a Bernoulli mean estimate with known relative error distribution](https://doi.org/10.1002/rsa.20654). The independent gamma construction here mixes over an order-determined random success count and pairs two such experiments. See also [van Opheusden, Acerbi and Ma on log probabilities](https://pmc.ncbi.nlm.nih.gov/articles/PMC7758077/).
5. [Klain, the equality condition in the Brunn–Minkowski inequality](https://faculty.uml.edu/dklain/Klain-BMI.pdf).

The application to stopping experiments, the quantitative bias and dimension bounds, and the affine reconstruction argument are offered for review. No claim of priority, single-sample exact reconstruction, or empirical discovery is made.
