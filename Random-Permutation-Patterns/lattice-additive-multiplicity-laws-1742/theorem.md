# Lattice laws for additive statistics of permutation-pattern multiplicity

## 1. Statement and scope

Let $\Pi$ be a uniform permutation of $k+m$ letters. Sample a uniform $k$-subset of positions independently of the host. Let $P$ be its pattern and $M$ the number of $k$-subsets with that pattern, including the sample itself. Thus we sample an **occurrence**, not a uniformly chosen distinct realized pattern. Equivalently take $k+m$ labeled iid uniform points of the unit square, use second-coordinate ranks in first-coordinate order, and select an independent uniform $k$-subset of labels. Let $\mathcal S$ record the selected labels and their locations. Write
$$
 k\to\infty,\qquad 0\le m=o(k^2),\qquad
 \rho=m/k^2,\qquad \gamma_b=k\rho^b,\qquad e_b=\rho+\gamma_{b+1}.
$$

Fix a completely additive function $f:\mathbb N_{\ge1}\to\mathbb Z^r$:
$$
 f(ij)=f(i)+f(j)\quad\text{for all positive integers } i,j,\qquad
 \|f(p)\|\le C(\log_2 p)^s\quad\text{for every prime }p                 \tag{1}
$$
for fixed $C$ and integer $s\ge1$. The norm can be Euclidean. Put $X=f(M)$ and $\mu=\mathbb EX$.

**Theorem.** The finite jump list and nonnegative rates in §2 define a sum
$$
 Z=\sum_{g\in G} u_g Z_g,\qquad Z_g\sim\operatorname{Poisson}(\lambda_g)
                   \quad\text{independently}.                       \tag{2}
$$
The list of vectors $u_g\in\mathbb Z^r$ is fixed once $f$ and the finite choices in §2 are fixed. The parameters use the true unconditional mean vector $\mu$, not host-specific centers. Then
$$
 d_{\rm TV}(\mathcal L(X),\mathcal L(Z))\to0 .
$$
The same conclusion holds for the conditional law given $\mathcal S$ or given $P$, in probability and in mean over the conditioning variable. For the conditional law given $\Pi$ it holds in probability and in mean **if and only if** $f(2)=0$ or $m/k$ has no subsequential limit in $(0,\infty)$. These are separate conditionings. In particular all conclusions hold throughout $k=o(m)$, $m=o(k^2)$, even when $m$ exceeds every fixed power $k^{2-\eta}$, $\eta>0$, eventually.

**Consequences.**

* For $\Omega(M)=\sum_p v_p(M)$, the number of prime factors with multiplicity, the approximating law is simply $\operatorname{Poisson}(\mathbb E\Omega(M))$.
* For the nine primes $p\le23$, the exponents $(v_p(M))_p$ are jointly approximated in total variation by **independent** Poisson variables of their respective actual means. The same is true for any sublist. For a sublist omitting 2, conditioning on the host works without a lower growth restriction on $m$.
* In general, distinct coordinates need not be independent, and even after the real span has stabilized a new jump may be required. Section 7 gives a two-dimensional example with a surviving random class modulo a sublattice of index six, and a general finite-group consequence.

These statements concern fixed statistics; they do not give total variation for the **whole integer $M$** arbitrarily close to quadratic growth. Nor does the use of $\mu$ assert a short formula for it throughout that range. Counting finitely many occurrence masks and hosts defines it exactly but need not be efficient.

## 2. Which jumps to retain

We use the following proofs. The hashes identify the mathematical inputs independently of their file locations.

* [Hierarchy, §§2–5 and the support table](../prime-divisibility-threshold-hierarchy-1680/theorem.md), SHA-256 6855bd447b3bfb3c49d345810b4cbf57e89e385c8cbfe8c7887c94784ccf5f48.
* [Single, §§2–5](../prime-valuation-gaussian-1692/theorem.md), SHA-256 c4b20163fb5b2a2a1c9974f67e19d7c049ae22ef4ebc55be2de8589862d2accf.
* [Components, Theorem 1 and §§2–6](../poisson-multiplicity-total-variation-1729/theorem.md), SHA-256 b6509efd3cd366e1cce891c2f748ccbadcca55b32c32cdfac1a955f7809e07af.
* [Weighted, Theorem B](../weighted-multiplicity-1626/theorem.md), SHA-256 972ec29f8c8ec717aebdceb23f28612cf507217d96d3693de09bf1cd4d0fff9e, only for the failure of deterministic host convergence at positive finite ratios.

