# Two exponential rates at the square-root scale of permutation patterns

## 1. Results and plan

A uniform permutation of length $n=k+m$ is the host. Sample a uniform $k$-subset of its positions independently of that host. Let $M$ count the occurrences of the resulting relative order type among the $k$-subsets, including the sample. Write $D_{n,k}$ for the number of **distinct** such types, and set
$$
 A(k,m)=\mathbb E\frac{D_{n,k}}{\binom nk}=\mathbb E\frac1M,
 \qquad U(k,m)=\Pr(M=1).
$$
The identity follows by summing reciprocal multiplicities over the occurrences of each type. Logarithms are natural.

**Theorem.** For each $B=A,U$ there is a nonincreasing Lipschitz function $F_B$ on $[0,1/128]$ such that, whenever $k\to\infty$ and $m/k^2\to\alpha$ in this interval,
$$
 \frac1k\log B(k,m)\longrightarrow F_B(\alpha).
 \tag{1}
$$
In particular, these are limits at **fixed positive** quadratic host density, not just expansions valid as the density vanishes. Near zero,
$$
 F_A(\alpha)=-2\alpha+O(\alpha^2),\qquad
 F_U(\alpha)=-4\alpha+O(\alpha^2).
 \tag{2}
$$
Both functions are obtained as limits of finite-dimensional entropy maxima in §7. The cutoff $1/128$ is sufficient, not a proposed threshold.

For example, the probability that the host contains an **independent uniform** pattern of length $k$ is $\mathbb E D_{n,k}/k!$. For $0<\alpha\le1/128$ its logarithm divided by $k$ therefore tends to $2+\log\alpha+F_A(\alpha)$ by Stirling's formula. Section 9 gives a separate elementary large-density result. These are statements averaging over random permutations; they do not assert simultaneous universality, an almost-sure limit or a typical-host pressure.

A finite local computation alone would not prove (1): the event can be exponentially rare. We prove first that deleting certain long and nonlocal alternatives costs a controlled amount **in the logarithm**. This combines an avoidance-conditioned spacing estimate, a percolation bound on connected sets in the two selected orders and a change of measure on the relative order itself. Only then do we reduce the surviving local problem to a finite type count.

## 2. Representatives and Poissonization

Use $k$ selected labeled points uniform independently in the square $[0,k]^2$. The two linear orders of their labels are independent and uniform. In the fixed-size model add $m$ independent uniform omitted points, and in the Poisson model use an independent homogeneous Poisson process of intensity $\alpha$ on the same square. Sorting the ranks of the second coordinate by the first gives the host. By exchangeability the selected position set is independent of the resulting permutation and uniform given the total size.

Give all points independent uniform priorities in $[0,1]$. Among occurrences of a particular type, prefer inclusion of the least-priority label at the first difference, i.e. read the membership bits in increasing priority order, preferring one. Every type has a unique representative almost surely. For $A$ forbid any other occurrence preferred to the sample; for $U$ forbid every other occurrence. By exchangeability, conditional on the unlabeled host and the priorities at its positions the selected subset is uniform, so these avoidance probabilities are respectively $A(k,m)$ and $U(k,m)$. Denote their Poissonized versions by $P_k(\alpha)$, suppressing which rule we are using. In particular $P_k(\alpha)=\mathbb E B(k,N)$ for $N$ Poisson of mean $\alpha k^2$. Adding omitted points cannot invalidate an existing witness, so $B(k,m)$ is nonincreasing in $m$.

An occurrence is the image of a unique injection from the selected points increasing in both orders. Remove its fixed labels and unused omitted labels. If $S$ is the set of moving selected points, write $a=|S|$ and $s$ for the number of used omitted points. A nonidentity map consists of $s$ disjoint nontrivial directed paths of total length $a$, each ending at an omitted point: an increasing injection cannot have a nontrivial cycle. In either order, all vertices of a path lie in a single gap of the fixed labels, by comparison with each fixed label. The occupied gaps, including any occupied exterior gaps, are the **runs**; their selected contents are precisely the maximal consecutive blocks of $S$ in each of the two selected orders. Write $v,w$ for the numbers of runs.

Form the bipartite multigraph on the two run lists, with an edge for each path between its two runs. We need forbid only connected witnesses. Indeed, if a map qualifies, keep only the component containing the least-priority point in the symmetric difference (any component for $U$) and restore all other selected points to fixed points. No kept run contains a discarded active vertex in either order, so all comparisons, injectivity, and the required improvement are preserved. No kept run is split. In particular, for a connected witness
$$
 v+w\le s+1.
 \tag{3}
$$
Connectivity of the run multigraph (not just inequality (3)) is equivalent to connectivity of the moving set $S$ in the undirected multigraph $G$ formed from the two selected-order neighbor paths. Each run is a consecutive block; the two runs of each path are already joined by any selected vertex on it.

Call a witness **pure** if $s=a$, and **mixed** otherwise. In a pure witness each moving label is sent outside the selected set. Let $P_k^0$ be the Poissonized probability of avoiding just the connected pure witnesses. Let $P_k^{(r)}$ retain only these with $a\le r$. We will show, uniformly for $0\le\alpha\le1/127$,
$$
 \frac{\log P_k^0-\log P_k}{k}\longrightarrow0,\qquad
 0\le \log P_k^{(r)}-\log P_k^0\le C k(9/10)^r .
 \tag{4}
$$
The slight extension of the interval is for de-Poissonization.

## 3. A uniform estimate under avoidance

