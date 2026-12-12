# Rare multiplicities and the first correction to the number of distinct permutation patterns

## 1. Results and notation

Choose a uniform permutation on $n$ positions. Independently choose a mask, either a uniform $k$-subset or an independent Bernoulli-$p$ subset. A classical pattern is the relative order on a mask; empty is allowed. Let $M$ be the number of masks realizing the sampled pattern, **including the sampled mask**. In the fixed-size case use $p=k/n$ below; all its error estimates are uniform on compact subintervals of $0<p<1$. In the Bernoulli case use the fixed inclusion probability $p\in(0,1)$. Set
$$
 q=1-p,\quad x=q/p,\quad \lambda=4x.
$$
Write $\delta_b$ for a unit mass at integer $b\ge1$, $\star$ for multiplicative convolution ($\delta_a\star\delta_b=\delta_{ab}$), and $\mathcal Q_\lambda$ for the distribution of $2^J$ with $J$ Poisson of mean $\lambda$. For a fixed real $r\ge0$ use the norm $\|\xi\|_{[r]}=\sum_{b\ge1} b^r|\xi_b|$ on signed measures.

**Theorem 1 (first correction).** In every such norm,
$$
 \mathcal L(M)=\mathcal Q_\lambda+
     \frac1n\,\mathcal Q_\lambda\star D_p+o(n^{-1}).         \tag{1}
$$
For the fixed-size model
$$
 D_p=\frac1p\left\{(2x+2x^2)\delta_1-20x^2\delta_2
             +(6x+42x^2)\delta_3-(8x+24x^2)\delta_4\right\}.    \tag{2}
$$
For Bernoulli sampling **add** to (2) the measure
$$
 \frac{4q}{p^2}(\delta_2-\delta_1)
   +\frac{8q}{p^3}(\delta_4-2\delta_2+\delta_1).                \tag{3}
$$
In particular for fair independent bits the complete correction measure $D_{1/2}$ is
$32(\delta_1-3\delta_2+3\delta_3-\delta_4)$.

Let $P_{n,k}$ count the distinct patterns of length $k$, $P_{n,0}=1$, and $D_n=\sum_k P_{n,k}$. Counting one unit of mass per realized pattern by weighting masks by $1/M$ yields
$$
 \begin{aligned}
 \mathbb E[P_{n,k}/\binom nk]
   &= e^{-2q/p}\left(1+\frac{2q}{p^2 n}\right)+o(n^{-1}),\\
 \mathbb E\left[\sum_{j=0}^n p^j q^{n-j}P_{n,j}\right]
   &= e^{-2q/p}\left(1+\frac{2q}{p^3 n}\right)+o(n^{-1}),\\
 \mathbb E D_n
   &= 2^n e^{-2}\left(1+\frac8n+o(n^{-1})\right).
 \end{aligned}                                                \tag{4}
$$
In either model, with $K_p=(6x+42x^2)/p$,
$$
 \Pr(M\text{ is not a power of two})=\frac{K_p}{n}+o(n^{-1}).
                                                               \tag{5}
$$
The conditional law given this exceptional event differs from the law of $3\cdot 2^{\operatorname{Pois}(\lambda)}$ by $o(1)$ in each norm above. At $p=1/2$ the coefficient in (5) is 96, not the coefficient of the single atom $M=3$, which is $96e^{-4}$.

The proof also gives a finite exact recipe for the first nonzero term at **every fixed multiplicity**, including values invisible in (1).

**Theorem 2 (individual atoms).** For every fixed positive integer $m$ there is a computable nonnegative integer $d_m$ and a positive function $C_m(p)$ such that
$$
 \Pr(M=m)=n^{-d_m}e^{-\lambda} C_m(p)+O_m(n^{-d_m-1}).       \tag{6}
$$
The coefficient in (6) is the same function for fixed-size and Bernoulli sampling. The suppressed constants can also depend on the compact parameter range. The finite recipe is (11) below. In particular $d_m=0$ precisely for powers of two, $d_m=1$ precisely for three times powers of two, and $d_m\le m-2$ for $m\ge2$.