A **leading marked tree** $T$ has two ordered lists of runs, with a bipartite tree joining them. An edge is a cell containing one selected mark and one or more outside slots. Each run orders all slots in its incident cells, so the same slots have two orders. Identify the slots by first total order, without quotients by reversal or interchange. A choice takes one slot per cell and respects, in each run, the order of its marks. Every slot must occur in some choice. Let $b(T)$ be the total number of outside slots, $d(T)$ the number of choices and $a_T=1/(v!w!)$ with $v,w$ the two run counts. In particular $2\le d(T)\le2^{b(T)}$, and at each positive cost there are finitely many trees.

Write $w_T=f(d(T))$. Define the ascending sequence of integer lattices
$$
 L_0=\{0\},\qquad L_b=\langle w_T:b(T)\le b\rangle_{\mathbb Z},
 \qquad L=\langle f(p):p\text{ prime}\rangle_{\mathbb Z}.
$$
Every $w_T$ belongs to $L$, and a single cell with $p-1$ outside slots realizes $d=p$. Hence the union of the $L_b$ is $L$. A subgroup of $\mathbb Z^r$ has a finite integer basis: project onto one coordinate, lift a generator of its image when nonzero, and induct on the kernel. Thus fix any $B\ge1$ with $L_B=L$. There is no claim of an effective stopping test for arbitrary black-box $f$. For $L=\{0\}$ all laws are the point mass at zero and the list is empty.

For each cost $1\le b\le B$, group the cost-$b$ trees by their cosets $w_T+L_{b-1}$. Keep the **nonzero** cosets which occur. The index $g$ records both the cost $b_g=b$ and the coset. Choose any representative $u_g$ in that coset, and write
$$
 A_g=\sum_{T\ {\rm in\ group}\ g}a_T,\qquad \lambda_g^0=A_g\gamma_{b_g}.
$$
Thus $u_g$ need not be the jump of one actual tree. For discarded trees use representative zero. By induction the $u_g$ of cost at most $b$ generate $L_b$ over $\mathbb Z$. In particular each difference between a tree jump and its representative is a fixed **integer** combination of strictly earlier representatives.

Scan the list by increasing cost, breaking ties arbitrarily, keeping a vector when it increases the **real** span. Let the resulting basis be $(u_j)_{j\in I}$ indexed by a subset $I\subset G$. On $\operatorname{span}_{\mathbb R} L$ let $\ell_j$ be its dual coordinate maps. Thus $\ell_j$ annihilates every tree jump and every representative of cost strictly smaller than $b_j$. Set
$$
 \mu_0=\sum_g u_g\lambda_g^0,\qquad
 \lambda_g=
 \begin{cases}
   [\lambda_g^0+\ell_g(\mu-\mu_0)]_+,&g\in I,\\
   \lambda_g^0,&g\notin I.
 \end{cases}                                                        \tag{3}
$$
Here $[t]_+=\max(t,0)$. The full list $G$, not just $I$, occurs in (2). The real basis is used only to distribute a deterministic mean correction. The integer groups determine which increments have to survive that correction.

## 3. Controlling the part outside a fixed catalogue

Let $S$ be the selected labels. The following recalls the graph representation in Hierarchy and Single. Vertices are nonidentity injections from $S$ into the full set preserving both orders, with connected moving support in the graph joining consecutive selected labels in either order. Distinct vertices conflict if their moving supports intersect or are adjacent, or they use a common outside target. Such a common target already forces touching supports. Splitting order-preserving injections into connected maps gives precisely the independent sets in this conflict graph. Consequently $M$ is the product of the independent-set counts of its components.

For a connected collection of vertices take the moving sources in their union and all used outside labels. These are its active slots. In each order its runs are the occupied gaps of the selected labels fixed by every vertex. A collection is regular at cutoff $B$ if it uses at most $B$ outside labels, its run graph is a tree and each nonempty cell has one selected source and at least one outside label. This is equivalent to the regularity test of Single §2 since all arrows stay in their cells and each active target is used. Regularity is hereditary for connected subcollections. A regular whole component has the leading marked tree on its support and contributes exactly its $d(T)$ to $M$. Write $C_T$ for the counts of these whole components, for all $T$ of cost at most $B$, and $c_T=\mathbb EC_T$. Define the residual
$$
 R=X-\sum_{b(T)\le B} w_T C_T.
