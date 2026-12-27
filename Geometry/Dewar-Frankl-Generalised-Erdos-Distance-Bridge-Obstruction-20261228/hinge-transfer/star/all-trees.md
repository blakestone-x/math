# All bridge trees from a short list of distances

**27 December 2026 · Conditional theorem proposed for review.** This note combines new reductions with earlier work in this repository. The main external dependencies are the intermediate arguments of [Liam Price, v1](https://hexagonmath.org/2612.03581v1) ([PDF](https://hexagonmath.org/pdf/2612.03581v1), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)) and the proposed polylogarithmic pin estimate of [Youran Zou, v1](https://www.proofforum.org/abs/PF:2026.000053). The changes to Price's arguments are described here and in the linked notes. We have not independently certified these manuscripts or the repository's compression and dense drawing arguments. No conclusion here should be read as an unconditional solution to the planar problem.

Let $P$ be a planar set of $N$ distinct points and put $L_N=\log(2N)$. For a fixed connected simple graph $G$ with $v$ vertices and $k\ge1$ bridges, $\mathcal D_G(P)$ is the set of labeled edge-length vectors of injective drawings on $P$. No restriction is placed on the number of leaves, the lengths of paths, or the attachments within the components.

## Statement

We propose the sharp-order **lower bound**
$$
                  |\mathcal D_G(P)|\gg_G N^{v-1}/L_N^{k/2}       \tag{1}
$$
under any one of the following hypotheses on a fixed positive fraction of $P$. Constants can depend on the fixed hypotheses as well as $G$. Write $n$ for the size of that fraction and $L=\log(2n)$.

1. **Short list.** For some fixed $\gamma>0$, all but $O(n^2/L^\gamma)$ ordered pairs have their distances in a list of $O(n/L^\gamma)$ numbers. This includes any $O(n/L^\gamma)$ bound for the total number of distances.
2. **Auxiliary path.** Some fixed connected simple graph on $w$ vertices with $s\ge2$ bridges in series has $O(n^{w-1}/L^{2(s-1)/3+\gamma})$ records, for some fixed $\gamma>0$. Here deleting the bridges, contracting each component and restoring the bridges must give a path for the **auxiliary** graph only. It need not be a subgraph of $G$.
3. **Initial box.** The points in the fraction are, up to similarity, in an arithmetic box of [Price's Definition 1.2](../terminal-hinges.md) with $T\le L^{\delta/2}$, $d\le(\log T)^3$, using $\delta$ of [box localization §4](box-local.md) for this $k$.

In each case a matching upper bound on the target by any fixed multiple of (1) forces a positive fraction in a box of bounded parameter. In particular it forces bounded additive doubling on that fraction. The $k=0$ case of the lower bound is the separate [bridgeless argument](../../beyond-bridgeless/dense.pdf), with no such inverse conclusion asserted. See the [square grid law](../../Every-Fixed-Graph-Exact-Square-Grid-Law.md) for sharpness when the square grids meet the hypothesis. The claim is a lower bound, since an individual point set can have more records.

## 1. Trading a small pin loss for an ordinary distance bound

Suppose the original graph has at most $C N^{v-1}/L_N^{k/2}$ records. Work on a positive fraction of the original set and take the good-root restriction of [box localization §3](box-local.md) before the subsequent arithmetic restrictions. Concretely, on the starting fraction of size $N_0$ retain at least $0.9N_0$ points at each of which every component, rooted at any required attachment, has $\gg_G N_0^{w-1}$ records for component order $w$, with all other attachments in **any** prescribed pool of at least $N_0/4$ points. The full set of size $N_0$ can be used for nonattachments. This is the consequence of bounded rooted multiplicity on a family of arbitrarily large fixed density proved there.

The same choice can be made afresh **on any new positive fraction** before a given stage, by measuring $N_0$ there. For the coarse stage take the good roots **after** the final compression, just before trimming. Use the full compressed set for norm, sieve and pin estimates. If necessary take an arbitrarily small fixed exceptional fraction instead of $0.1$. Its interaction with the next box construction is detailed below.

Suppose that for some parameter $Q$ sufficiently large and every subset $A$ of the current ambient set of size $m\ge n/Q$ we have
$$
                \sum_{x\in A}D_x(A)\gg m^2/(\sqrt L Q^B),
                \qquad B=3+C_{\rm p}.                           \tag{2}
$$
In any working pool of size at least $n/2$, all but at most $\lceil n/Q\rceil$ points see $\ge n/(\sqrt L Q^{B+2})$ lengths into that pool. Otherwise apply (2) to a subset of the bad pins of size $\lceil n/Q\rceil$. The count into a larger set cannot decrease. Use $k$ nested pools with this rule, beginning with the good roots still present. Denote the innermost pool by $V$. It loses at most $O_k(n/Q)$ further points.

Write $D(V)$ for the ordinary distance count. Fix one witness of every length on $V$ on one specified bridge. Draw the incident components rooted at its two endpoints. Require their free attachments in $V$. Extend outward, drawing one bridge and the component at its new endpoint at a time. At each step go out by one pool, requiring all free attachments of the new component there. All unused attachment pins so far are still in the current pool by nesting. Avoiding $O_G(1)$ used positions costs at most that many distances at a step, and the rooted drawing property permits such exclusions. Choose one placement for each local record. Multiplication is valid since different choices at the first differing step are recorded on different labeled coordinates of the final vector. We obtain
$$
 D(V)n^{v-1-k}\left(n/(\sqrt L Q^{B+2})\right)^{k-1}
      \ll_{C,G} n^{v-1}L^{-k/2}.
$$
All retained ambient fractions have fixed positive lower bounds, included in the constants. In particular, for $Q=R^\sigma$ with
$$
       0<\sigma<\min(1/100,\ 0.01/[k(B+3)]),
$$
we have
$$
                         D(V)\ll n R^{0.02}/\sqrt L.             \tag{3}
$$
This is the only step that pays for the number of bridges in the fine estimate. There is no high moment of a comparison matrix.

## 2. Entering the initial box

Under hypotheses 1 or 2, apply [the two-scale argument](two-scales.md) to get a positive fraction in a box of parameter $L^{1-c}$ for fixed $c>0$ and degree $O((\log L)^2)$, with changes of constants and relabeling. Its area estimate (1) persists. Under hypothesis 2 the initial minimal-connector reduction is made only for the auxiliary graph. No reduction of $G$ is needed.

On this fraction apply [coarse pins §§1–4](coarse-pins.md). Choose
$$
 0<a<\min(10^{-5}\lambda,\delta/1000),\qquad
 R=L^a,\qquad q=a\sigma,\qquad Q=L^q
$$
with $\lambda$ from the area estimate, and take the compression exponent there sufficiently small for both scales. Apply §1 of the present note on the resulting set. This gives (3) for $|V|\ge0.8n$.

Use [coarse pins §5](coarse-pins.md) with this constant fraction. To justify the slight change from $1-o(1)$ there, simply count passing pairs on $V^2$ by the **lower** product estimate of §25.4 in the small-discriminant case, or by the full relation in the other case. This gives $\gg\omega n^2$ surviving pairs since the exclusions were negligible on the full square. The upper comparison bound uses the ambient set just as before. In the support estimate there, the relative squared loss is $O(R^{0.1+0.02+0.21}/(\omega\sqrt L))=o(1)$, giving the positive-fraction conclusion. The new parameter $R^{20}$ fits hypothesis 3 after relabeling and fixed-factor changes to volume, enlarging to $L^{\delta/2}$ if needed for the degree bound. This ends the two preliminary restrictions. At this stage we can forget earlier root choices.

## 3. Improving the box

Start at hypothesis 3 and choose good roots **once** on this initial box as in §1. Maintain working sets of size at least half this initial size, carrying the earlier pool guarantees along under every similarity. In particular sizes of pools used for the attachments exceed a quarter of the initial size. As in [box localization §§3–4](box-local.md), first use the crude pin bound with a polynomial cost in the current box parameter. Its trimming loses $O_k(n/T)$ points. Use its ordinary distance bound (7), the modified rectangle estimate and §§29–30 there to get (30.1), with the $\xi$ chosen in [fine pins](fine-pins.md) before the iteration. The comparison with the original graph upper bound only uses the fixed lower bound on working sizes, so its constant is bounded uniformly over the iteration.

After the §31 relabeling use $R=T^{10^{-4}}$ and $Q=R^\sigma$. The fine pin estimate gives (2) and §1 gives (3) on $V$ omitting $O_k(n/Q)$ points. These are temporary deletions. All points at this stage already satisfy the initial good-root condition, so there is no further fixed loss. We use the full set of this stage for the ordinary passing test of §§31–32 at scale $R$, chosen afresh, and the comparison estimates of §§22.2–22.6. The smaller $\nu$ works at this larger scale by the same inequalities checked for the smaller ones. Before exclusions the product estimate holds on rectangles of both relative sizes at least $\exp(-R^{0.32})$, above and below, and $\omega\sqrt L\ge R^{0.4}$. The cost of restricting the test to $V^2$ is $O_G(\omega n^2/Q)$ by (22.2). When the omitted set is below that rectangle threshold the all-sizes estimate there absorbs any polynomial cost. All other exclusions have the savings of §32.4.

Let $M$ count the surviving ordered pairs in $V^2$ outside the relation $\mathcal E$ of (22.12). The upper bound on their same-color comparisons is $O(\omega n^3R^{0.21})$ by §22.6 up to the support argument. It uses only the ambient upper estimates, the small-prime lists and the height and exception bounds of §§31–32. The number of colors needed here is at most $R^{0.04}D(V)$ by the per-length allocation count of §§27.2 and 32.4. By Cauchy–Schwarz and (3),
$$
        (M/(\omega n^2))^2
          \ll R^{0.04+0.02+0.21}/(\omega\sqrt L)
          \ll R^{-0.13}.
$$
Thus the fraction of **all passing pairs** outside $\mathcal E$ is $O_G(R^{-\sigma})$. The exponent is allowed to be smaller than $0.04$. To check this change, in the last two paragraphs of §22.6 the total contribution inside $\mathcal E$ of products with a small side is $o(\omega n^2/R)$. Apply the lower product bound to the union of the small parts against the whole set when it reaches the threshold. This bounds their total relative size by $O_G(R^{-\sigma})$, and a smaller union already satisfies that bound. Sum the lower bounds between the remaining parts outside $\mathcal E$ to give the same relative area bound. Hence $|\mathcal E|\ge(1-O_G(R^{-\sigma}))n^2$. Fixing one endpoint at the average or better in §22.7 gives a box of parameter $R^{20}$ on that proportion.

Including the previous constant-factor adjustments the next parameter can be taken to be the square root of the old one as in [iteration §§5–6](../iteration.md). The §29 degree bound gives room for this change. The extra losses $O_G(1/T+R^{-\sigma})$ are $o((\log T)^{-4})$ for fixed $\sigma$. Together with earlier losses the fraction removed at each step is bounded by $C_1/(\log T_{\rm old})^4$. Stop when the parameter is at most a sufficiently large fixed threshold. The inverse fourth powers before stopping sum to at most a constant times the inverse fourth power of the log threshold by the square-root recurrence. Thus the asserted half-size condition holds by induction, counting also the initial root restriction.

The terminal box has bounded additive doubling by the packing argument of [iteration §6](../iteration.md). Apply the pin estimate of [box localization §2](box-local.md) there with a sufficiently large **fixed** parameter. In nested pools each new bridge now has $\gg n/\sqrt L$ length choices. Start at any rooted component on the innermost pool and use all $k$ bridge transitions to get (1). This proves a positive lower constant whenever the assumed upper bound holds. Taking the upper multiple to be one proves (1) in general under the stated hypotheses.

## 4. Consequences for weak pin hypotheses

For the plain three-arm star a positive fraction of pins seeing $\gg N/L_N^r$ radii into the full set suffices whenever
$$
                         \tfrac12\le r<\tfrac56 .
$$
Indeed under a matching upper bound for the star, every injective hinge record on the high pins extends from its chosen center by $\gg N/L_N^r$ distinct third entries into the original set. Thus the hinge count on the high pins is $O(N^2/L_N^{3/2-r})$. Since $3/2-r>2/3$, hypothesis 2 applies. The same threshold works in [branching §1](branching.md) with its precise qualifications on nonsingleton outer components, by using only its projection to the two-bridge upper bound. At equality $r=5/6$ the required strict saving is unavailable.

More generally for $k\ge3$ assume on every fixed positive fraction a positive proportion sees $\gg N/L_N^r$ radii into that fraction, with constants allowed to depend on its size ratio and
$$
                  \tfrac12\le r<\tfrac12+\frac{1}{3(k-2)} .
$$
Use any two adjacent bridges of the contracted tree, with their three incident components in full. First construct the nested positive-density sets of [entry §4](entry.md), imposing the dense-root property after each pin choice with a sufficiently small fixed loss. A witness for a record of the chosen two-bridge graph on the innermost set extends outward by $k-2$ bridges, each with $\gg N/L_N^r$ distinct lengths, and rooted component records of the full power at each step. This uses two of the available $2k$ levels per step, so no attachment or branching restriction enters. For the resulting auxiliary graph of order $w$ the matching upper bound therefore gives $O(N^{w-1}/L_N^{k/2-(k-2)r})$ records on the innermost set. Again the exponent exceeds $2/3$. This proves the claim by hypothesis 2.

For example the proposed result applies with $r=0.83$ to the three-arm star and $r=0.66$ in the hereditary version for any graph with four bridges. It makes no assertion that these hypotheses hold on every planar set.

## 5. What remains

A violating sequence for (1) must fail even the short-list condition on every fixed positive fraction. For the star it must simultaneously have a vanishing fraction of pins above each fixed threshold $cN/L_N^r$ with $r<5/6$. The first restriction concerns the **global** set of lengths on dense parts. The second concerns **local** supports. The argument has not proved they contradict one another. The original sharp pinned conjecture would supply the hereditary pin input at $r=1/2$ by averaging and iteration, but none of the proofs here establishes it on arbitrary planar sets.

[Finite tests](check_weighted.py) · [Recorded output](weighted-results.txt). The tests check the weighting and numerical margins. They are separate from the proposed asymptotic proof.
