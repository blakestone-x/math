# How often does a random permutation pattern recur? Distributional error and three sampling laws

## Summary

A mask is a subset of positions of a uniform random permutation of length $n$. Its pattern is the relative order of its entries. Write $M$ for the number of masks realizing that same pattern, counting the mask itself. The empty pattern has multiplicity one. Our companion paper, **Distinct classical patterns in a uniform random permutation** (called *Random Host* below), obtained a weak limit for $M$ via disjoint single replacements. We strengthen the approximation to order $1/n$ in every fixed polynomially weighted total variation norm. The argument controls exceptional patterns even after biasing by arbitrarily high fixed powers of their occurrence counts. We then show that picking an occurrence, picking a host-pattern pair and picking a pattern within a uniform host generally give three different answers.

There is no assumption of independence between the realizations of one pattern. This is a uniform random-host theorem, not a theorem about greedy or extremal permutations.

## 1. Results

Let $\mathcal Q_\lambda$ be the law of $2^J$ for $J$ Poisson of mean $\lambda\ge0$. For a signed measure $\xi$ on positive integers, put
$$
 \|\xi\|_{[r]}=\sum_{b\ge1}b^r|\xi(\{b\})|,\qquad r\ge0 .
$$
At $r=0$ this is twice the usual total variation distance when applied to the difference of probability laws.

**Theorem A (weighted rate).** Fix $r\ge0$ and $0<\alpha\le1$. Independently of the host choose a uniform $k$-subset. Uniformly for $\alpha n\le k\le n$,
$$
 \left\|\mathcal L(M)-\mathcal Q_{\lambda}\right\|_{[r]}
     = O_{\alpha,r}(n^{-1}), \qquad
 \lambda=4(n-k)/k .                                      \tag{1}
$$
For an independent Bernoulli-$p$ mask, $0<p<1$ fixed, (1) holds with $\lambda=4(1-p)/p$ and an $O_{p,r}(n^{-1})$ bound. In particular, in either version for every fixed real $s$,
$$
 \mathbb E M^s=\exp\{\lambda(2^s-1)\}+O(n^{-1}).           \tag{2}
$$
The formula uses the actual $k/n$ in (1); substituting its limit without a rate need not preserve (1).

To state the remaining results, let $w(\theta)=1/\binom nk$ for patterns of length $k$ and zero otherwise in the fixed-size model. In the Bernoulli model put $w(\theta)=p^{|\theta|}(1-p)^{n-|\theta|}$. Given host $\pi$, let $M_\pi(\theta)$ be the multiplicity of a realized pattern. Set
$$
 L(\pi)=\sum_{\theta\ {\rm realized}} w(\theta)
       =\mathbb E(1/M\mid\pi).
$$
This is the normalized number of distinct patterns in the layer, or the weighted count $W_n(p)$ in *Random Host*. At $p=1/2$ in the Bernoulli model, all realized patterns, regardless of length, have the same weight.

**Theorem B (which random pattern?).** For $k/n\to p\in(0,1)$, or a Bernoulli-$p$ mask with $p$ fixed in that interval, set
$$
 x_d=p(1-p)^{d-1},\qquad \Lambda=4(1-p)/p,\qquad
 \Lambda_*=\sum_{d=2}^{\infty} 2(d-1)\frac{x_d}{1-x_d}.
$$
The laws of multiplicity converge in each norm $\|\cdot\|_{[r]}$ as follows.

1. Choose a uniform host and then a mask as in Theorem A: the limit is $\mathcal Q_\Lambda$.
2. Choose a pair $(\pi,\theta)$ among all hosts and their distinct realized patterns with mass proportional to $w(\theta)$: the limit is $\mathcal Q_{\Lambda/2}$. In fact the error relative to $\mathcal Q_{\lambda/2}$ has the rate in (1).
3. Choose a uniform host, then choose a distinct realized pattern with probabilities proportional to $w(\theta)$ **within that host**: the limit is $\mathcal Q_{\Lambda_*}$.

Here $\Lambda/2<\Lambda_*<\Lambda$. In particular the third law, not the second, describes a uniform distinct pattern in a uniform host when $p=1/2$ in the Bernoulli model. No $1/n$ rate is asserted for this third law.