We use the companion **How often does a random permutation pattern recur?** (called *Weighted*; source SHA-256 972ec29f8c8ec717aebdceb23f28612cf507217d96d3693de09bf1cd4d0fff9e), in particular its §§2–3 and Theorem A. We first work at fixed size. None of the results concern a greedy sequence, an extremal host or a pattern chosen uniformly among distinct patterns.

## 2. Complexity of a family of occurrences

Represent the host by two independent uniform orders on $n$ labels; the mask is a fixed set $X$ of $k$ labels. By exchangeability its position set is uniform independently of the relative permutation. Each occurrence is uniquely represented by an injection from $X$ to the labels increasing in both orders.

For an ordered tuple of such maps, remove its common fixed labels $F$ and all unused labels outside $X$. Write $f=|F|$, $A=X\setminus F$, and $B$ for its used labels outside $X$. Put $a=|A|,b=|B|,u=a+b$. Members of $A\cup B$ are called active. In each order restricted to $F\cup A\cup B$, a **run** is a maximal consecutive nonempty group of active vertices. Write $v,w$ for the numbers of runs in the two orders, respectively. Each arrow belongs to a single run in each order, since an increasing map cannot cross a fixed point. Let
$$
 d=u-v-w
$$
be the defect. It is nonnegative: each connected component of the undirected union of arrows on active vertices has at least two vertices and lies in one run of each order. The empty active set has defect zero.

**Lemma 1 (tail bound).** For fixed tuple length $h\ge1$ and fixed integer $D\ge1$, the expected number of successful ordered tuples of defect at least $D$ is $O_{h,D}(n^{-D})$. Repetitions are allowed.

**Proof.** Let $c$ be the number of components, $j=u-2c\ge0$. Recall the counting bound *Weighted* (6). For given $a,b,c$ the expected number is at most
$$
 \frac{C^u}{c!}n^{-j}.                                       \tag{7}
$$
Here $C$ depends on $h$ and a positive lower bound on $k/n$. Briefly, a word marking domain and image membership in each color determines all arrows by rank, giving at most $(2^{h+1})^u$ types. The automorphism group has size $g\le c!2^u$ by propagating one vertex per component along uniquely colored incoming and outgoing arrows. There are $(k)_{\underline a}(n-k)_{\underline b}/g$ labelings per type. For one order the number of active arrangements is at most $(2^{h+1})^u g$. Restoring $F$ costs at most $f!\binom{f+c}{c}$ choices, since no cut supporting a fixed point may split a component. Divide by $(k+b)!$, square the order probability and use the falling factorial bound $(k+b)_{\underline{u-c}}\ge((k+b)/e)^{u-c}$ to obtain (7).

The contribution with $j\ge D$ sums to $O(n^{-D})$ since there are at most $j+1$ choices for $a,b$ at fixed $j,c$ (each component must contain an outside and a domain vertex), and $\sum_c C^{2c}/c!<\infty$. If $j<D$, use $d=j+(c-v)+(c-w)$. In one order, the components are listed by first appearance. Each legal slot for a fixed point lies after some number of complete components in this list; interlacement merely forbids slots. If $c-v\ge i$, at least $i$ of the $c-1$ internal slots in this description received no fixed point. The fraction of the previous weak-composition upper bound required is at most
$$
 \binom{c-1}{i}\frac{\binom{f+c-i}{c-i}}{\binom{f+c}{c}}
 \le \frac{c^{2i}}{(f+c)_{\underline i}}.
$$
An impossible condition contributes zero. For $0\le i\le D$, $f+c=k-(a-c)\ge k-j$, so this bound is $O_D(c^{2i}/n^i)$ when applicable. Use it in each order and sum over $i+i'=D-j$; at least one such split applies. The resulting $O_D(c^{2(D-j)}/n^{D-j})$ factor in (7) still permits summation over $c$. This proves the lemma. $\square$

## 3. Finite templates

The **full** tuple comprises all $M$ occurrence maps. Its active vertices in first-coordinate order are numbered $1,\ldots,u$. Record the following data, called a template $T$:

