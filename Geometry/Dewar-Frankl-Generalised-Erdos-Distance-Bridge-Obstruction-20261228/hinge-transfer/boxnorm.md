# A weighted comparison bound in the arithmetic box

**Conditional on the indicated sieve and multiplier inputs · 27 December 2026**

We prove a spectral form of the comparison estimate in [Price v1, §§26–27](https://hexagonmath.org/pdf/2612.03581v1). The bound holds for arbitrary weights on paired points, including weights concentrated on very few pairs.

## Statement and inputs

Take the hypotheses and three imports in [Counting hinge records in a first arithmetic box](terminal-hinges.md). In particular $P$ is an $n$-point set in a box of parameter $T$, of degree at most $(\log T)^3$, with $T$ sufficiently large and $T^{112}\le\sqrt{\log(2n)}$. Fix the one-sided test on $T^{100}<\log p\le\theta\log(2n)$, its parameter $\omega$, and the family $U$ of nonzero passing segments colored by length and an extra label as in §§27.1–27.2. On $P^2$ define

$$
 A_{(x,x'),(y,y')}=
 \mathbf 1\{(x,y),(x',y')\in U\text{ with identical colors}\}.
$$

For the following estimate it suffices that $U$ consist of passing segments, that all ratios $(y'-x')/(y-x)$ in these comparisons belong to a single list $\Lambda$ of rotations with $|\Lambda|\le e^{T^{108}}$, and that the following two passing bounds hold. For $B,C\subseteq P$ of cardinalities $b,c$, the number of passing pairs in $B\times C$ is at most each of

$$
 C_1\omega n^{1/10}(bc)^{19/20},\qquad
 C_1\omega T^6\left(bc+n e^{-T^{112}/2}\sqrt{bc}\right).
 \tag{1}
$$

These are Price (26.6) and (26.5), with the tests through $\log p=T^{112}$ dropped in the second estimate. Corollary 26.2 bounds the change of product by $O((T^{112}/T^{100})^{1/2})$. No ordinary distance bound, minimum density of $U$, or symmetry of the colors is required for the norm calculation.

**Claim.** With counting measure on $P^2$,

$$
 \|A\|_{2\to2}\ll n\omega T^{116}. \tag{2}
$$

We use $D=T^{108}$ and $V=T^{110}$ below. Using $V=T^{111}$ instead gives $117$ in (2). The proof keeps the dependence on $V$ explicit.

## 1. A weighted incidence bound for rich motions

For each direct motion $g(x)=ux+t$ with $u\in\Lambda$, set

$$
 S_g=\{(x,gx):x,gx\in P\},\qquad k_g=|S_g|,
 \qquad K=ne^{-V}.
$$

Only motions with $S_g\ne\varnothing$ are considered. For a fixed $u$ these sets partition $P^2$ as $t$ varies. Let $\mathcal G$ consist of the motions with $k_g\ge K$. We have $K\ge2$, $e^D\le n$, and $1\le D\le V$ for the stated parameters. We prove

$$
 \sum_{g\in\mathcal G}\left(\sum_{z\in S_g}|f(z)|\right)^2
 \ll n(1+V)\|f\|_2^2 \qquad (f:P^2\to\mathbb C).
 \tag{3}
$$

For $E\subseteq P^2$ of cardinality $s\ge1$, put $\ell_g(E)=|S_g\cap E|$. The two incidence inputs are

$$
 |\mathcal G|\ll n^3/K^2=ne^{2V},\qquad
 \#\{g\in\mathcal G:\ell_g(E)\ge t\}
 \ll s^{3/2}/t^2+ns/t^3+s/t \quad(t\ge t_0),
 \tag{4}
$$

where $t_0$ is an absolute constant. These are the [Guth–Katz motion count](https://arxiv.org/abs/1011.4105) and the rich-point consequence of [Rudnev, Theorem 2](https://arxiv.org/pdf/1902.05791) as in Price §2.1. For the latter use the $s$ Elekes–Sharir lines indexed by $E$ in the [projective correspondence](../beyond-bridgeless/operator.pdf), §2. Each motion with two matches is a distinct incidence point. Translations are included by changing to a generic affine chart, and the plane cap is $O(n)$.

We first show

$$
 \sum_{g\in\mathcal G}\ell_g(E)^2
 \ll ns+s^{3/2}\big(1+V+\log(n/\sqrt s)\big). \tag{5}
$$

The part with $\ell_g<t_0$ is at most $t_0|\Lambda|s\ll ns$ by the translation partitions. The part with $\ell_g<\sqrt s\,e^{-V}$ costs $O(ns)$ by the first bound of (4). On the rest sum dyadic ranges from $\max(t_0,\sqrt s\,e^{-V})$ up to $n$. At level $t\le\ell_g<2t$, (4) costs $O(s^{3/2}+ns/t+st)$. The last two terms sum to $O(ns)$ by geometric summation, and the number of levels is $O(1+V+\log(n/\sqrt s))$. This proves (5).

To pass to weights, sort $|f|$ by decreasing rank in blocks $E_j$ of ranks $[2^j,2^{j+1})$, starting at rank one and truncating the last block. Put $s_j=2^j$, $v_j=\sqrt{s_j}\max_{E_j}|f|$. Charging each maximum after the first to the preceding block gives $\sum_j v_j^2\le3\|f\|_2^2$. For upper bounds pad the last block to $s_j$ pairs. Define

$$
 x_j=\sqrt{s_j}/n,\qquad
 b_j^2=1+x_j\big(1+V+\log(1/x_j)\big).
$$

By Cauchy–Schwarz and (5), the contribution from blocks $j,k$ to the left side of (3) is $O(nv_jv_k b_j b_k)$. We need this bound only for $|j-k|\le 4D$. In that band,

$$
 \sum_{|j-k|\le 4D}v_jv_k b_jb_k
 \le \sum_j v_j^2 \sum_{k:\,|k-j|\le4D} b_k^2
 \ll (1+D+V)\sum_j v_j^2.
$$

The first inequality sums $2v_jv_k b_jb_k\le v_j^2 b_k^2+v_k^2 b_j^2$. The second uses $\sum_k x_k(1+\log(1/x_k))\ll1$, since $x_k$ decreases geometrically when read backwards from its largest value in $(1/\sqrt 2,1]$. This is why the full $\log n$ count of rank blocks does not enter (3).

For $k>j+4D$ use $\ell_g(E_k)\le n$ and $\sum_g\ell_g(E_j)\le |\Lambda|s_j$. The two blocks then cost at most $n v_jv_k e^D 2^{-(k-j)/2}$. The geometric sum over gaps $k-j>4D$ of $e^D 2^{-(k-j)/2}$ is absolutely bounded, since $2\log 2>1$. The same holds with the indices reversed. Summing by $2v_jv_k\le v_j^2+v_k^2$ proves (3).

## 2. The sieve for arbitrary weights

By nonnegativity it suffices to control $f^t A h$ for nonnegative $f,h$. For each $g$ write $f_g,h_g$ for their restrictions to $S_g$. At levels $t,r\ge0$ put

$$
 b_g(t)=\#\{z\in S_g:f(z)>t\},\qquad
 c_g(r)=\#\{z\in S_g:h(z)>r\}.
$$

Every comparison determines a unique direct motion, and the two corresponding matches lie in $S_g$. Projecting these sets of matches to their source points is injective for fixed $g$. The source segment must pass. Thus by integrating the two level indicators, $f^tAh$ is at most the sum over $g$ of the integrals of the passing counts for the two projected level sets, bounded by (1) with $b=b_g(t),c=c_g(r)$.

For a level count $b(t)=\#\{i:F_i>t\}$ of a nonnegative finite vector and any $M>0$,

$$
 \int_{b(t)\le M} b(t)^{19/20}\,dt
 \le \int_0^\infty \min\{M,\|F\|_2^2/t^2\}^{19/20}\,dt
 \ll M^{9/20}\|F\|_2 .
$$

Split the integral at $\|F\|_2/\sqrt M$, with the zero vector immediate. On levels with $b<K$ or $c<K$, use the first bound of (1) and this inequality with $M=K$ on one side and $M=n$ on the other. The cost per motion is

$$
 \ll \omega n^{1/10}K^{9/20} n^{9/20}\|f_g\|_2\|h_g\|_2
 =\omega n e^{-9V/20}\|f_g\|_2\|h_g\|_2 .
$$

For each $u$ the translation partitions and Cauchy–Schwarz give $\sum_t\|f_{u,t}\|_2\|h_{u,t}\|_2\le\|f\|_2\|h\|_2$, where $t$ now denotes translation. The total cost of these levels is $O(\omega n e^{D-9V/20}\|f\|_2\|h\|_2)$.

On the remaining levels $b,c\ge K$, so $g\in\mathcal G$. The error in the second bound of (1) divided by $bc$ inside the parentheses is at most $e^{V-T^{112}/2}\le1$. Integrating the resulting bound $O(\omega T^6 bc)$, and extending these nonnegative integrals to all levels, gives at most a constant times

$$
 \omega T^6\sum_{g\in\mathcal G}\left(\sum_{z\in S_g} f(z)\right)
                           \left(\sum_{z\in S_g} h(z)\right)
 \ll \omega T^6 n(1+V)\|f\|_2\|h\|_2
$$

by Cauchy–Schwarz and (3). This proves (2). The same proof works for any subfamily of the passing segments with the common multiplier list, and entrywise domination preserves the bound for matrices of smaller absolute values. No extra factor in $L$ is lost when the two weights are unequal.
