# Larger displacement lists for three or more bridges

**Conditional research draft · 27 December 2026.** A length represented by few different vectors has low multiplicity at every pin, even when the endpoint set of each vector is small. This gives a different use of a displacement list from [popular vectors](popular-vectors.md). The three-bridge result uses [the orientation estimate](orientation.md) and [the central drawing estimates](branching.md). The final graph conclusions use [all bridge trees](all-trees.md) with its full assumptions, including the indicated parts of [Price v1](https://hexagonmath.org/2612.03581v1) and [Zou v1](https://www.proofforum.org/abs/PF:2026.000053). These dependencies have not been independently certified.

## Statements

Write $L=\log(2n)$ for a planar set of size $n$. A list condition with exponent $B$ means that $O(nL^B)$ vectors cover the differences of all but $O(n^2L^{-\gamma})$ ordered pairs, for some fixed $\gamma>0$. A condition on a fixed positive fraction suffices, measured in its own size. Constants below may depend on all fixed parameters. In particular $|P-P|=O(nL^B)$ suffices.

For a fixed connected simple graph $G$ on $v$ vertices with $k$ bridges, the proposed lower bound for the number of labeled records on injective drawings is
$$
                 |\mathcal D_G(P)|\gg n^{v-1}L^{-k/2}.                \tag{1}
$$
A matching upper bound by a fixed multiple forces a fixed positive fraction into a bounded-parameter arithmetic box, hence bounded additive doubling, under the same assumptions. The following list exponents suffice.

| Bridges | Sufficient condition |
|---|---|
| Three, branching at a component | $B<3/2$ |
| Three in series | No list condition |
| $k\ge4$ | $B<1/2+1/(3(k-2))$ |

For three in series the result follows from the auxiliary-path test in [all bridge trees](all-trees.md), since $3/2>4/3$. The same test previously covers two bridges with no list assumption. For example $B=1.4$ works for a three-arm star, and $B=0.65$ for every graph with four bridges. There is no deduction of the strong pin bound at these larger exponents.

## 1. A comparison estimate for a branching component

Use the central reduction of [branching §1](branching.md). When the three bridges branch, retain the minimal connected union $C$ of full blocks of the middle component spanning its attachments, or just one vertex when the attachments coincide. Write $w=|V(C)|$ and let $t\in\{1,2,3\}$ be the number of distinct attachment vertices. Attach the three leaves at the prescribed vertices to obtain $J$. The same root extension of the omitted parts gives the following implication on a fixed positive fraction, after relabeling:
$$
 |\mathcal D_G(P_{\rm original})|\ll N^{v-1}(\log(2N))^{-3/2}
 \quad\Longrightarrow\quad
 F=|\mathcal D_J(P)|\ll n^{w+2}L^{-3/2}.                               \tag{2}
$$
Here $N$ is the original size. To see why no extra pin hypothesis is used, start within the fraction carrying the list. Keep good roots for the omitted rooted bridgeless pieces, losing at most a small fixed fraction. A chosen $J$ witness on these roots extends independently with $\gg N^{v-w-3}$ records, avoiding previously occupied positions. The bounded rooted multiplicity input allows those exclusions. Restriction of the final record to $J$ identifies the original record. Only the first bound of (1) in the branching note is used here.

Let $U$ be a reversal-stable family of nonloop arms on $P$. Let $\alpha=|U|/n^2$, $m_r$ count its directed arms of length $r$, $a_r(x)$ their outgoing counts at $x$, and put
$$
    q=n^{-3}\sum_r m_r^2,\qquad R=n^{-1}\max_x\sum_r a_r(x)^2 .
$$
When $\alpha\ge L^{-1}$ and $n$ is sufficiently large, we claim
$$
 F\gg n^{w+2}\,
   \frac{(\alpha/(1+\log(1/\alpha)))^6}{L^{4/3}q^{5/3}+Rq}.              \tag{3}
$$

Choose the minimizing orientation weights $u_{xy}\in[0,2]$ from [orientation §§2–3](orientation.md), before choosing any subsets of pins. Put $d_r(x)=\sum_{y:|x-y|=r}u_{xy}$ and $d(x)=\sum_r d_r(x)$. The assertion used from that proof is
$$
 D(x,x')=n^{-1}\sum_r d_r(x)d_r(x'),\qquad
 M=\mathbb E_{P^2}D^3\ll L^{4/3}q^{5/3}+Rq.                            \tag{4}
$$
In particular the proof uses the orientation minimizing $M$, not an arbitrary orientation of the restricted arms.

The total outgoing weight is $\alpha n^2$ and $d(x)\le2n$. Discard vertices below $\alpha n/2$ and split the rest into dyadic intervals. Some set $X$ of $s$ pins in one interval $[h,2h)$ has
$$
           sh\gg n^2\alpha/(1+\log(1/\alpha)).
$$
Both $s$ and $h$ exceed $n/L^3$ for large $n$. Restrict all terminals of $C$ to $X$ and let the other core vertices range over $P$. By [branching §3, case 1](branching.md), retain $\gg s^t n^{w-t}$ injective core drawings with multiplicity at most $O((n/s)^{t-1})$ at any prescribed terminal image and prescribed core record. For $w=t=1$ take all $s$ pins with the empty record.

Each retained drawing extends with weight $\gg h^3$ to an injective $J$ drawing, since at most $w+2$ forbidden positions of weight at most two are excluded at each step. Thus the total weight is at least a constant times
$$
       s^t n^{w-t}h^3 \ge n^{w-3}(sh)^3.
$$
For pairs of retained cores having the same core record, every prescribed image pair at one terminal has multiplicity at most
$$
        s^{t-1}n^{w-t}\,O((n/s)^{t-1})=O(n^{w-1}).
$$
The sum of cubed $D$ at that terminal over such pairs is therefore $O(n^{w+1}M)$. Drop the exclusions when bounding matching extensions from above. Each arm contributes $nD$ at its terminal pair, so Hölder bounds the sum of squared record weights by $O(n^{w+4} M)$, including repeated terminals. Cauchy–Schwarz now proves (3). In particular this estimate also works with the refined bound for $M$ from [orientation §4](orientation.md) when its separate assumptions hold.

## 2. From displacements to a short list of lengths

Assume (2). We prove a slightly more flexible criterion. After removing $O(n^2L^{-\gamma})$ arms symmetrically, suppose that at each remaining length there are at most $O(L^{3/2-\eta})$ different vectors for some fixed $\eta>0$. Choose
$$
                         0<\xi<\min(\eta/2,1/20).
$$
Keep in $U$ only lengths whose multiplicity in the remaining arms is at most $n L^\xi$. We have $q\le L^\xi$. A pin and a displacement determine the target uniquely, so $a_r(x)\ll L^{3/2-\eta}$ and $R\ll L^{3/2-\eta}$ by $\sum_r a_r(x)\le n$. Consequently
$$
 L^{4/3}q^{5/3}+Rq\ll L^{3/2-\delta},\qquad
          \delta=\min(1/6-5\xi/3,\eta-\xi)>0 .
$$
Either $\alpha<L^{-1}$ or (2) and (3) imply $\alpha\ll(1+\log L)L^{-\delta/6}$. Thus $\alpha\ll L^{-\delta/12}$. The other lengths number at most $n L^{-\xi}$ and cover all but $O(n^2 L^{-\min(\gamma,\delta/12)})$ ordered pairs. This is the short-list hypothesis of [all bridge trees](all-trees.md), which gives (1) and the inverse conclusion. An upper bound with constant one can be assumed for the lower bound, as larger record counts already suffice.

To deduce the list result, set $\epsilon=3/2-B>0$. Adjoin the negatives of listed vectors and remove the missing pairs and the diagonal. For $\eta=\min(\epsilon/3,1/4)$, at most $O(n L^{B-3/2+\eta})$ lengths use more than $L^{3/2-\eta}$ listed vectors. Keep these lengths on the eventual short list. Apply the preceding low-multiplicity estimate to the other lengths alone, since (3) is valid for an arbitrary symmetric family. Thus neither a lower bound on the number of representations of a listed vector nor an assumption about its directions is needed.

In particular a sequence violating (1) for a branching three-bridge graph must have the following property on **every** fixed positive fraction. For any fixed $\eta,\gamma>0$, the number of ordered pairs supported on lengths with more than $L^{3/2-\eta}$ displacement vectors exceeds every fixed multiple of $n^2/L^\gamma$ eventually. Otherwise one can delete those lengths to meet the more flexible criterion. This remains true when testing only lengths of multiplicity at most $n L^\xi$ for any fixed $\xi>0$, since larger lengths can go straight onto the short list (reduce $\xi$ as needed in the proof).

## 3. More bridges

Suppose $k\ge4$ and choose
$$
        \max(B,1/2)<r<1/2+1/(3(k-2)),\qquad 0<a<r-B .
$$
Work inside the fraction with the list. It passes to every further fixed positive fraction, with constants allowed to depend on the size ratios. Assume a matching upper bound for the target graph and consider any sequence of sizes tending to infinity.

If along a subsequence some fraction $V$ of size at least $cn$ has $\ge c'n$ pins seeing at most $n/L^r$ lengths into $V$ for fixed positive $c,c'$, take these pins as $A$. Remove the exceptional pairs in $A^2$ and all listed vectors with fewer than $n/L^{B+a}$ representations there. The latter cost is $O(n^2/L^a)$. Each remaining length occurs at $\ge n/L^{B+a}$ different pins in $A$. Hence the number of remaining lengths is at most
$$
            (n^2/L^r)/(n/L^{B+a})=n/L^{r-B-a}.
$$
The short-list argument gives both conclusions on that subsequence.

Otherwise every fixed positive fraction has all but $o(n)$ of its pins seeing more than $n/L^r$ radii into that fraction. This is stronger than the hereditary pin condition in [all bridge trees §4](all-trees.md). Its two-bridge projection gives the needed auxiliary bound because $k/2-(k-2)r>2/3$. This proves both conclusions by the usual subsequence argument. In particular, if there were no uniform constants for the inverse, one could first take a sequence excluding a fraction $1/j$ in any box of parameter at most $j$ at its $j$th term and then apply the dichotomy.

The finite checks in [check_reduction.py](check_reduction.py) exercise the combinatorial and exponent calculations only.

[Recorded output](reduction-results.txt)