* the subset $A$ of active positions in the original mask;
* the permutation of their $u$ slots giving the second order (all active vertices, including the $b$ outside the mask);
* cuts specifying the $v$ consecutive runs in the first order and $w$ in the second.

The other active vertices constitute $B$. A local map is an increasing injection in both orders from $A$ into these $u$ vertices, required to keep each arrow in one run of each order. This is exactly what is required to respect the positions of $F$ when extending by the identity on $F$. We retain only templates in which every vertex is incident to a nonloop arrow of at least one local map. Let $m(T)$ be the number of local maps, identity included. In the full tuple $m(T)=M$: all such local maps are genuine occurrences and all occurrences are included by definition of the tuple.

For $u=0$ take the single empty template with $m(T)=1$. There is a useful finiteness bound. Form the bipartite graph on the $v+w$ runs, joining two opposite runs if their intersection is nonempty. An occupied run intersection, called a cell, contains at least two vertices by the activity condition, as every arrow stays in one cell. If the graph has $\ell$ connected components, it has at least $v+w-\ell$ occupied cells. Moreover $m(T)$ is the product of the local counts on those components. Indeed, running through the choices independently violates no ordering between different runs in either coordinate. Each component contributes at least two choices. Consequently
$$
 v+w\le u/2+\ell,\qquad
 \ell\le \lfloor\log_2 m(T)\rfloor,\qquad
 u\le 2\big(d+\lfloor\log_2 m(T)\rfloor\big).                 \tag{8}
$$

**Lemma 2 (weight of a template).** For each fixed retained template $T$ of defect $d$ the probability that it is the full template is
$$
 n^{-d} e^{-\lambda}\,\frac{p^{-d} x^b}{v!w!}
     +O_T(n^{-d-1}).                                        \tag{9}
$$

**Proof.** Plant the $u$ slots by assigning distinct labels from $X$ to the $a$ domain slots and distinct labels from outside $X$ to the other $b$. Demand the specified orders and runs relative to the other $f=k-a$ selected labels $F$. These labels must separate successive runs, while their order is arbitrary. The expected number of such placements, without requiring that all occurrences be local, is
$$
 (k)_{\underline a}(n-k)_{\underline b}
 \left(\frac{f!}{(f+u)!}\right)^2
 \binom{f+1}{v}\binom{f+1}{w}
   = n^{-d}\frac{p^{-d}x^b}{v!w!}+O_T(n^{-d-1}).               \tag{10}
$$
There is no symmetry divisor because the first order indexes the active vertices. Each placement has exactly the prescribed local maps fixing $F$. If these are all the maps, the active set and its indexing are recovered from the occurrences, so that the placement is counted once.

Call the remaining $n-k-b$ unselected labels $Y$. On the labels $F\cup Y$ consider the **core sample** with mask $F$. We claim that conditional on the placement in (10), the probability of no single replacement in the core is $e^{-\lambda}+O_T(1/n)$, and that having a nonidentity core occurrence but no single replacement costs $O_T(1/n)$. Both assertions hold even upon specifying the choices of gaps in both orders, not the label orders of $F$.

To prove the first assertion, generate one order by taking $f+u$ sorted independent uniform coordinates. Fill the specified $f$ fixed slots by a random ordering of $F$, the others by the specified active order. Give $Y$ independent uniform coordinates. This is exactly the conditional model. Compare with an unconditioned core by choosing $f$ slots uniformly out of the same $f+u$ slots and placing the $F$ labels there using a bijection from the old slot set to the new one fixing the intersection. Choose this bijection using only the two slot sets, not label identities or coordinates. Leave $Y$ unchanged. The new $F$ coordinates are those of a uniform subsample of the original independent coordinates in random label order, hence i.i.d. uniform. Couple the two coordinate orders independently.

