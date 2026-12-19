# The sharp cost of converting directional currents to reciprocal currents

Use the [prescribed-location model](one.md). Let $r$ be the number of **distinct Fermi states**, counting a temperature and chemical potential pair once irrespective of the number of modes or terminals at that state. For $r=1$ the only currents are zero. Assume $r\ge2$.

**Proposed sharp theorem.** If $m$ is the vector of integrated particle and energy currents of any directional device, then
$$
 \boxed{\displaystyle \frac{1}{r-1}\,m}
$$
is realized by reciprocal disjoint swaps on finitely many energy intervals, keeping all states, biases and modes fixed. The same holds with any smaller nonnegative factor. No larger factor works uniformly over devices with $r$ distinct states, even for just $r$ one-mode terminals at one common temperature. The same sharp supremum of factors holds when requiring rational symmetric amplitudes at a single prescribed pole. In that class we guarantee the endpoint too when $r\ge3$, and every smaller factor when $r=2$.

In particular **all attainable current ratios agree between directional and reciprocal scattering** at fixed modes and states when arbitrary positive rescaling is permitted. All zero-current conditions are preserved. This applies to engine efficiencies, refrigeration coefficients of performance and multi-terminal current proportions. Absolute powers can differ. The sharpness example concerns all currents and does not impose the floating-probe constraints of a particular engine.

## 1. A pointwise conversion

At a fixed energy resolve the directional mode routing as a convex combination of permutations by Birkhoff's theorem. Work first with one permutation $\pi$, indexing individual modes by $i$. Let $f_i$ be their occupations. The outgoing current on row $i$ is $j_i=f_i-f_{\pi(i)}$. Call $i$ a source if $j_i>0$ and a sink if $j_i<0$.

For each level $u\in(0,1)$ consider the source and sink lists
$$
 \mathcal A(u)=\{i:f_{\pi(i)}<u<f_i\},\qquad
 \mathcal B(u)=\{j:f_j<u<f_{\pi(j)}\}.
$$
Apart from the finitely many endpoint levels these lists have the same size, by counting how many occupations exceed $u$ before and after the permutation. Match their members bijectively, for instance in index order. For each source $i$ and sink $j$, let $q_{ij}$ be the length of the set of levels on which they are matched. Then
$$
 \sum_j q_{ij}=j_i,\qquad
 \sum_i q_{ij}=-j_j,\qquad
 q_{ij}>0\ \Longrightarrow\ f_i>f_j .
$$
The second sum applies at a sink. Use the reciprocal edge weights $q_{ij}/(f_i-f_j)$ for these positive transfers.

For a fixed source $i$ and a fixed occupation value $b<f_i$, every match to a sink of value $b$ occurs on the same available interval $(b,f_i)$. The source is matched at most once there at each level, so
$$
 \sum_{j:f_j=b}\frac{q_{ij}}{f_i-f_j}\le1 .
$$
The analogous assertion for a fixed sink and a common source occupation follows by the same argument. There are at most $r-1$ other occupation values at this energy, including at crossings. Thus after division by $r-1$ **each mode** has total incident weight at most one. The edges join disjoint source and sink lists, so the fractional matching is a convex combination of integral bipartite matchings. For example, complete its rectangular matrix to a doubly stochastic square by adding dummy rows and columns and apply the same Birkhoff decomposition. Reflect unused modes. Each matching is a symmetric unitary scattering matrix.

These choices are measurable by finite sorting of levels, integration of the lengths between consecutive levels and fixed tie rules in the permutation decompositions. They give the scaled current pointwise in the convex mixture, hence also both desired moments upon integration and summation by terminal. Apply Section 1 of [the prescribed-location theorem](one.md) to the resulting reciprocal mixture. It replaces the mixture by a finite list of deterministic permutation intervals preserving all the integrated moments. Mixing first with reflection allows smaller factors. Applying (1) of that theorem to the reciprocal result gives the exact vector $\rho m$ at a single prescribed pole for every $0<\rho<1/(r-1)$. The rational degree and peak delay are $O((1-(r-1)\rho)^{-1})$ as the endpoint is approached for fixed input data.

## 2. A family forcing the full loss

Use $r$ one-mode terminals at temperature one with chemical potentials $-d_i$ where
$$
 d_1=0,\qquad d_i=t^{r+1-i}\quad (2\le i\le r),\qquad 0<t<1 .