Fix the two selected orders. The vectors of $k+1$ consecutive spacings $X,Y$ including both ends are independent, uniform on simplices of total length $k$. They are independent of the priorities. A chosen family of connected witnesses will be specified by their combinatorial data, order tests, the priority rule and possibly independent marks on the omitted points. No requirement may depend on unused omitted points or on metric distances. Denote its avoidance probability, averaged over spacings, priorities and the Poisson process, by $P(\alpha)$.

We allow the following families and their subfamilies, at any fixed integer $r\ge512$:

* pure witnesses;
* mixed witnesses with $a>r$ and $d:=a-s\le a/128$;
* mixed witnesses with $a\le r$ on at most $L$ prescribed moving sets, $L$ fixed.

The bounds below hold for sufficiently large $k$ depending on $r,L$. With no third class, this dependence is unnecessary. A mark restriction used below either leaves a witness unrestricted or requires every one of its $s$ omitted points to be marked, each point marked independently with probability $t$.

### 3.1 Spacing bootstrap

$P$ is positive (the empty process suffices), analytic in $\alpha$ on the real line near each nonnegative value by the Poisson series, and nonincreasing. Put $D(\alpha)=-\alpha P'(\alpha)/P(\alpha)$. Suppose temporarily that $D(\beta)\le k/4$ throughout $0\le\beta\le\alpha$. Write $h=3/4$. Then, under avoidance, for any nonnegative thresholds $x_i,y_i$,
$$
 \Pr(X_i\ge x_i,\ Y_i\ge y_i\ \forall i\mid\text{avoidance})
 \le e^{-h(\sum x_i+\sum y_i)} .
 \tag{5}
$$

In fact increasing any spacings cannot increase the conditional avoidance probability. Couple the larger box by inserting strips into gaps and filling the new area independently. Every previous forbidden witness survives because the old ranks and priorities are unchanged. Put $u=1-\sum x_i/k$, $z=1-\sum y_i/k$. When either is nonpositive the tail is null for $k\ge1$. Otherwise subtracting the thresholds leaves the two simplices scaled by $u,z$, contributing volume fraction $u^k z^k$. By gap monotonicity and scaling the smaller rectangle back to the original one, the conditional tail is at most
$$
 u^k z^k P(uz\alpha)/P(\alpha)
 \le (uz)^{hk}\le e^{-h(\sum x_i+\sum y_i)}.
$$
The middle inequality integrates the assumed logarithmic derivative bound. Thus the expectation under avoidance of every polynomial in the spacings with nonnegative coefficients is at most its expectation at independent exponentials of rate $h$, by integrating joint upper tails for each monomial. No conditional independence of the spacings is asserted.

### 3.2 Differentiating the avoidance probability

For a fixed $S$ and $d$, there are at most $\binom ad^2$ choices of old arrows: specify the $d$ sources mapping back into $S$ and their $d$ selected images; their pairing is forced by the first order. For the other $s$ sources, regard their outside targets as an ordered tuple indexed by those sources. In each coordinate, if a run of $q$ moving selected points has $\ell$ such sources, its targets must occur in a particular relative order in the interval between the two bounding fixed points or box ends. Writing $G_I$ for that interval length, a sum of $q+1$ spacings, a bound on the target volume is
$$
 V=\prod_{I\text{ in both orders}}\frac{G_I^{\ell_I}}{\ell_I!}.
 \tag{6}
$$
This drops other comparisons and mark constraints, hence is an upper bound, not a factorization assumption about full success. Distinct runs in one order use disjoint sets of spacings.

The Poisson derivative gives
$$
 D(\alpha)\le
 \sum_{\text{choices above}} s\,\alpha^s\,
             \mathbb E[V\mid\text{avoidance}].
 \tag{7}
$$
Here and below it is enough to sum over combinatorially possible choices in the specified families. To see (7), fix the selected locations and priorities. Differentiating the Poisson series inserts one extra point and integrates the decrease in the absence indicator over its location and marks. Such a decrease requires a witness involving that point. Sum over its $s$ possible roles and over all ordered distinct choices of the other $s-1$ target points. Integrating these from the process contributes the usual factor $\alpha^{s-1}$: in the series, choosing ordered points cancels the corresponding falling factorial against the factorial in the denominator, leaving an independent original process. Before insertion, avoidance had to hold; after dropping those $s-1$ chosen points it still holds. The remaining probability is therefore bounded by the original conditional avoidance probability, giving (7) on multiplying by $\alpha$, averaging and dividing by $P$. This argument does not assume that the witness process is Poisson.

There is also a deletion comparison. Turn a specified subfamily on by requiring all its target points marked and moving $t$ from 0 to 1; keep the other witnesses unconditional. Then
$$
 0\le-\partial_t\log P(\alpha,t)
 \le\sum_{\text{switched choices}} s\,\alpha^s
       \mathbb E[V\mid\text{avoidance at }t].
 \tag{8}
$$
Indeed differentiate the independent Bernoulli marks conditional on the finite point set. A pivotal mark must complete a switched witness, and after dropping all its targets the remaining process must avoid. The same ordered-point calculation gives (8), even discarding the factor $t^{s-1}$. Differentiation is justified by the integrable bound given by the number of process points. We will use (5) uniformly in $t$.

### 3.3 A percolation summation and closure of the bootstrap

For independent exponentials of rate $h$ the expectation of a single factor in (6) is
$$
 h^{-\ell}\binom{q+\ell}{\ell}
 \le h^{-q}\binom{2q}{q}\le (4/h)^q/2 ,