For a given $z\in F,y\in Y$, in either version the chance of no intervening $F$ in one order is at most $(u+2)/(f+u+1)$, since the rank of $y$ among the $f+u$ slots is uniform. The one-order test can differ between versions only if the slot of $z$ moved or one of its neighboring $F$ slots changed (missing neighbors use the ends). Given the slot sets, at most $u$ fixed slots moved and at most $4u$ common slots can have changed neighbors: each deletion or insertion affects at most two neighbors. A random label $z$ is in these exceptional slots with probability at most $5u/f$. Even for such a slot, at least one test must pass for the results to differ, costing at most $2(u+2)/(f+u+1)$ conditionally. Thus the one-order difference has probability $O_T(n^{-2})$, while a pass costs $O_T(n^{-1})$. Independence across orders gives an $O_T(n^{-3})$ discrepancy for the two-order test per pair. Summing over all pairs costs $O_T(1/n)$. The unconditioned core has size $n-u$ and mask size $f$, so by *Weighted* Theorem A and its clean-event estimate the chance of no single replacement is $e^{-4(n-k-b)/f}+O_T(1/n)=e^{-\lambda}+O_T(1/n)$.

For the second assertion we check that a conditional core does not introduce a large nonlocal error. Consider any proposed map on $F$ with $s$ terminals in $Y$. Given the slot set in one order, the $s$ specified external labels are uniformly inserted among the other $f+u$ labels, independently of the order of $F$. Relative to a uniform order on $F$ and those $s$ labels, any particular order has probability inflated by at most $\binom{u+s}{u}$. Indeed the order of $F$ is uniform, there are $(f+u+s)!/(f+u)!$ equiprobable insertions, and any prescribed reduced order has at most $\binom{u+s}{u}$ lifts by interleaving the $s$ labels with the $u$ marked slots, whose order and gaps relative to $F$ are prescribed. The denominator is no smaller than the unmarked insertion count $(f+s)!/f!$. Squaring for both orders inflates the bound for that map by at most $4^{u+s}$. The factor $4^u$ is fixed; $4^s$ is absorbed in the exponential constant in (7) for the core, including its missing-slot estimate. Lemma 1 for core maps of defect at least one therefore still gives $O_T(1/n)$. Any nonidentity map of defect zero decomposes into separate single replacements. This proves the second assertion.

A core single replacement extends by the identity on the active vertices unless it crosses a planted vertex in either order. The chance some core single suffers such a crossing is $O_T(1/n)$. For a given $z,y$ as above, a crossing in one coordinate with no intervening $F$ requires $z$ to neighbor an active run there (at most $2u$ fixed slots). This costs $O_T(n^{-1})$ before the $O_T(n^{-1})$ one-coordinate pass probability; a pass in the other coordinate costs a further $O_T(n^{-1})$. Sum over pairs. Thus, except for $O_T(n^{-1})$ conditional probability, a nonunique core yields an extra occurrence.

It remains to exclude extra occurrences when the core is unique. An additional map without an arrow between the planted and unplanted vertices restricts to a core map, and if that is the identity the map is already among the local ones. For maps **with** a crossing arrow use Lemma 1 in the full host. Take all $m(T)$ local maps in a deterministic order and append one crossing map. At least one new active vertex is joined to an old active vertex. Let $b'$ be the number of newly active vertices and $c'$ the number of new components disjoint from the old vertices in the union of arrows. Then $b'\ge2c'+1$. In either order, a previous active run cannot be split by losing common fixed points. Each new run containing no old active vertex contains a whole new component, so each run count increases by at most $c'$. The new defect is at least $d+b'-2c'\ge d+1$. The first $m(T)$ maps recover the planted vertices by the activity condition, hence their order and the placement. Thus the expected number of placements admitting a crossing map is bounded by the expected number of these tuples, $O_T(n^{-d-1})$ by Lemma 1. This last estimate is unconditional; the other conditional errors multiply (10). Combining the estimates proves (9). $\square$

For fixed $m$, let
$$
 d_m=\min_{T:\,m(T)=m} d(T),\qquad
 C_m(p)=\sum_{\substack{T:\,m(T)=m\\ d(T)=d_m}}
              \frac{p^{-d_m}x^{b(T)}}{v(T)!\,w(T)!}.          \tag{11}