There is also a conditional statement. Let $\mu_\pi$ be the conditional law of $M$ for the sampled mask given the host. Let $Z_d$ be independent Poisson variables of means $2(d-1)$ for $d\ge2$. Given all the $Z_d$, independently retain each of the $Z_d$ objects with probability $2x_d$, and let $J$ count retentions. In distribution as **random measures** in each norm $\|\cdot\|_{[r]}$,
$$
 \mu_\pi\ \Longrightarrow\ \mathcal L(2^J\mid (Z_d)_{d\ge2}).       \tag{3}
$$
For the third sampling rule, replace $2x_d$ by $x_d/(1-x_d)$ in (3). These statements hold jointly for any finite list of such conditional laws using the same counts $Z_d$. In particular $L(\pi)$ converges to
$$
 W(p)=\prod_{d=2}^\infty(1-x_d)^{Z_d}
$$
with convergence of moments of **every real order**, including negative orders.

## 2. A bound on tuples of order-preserving maps

As in *Random Host*, take independent uniform total orders on $n$ labels and fix a set $X$ of $k$ labels. Their positions in the first order form a uniform mask independent of the permutation read in the two orders. Each occurrence corresponds to exactly one injection from $X$ to the labels increasing in both orders, by positional matching. The identity is included. Throughout this section $k\ge\alpha n$.

Take an ordered $h$-tuple of such injections ($h\ge1$ fixed), allowing repetitions. Draw their directed arrows with colors $1,\ldots,h$. Remove the $f$ points fixed by every map and the unused labels outside $X$. A removed fixed point has no other incoming arrows by injectivity in each color. Let $a=k-f$ be the remaining domain size, $t$ the number of outside points used, $u=a+t$, and $c$ the number of connected components of the remaining graph, ignoring color and direction for connectivity. Each component contains a domain vertex. Each also contains an outside vertex: otherwise each color on that component would be an increasing bijection of a finite order to itself, hence the identity. In particular $a,t\ge c$.

Call a tuple **separated** if its components are pairs (one domain and one outside point) and in each of the two orders distinct components lie in distinct gaps of the common fixed points. Exterior gaps count too. The all-identity tuple is separated. Any subtuple of a separated tuple is separated, since restricting colors can only drop pairs and restore fixed points.

**Lemma 1.** The expected number of nonseparated successful $h$-tuples is $O_{\alpha,h}(n^{-1})$.

**Proof.** A type is an unlabeled colored directed graph of the indicated kind, remembering the domain, the outside set, the colors and all arrows, including loops, on the $u$ remaining vertices. We need only types that admit an increasing order. Write $B=2^{h+1}$. A word of length $u$ recording for each ordered slot membership in the domain and in the $h$ images determines all arrows: in color $i$ the $j$th domain slot maps to the $j$th slot of image $i$. This remains true after removing common fixed points. Thus at most $B^u$ types need be considered.

For one type let $g$ be its automorphism group order. Its possible labelings number
$$
 (k)_{\underline a}(n-k)_{\underline t}/g ,
$$
where a falling factorial counts ordered choices without replacement. Also
$$
 g\ \le\ c!\prod_{C}|C|\ \le\ c!2^u .                       \tag{4}
$$
Indeed after choosing a permutation of components and the image of one specified vertex per component, the images of all its neighbors are forced. For each color the outgoing arrow, when present, is unique, and so is the incoming arrow. Connectedness propagates this along undirected paths.

Fix a labeling. In one coordinate order the number of active vertex arrangements is at most $B^u g$, since the word above determines the ordered graph and all isomorphisms to it differ by an automorphism. No arrow crosses a common fixed point, by comparison with it in that color. For a fixed active arrangement at most $c+1$ slots can contain the $f$ ordered fixed points: a legal cut passes through no component. More explicitly, order components by first appearance. A legal cut after $j$ complete components must come after exactly the first $j$ components in that order and thus has a unique possible location. Interlacing can only forbid slots. Reinstating the fixed points therefore costs at most $f!\binom{f+c}{c}$ choices. Restricting to the $k+t$ relevant labels, the probability of success in one order is at most
$$
 B^u g \frac{f!\binom{f+c}{c}}{(k+t)!}
   =\frac{B^u g}{c!(k+t)_{\underline{u-c}}}.                 \tag{5}
$$
If $c\ge1$ and two components use the same fixed-point gap, some internal slot among these $c+1$ slots has zero fixed points. At most $(c-1)\binom{f+c-1}{c-1}$ of the weak compositions have this property by a union bound. Thus for this extra condition we may multiply (5) by $c(c-1)/(f+c)$, including when the active order interlaces components.

