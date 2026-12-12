# Balanced proper arrays in both rectangular limits

**Scope.** Write $T(m,k)$ for [Hardin's A264945](https://oeis.org/A264945), with **m rows, k columns**. Each of m symbols occurs k times, equal horizontal neighbors are forbidden, and first appearances are in sequential order. This last rule picks one labeling out of $m!$ because every symbol occurs. Put $d=m-1$.

1. For each fixed $m\ge3$, as $k\to\infty$,
$$
T(m,k)=\frac{[m(m-1)^{k-1}]^m}{m!}
\frac{\sqrt m}{(2\pi k(m-2)/m)^{d/2}}
\left(1-\frac{(m-1)(m^4+9m^3-42m^2+54m-24)}{12m^2(m-2)^2 k}+O_m(k^{-2})\right).
$$
In particular [A264946](https://oeis.org/A264946) has relative correction $-14/(9k)$ to $27\sqrt3\,8^k/(32\pi k)$. The leading three-row result is Kotěšovec's prediction **already proved** by [Dawson Metzger-Fleetwood, v1](https://www.dawsonamf.com/math/oeis-a264946-asymptotic/v1.pdf); we extend that probabilistic method. We do not establish Kauers and Koutschan's proposed recurrence.
2. For fixed $k\ge2$, as $m\to\infty$,
$$
\frac{T(m,k)}{(mk)!/((k!)^m m!)}
=e^{-(k-1)^2/k}
\left(1-\frac{(k-1)(k^3-k-2)}{2k^3 m}+O_k(m^{-2})\right).
$$
This is a special case of a proper-coloring theorem for m disjoint copies of **any fixed simple graph**, given below. Neither estimate is asserted uniform in the fixed parameter. For completeness $T(m,1)=1$, $T(1,k)=0$ for $k>1$, and alternating rows give $T(2,k)=1$ for odd k, 2 for even k.

These are scoped refinements, not a priority claim. Despite the similar name, [Aurantium's Hardinian arrays](https://github.com/Aurantium-47/hardinian-array-asymptotics/blob/main/main.tex) have monotone unit steps, a diagonal envelope and endpoint constraints, not the balance and horizontal inequality above.

## Fixed height

Take m independent stationary length-k chains with transition $P=(J-I)/(m-1)$, J all ones. They are uniform among labeled proper rows. For $\theta\in[-\pi,\pi]^d$, let u be $(\theta,0)$ minus its coordinate average. The one-row transform is
$$F_k(x)=m^{-1}\mathbf1^t D(x)(P D(x))^{k-1}\mathbf1,\qquad D(x)=\mathrm{diag}(e^{x_j}).$$
Fourier inversion for the first d symbol counts gives balance probability $(2\pi)^{-d}\int F_k(iu)^m\,d\theta$: centering subtracts precisely the desired k per coordinate in the full array. Spectral radius is at most one on imaginary inputs by the max norm. In the equality case a unit-modulus eigenvalue and a maximal component force all components to have the same modulus, then all $e^{iu_j}v_j$ to agree by equality in the triangle inequality (any two indices have a common predecessor). Thus v is constant and all phases coincide, so $\theta=0$. Away from a neighborhood of zero the powers decay uniformly exponentially by compactness and the resolvent formula on a circle of radius below one.

Near zero the simple eigenvalue continuing 1 gives
$F_k(x)=B(x)e^{kL(x)}+O(q^k)$ for some $q<1$, with analytic $L(0)=0$, $B(0)=1$. Indeed the other eigenvalues start at $-1/(m-1)$ and their part is bounded by the same contour argument even on a small complex neighborhood. The eigenvector equation, summed after solving componentwise, gives
$$\sum_j [1+(m-1)\exp(L-x_j)]^{-1}=1.$$
On $\sum x_j=0$ put $S_r=m^{-1}\sum x_j^r$, $a=(m-2)/m$, $b=1-6/m+6/m^2$, $c=a(1-12/m+12/m^2)$. The ratios of derivatives of orders 2,3,4 to the first derivative of $1/(1+(m-1)e^{-z})$ at zero are a,b,c. Equating homogeneous terms yields
$$L= a S_2/2 + b S_3/6 +(a^3/8-ab/4) S_2^2+c S_4/24+O(\|x\|^5).$$
The linear term of $\log B$ vanishes by symmetry. Since $P x=\rho x$ for $\rho=-1/(m-1)$, the variance of the sum of row rewards $x_j$ is
$$S_2\left(k+2\sum_{h=1}^{k-1}(k-h)\rho^h\right)
=S_2\left(ka-2\rho/(1-\rho)^2+O(|\rho|^k)\right).$$
Comparing second derivatives of $\log F_k$ (analytic error exponentially small by Cauchy after shrinking the neighborhood) gives $\log B=(m-1)S_2/m^2+O(\|x\|^3)$.

Set $y=\sqrt{k}u$, with Euclidean volume on the sum-zero hyperplane. The projection of $(\theta,0)$ has Gram matrix $I_d-J_d/m$ of determinant $1/m$, so the Gaussian integral contributes $\sqrt m/(2\pi k a)^{d/2}$. For Y Gaussian on this hyperplane with covariance $(I-J/m)/a$, write $Q_j=\sum_i Y_i^j$. The relative $1/k$ coefficient from exponentiation is
$$
-\frac{m-1}{m^2}E Q_2+
\frac{a^3/8-ab/4}{m}E Q_2^2+
\frac{c}{24}E Q_4-
\frac{b^2}{72}E Q_3^2.
$$
The four moments in order are $d/a,d(d+2)/a^2,3d^2/(m a^2),6d(m-2)/(m a^3)$. For the last, Wick's formula gives $9V_{ii}V_{jj}V_{ij}+6V_{ij}^3$ per pair for covariance V; the first term sums to zero. Substitution proves (1).

For error control, $\Re L(iu)\le -c_0\|u\|^2$ locally for some $c_0>0$, so $\|y\|>\log k$ is negligible to every algebraic order. Inside the ball retain L through degree five and $\log B$ through degree three. The exponent beyond its Gaussian term is $O((1+\|y\|^3)/\sqrt k)=o(1)$ uniformly. Taylor expansion through order $k^{-3/2}$ has remainder bounded by $k^{-2}$ times a fixed polynomial in $1+\|y\|$ against the Gaussian; both odd half-orders integrate to zero by symmetry.

## Fixed width, arbitrary graph

Fix a simple graph on k vertices with $e>0$ edges, w unordered incident edge pairs, and $\tau$ triangles. Permute k copies of each of m symbols uniformly onto m disjoint labeled blocks bearing this graph. Let
$$\lambda=e(k-1)/k,\quad R=\frac{(k-2)(k-3)}{k(k-1)},\quad
H=\frac{k-1}{k}\frac{\binom e2-w/(k-1)-\tau(k-2)/(k-1)}{e}.$$
Then the probability all blocks are proper is
$$
e^{-\lambda}\left[1+\frac{\lambda(H-1/k)+\lambda^2(-2+4/k+R)/2}{m}
+O_k(m^{-2})\right].
$$
For a path $e=k-1,w=k-2,\tau=0$, yielding (2). An edgeless graph has probability one.

Call a block bad if it has a monochromatic edge. For t specified blocks expand each bad event by inclusion-exclusion over nonempty edge subsets, sign $(-1)^{|S|+1}$. A chosen subgraph of rank r (vertices minus components, including isolates) forces r equalities. For $t\le 2+\lceil\log m\rceil$, a collection of total rank s has probability at most $((k-1)/(mk-kt))^s$: expose each component root followed by the remaining vertices in tree order. Rank one in a block means a single edge. Rank two consists of disjoint edge pairs or a connected three-vertex component, the latter with net signed multiplicity $-w+\tau$.

For all single edges, with $(x)_j$ a falling factorial, the probability for one specified edge per block is
$$
\frac{(m)_t(k)_2^t+\binom t2(m)_{t-1}(k)_4(k)_2^{t-2}+\cdots}{(mk)_{2t}}.
$$
The first two terms assign distinct colors or exactly one colliding pair of colors (omit inapplicable terms). For loss j in the number of distinct colors, at most $t^{2j}$ set partitions occur by merging j pairs of classes, and the product of factorials is at most $(k)_2^t$ by submultiplicativity of falling factorials. Thus omitted terms relative to $m^t(k)_2^t$ are $O((1+t)^4/m^2)$ by geometric summation. Expanding the factorial products using $\prod_{i<r}(1-i/N)=1-\binom r2/N+O(r^4/N^2)$ and including $\binom mt e^t$ gives
$$
\frac{\lambda^t}{t!}\left[1+\frac{t/k+\binom t2(-2+4/k+R)}m+
O_k((1+t)^4/m^2)\right].
$$

One rank-two block and the others rank one add $-tH/m$ inside the brackets, up to the same error. Indeed an extra disjoint edge multiplies the leading probability by $(k-1)/(mk)$; a triple instead of a pair multiplies it by $(k-2)/(mk)$. These follow by assigning distinct colors to components of sizes $s_i$, giving leading factor $m^{\#\text{components}}\prod_i(k)_{s_i}/(mk)^{\sum_i s_i}$ with relative error $O_k((1+t)^2/m)$ by the same merging estimate (impossible triples at k=2 contribute zero). Weight by $-(\binom e2-w)$ and $-w+\tau$, divide by e and choose the exceptional block.

Total rank at least $t+2$ adds absolute error $O_k(C_k^t/(t!m^2))$ after the block choices by the exposure bound and at most $2^{et}$ subgraph lists. The same bound with $m^{-2}$ removed controls the entire unsigned t-th term. Hence Bonferroni truncation at $\lceil\log m\rceil$ has error $o(m^{-2})$ by its next term. Extending the displayed exponential sums to infinity is equally harmless. Summing with sign $(-1)^t$ replaces t by $-\lambda$ and $\binom t2$ by $\lambda^2/2$ after extracting $e^{-\lambda}$. This proves the assertion.

## Replays

Run `python3 verify.py` (SymPy for symbolic simplification). It matches 48 A264945 entries and all 20 displayed A264946 entries, checks the symbolic coefficients, and verifies 213 exact bad-block expansions for all 71 nonempty labelled simple graphs on two to four vertices and one to three chosen blocks by canonical colorings. Run `python3 audit.py` for independent fixed-width path and triangle contractions and a literal three-row state count, as explained in [the audit note](audit.md). The numerical comparisons are not used to infer asymptotic coefficients.