$$
For $m\ge2$ there is always a single-cell template with one active domain vertex and $m-1$ outside vertices, with $m$ choices and defect $m-2$. Thus (8) makes (11) a finite recipe: list orders, run cuts and domain subsets up to $u=2(m-2+\lfloor\log_2 m\rfloor)$ and test all order-preserving local maps. A full template of larger defect with exactly $m$ occurrences gives an ordered $m$-tuple of defect at least $d_m+1$, so all such events together cost $O_m(n^{-d_m-1})$ by Lemma 1. Applying (9) to the finite minimizing list proves (6) at fixed size. For Bernoulli sampling restrict the mask size to an interior neighborhood of $pn$, costing exponentially little in the probability. On that neighborhood the coefficient in (6) is smooth with bounded second derivative, so binomial averaging changes the coefficient only by $O_m(1/n)$. This proves the same estimate for Bernoulli sampling.

## 4. All defects of cost one

The defect is additive over connected components of the bipartite run graph. In a component with $U$ active vertices representing host points, there are at most $U/2$ occupied cells and at most $U/2+1$ run nodes. Thus the local defect is nonnegative. A component of defect zero is just two vertices in one cell, with one selected, giving two choices. Call this a free pair. At defect one there is exactly one exceptional component, with $U=3$ or $4$; every other component is a free pair.

For an occurrence map on a template, call it separated if all its nonloop arrows have distinct outside targets and occupy distinct gaps of its fixed points in both orders, as in *Weighted*. Here the fixed points include any members of $A$ left fixed by this map. Deleting all but some arrows of a separated map, restoring omitted domain points to fixed points, gives another separated map. For each sample let $H_s$ count the separated maps moving exactly $s$ points, including $H_0=1$, and write
$$
 H(z)=\sum_s H_s (z-1)^s .
$$
These counts depend only on the full template: separations between global runs are guaranteed by $F$; within each run inspect the locally fixed domain points. Moreover $H(z)$ factors over run-graph components since maps on different components are unconstrained by each other and are already separated by fixed points in both orders. Each free pair contributes $z$.

For the exceptional component let $m_0$ be its number of local maps and $h_1$ its number of single replacements. It cannot have a separated map moving two or more points: among its coordinates there is at least one with only one run, and it has at most two selected vertices, as also seen below. Thus its polynomial is $1+h_1(z-1)$. The following list is exhaustive. The last column sums $x^b/(v!w!)$ over that connected template type, **without** the common $1/p$ in (9).

| Active vertices | Outside vertices | $m_0$ | $h_1$ | Weight |
|---:|---:|---:|---:|---:|
|3|2|3|2|$18x^2$|
|3|1|3|1|$4x$|
|3|1|3|2|$2x$|
|4|2|3|1|$16x^2$|
|4|2|3|2|$8x^2$|
|4|2|4|2|$32x^2$|

Here is the enumeration.

* With three vertices there is a single cell. A singleton domain gives three choices of its position and six value orders, with two single moves. If two are selected, all three subpairs realize the same pattern precisely in a monotone triple. A nonmonotone triple cannot give the required activity: if two occurrences of the same orientation overlap in different positional ranks, the first two and last two positions must have the same orientation, forcing monotonicity. If the common point is in the same rank it is fixed. Thus there are two monotone orders; selecting neighboring positions gives one single move and selecting the two ends gives two.
* With four vertices there are three run nodes, hence two cells each containing a selected and an outside vertex. First suppose there is one position run and two value runs. Use letters A,B for the two cells in increasing value-run order. In the position word, the sampled choice fixes whether A precedes B or the reverse. For AABB or BBAA all four choices work, and there are two single moves. For ABBA or BAAB one cell's choice is forced, violating activity. For ABAB or BABA, only the majority order gives full activity: among its three choices two have a single neighbor and one has two neighbors by single moves. In each word the value order inside each cell can be chosen in two ways independently. The other orientation, with two position runs, gives identical counts by interchanging coordinates. This factor of two cancels the denominator $v!w!=2$.