$$
using $0\le\ell\le q$, $q\ge1$, and the decreasing central-binomial fraction $\binom{2q}q/4^q$. Hence (5) gives $\mathbb E[V\mid\text{avoidance}]\le (4/h)^{2a}2^{-v-w}$.

For any selected label $i$ and $p=1-1/\sqrt 2$,
$$
 \sum_{\substack{S\ni i\\S\text{ connected in }G}}
 p^{a-1}2^{-v-w}\le1 .
 \tag{9}
$$
Indeed open each edge of $G$ independently with probability $p$. For a given $S$, open a prescribed spanning tree of $S$ and close every edge leaving $S$. At most $2(v+w)$ edges leave, counting parallel edges separately, since each consecutive block has at most two ends. The probability of this sufficient event for the open component of $i$ to equal $S$ is at least the summand in (9), and the different component events are disjoint.

Write $\alpha_*=1/127$ and $z_*=(4/h)^2\alpha_*=256/1143$. For pure witnesses the total upper bound for $\alpha^s\mathbb E V$ at a given connected $S$ is $z_*^a2^{-v-w}$, with expectations here conditional on avoidance. For the second class of witnesses it is at most
$$
 z_*^a 2^{-v-w}\,127^{a/128}
       \left(\sum_{d\le a/128}\binom ad\right)^2
 \le (7 z_*/6)^a2^{-v-w}.
 \tag{10}
$$
The sum is bounded by $128^{a/128}(1+1/128)^a\le384^{a/128}$, and $127\cdot384^2<(7/6)^{128}$. Since $p>7/24$, we have $(7 z_*/6)/p<9/10$.

In (7) the factor $s\le a$ allows us to bound by summing the same volumes without that factor once per root $i\in S$. By (9) the pure contribution per root is at most $z_*$, and the second class costs at most $p(9/10)^r$. The third class contributes at most a constant $C_{r,L}$ **in total**, by (6) and the bound on its prescribed supports. Consequently
$$
 D(\alpha)\le k\big[z_*+p(9/10)^r\big]+C_{r,L}<k/4
$$
for all sufficiently large $k$. This closes the bootstrap: $D$ is continuous, $D(0)=0$, and any first hitting of $k/4$ would contradict this strict bound. It holds uniformly for all the permitted families and mark parameters.

For later use record the following consequences of (7)–(10).

* Since $s\ge1$ we can retain the factor $\alpha/\alpha_*$ in all bounds. Thus $-\partial_\alpha\log P\le C k$ for all sufficiently large $k$. For the pure family the constant is absolute, and $P\ge e^{-C\alpha k}$.
* Integrating (8), deleting the pure witnesses with $a>r$, or all witnesses of the second class, changes $\log P$ by at most $C k(9/10)^r$. Deleting the third class changes it by at most $C_{r,L}$. These costs are additive on successive deletions.
* Deleting all pure witnesses touching a prescribed set of $b$ selected labels (their moving set meets it) changes $\log P$ by at most $C b$. Indeed now sum over these $b$ roots in (9), retaining $s\le a$ and using $\sup_a a(z_*/p)^{a-1}<\infty$.

All estimates concern logarithms and hold **before** averaging over the two orders. In particular the second bound of (4) follows by averaging multiplicative inequalities.

## 4. Removing mixed witnesses on the exponential scale

Fix the first order, let $\sigma$ be the uniform permutation of second ranks, and tilt its law by the probability of avoiding pure witnesses at these orders. The normalizing constant is $P_k^0$. Under this law an event determined by the images under $\sigma$ of $a$ prescribed vertices has probability at most $K^a$ times its uniform probability, for an absolute $K$.

In fact transposing the second ranks of two labels changes the avoidance weight by a factor between $K^{-1}$ and $K$. Delete the pure witnesses moving either label, at bounded logarithmic cost by §3.3. The remaining events agree exactly under the transposition when using the same ordered spacings, priorities attached to labels and omitted configuration. The two labels are fixed in every remaining candidate, their two occupied positions as separators are unchanged, and neither priority is compared. This proves the ratio bound. Given any already exposed ranks, two possible values for the next rank are paired by a transposition preserving those exposures. The next conditional point probabilities are thus at most $K$ times uniform; multiply along exposures.

For any $a,v,w$ the tilted expected number of moving sets of size $a$ having $v,w$ runs is at most
$$
 K^a\,
 \frac{\binom{a-1}{v-1}\binom{k-a+1}{v}
       \binom{a-1}{w-1}\binom{k-a+1}{w}}{\binom ka}
 \le C^a(a/k)^{a-v-w}.
 \tag{11}
$$
The numerator uses the standard block count in each order: compose $a$ into positive run lengths and intersperse separators. For the inequality use $\binom ka\ge(k/a)^a$ and $\binom{k-a+1}{v}\le(ek/v)^v$, with $(a/v)^v\le e^a$, and similarly for $w$.

Fix $r\ge512$. By (3) any mixed witness requires $v+w\le a$. Thus (11) guarantees, with tilted probability at least $3/4$, at most some fixed $L=L(r)$ candidate supports of sizes $a\le r$ for mixed witnesses. For $a>r$ and $d>a/128$, (3) gives $a-v-w\ge d-1\ge a/256$. The probability of any such support up to size $\epsilon k$ is $o(1)$ for sufficiently small absolute $\epsilon>0$. Indeed summing (11) and absorbing at most $a^2$ run counts into $C^a$ gives a summable geometric majorant for $a\le\epsilon k$, while each fixed term tends to zero. On a set of tilted probability at least $1/2$, therefore, all possible mixed witnesses except those with $a>\epsilon k,\ d>a/128$ can be restored at cost at most
$$
 C_{r,L}+C k(9/10)^r
