# An all-orders sparse expansion for the entropy and prime exponents of sampled permutation patterns

## 1. Results

Sample a uniform permutation $\Pi$ of size $k+m$ and, independently, a uniform mask $U$ of $k$ positions. Let $P$ be the pattern (relative order) at those positions, and let $M$ be the number of masks giving $P$ in $\Pi$, including $U$. Write
$$
 \rho=\frac m{k^2},\qquad \lambda=4k\rho,\qquad X=\log_2 M,\qquad \mu=\mathbb E X .
$$
All estimates are as $k\to\infty$ with $m=o(k^2)$; $m$ may be zero unless a stricter condition is given. All expansion orders are fixed before taking limits.

Write $Z(q)=(v_p(q))_{p\ \mathrm{prime}}$ for the vector of prime exponents of a positive integer. Use the norm
$$
 \|z\|=\sum_p |z_p|\log_2 p ,
$$
so $\|Z(q)\|=\log_2 q$. We only need vectors of finite support for each fixed choice of parameters.

**Theorem 1 (simultaneous prime expansion).** There are explicitly computable finite rational vectors $z_b$, defined by (4) below and supported on primes $p\le2^b$, such that for every fixed integer $B\ge1$,
$$
 \left\|\mathbb E Z(M)-k\sum_{b=1}^B z_b\rho^b\right\|
   =O_B(\rho+k\rho^{B+1}).                                      \tag{1}
$$
In particular any completely additive real function $f$, meaning $f(qr)=f(q)+f(r)$ for **all** positive integers $q,r$, with $|f(p)|\le C\log_2 p$ for every prime, has
$$
 \mathbb E f(M)=k\sum_{b=1}^B \rho^b \sum_p z_{b,p} f(p)
       +O_B\!\left(C(\rho+k\rho^{B+1})\right).
$$
The same bound works uniformly over such $f$, even varying with $k,m$, for a common $C$. Coprime-only additivity is not used or asserted to suffice.

Put $c_b=\sum_p z_{b,p}\log_2 p$. Then $\mu=k\sum_{b=1}^B c_b\rho^b+O_B(\rho+k\rho^{B+1})$. Equivalently this expands the entropy loss
$$
 H(U\mid \Pi,P)=\log_2\binom{k+m}{k}-H(P\mid\Pi)=\mu             \tag{2}
$$
in bits, since the conditional mask is uniform among the $M$ realizations and $P$ is determined by $U,\Pi$. This is an averaged conditional entropy. For a given host $\pi$, the loss is $\mathbb E[X\mid\Pi=\pi]$, not necessarily $\mu$.

**Theorem 2 (explicit centers for the typical-host Gaussian law).** Suppose also $k=o(m)$. Put $\nu_B=k\sum_{b=1}^B c_b\rho^b$. Whenever
$$
 m=o\left(k^{\,2-1/(2B+1)}\right),                             \tag{3}
$$
the conditional distribution of $(X-\nu_B)/\sqrt\lambda$ given $\Pi$ tends to standard normal, in Kolmogorov distance in probability over hosts. Moreover $(\mathbb E[X\mid\Pi]-\nu_B)/\sqrt\lambda\to0$ in $L^2$. Thus any range $m=O(k^{2-\epsilon})$ with $k=o(m)$ and fixed $\epsilon>0$ admits a fixed finite explicit center.

If $c_{B+1}\ne0$, condition (3) is also necessary for either assertion with this center. At $m\sim t k^{2-1/(2B+1)}$, $t>0$, the conditional limit with this center is a normal of variance one and mean $c_{B+1} t^{B+1/2}/2$. The sharp assertion applies in particular to $B=1,2,3,4,5$ by the table below. No universal nonvanishing assertion or convergence of the infinite series is needed.

| $b$ | $z_{b,p}$ in increasing prime order, starting at $2$ | $c_b$ (rounded here only) |
|---:|---|---:|
|1|4|4|
|2|$-68,42$|$-1.431575$|
|3|$1696,-1536,320$|$4.514589$|
|4|$-53456,39576,-12800,7280$|$-12.659853$|
|5|$1738304,-739200,241920,-541856,83072,28496$|$68.089167$|
|6|$-58919040,3330288,-214800,25870320,-6750304,-761904,1184288,615904,50048$|$-389.317644$|

Unlisted primes have coefficient zero in that row. Exact sign and enclosure checks are given in §6. For example $c_3=1696-1536\log_2 3+320\log_2 5$; adding this term to the quadratic center extends the standard normal range from $m=o(k^{9/5})$ to $m=o(k^{13/7})$.

## 2. Local coefficients and inputs