For free-pair-only templates with $j$ pairs, the sum of the weights $x^b/(v!w!)$ is $(4x)^j/j!$: choose the bijection of position and value runs in $j!$ ways and either internal orientation and selected point per pair. With one exceptional component on $v_0,w_0$ runs, first choose its run positions in $\binom{v_0+j}{j}\binom{w_0+j}{j}$ ways, then arrange the free pairs. Dividing by $(v_0+j)!(w_0+j)!$ therefore multiplies its tabulated weight by $(4x)^j/j!$. This enumeration also proves the assertions about $d_m=0,1$ in Theorem 2. In particular a defect-one template with $m_0=4$ can occur even though the same multiplicity is already achieved at defect zero.

## 5. Inversion and the signed correction

Use the linear map $\mathcal P$ sending $z^j$ to $\delta_{2^j}$. It takes products to multiplicative convolutions and is an isometry from the coefficient norm $|F|_{2^r}=\sum_j |[z^j]F|\,2^{rj}$ to its image in $\|\cdot\|_{[r]}$. We first approximate $\mathbb E\mathcal P H$ and then restore the contribution from samples for which $\mathcal P H\ne \delta_M$.

**Separated-map term.** From *Weighted* (8)–(9), with $l=n-k$,
$$
 \mathbb E H_s=\frac{\lambda^s}{s!}R_s,\qquad
 R_s=\frac{(l)_{\underline s}}{l^s}\frac{(k)_{\underline s}}{k^s}
     \left(\frac{k^s}{(k+s)_{\underline s}}\right)^2
     \left(\frac{(k-s+1)_{\underline s}}{(k)_{\underline s}}\right)^2 ,
$$
where $R_s=0$ if $s>l$ or $2s>k+1$. For clarity, the same expression follows by choosing a matching of $s$ domain vertices with $s$ outside targets, then arranging the $k-s$ fixed points and orienting the pairs in distinct gaps independently in each order. For fixed $s$ its expansion is
$$
 n(1-R_s)= A s(s-1)+B s+O_s(1/n),\qquad
 A=\frac1{2q}+\frac7{2p},\quad B=\frac2p.
$$
Indeed the four factors contribute deficits to first order of $s(s-1)/(2l)$, $s(s-1)/(2k)$, $s(s+1)/k$ and $2s(s-1)/k$, respectively. Also $n(1-R_s)=O(s^2)$ on the compact parameter range for **all** $s$ by *Weighted* (9). Thus the expansion may be summed with weights $\lambda^s(1+2^r)^s/s!$ by dominated convergence, uniformly on that range. Setting $\Delta=\delta_2-\delta_1$ gives
$$
 \mathbb E\mathcal P H
  =\mathcal Q_\lambda\star
  \left\{\delta_1-\frac1n\big(A\lambda^2\Delta\star\Delta
                  +B\lambda\Delta\big)\right\}+o(n^{-1}).       \tag{12}
$$

**Residual on exceptional templates.** Let $\Xi=\delta_M-\mathcal P H$. On a clean sample in the sense of *Weighted*, all single and pair tuples of maps are separated, so $M=2^J$ and $H(z)=z^J$ where $J$ is the number of single replacements. Thus $\Xi=0$ there. For all samples $\sum_s H_s\le M$ and $H_s>0$ implies $2^s\le M$, by the submaps of the separated map. Consequently
$$
 \|\Xi\|_{[r]}\le M^r+M^{1+\log_2(1+2^r)},\qquad
 n\,\mathbb E\!\left[\|\Xi\|_{[r]}\mathbf1_{M>L}\right]=O_r(1/L)
                                                               \tag{13}
$$
by the bad-sample weighted bound *Weighted* (7) with one extra power. This is the reason a fixed-multiplicity expansion suffices despite the unbounded observable.

At $M\le L$ fixed, samples with full defect at least two contribute $O_L(n^{-2})$ in this norm, by applying Lemma 1 to the full tuple of each length up to $L$. Defect zero gives no residual. At defect one, an exceptional component of the table and $j$ free pairs give
$$
 \Xi=\delta_{2^j}\star
       \big(\delta_{m_0}-\delta_1-h_1\Delta\big).
