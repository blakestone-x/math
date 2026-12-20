# Program 2 · When dependency depth has a Lorentzian limit

**Result.** There is a family of finite, unweighted dependency orders in which normalized critical-path depth converges uniformly to the inertial time separation in a flat diamond with one space dimension. Within a specified sampling framework, a single scalar test on possible pairs of rankings characterizes this family. There is also a sequence passing the same asymptotic test whose normalized depth diverges. The difference is exact consistency under sampling. These statements separate a possible mechanism from a claim of inevitability.

## 1. A combinatorial characterization

Let $P_n$ be a random strict partial order on $n$ events. Require the following.

1. Its law is invariant under permutations of the labels. For every $k<n$, the induced order on $k$ uniformly sampled distinct events in random labeling has exactly law $P_k$.
2. Almost surely, there exist two strict total rankings $U,V$ whose intersection is $P_n$. Thus $i\prec j$ iff $i<_U j$ and $i<_V j$. Call such a pair a realizer. Equal rankings are allowed. This is a substantial restriction called order dimension at most two.

The first condition concerns sampling across resolutions. It does not identify a sequence of physical births. The second requires that two directions of comparison suffice. It does not require statistically independent rankings.

For any realizer and $n\ge4$, draw an ordered tuple of distinct events $1,2,3,4$ uniformly. Write $U_i,V_i$ for their ranks. Compute the three conditional frequencies

$$
\begin{aligned}
 A &= \Pr(2\prec1,\ 3\prec1),\\
 B &= \Pr(2\prec1,\ U_3<U_1,\ V_4<V_1),\\
 C &= \Pr(\max(U_1,U_2)<U_3,\ \max(V_1,V_2)<V_4).
\end{aligned}
$$

Define $s(P_n)=\min_{U,V}(A-2B+2C-1/9)$ over all realizers. The optimization is global. Only the frequency calculations use four events. In particular this is **not** a test based solely on the unmarked four-event suborder distribution.

**Theorem 1.** Under conditions 1 and 2, $\mathbb E s(P_n)\to0$ if and only if *at every size* the order has the law of the intersection of two independent uniform rankings. The same conclusion holds if the limit is zero along any unbounded subsequence.

**Proof.** Replace each rank pair $(i,j)$ by mass $1/n$ uniformly distributed over its square $((i-1)/n,i/n]\times((j-1)/n,j/n]$. The resulting probability measure $\mu$ has uniform marginals. Let $F(x,y)=\mu([0,x]\times[0,y])$ and let $\lambda$ be uniform area on the unit square. For four independent draws from $\mu$ the three frequencies become

$$
 A'=\int F^2 d\mu,\qquad B'=\int Fxy\,d\mu,\qquad C'=\int F^2 d\lambda .
$$

For the last identity, the two upper thresholds come from distinct independent draws. For each frequency the difference from sampling without replacement is bounded by the collision probability $6/n$. By reversing the order of integration,

$$
 \int Fxy\,d\lambda
 =\tfrac14\mathbb E_\mu[(1-X^2)(1-Y^2)]
 =\tfrac1{12}+\tfrac14\mathbb E_\mu[X^2Y^2].
$$

Consequently

$$
 D(\mu):=\int(F-xy)^2 d\mu+2\int(F-xy)^2 d\lambda
 =A'-2B'+2C'-1/9 .
$$

For a minimizing pair $|D-s|\le30/n$. The uncorrected finite score can be slightly negative. This identity recasts the moment argument of Král’ and Pikhurko [1] as one score. For $d=\|F-xy\|_\infty$, the difference $F-xy$ is at most 2-Lipschitz in each variable separately, by the uniform marginals. Within sup distance $d/8$ of a maximizer of its absolute value, its magnitude is at least $d/2$. Intersecting with the unit square gives area at least $(d/8)^2$. Thus $d^4\le128 D$.

For clarity, fix $k$ and divide the square into an $m$ by $m$ grid. Cell probability errors relative to uniform area are bounded by $4d$ by inclusion and exclusion. The total variation distance between $k$ independent cell draws in the two models is at most $2km^2d$. Uniform draws share a row or a column in some pair with probability at most $k(k-1)/m$. Otherwise the cell labels fix all comparisons. Returning to sampling distinct events costs at most $\binom{k}{2}/n$. Averaging and using condition 1 gives

$$
 d_{\rm TV}(\mathcal L(P_k),\mathcal L(R_k))
 \le \binom{k}{2}/n+k(k-1)/m
 +2km^2[128(\mathbb E s(P_n)+30/n)]^{1/4},
$$

where $R_k$ is the independent-ranking order. Send $n$ to infinity along the subsequence and then $m$ to infinity. Conversely, for independent rankings the generating pair has expected $A=B=C=1/9$ by direct symmetry of ranks. Its expected score is zero and $-30/n\le s$ always. This proves both directions. $\square$