Square (5) for the independent orders, multiply by the labeling count and sum over types. Using (4) and $(k+t)_{\underline{u-c}}\ge (\alpha n/e)^{u-c}$, the expected count for given $a,t,c$ is bounded by
$$
 \frac{C^u}{c!}n^{2c-u},\qquad C=2 B^3(e/\alpha)^2.            \tag{6}
$$
The factorial inequality follows because the geometric mean of the largest $j$ factors of $m!$ is at least $(m!)^{1/m}\ge m/e$. For $b=u-2c\ge1$, there are at most $b+1$ choices for $a,t$. The total bound is at most
$$
 \sum_{c\ge1}\frac{C^{2c}}{c!}\sum_{b\ge1}(b+1)(C/n)^b
   =O_{\alpha,h}(n^{-1}).
$$
For $b=0$, $a=t=c$ and every component is a pair. Failure of separation multiplies (6) by at most $2c(c-1)/k$ using the slot bound in either order; this too sums to $O_{\alpha,h}(n^{-1})$. This proves the lemma. $\square$

Call the sample **clean** when every single successful map and every ordered pair of successful maps is separated as a tuple. For each fixed $s\ge0$,
$$
 \mathbb E[M^s\,\mathbf1_{\rm not\ clean}]=O_{\alpha,s}(1/n).   \tag{7}
$$
Indeed a bad single can be repeated to give a bad pair. On a nonclean sample, append any ordered list of $\lceil s\rceil$ successful maps to a witnessing bad pair. All these tuples are nonseparated by heredity, so Lemma 1 applies. This use of tuples, not just the probability of a bad sample, controls the exceptional multiplicities.

## 3. Counting separated maps and inverting

A single replacement moves just one selected point to an omitted point, fixing all others and preserving the pattern. Let $J$ count such maps. On a clean sample, any two of these moves are disjoint and their components are separated by common fixed points in both orders. Any subset of the moves may be applied simultaneously: each move respects the order relative to all unmoved points, and the endpoint intervals of distinct moves are disjoint in both orders. The resulting map is separated. To see the latter assertion, in either order the selected starting points of two moves are never adjacent among the selected points, by pairwise separation. Between consecutive chosen starts there is thus a selected point that stays fixed. Since no move crosses a fixed point, this also separates the endpoint pairs. Conversely each separated map decomposes into single replacements by undoing all but one arrow. Consequently on a clean sample
$$
 M=2^J,\qquad H_s=\binom Js,
$$
where $H_s$ counts separated single-color maps moving exactly $s$ domain points, $H_0=1$. On **every** sample $\sum_s H_s\le M$ and $H_s>0$ implies $M\ge2^s$, since the $2^s$ submaps of that separated map are all valid after restoring unused points to fixed points.

Put $m=n-k$, $\lambda=4m/k$. For $s\le m$ and $2s\le k+1$,
$$
 \mathbb E H_s=
 \frac{(k)_{\underline s}(m)_{\underline s}}{s!}
 \left(\frac{2^s(k-s)!\binom{k-s+1}{s}s!}{(k+s)!}\right)^2 .
                                                               \tag{8}
$$
There are the indicated number of labeled matchings. In one order, arrange the fixed points, select distinct gaps for the pairs, assign pairs to them and orient each one. The expression is zero for infeasible $s$. The case $m=0$ is deterministic, so suppose $m>0$. Divide (8) by $\lambda^s/s!$ to obtain
$$
 R_s=
 \frac{(m)_{\underline s}}{m^s}
 \frac{(k)_{\underline s}}{k^s}
 \left(\frac{k^s}{(k+s)_{\underline s}}\right)^2
 \left(\frac{(k-s+1)_{\underline s}}{(k)_{\underline s}}\right)^2
$$
on the feasible range, with $R_s=0$ otherwise. All factors are in $[0,1]$ and
$$
 0\le 1-R_s\le \frac{6s^2}{k}+\frac{s(s-1)}{2m}.               \tag{9}
$$
In fact sum the individual deficits in the product. The first two contribute at most $s(s-1)/(2m)+s(s-1)/(2k)$, the third at most $s(s+1)/k$ and the fourth at most $4s(s-1)/k$, using $k-s+1\ge k/2$. Outside the range the right side is at least one.