$$
It is the sum over **exceptional** components of $f$ of their individual factors. We will use
$$
 c_T=a_T\gamma_{b(T)}+O(e_{b(T)}),\qquad
 \mathbb E\|R\|+\mathbb E\|R-\mathbb ER\|^2=O(e_B).                 \tag{4}
$$
All constants in this paper may depend on $B,f$ and the fixed list choices, never on $k,m$.

For the first bound use Hierarchy (5) and (8) at cutoff $b=b(T)$, since every planted tree of that cost inside a regular component there equals that component. Replacing $(m)_{\underline b}$ by $m^b$ in (8) costs $O_b(\rho)$: it is exact at $b=1$ and otherwise costs $O_b(\rho^{b-1}/k)$ for $m\ge1$. The relative $O_b(1/k)$ error in the formula with the falling factorial gives another $O_b(\rho)$. For $m=0$ all counts vanish.

Here are details for the second bound, including the use of polynomial growth in (1). Complete additivity gives $\|f(t)\|\le C(\log_2 t)^s$ by prime factorization. A component of $n$ vertices therefore contributes at most $Cn^s$ in norm, since it has at most $2^n$ independent sets. One cannot simply treat its change on deleting a vertex as bounded.

First remove nondirect vertices, those having a moving arrow onto a selected label. Recompute the residual $R_*$ on the induced direct graph. Let $D$ count vertices of the full graph in components hit by a nondirect vertex. By summing the component bound before and after removal,
$$
 \|R-R_*\|\le 2 C D^s .
$$
For each fixed integer $h\ge1$, $\mathbb E D^h=O_h(\rho)$. To see this, as in Single §4 bound $D$ by the sum over nondirect vertices $Q$ of $1+W_{\operatorname{supp} Q}$, where $W$ counts reachable direct vertices starting with a support touching the given set. A path to a direct vertex has a last nondirect vertex. Expand the $h$th power into ordered tuples, allowing repetitions. Given the orders of the selected labels and the outside labels used by the tuple, its occurrence is determined. The product of reach weights is bounded by the $h$th power of one plus the reach from the union of the supports. By Single (7) this costs at most a fixed exponential in the number of active labels, uniformly in those orders. Each cluster of the tuple contains a moving selected-to-selected arrow and hence has more moving sources than arrow components. By the fixed-length count of Single §2, including its interleaving bound, each such cluster costs $O_h(\rho)$ with the exponential weight. There are at most $h$ clusters, proving the assertion. Taking $h=s,2s$ handles both the first moment and the mean-square change.

In the direct graph, from each exceptional component grow a connected witness of $\min(2^B,n)$ vertices starting at any specified vertex of that component. It is exceptional, since a regular collection admits at most $2^B-1$ distinct vertices. Conditional only on the relative orders determining the witness, $n^s$ costs at most an exponential in its active size by the reach estimate Single (7). Sum over all such exceptional witnesses, dropping component maximality. The weighted one-cluster bound of Single §2 gives $\mathbb E\|R_*\|=O(e_B)$.

For variance, use the reversible deletion argument of Single §5 coordinate by coordinate. We specify how it applies. For deleting an omitted point touch original maps using it, and no reduced maps. For a selected point touch original maps moving it or any immediate selected neighbor in either order, and reduced maps moving an immediate neighbor of its insertion location. The untouched subgraphs coincide and their common vertex families have unchanged run data, by the separator argument preceding Single (11). Common untouched whole components cancel. An untouched exceptional component absorbed in the other graph is contained in a touched exceptional component there by heredity. Since absorbed pieces are disjoint and $s\ge1$, their $s$th size powers sum to at most the containing size to the same power. Thus the change is bounded by a constant times the sum of $n^s$ over touched exceptional components **on both sides**.

Square the two sides separately and grow the preceding witnesses from touched vertices. Single §5's pair count applies unchanged: reach is used with moment $2s$ to pay the size powers, conditional on the orders of the selected labels and the witnesses' targets, also including the unavailable insertion location on the reduced side. The number of vertices in a witness stays bounded by $2^B$, independently of this moment. One-cluster pairs are exceptional, and in two-cluster pairs each cluster is exceptional. Summed over possible deletions, the one-cluster cost has at most a polynomial in active size as extra factor; two clusters gain $1/k$ up to such a polynomial by the common-neighbor or insertion-rank count in Single §5. These polynomials are absorbed into the exponential weights. The reversible deletion variance bound, Single (10), therefore gives $O(e_B+e_B^2/k)=O(e_B)$. This proves (4). No high moment bound conditional on a **maximal** component is required.