The theorem is a rigidity criterion, not a dynamics selecting the score. It identifies the induced order law. It does not assert uniqueness or independence of every latent realization. A finite score alone gives a bound on fixed-size suborders, with no comparable control on the height of an entire large order.

## 2. From the order law to depth

One generator inserts the next label into independently uniform gaps in each of two lists and retains only comparisons on which both lists agree. Each list is uniform by induction. A new label may precede an old one. The index of insertion is a sampling device and supplies no physical time. Alternatively generate the whole finite order, reduce it to cover relations and evaluate unit-cost tasks in dependency order, with unlimited parallelism. Gate delays, available processors and the logical compilation are physical modeling choices.

For analysis only, sample $n$ independent uniform pairs $(u,v)$ in the unit square. Their coordinate rankings have exactly the generator law. Let $H_n(R)$ be the maximum number of sampled events in an increasing chain inside an axis-aligned rectangle $R$. Let $N_n(R)$ be its event count and $|R|$ its area.

**Theorem 2.** In this coupling, uniformly over rectangles, in probability,

$$
 \sup_R \left|\frac{H_n(R)}{2\sqrt n}-\sqrt{|R|}\right|\to0,
 \qquad
 \sup_R \left|\frac{N_n(R)}n-|R|\right|\to0 .
$$

**Proof.** For fixed positive area, $N_n(R)/n\to |R|$ by the law of large numbers. Given $N_n(R)=j$, sorting on one coordinate leaves a uniform permutation on the other. Use the classical longest increasing subsequence theorem $L_j/\sqrt j\to2$ in probability [2]. This proves the two limits for each fixed rectangle, including deterministic zero-area rectangles by absence of sampled points there almost surely. Take the maximum over a fixed finite grid of rectangles. Every other rectangle lies between inner and outer grid rectangles, allowing the empty set, with areas differing by at most $8/m$ at mesh $1/m$. Use monotonicity of both statistics and uniform continuity of the square root, then let $m$ increase. Grid lines contain no events almost surely. This also handles random endpoint choices and either boundary convention. $\square$

For a comparable pair $p\prec q$ use its open interval $I(p,q)$, and let $h$ count the longest chain strictly inside. Counting links from $p$ through to $q$ adds one. Unit-delay evaluation after a start signal at $p$ gives exactly this link count if side inputs are ready. In a general network an absolute completion-time difference need not equal this pairwise critical path. An intrinsic consequence is

