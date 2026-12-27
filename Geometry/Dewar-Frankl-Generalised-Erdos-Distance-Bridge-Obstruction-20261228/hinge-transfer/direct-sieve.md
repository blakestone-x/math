# Counting hinges directly after the sieve

**Conditional argument for review · 27 December 2026**

We use the [modified arguments through §21](compression.md) and the intermediate estimates of [Price v1](https://hexagonmath.org/pdf/2612.03581v1), §§23–25. The key change is to bound the number of auxiliary labels per **single length**, without assuming an upper bound on the total number of lengths. Section 4 below gives a shorter conditional argument for each fixed exponent above 1. Section 5 supplies a first box for the proposed exact endpoint argument.

## 1. Inputs and notation

Suppose a sequence of sets has $H=O(n^2/L)$ ordered length pairs of injective hinges, $L=\log(2n)$, $W=\log L$. Pass to the positive-density subset after the modified §21, use the similarity there and relabel the size by $n$. The hypothesis persists. The full argument is conditional on obtaining (21.1) and the rich-multiplier generation property as in the transfer notes. The calculation in §4 below can also be used independently whenever the input to it in §2 is known.

Use the notation at the start of Price §25, with

$$
 0<a\le10^{-5},\quad R=L^a,\quad \eta=a/10^5,\quad X=L^{1-\eta},
 \quad 0<\rho<\eta/10^4 .
$$

In particular the field $K$ is conjugation-stable, nonreal and of degree $d\le 200W^2$. The proper progression $B$ has widths $M_i$ with $\log M_1\ge L^{1-2\rho}$, generators $\beta_i$, and rank $r$. The quantities $r$, $\log(2|A|)$ for the offsets, $|\log(|B|/n)|$ and $\kappa=\max(1,\log(|P-P|/n))$ are $O(L^\rho)$ by (21.1). The ratios of the wide generators to the first generate the field by the coset proof in §21.5, as detailed for an even higher cutoff in §3 below. Write $H_*=\exp(2L^\rho)$ for the upper bound on log sizes at the embeddings. We need the exclusions, lists and congruence estimates of Price §§25.1–25.2, including (25.2) and (25.3), with the original $Y$ and $S_0$. These depend on the progression, height, generation and field hypotheses. We stop before the last paragraph invoking §22 in §25.2.

Here is the reference estimate we use twice. In any segment family, if at most $O(n^3R^{0.09})$ ordered same-length comparisons are forbidden, choose a reference per nonempty class minimizing the number of forbidden partners. Mark those partners. If the class sizes are $m_j$ and the numbers marked are $b_j$, then

$$
 Q(\text{marked})=\sum_j b_j^2\le \sum_j m_j b_j \ll n^3R^{0.09}.
$$

Theorem 1 of [the incidence and entropy paper](hinges.pdf), with the assumed hinge bound, gives marked fraction

$$
 O(L^{-1/8}R^{0.0225}+L^{-1/12}R^{0.03})=O(L^{-0.08}).
 \tag{1}
$$

## 2. Producing a segment family

In both cases we obtain a family $U$ of directed nonzero segments with the following properties. Write $V=R^3$.

1. $|U|\gg\omega n^2$ with $1\ge\omega\gg \sqrt{R/L}$.
2. Segments are colored by length and a label with at most $R^{0.04}$ possibilities per length. For every two segments of the same color the ratio of their displacements lies in one common list $\Lambda$ of at most $\exp(2R^{1.1})$ rotations.
3. For $A_1,A_2\subseteq P$ with both sizes at least $n e^{-2V}$,
   $$
   |U\cap(A_1\times A_2)|\ll \omega R^{5/2}|A_1||A_2|. \tag{2}
   $$

**Large discriminant.** If $\log D_K\ge R^{0.8}$ take $\omega=1$ and use the hit cutoff of §25.3, losing $o(n^2)$ segments beyond the preliminary exclusions. Use just length as color. Declare the comparisons from motions with $k_g\le\exp(2R^{0.09})$ forbidden, at cost $O(n^3R^{0.09})$ by (2.1), where $k_g$ is the number of matches of $g$ on $P$. Among the others forbid the ratios with $\log Q(u)\ge R$ in the notation of §25.3. Here $Q(u)$ denotes a denominator norm, unrelated to segment energy. The latter cost is $o(n^3 R^{-100})$ by the application of (23.3) and (25.2) in that section. All other ratios belong to a list $\Lambda_0$ of size $\le\exp(R^{1.1})$ by the last count in §25.3.

Remove the marks from (1). Every surviving segment is related to its reference by a ratio from $\Lambda_0$. We may use the reference even if it is itself removed. Consequently the common list for all surviving comparisons is $\Lambda_0\Lambda_0^{-1}$. This does not require transitivity of the original exceptions. The product bound (2) is trivial.

**Small discriminant.** Otherwise take the one-sided avoidance test of §25.4, at pairs of degree-one prime ideals exchanged by conjugation over $p\notin S_0$ with $R<\log p\le X$. Use the parameters $\mu,\omega$ of (25.4), so $\mu\le W+O(1)$ and $\omega\asymp e^{-\mu/2}\gg\sqrt{R/L}$. Before choosing which sides to avoid, forbid the comparisons in §25.5 with a discrepancy in orders over $p>Y$ outside $S_0$. By (25.3) and the preliminary exclusions they cost $O(n^3R^{0.09})$. Mark all disagreements with the least-conflicted reference per length as in (1). Within each length, unmarked displacements agree in those orders. Before marking, also make the symmetric radial deletion of [the short-scales estimate](short-scales.md), §1, with cap $e^R$. Its cost is $o(n^2 L^{-100})$. Impose the preliminary exclusions in both orientations, and choose a single reference per length so that the marks are also symmetric.

The estimate (1) by itself is too weak after conditioning on passage. Instead count just those marks with $J_0\le\mu/2+W^{2/3}$ and at most $10\eta W$ hits of (25.6). Section 5 of the short-scales estimate gives area $o(L^{-0.16})$ for these marks. Its use of (25.3) is valid because a discrepancy has a negative order for the ratio or its inverse, and a motion and its inverse have the same richness. The bound counts **uncolored** comparisons for the first length and **colored** comparisons in the walk. Both hit conditions are fixed before choosing avoided sides.

Choose the avoided sides uniformly and independently. A marked segment passes with probability at most $2^{-J_0}$ for the total number $J_0$ of hits on both sides. With $t=1/50$ the expected fraction of passing segments among these marks, in units of $n^2$, is, by Hölder and (25.5),

$$
 \ll L^{-0.16 t/(1+t)}
 \left(e^{-(1-2^{-1-t})\mu}+O(L^{-100})\right)^{1/(1+t)}
 =o(\omega).
$$

Indeed $(1+t)/2-1+2^{-1-t}-0.16t<-0.00008$. There is also negligible expected passing mass with $J_0>\mu/2+W^{2/3}$. Indeed bound it by

$$
 e^{-t'(\mu/2+W^{2/3})}\,\mathbb E\big[(e^{t'}/2)^{J_0}\big]
 \ll \omega\exp\!\left(-t' W^{2/3}+\tfrac12(e^{t'}-1-t')\mu\right)+O(L^{-100})