$$
in the logarithm of the conditional avoidance probability, by §3.3.

The remaining witnesses are superexponentially rare even **without** tilting. For completeness, the expected number of connected maps with given $a,s$ is bounded by
$$
 C^a\,\alpha^s k^{s+1-a}.
 \tag{12}
$$
To check this directly, put $f=k-a$ and index the $a+s$ active slots by first-coordinate order. A template specifies which slots are selected, the relative second order, both run cuts and the arrows. In either order a word marking each active slot as domain only, image only or both determines the arrows by matching ranks. The two words and their run cuts have at most $C^a$ choices. Identifying their directed paths costs at most $s!$ possibilities, as matching the paths fixes every vertex. For a fixed template the expected number of placements with $v,w$ runs is
$$
 (k)_{\underline a}(\alpha k^2)^s
 \left(\frac{f!}{(k+s)!}\right)^2
 \binom{f+1}{v}\binom{f+1}{w}.
$$
Here $(k)_{\underline a}$ counts ordered distinct labels. Assign the active labels to first-order slots; the Poisson factorial moment counts the distinct omitted ones. Each coordinate has $f!$ orders of the fixed labels and a choice of occupied gaps among $f+1$, out of $(k+s)!$ combined orders. This calculation does not restrict unused points. Now $(k+s)!/f!\ge(k)_{\underline a} k^s$, $(k)_{\underline a}\ge(k/e)^a$, and $s!/(v!w!)\le 2^{v+w}k^{s+1-v-w}$ by (3). These inequalities give (12). When $a>\epsilon k,\ d>a/128$, summing (12) gives $\exp(-\Omega(k\log k))$.

It follows that
$$
 P_k\ \ge\ \tfrac12 P_k^0
       \exp[-C_{r,L}-C k(9/10)^r]-\exp[-\Omega(k\log k)].
$$
The last term is negligible compared with the first by the pure lower bound of §3.3. Take logarithms, divide by $k$, let $k\to\infty$ and then $r\to\infty$. This proves the first part of (4). In particular it is not necessary to assume that a union bound is accurate relative to the original rare-event probability.

## 5. Local form and a finite alphabet approximation

Fix an integer $r\ge512$. We next show that $k^{-1}\log P_k^{(r)}$ has a limit for each fixed $\alpha\le\alpha_*$. We use absolute constants in earlier sections; from here until returning to (4), constants may depend on $r$ and on any fixed discretization parameters already introduced.

### 5.1 Where a short witness can live

Discard supports containing a first or last selected label in either order, at logarithmic cost $O(1)$ by §3.3. Write $x_i$ for the length of the gap immediately before label $i$ in the first selected order and $y_j$ for the analogous second-coordinate gap. The spacing after the last label in each coordinate plays no role now. Integrate over
$$
 x_i,y_i\ge0,\qquad \sum_i x_i\le k,\qquad \sum_i y_i\le k
 \tag{13}
$$
with normalizing density $(k!/k^k)^2$. In any limiting or rounded configuration with zero gaps keep the selected ranks as specified, even at coincident endpoints; a zero-width gap has no omitted points.

Given these lengths, the omitted points in cell $(i,j)$, the product of the two indicated gaps, have independent Poisson count of mean $\alpha x_i y_j$ across cells. Within each row their first-coordinate fractions in that gap are independent uniforms; likewise for the second-coordinate fractions in each column, independently of the row fractions. The point priorities are independently uniform.

Represent the two linear orders by two independent uniform directed $k$-cycles with independent uniformly chosen cuts. The graph distance below uses both cycles undirected, keeping their direction and color data separately. In a connected pure witness with $|S|\le r$, a target of a source $b\in S$ must have its row index in the consecutive first-order block of $b$ in $S$, or the immediate successor of that block. The analogous assertion holds for its column. Thus each index lies within distance $r$ of its source. It suffices to populate the ordered pairs of indices at distance at most $2r$. There are at most $D_r$ such cells per row or column for some fixed $D_r$ independent of $k$, by degree at most four.

The entire test is local. For each root, list the connected sets of at most $r$ selected vertices containing it and avoiding the cut endpoints. In each coordinate, split such a set into consecutive directed blocks. Choose distinct target points with the required row and column memberships, checking increasing order within each block by gap order and, for coincident gaps, the appropriate fraction order. Different blocks in that coordinate are separated by fixed labels; their absolute ordering need not be known. This is equivalent to the two full order comparisons. For $A$, test whether the smallest target priority is below the smallest priority on $S$; for $U$ there is no such test. Every qualifying support is detected, possibly at several roots. The short pure avoidance event is that all root tests find no witness.

### 5.2 Rounding lengths

Let $J(x,y)$ denote this probability given lengths and orders, averaging over all priorities and cells. It is decreasing in each of the lengths, as in §3. Replace the unnormalized integral of $J$ in (13) by the sum over feasible mesh lengths $0,\delta,\ldots,T$ with weight $\delta^{2k}$, where $0<\delta<1$ is rational and $T\ge2$ is a multiple of $\delta$. Denote the integral by $I$ and this sum by $I_{\delta,T}$, for fixed orders. Then
$$
 \limsup_{k\to\infty}\frac1k
 \left|\log I-\log I_{\delta,T}\right|
 \le C_r\left(\delta+\frac{1+\log T+\log(1/\delta)}{T}\right),
 \tag{14}