For a power series put $|F|_w=\sum_j |[z^j]F|w^j$ for fixed $w\ge1$, so $|(z-1)^s|_w=(1+w)^s$. By (9), with $b=\lambda(1+w)$,
$$
 \left|\sum_s\mathbb E H_s(z-1)^s-e^{\lambda(z-1)}\right|_w
 \le e^b\left(\frac{6(b+b^2)}k+\frac{b^2}{2m}\right)
 =O_{\alpha,w}(1/n).                                          \tag{10}
$$
This remains uniform for $m$ small since $b^2/m=O_w(m/k^2)$. On a clean sample the polynomial $\sum_s H_s(z-1)^s$ equals $z^J$. On the complement its norm is bounded by
$$
 \sum_s H_s(1+w)^s\le M^{1+\log_2(1+w)} .
$$
By (7), (10) therefore holds with the polynomial expectation replaced by $\mathbb E[\mathbf1_{\rm clean}z^J]$. Push its coefficients by $j\mapsto 2^j$ and take $w=2^r$. The clean part of the multiplicity law is now within the required weighted error of $\mathcal Q_\lambda$. Add back its complement using (7). This proves (1) for fixed size and gives (2) by testing against $M^s$, taking $r=\max(0,s)$.

For Bernoulli sampling put $K=|X|\sim{\rm Bin}(n,p)$. Choose a sufficiently small $\alpha\in(0,p)$ depending on $p,r$. On $K<\alpha n$ we must account for the weights, not just the binomial tail. With $h(x)=-x\log x-(1-x)\log(1-x)$ and $h(0)=0$,
$$
 \mathbb E[M^r\mathbf1_{K<\alpha n}]
 \le \sum_{k<\alpha n}\binom nk^{r+1}p^k(1-p)^{n-k}
 \le (n+1)\exp\!\left(n\sup_{0\le x\le\alpha}
 ((r+1)h(x)+x\log p+(1-x)\log(1-p))\right).
$$
The supremum is negative for small enough $\alpha$, by continuity at zero; the binomial bound follows by taking parameter $x=k/n$ in the binomial theorem. On $[\alpha,1]$ the map $x\mapsto\mathcal Q_{4(1-x)/x}$ has two bounded derivatives in the norm of (1): before pushing forward, differentiate $\exp(4(1-x)(z-1)/x)$ in the $|\cdot|_{2^r}$ norm, whose product inequality follows by convolution. Taylor expansion about $p$, the variance $p(1-p)/n$ and the exponentially small discarded tail give (1) in the Bernoulli case. We do not average the Poisson approximation down to arbitrarily small layers.

## 4. Three laws and conditional convergence

The second sampling rule reweights the *unconditional* mask law by $1/M$, with normalizer $\mathbb E(1/M)$. Indeed each realized pattern has $M$ masks of the same weight. The reciprocal weighting transforms $\mathcal Q_{\lambda}$ into $\mathcal Q_{\lambda/2}$, with normalizer $e^{-\lambda/2}$. This is bounded away from zero in the respective ranges of (1), and multiplication by the reciprocal cannot increase the weighted norm. Thus (1) implies the claim with rate for rule 2. Rule 1 follows from (1) and continuity of the Poisson law in these norms.

For rule 3 we must work **conditionally**, as one cannot replace a random normalizing factor by its mean. We detail the argument for (3). An unordered pair of host points at position and value offsets $h,v\ge1$ has support consisting of its endpoints and every point strictly between them in either coordinate. A single replacement is possible precisely if exactly one of the endpoints and no other support point is selected. We use the following facts proved in §§4–5 of *Random Host*:

* For each fixed cutoff $R$, the counts at individual offsets $h,v\le R$ converge jointly to independent Poisson variables of mean 2. With probability tending to one the corresponding supports are disjoint and have sizes $h+v$.
* The unconditional probability of any single replacement with $\max(h,v)>R$ is at most $4\sum_{j>R}(2j-1)(1-p/2)^j$ for all sufficiently large $n$. Indeed each offset has expected count at most 2 and the supports have size at least $1+\max(h,v)$.

For retained offsets define $J_R$ to count allowable single replacements. In the fixed-size case the clean event fails with probability $O(1/n)$ by (7); in the Bernoulli case apply that estimate above $pn/2$ and the binomial tail below. Thus the expected unweighted norm distance between $\mu_\pi$ and the conditional law of $2^{J_R}$ is bounded by twice the sum of the clean failure probability and the discarded-pair bound, by using the same mask. This vanishes as first $n$ and then $R$ tend to infinity.