$$
The Fermi occupations are strictly decreasing in the index at every energy. Take the constant cyclic permutation $\pi(1)=r$ and $\pi(i)=i-1$ otherwise. Its integrated particle currents are
$$
 N_1=d_r,\qquad N_i=-(d_i-d_{i-1})\quad (2\le i\le r),
$$
since the full-line integral of a difference at common temperature equals the chemical potential difference. Price the first terminal at zero, all others at $p_i=-1/d_i$, and use no energy prices. If a reciprocal device realizes the vector scaled by $\rho$, its integrated reward must be
$$
 \rho\sum_{i=2}^{r}\frac{d_i-d_{i-1}}{d_i}
 =\rho[1+(r-2)(1-t)].
$$
Every pair $2\le i<j$ makes a nonpositive contribution, since $p_i<p_j$ and $f_i>f_j$. Only pairs involving terminal 1 can pay positively. For $g=-F'$ the log derivative of $g$ has absolute value at most one, hence
$$
 \frac{f_1(E)-f_j(E)}{d_j}=\frac1{d_j}\int_0^{d_j} g(E+s)\,ds
 \le e^t g(E).
$$
The incident capacity of the first terminal is one. Thus even the reciprocal capacity relaxation has total integrated reward at most $e^t\int g=e^t$. Letting $t\downarrow0$ proves that no uniform factor greater than $1/(r-1)$ is possible. This argument already separates the particle currents, and therefore also separates the full vectors containing the energy currents.

The result controls a common radial factor for **every** vector. It need not be the best conversion factor for a particular heat engine. With repeated states the bound depends only on the number of occupation levels, irrespective of the number of channels carrying the flow.

## 3. The sharp local factor at arbitrary occupations

One can sharpen the bound when the actual occupation gaps are known. At a single energy write the distinct levels in increasing order as $x_1<\cdots<x_s$. For each $i$ define
$$
 L_i=\sum_{j<i}\frac{x_{j+1}-x_j}{x_i-x_j},\qquad
 U_i=\sum_{j>i}\frac{x_j-x_{j-1}}{x_j-x_i},
 \qquad B=\max_i\max(L_i,U_i).
$$
When $s\ge2$ the largest scale factor sending **every** directional mode-current vector to a mixture of reciprocal mode currents is exactly $1/B$. The bound continues to hold after aggregation by terminal. It is sharp with one mode per terminal. For $s=1$ simply reflect.

Indeed, on the level interval $(x_j,x_{j+1})$ a source of value $x_i$ can be matched only to a sink of occupation at most $x_j$. Its transmission cost on this interval is at most $(x_{j+1}-x_j)/(x_i-x_j)$. The analogous sink estimate gives $U_i$. The argument in Section 1 now uses $B$ in place of $r-1$.

For the reverse bound choose one mode at each level. For a selected $i>1$, send input 1 to row $i$ and input $j+1$ to row $j$ for $j<i$. Leave every other row unchanged. Give row $i$ price zero and rows $j<i$ prices $-1/(x_i-x_j)$. Assign all unused modes the smallest of these negative prices if their occupation is at least $x_i$, and otherwise the price of the chosen row at their own level. The directional reward is $L_i$. Among reciprocal exchanges a positive reward requires the single selected mode $i$, and each such exchange pays one. Hence capacity caps the reward at one. Reversing all occupations by $x\mapsto1-x$ and negating prices gives the obstruction $U_i$. This proves the exact factor.

In particular $B\le s-1$, and the inequality is strict for $s\ge3$ since a sum of at least two terms has a term strictly below one. The formula involves only ratios of differences and is invariant under positive affine changes of occupations.

## 4. Exact conversion at the endpoint with a prescribed pole

Suppose $r\ge3$. Even at isolated energies with only two levels we have $B<r-1$. At one level no transmission is needed. Consequently Section 3 realizes $w=m/(r-1)$ by measurable reciprocal weights with **strict slack at every mode**, possibly tending to zero slack in the tails. We show that the exact endpoint can be synthesized rationally. In fact, for each fixed nonzero input vector some strictly larger factor works as well.

Consider the undirected graph on terminals whose edges carry positive transmission between distinct states on sets of positive measure in this realization. Remove exchanges between identical states. Ignore edges used only on null sets. Form the product of the reciprocal bodies on the connected components, allowing all modes and all internal pairs in each component. Then $w$ belongs to its relative interior.