$$
uniformly in the orders.

For the upper bound, round down lengths at most $T$ and replace greater lengths by zero, which only increases $J$. In one coordinate at most $k/T$ lengths can be greater than $T$. If there are $l$ such, their volume is at most $k^l/l!$, and all others cost at most $\delta$ each. Thus $I/I_{\delta,T}$ is bounded by the square of
$$
 \sum_{0\le l\le k/T}\binom kl \frac{k^l}{l!\delta^l}.
$$
Using $(e^2 k^2/(\delta l^2))^l$ for the positive-$l$ terms gives the claimed bound. For the reverse inequality, for each feasible mesh vector integrate over the disjoint-interior boxes
$$
 \frac{x_i}{1+\delta}\le \widetilde x_i\le
 \frac{x_i+\delta}{1+\delta}
$$
and similarly for $y$. These satisfy (13), and $J$ there is at least its value at lengths $x_i+\delta,y_i+\delta$ (allowing an enlarged box in this comparison). In the enlarged cells require no extra process points. The extra total area over relevant cells is at most $D_r k(2\delta+\delta^2)$ by the two sum constraints. Hence
$$
 I\ge I_{\delta,T}(1+\delta)^{-2k}
       \exp[-\alpha D_r k(2\delta+\delta^2)].
$$
This proves (14).

### 5.3 Finite priorities, counts and point orders

Use $q$ equal priority bins for the selected and omitted points. In each populated cell delete every point whose bin equals the bin of any selected label within distance $2r$ of the row index. This includes every selected label against which the target can be compared: the source is within distance $r$ of the row, and the connected support has diameter at most $r-1$. Hence no selected-versus-target comparison in a surviving witness needs a tie rule; priority bins suffice. For $U$ this deletion can simply be omitted. Conditional on selected bins the deleted and retained processes are independent. Deletion increases the avoidance probability, while requiring the deleted process to be empty bounds the loss from reversing it by a factor at most
$$
 \exp(C_r \alpha T^2 k/q).
$$
Indeed each of at most $D_r k$ cells deletes a fraction at most $D_r/q$ of its intensity.

Now replace the entire list in a retained cell by the empty list whenever its count is greater than $H$. The probability of avoidance again increases. For each cell this changes only its mass at zero among counts $0,\ldots,H$ and increases that mass by a factor at most
$$
 1+\exp(\alpha T^2)\Pr\{\operatorname{Poi}(\alpha T^2)>H\}.
$$
Multiplying over at most $D_r k$ cells bounds the ratio after truncation, by comparing with the original contributions having no larger list. Conditional on fixed lengths and selected bins, cells are independent before their fraction orders are read.

For clarity, these finite tests can be encoded by a single **finite spin** on each selected label, with a fixed product of vertex weights, and only the two constraints (13) global:

1. The spin stores the two mesh lengths with weight $\delta^2$ per pair, and the selected priority bin with its uniform weight.
2. For each reduced directed walk word of length at most $2r$ in the two cycle generators and their inverses (including the empty word), pre-sample an independent table. For every possible pair of mesh lengths and subset of forbidden bins, its entry is an independently generated capped list of allowed point bins with the just described law: Poisson with intensity $\alpha x_i y_j$ times the allowed fraction, then independent uniform allowed bins, clearing the list when it exceeds $H$. Empty allowed set means empty list. Use as the address of each cell the lexicographically first shortest word from its row to its column in the directed generators and their inverses, using a fixed letter order. Read only the entry for that word at the row and the actual local input. This realizes independent cell lists given the selected information.
3. At each label pre-sample two independent uniform permutations of all slots (word, list index $1,\ldots,H$). For each used slot take the row order from the first permutation at the row, and the column order from the second permutation at the column, using the inverse word for the latter. No two cells ending at the same column have the same inverse word since the generators are bijections. Restrictions to occupied slots give exactly the needed independent fraction orders. No numerical coordinates are retained.

All pre-sampling uses product probabilities, independent of the length weights. Omit zero-weight choices. Every test uses only a bounded radius $R=R(r)$ of the rooted, colored, directed graph and its spins, together with any cut endpoints there. For example radius $10r+10$ suffices, since centers to sources, indices, walk comparisons, blocks and eligibility neighborhoods require only the indicated bounded traversals.

There is an important uniform repair property. The event of no witnesses is preserved by clearing any point lists: the relative order of every retained list of points stays unchanged. For a specified set of $b$ roots, clearing all point tables at vertices within radius $R$ of them guarantees their tests pass, without spoiling any other test. At one vertex the event of entirely empty tables has a fixed probability $\xi>0$ independent of lengths, bins and slot permutations, because there are only finitely many entries. Thus deleting $b$ tests changes the constrained partition sum by a factor at most $\xi^{-C_R b}$. To justify the bound, fix all variables except the tables to be cleared. If any filling passes all undeleted tests then the all-empty filling passes all tests, with conditional probability at least $\xi^{C_R b}$. The length constraints are unchanged.

## 6. Getting rid of cuts, short cycles and the single-cycle condition