A leading marked tree $T$ of cost $b$ is as in §2 of *Prime divisors of permutation-pattern multiplicities: a hierarchy of thresholds* (Hierarchy, theorem SHA-256 `6855bd447b3bfb3c49d345810b4cbf57e89e385c8cbfe8c7887c94784ccf5f48`). Here are the details and the exact inputs from that proof.

There are two ordered lists of runs, of sizes $v,w$, with an incident cell for each edge of a bipartite tree on these runs. Each cell has one marked selected slot and at least one outside slot. There are $a=v+w-1$ cells and $b$ outside slots in all. The slots are ordered in each of their two incident runs; index them canonically by the first total order. An allowed choice picks one slot per cell, preserving the order of the marked cells in every run. Every slot must occur in some allowed choice. No symmetry quotient is taken, and the marking is part of the data.

Let $Y$ be the outside slots of $T$. For $D\subseteq Y$, let $n_T(D)$ be the number of allowed choices using only outside slots in $D$, always retaining the option of the marks. Thus $n_T(\varnothing)=1$. Define the finite differences and the coefficient vectors by
$$
 \Psi(T)=\sum_{D\subseteq Y}(-1)^{b-|D|} Z(n_T(D)),\qquad
 z_b=\sum_{T\text{ leading of cost } b}\frac{\Psi(T)}{v!w!}.    \tag{4}
$$
Since $a\le b$ and $n_T(D)\le2^b$, the sum is finite and $\|\Psi(T)\|\le b2^b$.

Use independent uniform points in a square to represent the two orders, with fixed selected labels $S$ of size $k$. Exchangeability gives the stated random model. An occurrence is an injection from $S$ increasing in both orders. Its active labels are the moving selected sources and the outside targets it uses. In each order group active labels into runs by the gaps of the fixed selected labels. A map other than the identity is connected if its incidence graph on these two run lists is connected; active labels give the incidences. The conflict graph $\mathcal G$ has connected maps as vertices. Maps conflict if they share a moving source, share an outside target, or their moving sources include a consecutive pair across the two maps in either selected order.

We invoke precisely the following facts from Hierarchy §§3–5, which use the connected counting lemma from *Sparse recurrence of permutation patterns: real moments, uniqueness and large deviations* (Moments, theorem SHA-256 `cdd96b240aa6feb8cc36cb82ce9062088a67490eb32801e2c257f1eac33b5e64`).

1. Every occurrence splits uniquely into independent connected maps, and conversely. Thus $M$ is the product over components $C$ of $\mathcal G$ of their independent-set counts, including the empty set.
2. A placement specifies subsets $A\subset S$, $Y\subset S^c$ and their induced order data with runs relative to $S\setminus A$. A leading placement has the marked tree data above. Its choices correspond exactly to the maps fixing $S\setminus A$ and using only outside labels in $Y$. Its connected local maps form a connected subset of $\mathcal G$ recovering the placement. We count placements without any maximality stipulation; each belongs to a unique graph component.
3. Fix $B$. Call a graph component regular when its full support forms a leading placement of cost at most $B$. The component factor is then exactly $n_T(Y)$. This is the same criterion as Hierarchy (4): for the combined arrows every cell having one selected slot and all its outside slots used gives one arrow component per cell, and the run graph is a tree. Conversely their criterion implies exactly these properties. Every outside target in a regular component has a unique possible source, the mark of its cell.
4. For an individual marked tree $T$ the expected planting count is
$$
 (k)_{\underline a}(m)_{\underline b}
 \left(\frac{(k-a)!}{(k+b)!}\right)^2
 \binom{k-a+1}v\binom{k-a+1}w
 =\frac{(m)_{\underline b} k^{1-2b}}{v!w!}\,(1+O_B(1/k)),       \tag{5}
$$
for $b\le B$, using falling factorials. Indeed one assigns the distinct labels to the slots, then permutes the fixed labels in each order and selects the run gaps. This is Hierarchy (8) with that individual cost $b$.

## 3. Inversion before truncation

Let $C$ be a **regular** component, with leading tree $T_0$ and outside set $Y_0$. For $D\subseteq Y_0$ let $G_D$ be the induced subgraph on vertices of $C$ using only outside labels in $D$. Then $n_{T_0}(D)$ is its independent-set count: decomposition and recombination preserve the used targets. Define
$$
 h(D)=\sum_{E\subseteq D}(-1)^{|D|-|E|}Z(n_{T_0}(E)).
$$
Thus $h(\varnothing)=0$ and Boolean inversion gives $Z(n_{T_0}(Y_0))=\sum_{D\subseteq Y_0}h(D)$.