For if there were a proper support at $w$, assign its affine prices to the terminals. Its maximizing reward must be zero. To see this, our realization maximizes pointwise almost everywhere, since otherwise choosing maximizing permutations would strictly improve the integral. Its pointwise reward is nonnegative because reflection is available. A strictly positive reward could be increased by scaling the current weights up slightly at that energy, using the slack and the reciprocal capacity relaxation. Therefore it vanishes almost everywhere. Then every pair reward is nonpositive, and every used edge must have zero reward on its set of use. Two distinct Fermi occupations coincide at most once, so prices coincide as affine functions along every graph edge. This makes the support identically zero on the product body, a contradiction.

A small ball in the relative span around $w$ now gives the improvement along its ray. By Section 3 and Section 4 of [the realization theorem](one.md), every point of that ball has a rational symmetric realization at the prescribed pole. For $r=2$ the endpoint factor one can fail, as shown by the [two-terminal step](directional-prescribed.md).

## 5. Small currents need bounded degree

Let $b=m/(r-1)$ and let $R$ be the product body in Section 4 when $r\ge3$. For $r=2$ apply Section 2 of [the realization theorem](one.md) to the reciprocal realization of $b$ to choose a product body $R$ containing $b$ with $b/2$ in its relative interior. In both cases all open segment points from zero to $b$ are in its relative interior.

For fixed input and prescribed pole, **uniformly bounded** degree and delay suffice for the entire factor interval $[0,1/(r-1)]$ when $r\ge3$. For $r=2$ this applies to every closed subinterval excluding one. Away from zero, the assertion follows by covering the compact target segment by finitely many relative neighborhoods in $R$. In each one the simplex and ball argument in the prescribed-location proof uses fixed degree for a smaller concentric ball of targets.

Here is a construction at zero, which can itself be on the boundary. Take $b_0=b/2$. If all currents vanish, use reflection. Otherwise choose a small relative ball of radius $\eta>0$ about $b_0$ inside a simplex of $R$. Realize its vertices using fixed finite lists of permutation intervals and mix with the continuous barycentric weights for $y$ in the ball. The resulting edge probabilities $t_{ij}(\theta,y)$ for unordered mode pairs within groups are constant on a common finite angular partition, in the circle coordinate of the prescribed-location proof. Approximate $\sqrt{t_{ij}}$ by convolution with that proof's positive trigonometric kernel. This gives polynomials $H_{ij}$ in $[0,1]$, of fixed degree, continuous in $y$ and arbitrarily accurate in angular $L^1$ uniformly in $y$. Indeed there are only finitely many fixed jumps. Because the transformed current weights are bounded, the integrated currents computed linearly from the symmetric edge weights $H_{ij}^2$ differ from $y$ by less than $\eta/4$ for sufficiently large fixed degree. These auxiliary weights need not themselves respect capacity.

Let $\lambda=\sqrt{\tau}/2>0$ be sufficiently small. For each pair use the two-mode gate $aI+i(b'X+cY+dZ)$ with
$$
 a=1-\lambda^2H_{ij}^2/2-\lambda^4,\qquad b'=\lambda H_{ij},
$$
$$
 c^2+d^2=1-a^2-(b')^2
   =\lambda^4(2-H_{ij}^4/4-\lambda^2H_{ij}^2-\lambda^4)>0.
$$
Use the identical spectral completion as in the prescribed-location proof with exponent twice the common polynomial degree. The remainder is strictly positive including at infinity, and $c,d=O(\lambda^2)$ uniformly. Form $U$ as the product in each group and take $S=UU^{\mathsf T}$. Ignoring scalar phases on each group, on the boundary
$$
 S=I+2i\lambda\sum_{i<j}H_{ij}X_{ij}+O(\lambda^2)
$$
where $X_{ij}$ has ones at $(i,j),(j,i)$ and zeros elsewhere. Thus each off-diagonal probability is $\tau H_{ij}^2+O(\tau^{3/2})$. We obtain continuous moment vectors $M_\tau(y)\in R$ with
$$
                \|M_\tau(y)/\tau-y\|<\eta/2
$$
for all sufficiently small $\tau$. Brouwer applied to $y\mapsto b_0+y-M_\tau(y)/\tau$ gives $M_\tau(y)=\tau b_0$ exactly. The common exponent is independent of $\tau$, hence so are the degree and delay bounds. This small-current argument applies even to directional input while delivering symmetric amplitudes.