At fixed $R$ on the disjoint-support event, each support contributes an independent Bernoulli variable of probability $2x_{h+v}$ for independent bits. For fixed size the corresponding conditional law has vanishing unweighted discrepancy in probability from this product model. Indeed the number of sites inspected is tight, and any specified membership vector with $j$ ones among $u$ bounded sites has probability $(k)_{\underline j}(n-k)_{\underline{u-j}}/(n)_{\underline u}$, tending uniformly for bounded $u$ to $p^j(1-p)^{u-j}$. The finite-offset conditional laws therefore converge in distribution to the laws given the limiting Poisson counts, since those count vectors are integer valued and tight. Grouping offsets with $h+v=d$ as $R$ increases yields independent means $2(d-1)$; missed retentions have vanishing expectation since $\sum_d 2(d-1)\,2x_d=\Lambda<\infty$. This proves (3) in unweighted norm by truncation, for example by testing bounded Lipschitz functions of the measures. All these truncations work jointly for finite lists, using the same host counts.

For any $r\ge0$, remove multiplicities $b>A$ from the measures. The expected removed norm is at most $\mathbb E M^{r+1}/A$, uniformly small by (2), and the same argument holds for the limiting measure since the unconditional retained count is Poisson of finite mean. On the remaining finite coordinates all norms are equivalent. This proves (3) in the weighted norms as well.

For rule 3 the conditional multiplicity measure is
$$
 T(\mu)_b=\frac{\mu_b/b}{\sum_{j\ge1}\mu_j/j},\qquad \mu=\mu_\pi .
$$
This transformation is continuous in each weighted norm on probability measures, since the denominator is positive there. Apply it to (3). Given the counts $Z_d$, reweighting by $2^{-J}$ multiplies the retention odds by $1/2$, transforming $2x_d$ to $x_d/(1-x_d)$. Formally the conditional normalizer is $\prod_d(1-x_d)^{Z_d}$, a positive product almost surely because $x_d\le1/4$ and $\sum_d\mathbb E Z_d\,x_d<\infty$; independence on finite prefixes and bounded convergence prove the formula for the infinite product. Thinning the independent Poisson counts at these new probabilities yields the stated unconditional parameter $\Lambda_*$. It lies strictly between $\Lambda/2$ and $\Lambda$ by the termwise inequalities $x_d<x_d/(1-x_d)<2x_d$. For convergence of unconditional laws in weighted norm, each individual mass converges in expectation by boundedness. The tails remain uniformly integrable: for every $s\ge0$, weighting any distribution by the decreasing function $1/b$ cannot increase the expectation of the increasing function $b^s$, as follows by subtracting the two products with independent copies. Use $s=r+1$ and (2).

Finally $L(\pi)=\sum_b\mu_{\pi,b}/b$ has limit $W(p)$ by (3). For $s>0$, Jensen's inequality gives
$$
 L(\pi)^{-s}\le \mathbb E(M^s\mid \pi).
$$
Using (2) with a strictly higher exponent proves uniform integrability and convergence of negative moments. Nonnegative moments are immediate since $L(\pi)\le1$. This proves Theorem B.

## Scope, dependencies and reproduction

Theorem A is self-contained. Theorem B uses only the local pair count and support facts of *Random Host* (theorem source SHA-256 2046d5ed0adde77beaa5331febaef2c14b0ef00eb2fcce70faf55bdc4bf00bbf). The $s=-1$ case in (2) recovers the companion's expected density, not a second independent discovery. A fixed-length pattern chosen in advance, consecutive patterns, a maximizing host and a greedy insertion trajectory are different problems. The weak convergence in (3) concerns the distribution over uniform hosts of conditional laws; it does not say that each host has the same limiting law.

See [Fokuoh's 2018 thesis](https://dc.etsu.edu/etd/3461/) on repetitions, [Blackburn, Homberger and Winkler](https://arxiv.org/abs/1706.01557) on short distances, and [Borrás-Serrano, Byrne, Godbole and Veimau v1 §4](https://arxiv.org/pdf/2601.13194v1#page=20) for context on distinct patterns. The latter paper was [withdrawn](https://arxiv.org/abs/2601.13194), with a correction announced; its bound is not used. Searches on 2026-12-12 for random subpermutations, distinct classical patterns, repeated patterns, multiplicities and these authors did not identify the weighted comparison or the three sampling laws above. No priority claim is made.

The companion diagnostic verify.py checks finite counts and inversion independently of any asymptotic approximation. Run python3 -I -B verify.py and compare replay.txt. The theorem does not rely on extrapolation from these checks.