$$
 \max_{p\prec q}\left|\frac{h(p,q)}{2\sqrt n}
 -\sqrt{\frac{\#I(p,q)}n}\right|\xrightarrow{P}0 .
$$

This compares two independently defined observables on the same order. It controls absolute errors, not relative errors for microscopic or nearly null intervals. Dividing by total height instead of $2\sqrt n$ has the same limit.

## 3. Which parts of relativity follow?

Write $t=(u+v)/2$ and $x=(u-v)/2$. Agreement of the two rankings already imposes the strict cone $\Delta t>|\Delta x|$. Dense sampling recovers its closure. The new result supplied by chain statistics is the duration

$$
 \tau(p,q)=\sqrt{\Delta u\Delta v}
 =\sqrt{(\Delta t)^2-(\Delta x)^2}.
$$

The metric signature follows from this factorization. The total diamond has duration one in these units. Its conversion to seconds remains undetermined. There is no circular use of a metric to compute $h$. The strong two-ranking assumption does encode a cone isomorphic to the one sought.

**Observable coordinates.** Adjoin bottom and top as formal boundaries. The fractions $a_i,b_i$ strictly below and above event $i$ converge uniformly to $u_iv_i$ and $(1-u_i)(1-v_i)$ by Theorem 2. Thus $\hat t_i=(1+a_i-b_i)/2$ and $\hat r_i=\sqrt{\max(0,\hat t_i^2-a_i)}$ estimate $t_i,|x_i|$ uniformly. For comparable pairs estimate

$$
 x_i x_j=\tfrac12[x_i^2+x_j^2-(t_i-t_j)^2+\tau(i,j)^2]
$$

using the interval fraction for $\tau^2$. This gives signed positions in any fixed interior square $[\delta,1-\delta]^2$, up to a common reflection. Indeed choose a low anchor with $\hat t$ near $\delta/4$ and $\hat r$ near $\delta/8$, both within $\delta/32$, for $0<\delta<1/2$. With high probability such events exist by positive area and uniform consistency. Both true null coordinates of the anchor are below $\delta$, and its radius is bounded away from zero. Assign it positive sign and divide the estimated products by its estimated radius. The errors tend uniformly to zero on that interior. The construction is conditional on the model and uses global data. Related embedding methods appear in Henson and Johnston [3,4].

**Boosts.** An invertible linear map preserving the future cone in both directions permutes its two extreme rays and scales them positively. Preserving the duration of all timelike increments forces the product of the scales to be one. The component containing the identity is $(u,v)\mapsto(e^\eta u,e^{-\eta}v)$, which is exactly the connected Lorentz boost group in these units. Equal-area subrectangles inside the domain even have identical internal order laws at finite $n$, by binomial sampling followed by affine rescaling. The bounded diamond has a boundary-selected frame. No nontrivial boost preserves the whole fixed diamond, and a particular finite realization has no implied continuous symmetry.

**Clock protocol.** Pick a finite timelike polygon by waypoints and restrict the computation to chains visiting them in order. The maximum length through them is the sum of the segment maxima up to endpoint conventions, because all segments concatenate. For fixed partitions one may use sampled points nearest to the desired waypoints, which converge by positive area. Theorem 2 gives the sum of inertial durations. Taking the continuum limit first and then refining the partition of a smooth trajectory with $|dx/dt|<1$ gives

$$
 \int \sqrt{1-(dx/dt)^2}\,dt .
$$

A constant-speed out-and-back trip of total coordinate duration $T$ and speed magnitude $w$ gives $T\sqrt{1-w^2}$ versus $T$ at rest. This is a realizable graph computation with externally imposed waypoints. It does not derive the dynamics of a bound oscillator, the transport of the waypoints, or universal coupling of matter clocks.

**Dimensional obstruction.** Simply intersecting $d>2$ independent rankings gives the positive orthant in the natural continuum coordinates. It has $d$ extreme rays. A Lorentz cone in $d>2$ dimensions has a continuum of them. No invertible linear tangent map can equate these cones, so no smooth change of coordinates with nonsingular derivative repairs the construction. In particular four rankings do not derive three spatial dimensions and one temporal dimension.

## 4. Why the sampling hypotheses matter

Start with $n-r_n$ independent uniform points, add $r_n=\lfloor n^{3/4}\rfloor$ distinct equally spaced interior diagonal points and relabel uniformly. This is still exchangeable at each size and has a two-ranking realizer. All rectangle count fractions converge uniformly to area. A fixed $k$-sample hits a planted point with probability at most $kr_n/n$, so all fixed suborder laws converge to those of the unperturbed model. The generating realizer's expected score tends to zero by the same argument with four labels, and $s\ge-30/n$. Yet the total height divided by $2\sqrt n$ is at least $r_n/(2\sqrt n)\to\infty$. Even calibration by total height fails on a positive-area rectangle disjoint from the diagonal, whose height is only $O_P(\sqrt n)$. Exact consistency across sizes has been lost.

There is a sharp order-of-magnitude contrast for adversarial edits. Inserting or deleting $r$ events while preserving the old induced order changes every fixed-region height by at most $r$, by removing the edits from a maximizing chain. Thus $o(\sqrt n)$ edits preserve the normalized limit. Already $\lceil3\sqrt n\rceil$ diagonal insertions force a limiting lower bound of $3/2$ for the full normalized height, against the prediction one. This also shows why convergence of empirical volume, or tests of finitely many patterns alone, cannot establish depth as a clock.

## 5. Scope and sources

The proof uses a known random two-order model [5,6] and a classical probabilistic limit [2]. The extremal score, sampling argument, interior reconstruction bound and edit comparison are derivations here. No priority claim is made. A physical theory still needs to explain the rank structure or an alternative cone, the sampling law, material clocks and the observed dimension. The exact projective law describes nested resolutions, and its infinite dense limit is not itself a locally finite causal set.

1. D. Král’ and O. Pikhurko, [Quasirandom permutations are characterized by 4-point densities](https://arxiv.org/abs/1205.3074), especially Lemma 4 and the proof of Theorem 3.
2. D. Aldous and P. Diaconis, [Hammersley's interacting particle process and longest increasing subsequences](https://sites.stat.washington.edu/jaw/COURSES/EMPIR/593C.06/Hammersley.pdf), on the Hammersley, Logan–Shepp and Vershik–Kerov limit.
3. J. Henson, [Constructing an interval of Minkowski space from a causal set](https://arxiv.org/abs/gr-qc/0601069).
4. S. Johnston, [Embedding Causal Sets into Minkowski Spacetime](https://arxiv.org/abs/2111.09331).
5. G. Brightwell, J. Henson and S. Surya, [A 2D model of causal set quantum gravity: the emergence of the continuum](https://arxiv.org/abs/0706.0375). Their ensemble discussion should be distinguished from the law induced by a random pair of rankings.
6. S. Surya, [The causal set approach to quantum gravity](https://doi.org/10.1007/s41114-019-0023-1), especially the section on two-orders.