$$

by (25.5), uniformly for $t'=W^{-1/3}$. Since $\mu\le W+O(1)$ the exponent is at most $(-3/4+o(1))W^{1/3}$. Fix a choice attaining $o(\omega)$ for the sum of the two losses. The total number of passing pairs before exclusions is $(\omega+O(L^{-100}))n^2$ by §25.4. By (25.6), at most $(1/10+o(1))\omega n^2$ pairs are then lost to the cutoff of $10\eta W$ hits for $e^X<p\le Y$ outside $S_0$. After removing these three families no marks remain. The preliminary exclusions cost $o(\omega n^2)$.

Use the order allocations of §25.6 as the extra label. At most $2^{10\eta W}\le R^{0.04}$ labels are needed **per length**. Equal colors force equal orders above $\log p>R$ off $S_0$. Thus the lists for small primes and $S_0$ and the fixed-ideal unit bound of §25.1 give a joint list of at most $\exp(R^{1.1})$ ratios. This stops before the height truncation at the end of §25.6. Property (2) needs a further argument.

## 3. A second sieve for smaller subsets

The polynomial loss allowed in (22.2) may depend on $a$ through $1/\omega$. Using that estimate as written would not justify (2).

Keep the original rule defining $U$. For the upper bound only, omit tests for $R<\log p\le R^6$. Call the new product $\omega'$. By the reciprocal prime estimate (23.1), applied starting at $R$ in the small-discriminant case,