If some label of $D$ is unused in $G_D$, pairing subsets with or without that label gives $h(D)=0$. If $G_D$ has several nonempty components, their target sets are pairwise disjoint by the conflict rule. For every $E\subseteq D$ the graph $G_E$ restricts those components separately. Its independent-set count is a product and $Z$ of it is a sum of functions, each depending only on membership in one proper subset of $D$. Every such function has zero full difference. Thus a nonzero term must have $D\ne\varnothing$, every outside label used and $G_D$ connected and nonempty.

In this last situation let $A_D$ be the moving sources of $G_D$. They are exactly the marks owning targets in $D$: every moving arrow in $C$ has to stay in a cell of $T_0$, with only its own source selected there. All other selected labels are fixed throughout $G_D$. Removing unused slots and adding these fixed separators to the two run lists deletes cells of the original tree and possibly splits run vertices. For each surviving source and each retained target of its cell, some map uses the corresponding arrow, so no newly fixed separator separates them in either order. Consequently each surviving cell remains a **single** edge, and distinct cells cannot merge. The resulting run graph is a forest (deleting edges and splitting vertices cannot create cycles). It is connected: each vertex-map remains in one cluster on passing to the common fixed labels of $G_D$, and conflicts link their clusters by shared labels or consecutive moving sources. This gives a leading placement $T_D$ with activity by construction.

Conversely every leading placement in $C$ arises this way from its outside set $D$. Its connected maps belong to $G_D$ and use every target there. Its sources are exactly the owners of $D$, and every vertex of $G_D$ moves only these sources. Therefore the two connected-map families agree; the placement is uniquely recovered. The same characterization with outside labels further restricted to $E\subseteq D$ gives $n_{T_D}(E)=n_{T_0}(E)$, so $h(D)=\Psi(T_D)$. Summing yields the deterministic identity
$$
 Z(\text{component factor of }C)
   =\sum_{T\text{ planted inside }C}\Psi(T)                    \tag{6}
$$
for every regular component. This sums all costs up to that component's cost, not just the maximal placement.

## 4. Large or non-tree components and averaging

For nonregular components we **do not** expand over all their target subsets. Their number of targets need not be bounded by $B$. Let $N$ count their graph vertices and $R$ the number of all leading placements of cost at most $B$ they contain. Each component factor has binary logarithm at most its vertex count. Thus (6) gives on every realization
$$
 \left\|Z(M)-\sum_{T\text{ planted},\ b(T)\le B}\Psi(T)\right\|
    \le N+B2^B R .                                            \tag{7}
$$
Hierarchy §4, in particular the all-cost version at the end of its proof of (5), gives
$$
 \mathbb E(N+R)=O_B(\rho+k\rho^{B+1}).                          \tag{8}
$$

Here is the witness argument to spell out why this controls even components of unbounded size. Any one vertex, or the connected local maps of a planted tree of cost at most $B$, can be extended to a connected subset of size $2^B$ in that component, unless the component is smaller, in which case take it all. The initial set has at most $2^B-1$ vertices. A connected subset of size $2^B$ cannot have tree support of cost at most $B$ because then it has at most $2^B-1$ distinct nonidentity maps. The resulting witness is always exceptional. Such a tuple of bounded size covers only boundedly many rooted vertices and placements, the latter recovered from subsets of its vertices.

For a connected tuple of fixed size $h\le2^B$, let $a,b$ be its combined moving-source and outside-target counts and $r$ its number of undirected arrow components. Each arrow component uses both kinds of labels and lies in a cell, so $r\le\min(a,b)$ and $v+w\le r+1$. The one-cluster counting bound (Hierarchy (6)–(7)) summed at fixed $a,b,r$ is $C_h^{a+b} k\rho^b k^{r-a}$ as an upper bound. Summing $b>B$ costs $O_B(k\rho^{B+1})$ since $a+b\le2b+a-r$ and $r\le b$. For $b\le B$, $a>r$ costs $O_B(\rho)$ by the extra negative power of $k$. For $a=r$, $b\le B$ but $v+w<a+1$, only finitely many templates occur and each loses at least one power of $k$ in (5)'s exact factorial expression before its tree asymptotic. The remaining possibility $a=r$, $v+w=a+1$ forces a tree with one moving source per cell and all targets used, which cannot be our witness. This proves (8).

We may now average (7), using (8) and (5). The relative $O_B(1/k)$ in (5) gives an absolute contribution $O_B(\rho)$ after summing the finitely many trees. Replacing $(m)_{\underline b}$ by $m^b$ is exact at $b=1$ and for $b\ge2$ costs $O_B(m^{b-1}k^{1-2b})=O_B(\rho^{b-1}/k)$ per template, including $m<b$. This proves (1) and its completely additive specialization.