By (4), the annihilation property of $\ell_j$ and the cost ordering,
$$
 |\ell_j(\mu-\mu_0)|=O(e_{b_j}).                                 \tag{5}
$$
Indeed at cost $b_j$ replacing each $w_T$ by its representative (possibly zero) changes it by a vector annihilated by $\ell_j$. The count errors there are $O(e_{b_j})$ and the entire contribution of higher costs plus the residual is $O(e_{b_j})$. It follows that each $\lambda_g=\lambda_g^0+O(e_{b_g})$. Before clipping, the mean in (3) gives exactly $\mu$. Clipping changes that mean by $o(1)$: on divergent $\gamma_{b_g}$ the correction is $o(\gamma_{b_g})$, and on bounded scales it is $o(1)$. Here and below one may take further subsequences with all finitely many scales converging in $[0,\infty]$.

## 4. Smoothing the actual statistic

In this and the next section suppose $k=o(m)$. Along a further subsequence let $D$ be the largest cost at most $B$ with $\gamma_D\to\infty$, taking limits of all scales as above. Thus $1\le D\le B$. Put $G_D=\{g\in G:b_g\le D\}$. For a conditional law $\alpha$ of $X$ given $\Pi$ or $\mathcal S$, and integers $h_g$, we claim
$$
 d_{\rm TV}\left(\alpha,\alpha+\sum_{g\in G_D}h_g u_g\right)
 \le \epsilon+C'\sum_{g\in G_D}\frac{|h_g|}{\sqrt{\gamma_{b_g}}},       \tag{6}
$$
where $+$ denotes translation and $\epsilon\in[0,1]$ tends to zero in mean, uniformly in the sense that the **same** $\epsilon$ works for all shifts. The law of $Z$ satisfies (6) with zero $\epsilon$ by independence and the Poisson unit-shift estimate, since $\lambda_g\sim A_g\gamma_{b_g}$ on these scales. For a unimodal integer mass function the TV distance to its unit shift is its largest atom by telescoping. For Poisson of large mean $\lambda$ this is $O(1/\sqrt\lambda)$ by Stirling's bound.

For $X$ we need the actual guarded frames from Components §§4–5, not merely its total-variation conclusion for counts. Recall their properties. For each type of cost at most $D$, with probability tending to one there are at least a positive constant times $\gamma_{b(T)}$ independent fair switches on disjoint components, simultaneously for all these types. Given selected locations the switches exchange an outside slot of an enlarged component with an unused mate, by pairing candidate draws. Given the host they exchange a selected mark with a guarded optional mate in a mask frame. The tests securing the switches precede the coins. In both constructions all exterior vertices **and** their conflicts are invariant for every orientation. In particular this is true of exterior exceptional components, irrespective of their size.

With the switch on there is a whole tree $T$. Off, in the first construction restrict the local graph by deleting maps using its designated outside slot: remaining components are regular by heredity and use fewer outside labels. In the second construction remove the optional mark's entire cell; the remaining forest gives regular components, again of smaller cost, by Components §5. The lists of resulting types depend only on $T$ and the chosen frame construction. Thus the step in $X$ itself is
$$
 \Delta_T=w_T-\sum_{b(U)<b(T)} h_{U,T}w_U
$$
for fixed nonnegative integers $h_{U,T}$. This uses (1) and the full product of independent-set counts, not a truncation ignoring the exterior. Once all other data and coins are exposed, the retained switches give a fixed offset plus independent binomials with these steps. A binomial with $N$ fair trials costs $O(1/\sqrt N)$ in TV for a unit shift, again by unimodality.

The triangular identity expresses every $w_T$ as an integer combination of switch steps of cost at most $b(T)$, without dividing by a lattice index. In turn $u_g\in L_{b_g}$ is an integer combination of such $w_T$ at costs at most $b_g$. Lower-cost scales are larger. Implement the whole translated vector in a good frame by translating these binomials, using the triangle inequality and taking deterministic images. On a bad frame pay one, only once. Mixing over the remaining frame gives (6) with $\epsilon$ the conditional failure probability. Its mean tends to zero. This proves the claim.

