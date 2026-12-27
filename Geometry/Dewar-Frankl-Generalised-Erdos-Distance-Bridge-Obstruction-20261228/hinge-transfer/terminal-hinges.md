# Counting hinge records in a first arithmetic box

**Proposed conditional argument · 27 December 2026**

This note uses the intermediate sieve and multiplier estimates of Liam Price, [*A proof of the planar Erdős distinct distances conjecture*, v1](https://hexagonmath.org/pdf/2612.03581v1), §§26–27. It does not use his asserted ordinary-distance conclusion or his iteration in §§28–32. The proof below concerns pairs of arms sharing a center. An ordinary lower bound on the number of lengths would not give this conclusion on its own.

## Statement

Write $L=\log(2n)$ and let $H$ count the ordered arm-length pairs realized by injective three-vertex hinges of $P$. Assume $P$ lies in a box of parameter $T$ in the sense of Price's Definition 1.2, with degree $d\le(\log T)^3$, $T$ sufficiently large and $T^{112}\le L^{1/2}$. Thus up to direct similarity the points lie in a conjugation-stable number field $K$. There are a fractional ideal $\mathfrak a$, positive embedding radii $R_\sigma$ equal on conjugate embeddings, and integers $1\le m_x\le e^T$ with

$$
 m_x x\in\mathfrak a,\quad |\sigma x|\le R_\sigma,\quad
 \prod_\sigma R_\sigma\le n e^T N\mathfrak a,\quad
 \log|\operatorname{disc}K|\le T.
$$

Under the imported intermediate estimates specified below, we obtain

$$
 H\gg\frac{n^2}{L T^{132}}. \tag{1}
$$

In particular a first box on a positive fraction of $n$ points with $T=L^\delta$ suffices to contradict $H=O(n^2/L^{7/4})$ for any sufficiently small fixed $\delta$ with $132\delta<3/4$ and $112\delta<1/2$. The degree restriction also holds if $d=O((\log L)^2)$ and $T=L^\delta$ for fixed $\delta>0$ and large $n$.

## Precise imports

Set $X=T^{100}$ and take the one-sided avoidance relation of Price §27 with survival parameter $\omega$. Use a fixed choice throughout. The following are the needed properties.

1. We have $\omega\gg T^{50}/\sqrt L$. For any subsets $A,B\subseteq P$ of sizes $a,b$, the number of passing ordered pairs in $A\times B$ is at most

   $$
        C\omega n^{1/10}(ab)^{19/20}. \tag{2}
   $$

   This is (26.6), converted from proportions to cardinalities.

2. The same count is at most

   $$
       C\omega T^6\left(ab+n e^{-T^{112}/2}\sqrt{ab}\right). \tag{3}
   $$

   Indeed drop the tests up to $\log p=T^{112}$. The new survival parameter is at most $C T^6\omega$ by Corollary 26.2 since $(T^{112}/X)^{1/2}=T^6$. Apply (26.5) to this looser test.

3. There is a family $U$ of $\gg\omega n^2$ nonzero passing segments. Each is colored by length and an extra label with at most an absolute constant number of values per length. Across all comparisons within a color the ratios of target to source displacement lie in a common list $\Lambda$ of at most $\exp(T^{108})$ rotations. This uses §§27.1–27.2 and the first sentence of §27.3. The allocation cutoff there is fixed. Although the paper reduces to small ordinary support at the start of Proposition 27.1, the segment count, exclusions and coloring used here precede the pigeonhole step involving that support. We use neither the conclusion (27.2) nor a bound on the number of lengths.

These imports are conditional on the cited preprint's arguments.

## Paired centers and the sieve

For a pair of centers $z=(x,x')\in P^2$, let $D(z)$ count same-color comparisons $(x,y),(x',y')$ from $U$. For any nonempty set $B$ of paired centers, with $|B|=\gamma n^2$, we claim

$$
       \sum_{z\in B} D(z)\ll \omega n^3 T^{116}\gamma^{3/4}. \tag{4}
$$

For a direct motion $g(p)=up+t$ with $u\in\Lambda$, let $k_g$ count its matches $p,gp\in P$ and $\ell_g$ the matches in $B$. For fixed $u$, summing over translations gives $\sum_t k_g=n^2$ and $\sum_t\ell_g=|B|$. Each comparison determines its direct motion uniquely. Its source segment is a passing pair in the product of the $\ell_g$ source points with the $k_g$ source points. We can therefore apply either (2) or (3).

Put $V=T^{110}$. For a single multiplier and translations with $k_g\le m$, (2) bounds the contribution by

$$
 C\omega n^{1/10}\sum_t\ell_g^{19/20} k_g^{19/20}
 \le C\omega n^{1/10}m^{9/10}|B|^{19/20}(n^2)^{1/20}
 = C\omega n^3(m/n)^{9/10}\gamma^{19/20}.
$$

This uses Hölder on $\ell_g^{19/20}k_g^{1/20}$. For $m=n e^{-V}$, summing over $\Lambda$ gives (4) for the small motions. Moreover if $\gamma\le e^{-V}$, taking $m=n$ proves (4) for all motions, since $e^{T^{108}}\gamma^{1/5}\le 1$ for large $T$.

Assume now $\gamma>e^{-V}$ and $k_g>n e^{-V}$. In each dyadic range $h\le k_g<2h$ with $h\ge n e^{-V}/2$, the number of such motions is $O(n^3/h^2)$ by Guth–Katz. The selected ordered pairs of points give $s=\gamma n^2$ Elekes–Sharir lines with at most $n$ per plane. The point-line incidence estimate for these motion points gives

$$
 \sum_{g\text{ in range}} k_g\ell_g
 \ll h\left(s^{3/4}(n^3/h^2)^{1/2}
       +(ns)^{1/3}(n^3/h^2)^{2/3}+s+n^3/h^2\right)
 \ll n^3\gamma^{3/4}.
$$

Use the projective correspondence with a generic affine chart as in the companion matrix paper. The incidence estimate is stated in [Rudnev, Theorem 2](https://arxiv.org/pdf/1902.05791). For the last bound the four terms are respectively $n^3\gamma^{3/4}$, $O(n^{8/3} e^{V/3}\gamma^{1/3})$, at most $n^3\gamma$, and $O(n^2 e^V)$. Here $V=o(L)$ and $\gamma>e^{-V}$. For the error in (3), the same range gives $\sum_g\sqrt{k_g\ell_g}\le\sum_g k_g\ll n^3/h$, so the error before the factor $C\omega T^6$ is $O(n^3e^{V-T^{112}/2})$, also acceptable. There are $O(V)$ ranges. Multiplying by $C\omega T^6$ proves (4).

## Conclusion

Apply (4) to the $s$ largest entries of $D$. The entry of rank $s$ is $O(\omega n^{3/2}T^{116}s^{-1/4})$, so

$$
             \sum_z D(z)^2\ll \omega^2 n^4 T^{232}.
$$

The number of ordered two-arm drawings in $U$ with a common initial point and different endpoints is at least $|U|^2/n-|U|\gg\omega^2n^3$. Their same-color collision count is at most the last display, allowing coincidences only for the upper bound. Cauchy–Schwarz yields $\gg\omega^2n^2/T^{232}$ different color pairs. Removing the boundedly many labels per length costs only an absolute factor. The lower bound on $\omega$ gives (1).