## 5. Sharp centering

Use the typical-host Gaussian theorem of *Gaussian fluctuations of pattern multiplicity in a typical permutation* (theorem SHA-256 `4d6077ce24fb94734000d4aec47dda4b54200253b13aa51ff247f71172f04294`). It gives the standard normal limit in the stated conditional sense centered at $\mu$ and the $L^2$ assertion with the same center. Under $k=o(m)$ and $m=o(k^2)$, $\rho/\sqrt\lambda\to0$, and (1) at order $B+1$ gives
$$
 \frac{\mu-\nu_B}{\sqrt\lambda}
    =\frac{c_{B+1}+O_B(\rho)}{2}\sqrt{k}\,\rho^{B+1/2}+o(1).   \tag{9}
$$
The scale $\sqrt{k}\,\rho^{B+1/2}$ equals $(m/k^{2-1/(2B+1)})^{B+1/2}$. Under (3) the deterministic shift vanishes. At a finite positive limit of the ratio in (3), it gives the stated nonzero shift if $c_{B+1}\ne0$; along a divergent ratio it escapes with the sign of $c_{B+1}$. If (3) fails there is a subsequence of one of these latter two kinds. This proves necessity for a standard normal limit and for a vanishing normalized conditional mean error, since translating a centered standard normal by a deterministic amount bounded away from zero stays a positive Kolmogorov distance from that standard normal.

## 6. Exact coefficients and checks

To sum over markings in (4), fix an admissible **unmarked** tree with its orders. By the word test of Hierarchy §2 the order of first and last occurrences agrees at each run, and every transversal in the resulting allowed set $\mathcal A$ is a valid marking with the same $\mathcal A$. For a subset $W$ of all slots put $q_W=|\{T\in\mathcal A:T\subseteq W\}|$, viewing a transversal as its chosen slots. Summing over marks first gives
$$
 \sum_{W:\,q_W>0} (-1)^{a+b-|W|}q_W Z(q_W).                     \tag{10}
$$
Indeed $W$ consists of the mark and a subset of its outside slots; there are $q_W$ such marks, the latter subset has size $|W|-a$, and the number of permitted transversals inside $W$ is $q_W$. All sets $W$ that can contribute meet every cell. Relabeling slots within a cell does not alter (10).

Reproduce with Python 3.10 or later, without disabling assertions:

- Run `python3 -I -B coefficients.py 6` and compare `replay.txt`. The unmodified Hierarchy enumerator `trees.py` supplies unmarked weighted choice masks by ordered bipartite trees, incidence words and matched edge occurrences. Its leaf symmetry shortcut only relabels slots. Equal masks on the same ordered tuple of cell sizes can be combined. The checker intersects each such mask with all nonempty-per-cell subboxes in (10) and factors the surviving cardinalities into primes. All entries of $z_b$ are rational; they happen to be integral for the rows displayed. The floating diagnostic is not used for any assertion.
- Run `python3 -I -B direct.py` and compare `direct.txt`. Through cost four this independent route uses `unfiltered.py` from Hierarchy for all incidence words and edge matches, groups actual transversals by their two orders, tests full slot use, then loops over marks and outside subsets literally as in (4). It does not use the word filter, leaf symmetry or (10).
- Run `python3 -I -B certify.py` and compare `certify.txt`. It compares the first four rows and proves rational enclosures of width $10^{-6}$ for rows two through six. Write $p=2^r q$, $1\le q<2$, and use $\log q=2\sum_{j\ge0} t^{2j+1}/(2j+1)$ for $t=(q-1)/(q+1)$, likewise for $\log 2$. After $n$ terms the positive remaining tail is at most $2t^{2n+1}/((2n+1)(1-t^2))$. Nonvanishing also follows from the nonzero rational prime vectors by unique factorization after clearing denominators.

This calculation concerns sampled relative-order patterns, not ordinary string subsequences, consecutive patterns, or the number of different patterns in a fixed permutation. For comparison see [Janson, Nakamura and Zeilberger](https://arxiv.org/abs/1312.3955) on specified pattern counts and [the proportional-size random-host analysis](https://github.com/blakestone-x/math/blob/e8d8dad777eb1eac69571bc30386680cc2876619/Random-Permutation-Patterns/mean-variance-and-limit-law-1619/theorem.md). A targeted search on 2026-12-12 covered entropy of subpermutations, deletion channels with relative order, recurring random classical patterns, multiplicity and pattern counts. No priority claim is made.