## 5. Coupling modulo the earlier lattices

Fix either of the conditionings in §4. By Components Theorem 1 there is a coupling of the component vector $(C_T)$ to independent Poisson variables $N_T$ of means $c_T$ with mismatch probability tending to zero. More precisely, use the same deterministic Poisson product law given the conditioning data, and couple maximally on the countable vector space, retaining the original $X,R$ together with $(C_T)$. The mean mismatch probability is the expected conditional TV distance. This construction does not assert that $R$ is independent of the Poisson variables.

Let $N'_g$ sum the $N_T$ in group $g$, of total mean $c'_g$. These group sums are independent. By (4)–(5),
$$
 |c'_g-\lambda_g|=O(e_{b_g}).
$$
Use independent Poisson increments if increasing a mean and independent thinning if reducing it, separately for each group, to obtain the $Z_g$ in (2). Given the conditioning data the $Z_g$ have their required joint product law. Each $N'_g-Z_g$ is a signed Poisson variable with absolute mean parameter $|c'_g-\lambda_g|$; independence from the original list is not required.

For each tree let $\bar w_T$ be its representative or zero. Choose fixed integers $a_{g,T}'$ with
$$
 w_T-\bar w_T=\sum_{b_g<b(T)} a_{g,T}' u_g ,
$$
possible by §2. Define
$$
 Q_g=N'_g-Z_g+\sum_{b(T)>b_g} a_{g,T}' N_T .
$$
On the matching event $C=N$ we have
$$
 X-Z=R+\sum_g u_g Q_g.                                             \tag{7}
$$
Regardless of matching,
$$
 \mathbb E|Q_g|=O(e_{b_g}),\qquad
 \operatorname{Var} Q_g=O(e_{b_g}),\qquad
 \mathbb ER+\sum_g u_g\mathbb E Q_g=\mu-\mathbb E Z=o(1).           \tag{8}
$$
Indeed the higher-cost terms have total parameter $O(e_{b_g})$ by (4), and the first two bounds follow by the triangle inequality in first and centered second moments on a fixed finite list. The expectation identity uses $\mathbb EN_T=\mathbb EC_T$, not an expectation conditional on matching. A large deterministic carry into an earlier lattice is allowed.

We show that except on events of probability tending to zero, the difference (7) can be represented in the form
$$
 \sum_{g\in G_D}u_g H_g,\qquad
 H_g=o_{\mathbb P}(\sqrt{\gamma_{b_g}})\ \text{integer}.             \tag{9}
$$
To keep the mean cancellations in (8) without losing lattice information, round each $\mathbb E Q_g$ to a nearest integer $q_g$. For $g\notin G_D$ we have $e_{b_g}=o(1)$, so $q_g=0$ eventually and $Q_g=0$ with probability tending to one. For $g\in G_D$,
$$
 Q_g-q_g=O_{\mathbb P}(1+\sqrt{e_{b_g}})=o_{\mathbb P}(\sqrt{\gamma_{b_g}}).
$$

If $D<B$, then $e_B=o(1)$, so $R=0$ with probability tending to one by (4) and integrality. Put $r_0=0$. If $D=B$, choose $r_0\in L$ within bounded distance of $\mathbb ER$ by rounding its coefficients in a fixed integer basis of $L$. In this case $R-r_0\in L=L_D$ and
$$
 \|R-r_0\|=O_{\mathbb P}(1+\sqrt{e_B})=o_{\mathbb P}(\sqrt{\gamma_B}).
$$
This gives a representation of $R-r_0$ with integer coefficients at most $C'\|R-r_0\|$ in absolute value on the $u_g$ of $G_D$: express a fixed integer basis of the lattice by these generators and use boundedness of the real inverse coordinate map on its span. The zero lattice case is immediate.

In both cases $r_0+\sum_g u_g q_g$ is a **bounded deterministic** vector in $L_D$, by (8) and bounded rounding errors. It has bounded integer coefficients on $G_D$ by the same argument. Combining these representations yields (9). In particular, smallness in the ambient real norm was not used to infer vanishing of a class modulo a proper sublattice. Bounded-scale classes are matched before smoothing, and the divergent costs generate their own integer lattice.