$$
By (9) and the run-position count, the leading weights for these templates are the tabulated weights multiplied by $e^{-\lambda}\lambda^j/(p\,j!)$. Sum, let $L\to\infty$ using (13) and exponential summability of the free-pair series, and obtain
$$
 \begin{aligned}
 n\,\mathbb E\Xi
  =\frac{\mathcal Q_\lambda}{p}\star\big[
      &(4x+16x^2)(\delta_3-\delta_2)\\
      &+(2x+26x^2)(\delta_3-2\delta_2+\delta_1)\\
      &+32x^2(\delta_4-2\delta_2+\delta_1)\big]+o(1).
 \end{aligned}                                                 \tag{14}
$$
All these errors are in $\|\cdot\|_{[r]}$. Adding (12) and (14) divided as appropriate by $n$ gives (1)–(2), since $A\lambda^2=(8x+56x^2)/p$ and $B\lambda=8x/p$.

## 6. Bernoulli sampling and consequences

Write $K$ for the mask size, so $K\sim{\rm Bin}(n,p)$. To justify averaging (1) in the weighted norm, omit $K/n$ outside a closed interior neighborhood of $p$. The probability is exponentially small and $\mathbb E M^{2r}$ is bounded in the Bernoulli model by *Weighted* Theorem A. Cauchy–Schwarz makes the omitted weighted mass exponentially small. On the retained neighborhood the term $\mathcal Q_{4(1-y)/y}\star D_y$ with (2) is continuous and bounded in the norm, so its average is its value at $y=p$ up to $o(1)$. For the leading term apply a second-order Taylor expansion at $p$ in the norm. All derivatives there are bounded on the neighborhood, as follows by differentiating the series $\mathcal P\exp(4(1-y)(z-1)/y)$ in coefficient norm. The omitted Taylor moments are exponentially small; $\mathbb E[(K/n-p)^2]=pq/n$ and the third absolute moment is $O(n^{-3/2})$ by the fourth centered moment of a sum of bounded independent centered variables (only paired or identical indices contribute). Since
$$
 \partial_\lambda\mathcal Q_\lambda=\mathcal Q_\lambda\star\Delta,
 \qquad \lambda'(p)=-4/p^2,\quad\lambda''(p)=8/p^3,
$$
the additional coefficient is exactly (3).

Testing (1) against $b\mapsto 1/b$ multiplies the expectations under the two convolution factors. The leading term is $e^{-\lambda/2}$, with relative correction $2q/p^2$ from (2), and an additional $2q^2/p^3$ from (3) for Bernoulli masks. This proves (4). Finally the only term in the correction measure outside powers of two is $K_p\delta_3$. Restrict (1) to that set and divide by its probability to obtain (5) and its conditional law. The theorem does not assert an exact finite-$n$ mass or an optimal uniform approximation as $p$ tends to an endpoint.

## Scope and references

The analytical inputs from *Weighted* are the colored-order counting argument, its estimate on nonclean samples, the separated-map formula, and the weighted probability bound including Bernoulli masks. These extend the independent-order framework of [Distinct classical patterns in a uniform random permutation](https://github.com/blakestone-x/math/blob/e8d8dad777eb1eac69571bc30386680cc2876619/Random-Permutation-Patterns/mean-variance-and-limit-law-1619/theorem.md). Related literature includes [Fokuoh's thesis](https://dc.etsu.edu/etd/3461/), [Blackburn, Homberger and Winkler](https://arxiv.org/abs/1706.01557) and the questions in [Borrás-Serrano et al. §4, v1](https://arxiv.org/pdf/2601.13194v1#page=20), whose [withdrawn lower bound](https://arxiv.org/abs/2601.13194) is not used. The first correction concerns the normalized **expectation**, not concentration of the host score. Searches on 2026-12-12 for classical and repeated permutation patterns, multiplicity laws, subpermutations, first corrections and the named authors found no prior formula for these coefficients. This is not a claim of priority.

For a finite diagnostic of templates, local maps and the signed coefficients, run python3 -I -B verify.py and compare replay.txt. No asymptotic conclusion rests on extrapolating that enumeration.