Define an **unfolded** test on the radius-$R$ ball of the infinite tree of reduced words in $x,x^{-1},y,y^{-1}$, with the directed edges obtained by appending letters and canceling inverses. Run the same local test there without cuts, interpreting a word's spin by following it in the actual graph from the root. On this tree the two orders locally are directed lines; the consecutive blocks and target tests of §5 require no order comparison between different blocks. Distinct tree vertices reading the same underlying spin are still different tree vertices for this test. At tree neighborhoods away from cuts this is literally the old test. For the unfolded test clearing tables still cannot create a witness, even if it simultaneously clears several copies of the same spin. The repair bound is unchanged.

For two independent uniform permutations as successor maps, the probability that at least $\epsilon k$ vertices have a non-tree radius-$R$ ball is $\exp(-\Omega_{R,\epsilon}(k\log k))$ or smaller, for each fixed $\epsilon>0$. A breadth-first exploration of a bad ball exhibits a cycle of length at most $2R+1$ there, including a loop or a two-edge cycle with distinct parallel edges. Each ball has bounded size. By greedily selecting disjoint bad balls one obtains at least $c_{R,\epsilon}k$ vertex-disjoint such cycles. For a specified ordered list of $l$ disjoint cycles with total length $b$, there are at most $k^b C_R^l$ choices of the vertices, lengths and directed colors. Incompatible prescriptions have probability zero; a compatible one specifies $b_x,b_y$ distinct successor values with $b_x+b_y=b$, of probability
$$
 [(k)_{\underline{b_x}}(k)_{\underline{b_y}}]^{-1}
 \le(e/k)^b .
$$
Cycle edges here are distinct generator edges, not traversals of one edge and its reverse. Divide the count by $l!$ for unordered lists. Since $b\le (2R+1)l$, taking $l$ proportional to $k$ proves the bound. Conditioning the permutations to be single cycles costs only a factor $k^2$ in this probability estimate.

At the fixed finite parameters, each partition sum over spins obeying the length constraints and all tests is between $e^{-C k}$ and $e^{C k}$, uniformly in the graph, by taking all-zero lengths with empty tables for the lower bound and ignoring all restrictions for the upper. On graphs with at most $\epsilon k$ bad roots, delete those tests and the $O_R(1)$ tests near the cuts in both versions. The remaining tests agree exactly. The repair estimate shows the logarithmic discrepancy is at most $C(\epsilon k+1)$. The superexponential exceptional probability permits averaging this comparison, then sending $\epsilon$ to zero. Thus replacing the actual tests by the unfolded ones changes the logarithm of the averaged partition sum by $o(k)$ for independent random cycles.

For the unfolded version we may replace the cycles by independent uniform permutations, not necessarily single cycles, also with logarithmic error $o(k)$. Here is a coupling that controls this change even for exponentially small probabilities. Build a uniform cycle by successively inserting $j=2,\ldots,k$ after a uniformly chosen earlier label. In parallel build a permutation using the same independent insertion choices, except with independent probability $1/j$ insert $j$ as a singleton cycle instead. These have the asserted laws by the unique inverse deletion step. The total number $L$ of singleton exceptions over the two generators is independent of the forced cycles. A common insertion after the same label does not increase successor Hamming distance, since the previous discrepancy at that label, if any, just moves to the new label. Each exception increases it by at most two. Consequently the number of unfolded tests that can differ is at most $C_R L$, allowing also for inverse edges. Deleting those tests on both sides bounds the partition sum ratio between $e^{-C L}$ and $e^{C L}$. Independence from the cycles and
$$
 \mathbb E e^{\pm C L}=
 \prod_{j=2}^k\big(1+(e^{\pm C}-1)/j\big)^2
 =\exp(O_C(\log k))
$$
give the required two-sided averaged comparison.

## 7. The finite entropy maxima

For fixed finite parameters let a type be an assignment of spins on the radius-$R$ reduced-word tree ball passing the unfolded test at its root. Write $w_t>0$ for the weight of the root spin of type $t$, and $x_t,y_t$ for its two lengths. A type $t$ and its $g$-successor type $u$, for $g=x,y$, are compatible if
$$
 t(gv)=u(v),\qquad u(g^{-1}v)=t(v)
 \quad\text{for every reduced word }|v|\le R-1,
 \tag{15}
$$
with concatenations reduced. These are equalities of the indicated spins. A valid spin assignment produces one assignment of types satisfying these local conditions. Conversely, by induction on word length, the spin stored at every word in each type must be the root spin of the vertex reached by that word. This holds also on graphs with loops or repeated visits. Thus the type representation is bijective.

Let $p=(p_t)$ be a probability vector, and $b^x,b^y$ two nonnegative matrices on types, both with row and column sums $p$, supported on the respective compatible pairs. Impose $\sum_t p_t x_t,\sum_t p_t y_t\le1$. With $\mathcal H(q)=-\sum q_i\log q_i$, $0\log0=0$, let
$$
 V_{r,\delta,T,q,H}(\alpha)
 =\max_{p,b^x,b^y}
 \left\{\mathcal H(p)+\sum_t p_t\log w_t
 +\sum_{g=x,y}\big[\mathcal H(b^g)-2\mathcal H(p)\big]\right\}.
 \tag{16}