$$
 \omega'/\omega\ll \exp\!\left(\tfrac12\log(R^6/R)\right)= R^{5/2}.
$$

Each tested pair uses two degree-one ideals, and the quadratic errors are bounded since $d=O(W^2)$ and $p>e^R$.

We repeat the uniformity calculation of §25.4 with the new lower cutoff. The following checks are relevant at the smaller set sizes.

* **Generating indices.** In §21.5 take only indices with $M_i\ge e^{R^6}$. Their ratios to $\beta_1$ still generate $K$, since freezing the others and the offsets gives $\exp(O(L^\rho(1+R^6)))$ cosets of $\beta_1$ times the field of the ratios. The square of this count is smaller than $\exp(L^{0.2})$. Thus each motion at that richness has two matches sharing both coset labels. Its multiplier belongs to this field, and these multipliers generate $K$. The old $S_0$ already contains the required bad primes since we only narrowed the index set.
* **Repetitions over one rational prime.** In §25.1(3) use these larger widths and $\log p>R^6$. For distinct embeddings the difference of their images of a displacement divided by $\beta_1$ is nonconstant in one of the indicated variables other than the first. Its zero set costs $O(d^2e^{-R^6})$ in the displacement boxes. Otherwise the norm argument there gives at most $H_*^3$ candidate rational primes per fixed tuple of other entries. Each hit restricts the first entry modulo $p$, at cost $O(e^{-R^6}+1/M_1)$ per ideal. The overhead $\exp(O(L^\rho))$ to return to segments leaves area at most $e^{-R^6/2}$ for nonzero displacements with a repetition.
* **Bonferroni sums.** Use (24.1) for distinct rational primes with $s=2R^3$, $\lambda'=R^5$, $b=\lceil W^3\rceil+3$. The tested primes exceed $e^{\lambda'}$. The sum $\kappa+s+\log(2Lr)+(b+1)\log(2dH_*)$ is $o(\lambda')$, and $bX=o(L)$, $r\lambda'=o(L)$, so all products in the expansion are below $|B|e^{-20r\lambda'}$. The aggregate error is at most $e^{-\lambda'/3}$. Repeated rational primes in the independent model cost $O(d^2e^{-R^6})\exp(O(W))$. On the actual subsets the corresponding off-diagonal contribution is bounded by

  $$
    e^{4R^3-R^6/2}(1+O(dH_*))^{b+1},
  $$

  by the preceding estimate and the norm bound on the number of hits. The diagonal contributes at most $n^{-1}e^{4R^3}(1+de^X)^{b+1}$. Both are $o(L^{-100})$. Truncating at consecutive even and odd degrees near $W^3$ costs $o(L^{-100})$ in the independent model by the factorial tail with mean $O(W)$.

The proportion passing the relaxed rule in each such product is therefore $\omega'+O(L^{-100})$, which proves (2).

## 4. Count comparisons at pairs of centers

This part requires only properties 1–3 of §2 and classical incidence bounds. For $z=(x,x')\in P^2$ let $D(z)$ count same-color comparisons $(x,y),(x',y')$ in $U$. For any nonempty $B_0\subseteq P^2$ with $|B_0|=\gamma n^2$, we claim

$$
 \sum_{z\in B_0}D(z)\ll \omega n^3 R^{11/2}\gamma^{3/4}. \tag{3}
$$

Each comparison determines a unique direct motion $g(p)=up+t$ with $u\in\Lambda$. Write $k_g$ for the number of matches $p,gp\in P$ and $\ell_g$ for the number with $(p,gp)\in B_0$. For fixed $u$, $\sum_t\ell_g=|B_0|$. The source segment belongs to $U$ inside the product of those $\ell_g$ source points with the $k_g$ source points. Start with the trivial bound $\ell_g k_g$.

If $\gamma\le e^{-V}$, summing trivially gives at most $e^{2R^{1.1}}\gamma n^3$, sufficient since $1/\omega$ is bounded by a fixed power of $R$. For $\gamma>e^{-V}$ the motions with $k_g\le ne^{-V}$ cost at most $e^{2R^{1.1}-V}\gamma n^3$. Among the larger motions those with $\ell_g<ne^{-2V}$ cost at most

$$
 ne^{-2V}\sum_{k_g>ne^{-V}} k_g\ll n^3 e^{-V},
$$

also sufficient. We used the Guth–Katz bound $O(n^3/h^2)$ for the number of motions with at least $h$ matches, summed dyadically for $h\ge ne^{-V}/2$.

For all remaining motions apply (2). In each dyadic range $h\le k_g<2h$, $h\ge ne^{-V}/2$, the $s=\gamma n^2$ Elekes–Sharir lines for the selected center pairs and the motion points in that range give

$$
 \sum_{g\text{ in range}} k_g\ell_g
 \ll h\left(s^{3/4}(n^3/h^2)^{1/2}
 +(ns)^{1/3}(n^3/h^2)^{2/3}+s+n^3/h^2\right)
 \ll n^3\gamma^{3/4}.
$$

Use [Rudnev, Theorem 2](https://arxiv.org/pdf/1902.05791) and the projective chart in [the operator paper](../beyond-bridgeless/operator.pdf). The four terms are respectively $n^3\gamma^{3/4}$, $O(n^{8/3}e^{V/3}\gamma^{1/3})$, at most $n^3\gamma$ and $O(n^2e^V)$. Here $V=o(L)$ and $\gamma>e^{-V}$. Summing $O(V)$ ranges and multiplying by $O(\omega R^{5/2})$ proves (3).

The entry of rank $j$ among the $D(z)$ is at most $O(\omega n^{3/2}R^{11/2}j^{-1/4})$. Squaring and summing gives

$$
 \sum_z D(z)^2\ll \omega^2 n^4 R^{11}.
$$

There are at least $|U|^2/n-|U|\gg\omega^2 n^3$ ordered injective two-arm drawings with both arms in $U$. Their same-color-pair collision count is at most the last display, allowing repeated endpoints in the upper bound. Cauchy–Schwarz and removal of the extra labels give

$$
 H\gg \omega^2 n^2 R^{-11.08}\gg \frac{n^2}{L R^{10.08}}.
$$

For any fixed $p>1$, take $0<a<\min(10^{-5},(p-1)/10.08)$. This contradicts a sequence with $H=O(n^2/L^p)$ even after the positive-density restriction. This shorter proof, conditional through Price §25, leaves a growing factor for each fixed $a$.

## 5. A first box for the exact endpoint

For the separate endpoint argument take $\delta_0=10^{-13}$ and $a=\delta_0/1000$. We now use the [modified box construction](improve.md) instead of stopping with §4. We verify its inputs as in Price §25. The passing **relation** of (22.2) before deletions is the complete relation in the large-discriminant case and the original §25.4 relation in the small-discriminant case. For the latter (22.2) follows from §25.4, since $1/\omega$ is bounded by a fixed power of $R$. Only the first conclusion of the construction is required here. The retained family of §2 has the required size and labels per length. For the height cutoff in (22.3), apply the last step of §25.2 using (22.4). The list size $\exp(2R^{1.1})$ still gives a saving faster than any fixed inverse power of $R$, since $2R^{1.1}+O(\kappa)-cR^2/d\le -R^{1.5}$ for sufficiently large sizes. The small-prime order list in (22.3) follows from §25.1 by differencing. In particular this last check applies also to ratios through a reference in the large-discriminant case, since the actual endpoints passed the preliminary exclusions.

The modified construction yields a box of parameter $R^{20}$ in the old volume normalization on at least $c n$ points for some fixed $c>0$, with degree at most $200W^2$. Increasing the parameter by a constant accounts for the subset size $n_0$. Thus this is a box of parameter $T_0=(\log(2n_0))^{\delta_0/2}$, of degree at most $(\log T_0)^3$ for all sufficiently large $n$. The [iteration](iteration.md) starts from this box.