For a fixed $\delta>0$ let $U$ be an independent sum of $u_g$ times discrete uniforms on $[-h_g,h_g]\cap\mathbb Z$, $h_g=\lfloor\delta\sqrt{\gamma_{b_g}}\rfloor$, for $g\in G_D$, all independent. By (6), adding $U$ costs at most $O(\delta)+o(1)$ in expected conditional TV for either law. To compare the smoothed laws, condition further on the coupled pair. Where (9) holds the distance of the two translated uniform sums is at most
$$
 \min\left(1,\sum_{g\in G_D}\frac{|H_g|}{2h_g+1}\right)
$$
by comparing before the linear projection. This tends to zero in mean for fixed $\delta$ by boundedness. Pay one on the exceptional events in (9). An empty sum needs no smoothing. By mixing and the triangle inequality the limsup of the original expected conditional TV distance is $O(\delta)$, so let $\delta\downarrow0$. This proves the result given $\Pi$ or $\mathcal S$ when $k=o(m)$. Conditional Jensen gives it for $P$, which is measurable from $\mathcal S$, and for the unconditional law.

## 6. Bounded omission ratio and the host obstruction

Suppose now $m=O(k)$. Then $e_1=O(1/k)$ and (4) at cutoff one gives
$$
 \mu=4 f(2)m/k+O(1/k).
$$
Indeed at cost one there are four marked trees of weight one, all with two choices. By (3)–(5) the law in (2) is within $o(1)$ in TV of
$$
 f(2)\operatorname{Poisson}(4m/k).                               \tag{10}
$$
At this first cost there is only one possible nonzero representative $f(2)$, and all higher rates are $O(1/k)$. Poisson parameters differing by $o(1)$ can be coupled by adding an increment of that mean difference.

Here is a direct conditional argument for these scales. Given the selected locations let $p_*$ be the probability that a fresh uniform target can replace at least one selected point, fixing all others. Let $H$ count the targets in the sample of $m$ outside points with this property. Thus $H$ given $\mathcal S$ is binomial with parameters $m,p_*$. Off the event of an exceptional component at cutoff one, $M=2^H$, since every component is one single substitution with its own target. By Hierarchy (5) the exceptional event has probability $O(e_1)$.

Let the two lists of selected spacings, including endpoints, be $D_0,\dots,D_k$ and $D'_0,\dots,D'_k$. If $\pi$ is the selected permutation, write
$$
 q=\sum_{i=1}^k(D_{i-1}+D_i)(D'_{\pi(i)-1}+D'_{\pi(i)}).
$$
This is the conditional mean number of possible replacements by one fresh target: that target must lie between the immediately preceding and following fixed neighbors on both axes. End gaps use the unit square boundaries. Thus $q\ge p_*$. Every extra possibility at a multiply usable target belongs to an exceptional component: these maps share their target and a regular component at cost one has just one vertex. Hierarchy (5) gives $m\mathbb E(q-p_*)=O(e_1)$.

Given $\pi$, the spacing lists are independent uniform simplex vectors, since each ordered sample has constant density and the label orders are independent of the spacings. In either list, a coordinate has mean $1/(k+1)$ and the product of coordinates $i,j$ has mean $(1+\mathbf1_{i=j})/((k+1)(k+2))$ by integrating the constant density. Consequently
$$
 \mathbb E q=\frac{4k}{(k+1)^2},\qquad \operatorname{Var}q=O(k^{-3}).
$$
In the second moment the numerator over $((k+1)(k+2))^2$ is the sum over pairs $i,j$ of $(4+t_{ij})(4+t_{\pi(i)\pi(j)})$, where $t_{ij}$ counts shared spacings of the two adjacent pairs. This is $16k^2+O(k)$ uniformly in $\pi$ since only $O(k)$ pairs overlap on either axis.

It follows that $\mathbb E|mp_*-4m/k|=o(1)$ and $m\mathbb E p_*^2=O(m/k^2)$. A Bernoulli of parameter $p_*$ differs in TV from a Poisson of that mean by $p_*(1-e^{-p_*})\le p_*^2$. Coupling the individual draws, then the parameters, proves (10) for $X$ given $\mathcal S$ in expected TV. The result follows also for $P$ and unconditionally. If $m/k\to0$ or $f(2)=0$, (10) approaches a point mass at zero, so the host conclusion follows by averaging the probability of a nonzero value.