$$
The type alphabet and its weights also depend on which of $A,U$ is being studied. The count here is the finite permutation-generator type formula of [Bowen, Proposition 2.1](https://arxiv.org/pdf/0902.0174#page=8), recalled explicitly.

For integer counts $n_t=k p_t$ and $m^g_{tu}=k b^g_{tu}$ the contribution to the unnormalized partition sum averaged over the two independent permutations is
$$
 \frac{k!}{\prod_t n_t!}
 \prod_t w_t^{n_t}
 \prod_{g=x,y}
 \frac{(\prod_t n_t!)^2}{k!\prod_{t,u}m^g_{tu}!}.
 \tag{17}
$$
First assign types; for each generator partition each source class by destination type and then match the incoming elements bijectively to each destination class. Divide each permutation count by $k!$. There are only polynomially many count vectors for fixed finite parameters. Stirling's formula gives the upper exponential rate (16), with error $O(\log k/k)$ in each term's normalized logarithm. For the lower bound the feasible polytope is rational, since the lengths are rational. Its rational points are dense by the vertex description, and the objective is continuous. Repeat any feasible rational count vector and fill the fewer than one denominator's worth of remaining vertices with the constant all-empty, zero-length spin type and self-transitions. This type is compatible with itself and contributes zero length. We obtain the lower rate for every $k\to\infty$, not just a divisibility subsequence. The maximum is therefore the true limit of the normalized logarithm for the finite model.

Restoring the spacing density contributes $\lim k^{-1}\log(k!/k^k)^2=-2$. In particular
$$
 F_B(\alpha)=-2+
 \lim_{r\to\infty}\lim_{\delta\downarrow0}
 \lim_{T\to\infty}\lim_{q\to\infty}\lim_{H\to\infty}
 V_{r,\delta,T,q,H}(\alpha).
 \tag{18}
$$
Here $\delta$ is rational and $T$ uses its multiples. More explicitly, for fixed $r$ the differences of the upper and lower normalized log limits of $P_k^{(r)}$ from $V-2$ are bounded by a constant depending on $r$ times
$$
 \delta+\frac{1+\log T+\log(1/\delta)}{T}
 +\frac{\alpha T^2}{q}
 +\log\big(1+e^{\alpha T^2}\Pr\{\operatorname{Poi}(\alpha T^2)>H\}\big)
$$
by §§5–6. For fixed mesh parameters, first send $H$ to infinity and then $q$ to infinity: the last two error terms bound the discrepancies from the corresponding uncapped and continuous-priority models separately, so each preceding model acquires a limit by squeezing. For fixed $\delta$ the resulting exact mesh sum is nondecreasing in $T$ along its multiples (additional length assignments only), and (14) bounds the rates above since $I\le(k^k/k!)^2$. Thus its rate has a limit as $T\to\infty$. Now (14) allows $\delta$ to tend to zero, and finally (4) allows $r$ to tend to infinity. This proves existence and (18) for the Poissonized limit. It is a convergent description, not a claim that optimizing the very large alphabets is efficient.

## 8. De-Poissonization and the slopes at zero

By (4) the Poissonized limit equals the limit for pure avoidance. The uniform log-derivative bound of §3.3 for each order implies that the averaged pure probabilities have $k^{-1}$-scaled logarithms uniformly Lipschitz on $[0,\alpha_*]$. Thus the Poissonized limit there is Lipschitz, nonincreasing, and zero at zero.

For $m/k^2\to\alpha\le1/128$, take fixed $0\le\alpha_-<\alpha<\alpha_+\le\alpha_*$, using $\alpha_-=0$ if $\alpha=0$. By monotonicity and Poisson upper and lower tails at a fixed distance in density,
$$
 P_k(\alpha_+)-e^{-c k^2}
 \ \le B(k,m)\le\
 \frac{P_k(\alpha_-)}{1-e^{-c k^2}}
$$
for some $c>0$ and all sufficiently large $k$. The tails follow immediately from exponential Markov with the Poisson moment generating function. At zero use the trivial upper bound one. The lower subtraction is negligible since the Poissonized probability is at least $e^{-O(k)}$ by (4) and §3.3. Continuity now proves (1) and (18).

For (2) it suffices to consider pure witnesses with $a=1$: restoring pure witnesses with $a\ge2$ costs at most $C\alpha^2 k$ in the logarithm by (8)–(9), keeping the factor $(\alpha/\alpha_*)^2$ in the estimates. Order the selected labels by first coordinate. Write $R_i$ for the selected priority of label $i$ for $A$, and take $R_i=1$ for $U$. Put $\gamma=\mathbb E R_i$, respectively $1/2$ or $1$. The forbidden single replacements of $i$ fill the product of its two immediate-neighbor intervals and the priority interval $[0,R_i)$, up to null boundaries. If $W$ is their union volume, conditional avoidance is $e^{-\alpha W}$. The expected sum of these volumes is $4\gamma k^3/(k+1)^2\le4\gamma k$ by the independent spacing vectors, so Jensen gives the lower bound $\exp(-4\gamma\alpha k)$.

For the upper bound assign any spatial overlap to the earlier selected index before testing priorities, obtaining a lower volume $W'$. Use independent rate-one exponentials $E_i,G_i$, $1\le i\le k+1$, with sums $S,T$ to represent the spacings as $k E_i/S,kG_i/T$, respectively. The two sums are independent of the normalized vectors by change of variables. Write $\sigma_i$ for the second rank of label $i$. Then $ST W'/k^2=\sum_i Z_i$, where
$$
 Z_i=R_i\left[(E_i+E_{i+1})(G_{\sigma_i}+G_{\sigma_i+1})
 -{\bf1}_{i>1,\ |\sigma_{i-1}-\sigma_i|=1}
 E_i G_{\max(\sigma_{i-1},\sigma_i)}\right].
$$
Indeed a double-covered area is one shared gap in each order, and triple spatial coverage is impossible. Let $b_\sigma$ be the number of indicated adjacencies. Conditional on $\sigma$, the sum has mean $\gamma(4k-b_\sigma)$, each second moment is at most $36$, and summands with nonadjacent indices in both orders use disjoint independent variables.

With $\theta=\alpha k^2/(k+1)^2$, Jensen conditional on normalized spacings, priorities and $\sigma$ gives $\mathbb E e^{-\alpha W'}\le \mathbb E e^{-\theta\sum Z_i}$. Greedily color the degree-at-most-four neighbor graph with five colors. Hölder over these colors, independence within each, and $e^{-y}\le1-y+y^2/2$ for $y\ge0$ give
$$
 \mathbb E[e^{-\theta\sum Z_i}\mid\sigma]
 \le \exp[-\theta\gamma(4k-b_\sigma)+90 k\theta^2].
$$
Finally, prescribing any $j$ adjacent position pairs to have consecutive ranks forces each resulting path to form a monotone interval of ranks. Contracting the paths and choosing at most $2^j$ orientations gives
$\mathbb E\binom{b_\sigma}j\le\binom{k-1}j 2^j(k-j)!/k!\le2^j/j!$.
Thus $\mathbb E e^{\theta\gamma b_\sigma}\le\exp(2(e^{\theta\gamma}-1))$. This contributes $o(k)$ in the logarithm. We obtain (2).

## 9. A separate large-density bound for the mean

For orientation, a direct sequential argument gives the other end of the mean problem. Put
$$
 c_{\rm pair}=\frac38(1+\log 3).
$$
If $m/k^2\to\alpha>c_{\rm pair}$, even the worst **prescribed single** target permutation of length $k$ occurs with probability tending to one, uniformly in that target. Consequently for $\alpha\ge c_{\rm pair}$,
$$
 \lim_{k\to\infty} k^{-1}\log A(k,m)=-2-\log\alpha .
 \tag{19}
$$
We include the equality point only for the exponential rate. This sufficient constant is not optimized.

Indeed read independent uniform values sequentially; their relative order is the host. Pair target value ranks $(1,2),(3,4),\ldots$ and allocate to each pair an interval of length $2/k$, in increasing order, leaving an interval of length $1/k$ for a final singleton if needed. Seek the target entries in their prescribed position order. At the first request in each pair accept the first observation in the lower two thirds of its interval if the smaller is requested first, or the upper two thirds otherwise. At the second request accept the first observation on the correct side of the first accepted value within that interval.

Fresh observations after each acceptance are independent uniforms. Equivalently use independent random streams for successive requests, stopping each at its first success. The first hit within a pair is uniform in its acceptance interval and independent of its wait. Measuring from the chosen end in units of the whole pair interval, its relative distance $u$ is uniform in $[0,2/3]$. Thus the expected sum of the two waits is
$$
 \frac{k}{2}\left(\frac32+\frac32\int_0^{2/3}\frac{du}{1-u}\right)
 =\frac{3k}{4}(1+\log 3).
$$
Pair totals are independent even for interleaved requests by the independent streams representation, and have second moment $O(k^2)$ because even the second acceptance probability is at least $2/(3k)$. The total mean is $c_{\rm pair} k^2+O(k)$ and variance $O(k^3)$. Chebyshev proves the uniform single-target claim. Averaging over the independent uniform target and using Stirling proves (19) for strict inequality. At equality the upper bound uses $D_{n,k}\le k!$; the lower bound follows from monotonicity of $A$ by comparison with a slightly larger density. This does not determine $F_U$ at high densities.

## 10. Context and limits

The method uses the representative and path viewpoints in the companion *Distinct permutation patterns above the square-root scale* and the [uniform-host paper](https://github.com/blakestone-x/math/blob/e8d8dad777eb1eac69571bc30386680cc2876619/Random-Permutation-Patterns/mean-variance-and-limit-law-1619/theorem.md). The small-density expansions without a fixed-density limit are related to *Sparse recurrence of permutation patterns: real moments, uniqueness and large deviations*. The order-type counts, avoidance estimates and passage to a fixed positive density have been proved here directly. Formula (17) is an application of [Bowen's finite weight count](https://arxiv.org/pdf/0902.0174#page=8), not a new entropy identity.

For comparison [He and Kwan, Theorem 1.3](https://arxiv.org/pdf/1911.12878#page=2) obtain simultaneous containment of a specified family of asymptotically full proportion at host length $20k^2$, and the [Chen–Wang preprint](https://arxiv.org/abs/2610.13530) gives simultaneous universality at $32k^2$. These are different quantifiers from the one-target statement of §9. Related background on distinct patterns includes [Fokuoh](https://dc.etsu.edu/etd/3461/) and [Borrás-Serrano et al., v1 §4](https://arxiv.org/pdf/2601.13194v1#page=20), the latter [subsequently withdrawn](https://arxiv.org/abs/2601.13194); no bounds from that paper are used.

Searches on 2026-12-12 covered random pattern containment, repetition, growing pattern counts, quadratic-scale random universality, distinct subsequences and combinatorial entropy for free permutation generators. They did not establish a previous equivalent fixed-small-density rate formula. No intermediate-density limit, sharp cutoff, analytic expansion beyond (2), or priority claim is made.

Run `python3 -I -B verify.py` and compare [replay.txt](replay.txt) for finite diagnostics. The proof does not use extrapolation or numerical estimates.