Conversely let $m/k\to c\in(0,\infty)$ and $f(2)\ne0$. By Weighted Theorem B, with $u=1/(1+c)$, the conditional host law of $M$ converges in distribution as a random measure in TV to the law of $2^J$ given independent Poisson counts $D_j$ of means $2(j-1)$, $j\ge2$. Each of the $D_j$ objects is independently retained with probability $t_j=2u(1-u)^{j-1}$ and $J$ is the total retained count. Pushforward by $f$ is TV-continuous. The resulting random probability of zero is
$$
 \prod_{j\ge2}(1-t_j)^{D_j},
$$
since $J f(2)=0$ only for $J=0$. This product is positive almost surely: all $t_j\le1/2$ and $\sum_j \mathbb E D_j\,t_j<\infty$. It is nonconstant by varying $D_2$ independently of the rest. This rules out convergence in probability to the deterministic law (10). Taking further subsequences with a limit of $m/k$ and of the finitely many scales proves the stated equivalence and completes the proof.

## 7. Applications and a lattice obstruction

For $\Omega$ the first tree cost generates $\mathbb Z$ with representative 1. Equation (3) assigns its single jump exactly the mean $\mathbb E\Omega(M)$. For the vector of prime exponents through 23, use Hierarchy's exact enumeration through cost six. At each prime's first cost every tree producing that prime has factor **equal** to that prime. The groups retained at successive costs therefore have precisely the following coordinate-unit representatives with leading masses:
$$
\begin{array}{c|rrrrrrrrr}
 p&2&3&5&7&11&13&17&19&23\\\hline
 b&1&2&3&4&5&5&6&6&6\\
 A&4&42&320&7280&83072&28496&1184288&615904&50048
\end{array}
$$
Indeed all other jumps at each step use earlier coordinates only. Thus $I=G$ and the corrections give exactly the actual means, which are nonnegative. Dropping coordinates gives the same description for a sublist, with the host criterion applied to that sublist's function.

As a contrast take $f(2)=(2,0)$, $f(3)=(0,3)$, $f(5)=(1,1)$, zero at all other primes. After the first two costs the real span is full, but $L_2=2\mathbb Z\times3\mathbb Z$. At cost three the new jump $(1,1)$ generates the quotient of order six, since $3(1,1)-(2,0)-(0,3)=(1,0)$ and then $(0,1)$ is generated as well. The three groups have masses $4,42,320$ respectively. When $m\sim t k^{5/3}$, $t>0$, the residues of the two coordinates modulo 2 and 3 converge jointly in TV to
$$
 (N\bmod2,N\bmod3),\qquad N\sim\operatorname{Poisson}(320t^3).
$$
This is not the product of its marginals. For $\omega=e^{2\pi i/3}$ and $\theta=320t^3$, the magnitude of $\mathbb E[(-1)^N\omega^N]$ is $e^{-\theta/2}$ whereas the product of the marginal magnitudes is $e^{-7\theta/2}$. Discarding the new jump based on real rank alone would put all mass on just one residue class.

More generally, project $X$ by any homomorphism from $L$ to a fixed finite abelian group. Whenever $\gamma_B\to\infty$, the result tends to the uniform law on the image in all the modes of the theorem, since each nontrivial character of the image differs from one on some generator. The Poisson factor at that generator then sends the character mean to zero; finite Fourier inversion suffices. Any completely additive map into a finite abelian group can be handled this way by first assigning each prime a coordinate unit vector indexed by its group value and then projecting. No uniformity in the group is asserted.

## 8. Context and verification

[Crane and DeSalvo](https://arxiv.org/abs/1509.07941) study occurrence indicators of prescribed patterns and [Chen and Wang](https://arxiv.org/abs/2610.13530) simultaneous containment at quadratic size. Neither is the occurrence-sampled arithmetic statistic here. A 13 December 2026 literature check covering pattern multiplicity, occurrence Poisson laws and arithmetic statistics does not establish priority. The earlier [Borrás-Serrano et al. preprint](https://arxiv.org/abs/2601.13194) on the expected number of distinct patterns is withdrawn and is not used.

Run **python3 -IB verify.py** with Python 3.10+ and compare **replay.txt**. The finite diagnostics check low-cost integer generators, the index-six example, the spacing replacement identity and deterministic aspects of the coupling. They do not certify asymptotic convergence. The higher cost support table comes from Hierarchy, not from these low-cost tests.
