# Comparing colored segments at the two ends of the richness range

**Incidence and entropy estimate · 27 December 2026**

Let $P$ be a set of $n\ge 3$ points in the Euclidean plane. Put $L=\log(2n)$. For a direct motion $g$, let $k_g$ be the number of $x\in P$ with $gx\in P$. A comparison of nonzero segments $(x,y),(x',y')$ of the same length determines a unique direct motion with $gx=x'$, $gy=y'$. Its richness means $k_g$ on the full point set.

Let $Z$ be a family of nonzero ordered segments in $P$, closed under reversal. Color each segment by length and an additional label, with at most $T$ labels per length, giving both orientations the same color. Write

$$
 \alpha=|Z|/n^2,\qquad m_r=\#\{(x,y)\in Z:|x-y|=r\},\qquad
 q=n^{-3}\sum_r m_r^2.
$$

In particular $q$ counts comparisons by length alone. Let $H$ count ordered pairs of lengths realized by injective hinges in $P$, and put $h=H/n^2$.

## The estimate

Assume that at each $x$ and radius $r$ there are at most $e^U$ choices of $y$ with $(x,y)\in Z$ and $|x-y|=r$, where $U\ge 1$. Suppose that, apart from at most $\delta n^3$ ordered comparisons, all comparisons of segments in $Z$ having the **same color** satisfy

$$
 k_g\le e^V \quad\text{or}\quad k_g\ge n e^{-V},
 \qquad 1\le V\le \tfrac14\log n.
$$

Then

$$
 \boxed{\displaystyle \alpha^4\ll h\,q\,T
   \left(1+V+\sqrt U+L^{2/3}\delta^{1/3}\right).} \tag{1}
$$

All implied constants here are absolute. The single power of $T$ comes from bounding the entropy of the first length and the entropy rate of the colors separately.

## 1. A radial bound from small doubling

There is a uniform way to achieve the radial cap in the application. Write $\kappa=\max(1,\log(|P-P|/n))$ and $d_x(r)=\#\{y\in P:|x-y|=r\}$. For every $x\in P$,

$$
 \sum_r d_x(r)^2\ll n L\exp(O(\kappa)). \tag{2}
$$

Indeed put $S=2(P-P)$, using additive sumset notation. Both $|P+S|$ and $|S+S|$ are at most $n\exp(O(\kappa))$ by the Plünnecke–Ruzsa inequalities. For each line $\ell$ through zero let $N_\ell$ count nonzero elements of $S$ in $\ell$. For dyadic $k\ge 2$, every direction with $k\le N_\ell<2k$ gives at least $n/(2k+1)$ distinct translates $p+\ell$ with $p\in P$. In fact, the differences within any one such fiber lie in $(P-P)\cap\ell\subseteq S\cap\ell$. Each translate is $k$-rich in $P+S$. Applying the Szemerédi–Trotter rich-line bound to that point set shows that the number of these directions is

$$
 \ll \exp(O(\kappa))(n/k^2+1).
$$

For $k=1$ the same estimate follows from $|S|$. Thus the sum of $N_\ell^2$ over $N_\ell\le\sqrt n$ is $\ll n L\exp(O(\kappa))$. There are $\ll L\exp(O(\kappa))$ directions with $N_\ell>\sqrt n$, each satisfying $N_\ell N_{\ell^\perp}\le |S+S|$ by uniqueness of the sum of perpendicular components. Cauchy–Schwarz for the terms with both counts small now gives

$$
 \sum_\ell N_\ell N_{\ell^\perp}\ll n L\exp(O(\kappa)).
$$

For an equal-radius pair $y,z$ about $x$, the vectors $y-z$ and $y+z-2x$ belong to $S$, are perpendicular and determine $y,z$ given $x$. At most $2n$ pairs have a zero vector. This proves (2).

Discarding segments having $d_x(|x-y|)>e^U$ at either endpoint removes at most $O(n^2 L\exp(O(\kappa)-U))$ ordered segments by (2). This deletion is symmetric. For instance, with $R=L^a$ for fixed $a>0$ and $\kappa=O(L^\rho)$, $0<\rho<a/100$, taking $U=R$ loses $o(n^2 L^{-C})$ for every fixed $C$.

## 2. Restricted incidence bounds

We use the projective Elekes–Sharir lines of [the companion incidence proof](hinges.pdf), §§2–3, indexed by $(x,x')\in P^2$. A meeting of distinct lines is an equal-length comparison, and the number of full-family lines at the corresponding motion point is $k_g$. Translations are included by taking a generic affine chart. At most $O(n)$ lines are concurrent, coplanar or on a regulus. The inputs are [Guth–Katz](https://arxiv.org/abs/1011.4105), [Rudnev, Theorem 2](https://arxiv.org/abs/1902.05791), and the incidence estimate for two nested families in [the operator paper, Lemma 3](../beyond-bridgeless/operator.pdf).

For two line families of sizes $s\le m\le n^2$, the number of ordered meetings of distinct lines with richness in the specified two ranges is

$$
 \ll (1+V)(sm)^{3/4}
  + n\sqrt{sm}\left((s/m)^{1/6}+(m/n^2)^{1/6}\right). \tag{3}
$$

With unrestricted richness, $L$ in place of $1+V$ suffices. Here are details for the change in the first term.

Adjoin the smaller family to the larger, at most doubling $m$. For the nested families let $X$ be the points where a smaller-family line meets a different larger-family line. The operator paper gives $I(X,\mathcal M)\ll m\sqrt s+ns$ for the larger family $\mathcal M$. This handles points having fewer than a sufficiently large constant $t_0$ lines of the smaller family, since each incidence there is used at most $t_0$ times. At points with at least $t_0$ smaller-family lines, the number of points with at least $t\ge t_0$ incidences in a family of size $b=s,m$ is

$$
 \ll b^{3/2}/t^2+nb/t^3+b/t
$$

by the three-dimensional incidence estimate. Thus there are $O(ns)$ points under consideration. On any subset of these points the decreasing rearrangement of the multiplicity at rank $j$ is bounded by a constant times

$$
 A_b(j)+B_b(j)+C_b(j)
 = b^{3/4}j^{-1/2}+(nb/j)^{1/3}+\min(n,b/j).
$$

By the rearrangement inequality sum products in common decreasing order, separately on the low and high ranges. All products except $A_s A_m$ give the second term in (3) by the table in §2 of the companion incidence proof. In particular those sums use $j\le Cns$ and only upper bounds, so restricting points preserves the estimates.

For the low range, cap each $A_b$ at $e^V$ because the entire multiplicity is at most this large. Put $D=(sm)^{3/4}$. The sum of the first products is at most a constant times

$$
 \sum_{j\le Cns}\min(e^{2V},D/j)
 \ll D\big(1+2V+\log(n^2/m)\big).
$$

Here $ns/D\le n/\sqrt m$. On the high range the full family has $O(ne^{2V})$ such points by the Guth–Katz bound $O(n^3/t^2)$ for richness at least $t\ge 2$. Cap each $A_b$ at $n$ to get

$$
 \sum_{j\le Cne^{2V}}\min(n^2,D/j)
 \ll D\big(1+2V+\tfrac34\log(n^4/(sm))\big).
$$

Both sums use $\sum_{j\le J}\min(B,D/j)\ll D(1+\log^+(JB/D))$. The extra logarithms are absorbed in the second term of (3), since for $z=sm/n^4$,

$$
 \frac{D}{n\sqrt{sm}}\log(1/z)=z^{1/4}\log(1/z)
 \ll z^{1/12}\le (m/n^2)^{1/6}.
$$

This proves (3). With no restriction on the richness, summing $D/j$ directly costs $O(LD)$.

## 3. The matrix

On $P^2$ let $A_{(x,x'),(y,y')}$ be one if $(x,y),(x',y')\in Z$ have identical colors, and zero otherwise. It is a symmetric matrix by the reversal hypothesis. Each row sums to at most $ne^U$ by first choosing $y$ and then using the radial cap at $x'$. We prove

$$
 \|A\|_{2\to2}\ll n\left(1+V+\sqrt U+L^{2/3}\delta^{1/3}\right). \tag{4}
$$

Order a real vector $f$ by decreasing absolute value and use blocks of ranks $[2^j,2^{j+1})$, truncating the last one. Put $v_j=2^{j/2}\max_{\text{block }j}|f|$. Then $\sum_j v_j^2\le 3\|f\|_2^2$ by charging every maximum after the first to the preceding block. For $j\le k$ put $s=2^j$, $m=2^k$ and $z=sm/n^4$. The two blocks contribute at most $n v_j v_k$ times a constant times

$$
 (1+V)z^{1/4}
 +\min(Lz^{1/4},\delta z^{-1/2})
 +2^{-(k-j)/6}+(2^k/n^2)^{1/6}. \tag{5}
$$

Indeed the specified ranges use (3). All remaining meetings have both the unrestricted bound and the total entry bound $\delta n^3$. One may pad the truncated blocks for upper bounds. Independently, the row cap gives the bound $n v_j v_k e^U2^{-(k-j)/2}$ for the same contribution.

Reflect the bounds symmetrically for $k<j$. When $|k-j|>4U$ the cap bound gives bounded row sums for the normalized coefficients by geometric summation. In the band $|k-j|\le 4U$ use (5). Its first term has row sums $O(1+V)$ and the third has bounded row sums. The second has row sums $O(L^{2/3}\delta^{1/3})$, by geometric summation at either side of $z=(\delta/L)^{4/3}$, with the zero case immediate. The squared Frobenius norm of the last kernel on this band is at most

$$
 2(4U+1)\sum_{2^k\le n^2}(2^k/n^2)^{1/3}\ll U.
$$

The symmetric row-sum bounds and this Frobenius bound give (4).

## 4. The entropy calculation

Suppose $Z$ is nonempty. Use the stationary random walk on its undirected graph as in [the companion proof](hinges.pdf), §4. Write $M=|Z|$, let $C_i$ be the successive colors, $Y_i$ their lengths, and use natural-log entropy $\mathsf H$. Every directed edge has probability $1/M$ at each step. Thus

$$
 \mathsf H(Y_1)\ge\log(M^2/(n^3 q)).
$$

Since backtracking can add at most one diagonal record per length and every length is the first arm of an injective hinge, $\mathsf H(Y_1,Y_2)\le\log(2H)$. For $b\ge 1$, stationarity, conditioning and the label bound give

$$
 \mathsf H(C_1,\ldots,C_b)
 \le b\log T+\mathsf H(Y_1)
 +(b-1)\left(\log(2H)-\mathsf H(Y_1)\right).
$$

For the reverse inequality the number of ordered pairs of $b$-edge walks with identical color sequences is $\mathbf 1^t A^b\mathbf 1\le n^2\|A\|^b$. If a color sequence of probability $p$ has $r$ realizing walks, the entropy conditional on it is at most $\log r$. Jensen's inequality applied to the average of $\log(r^2/p)$ therefore gives

$$
 2\mathsf H(\text{walk})-\mathsf H(C_1,\ldots,C_b)
 \le\log(n^2\|A\|^b).
$$

The walk entropy is at least $b\log(M/n)$ by convexity of $d\log d$ averaged over vertex degrees $d$, using the stationary weights $d/M$. Combine the bounds, divide by $b$ and take $b\to\infty$ for fixed $P,Z$. We obtain

$$
 2H\ge \frac{M^2}{n^3q}\,\frac{(M/n)^2}{T\|A\|}.
$$

Substituting (4) proves (1).

## 5. Application to marks by ideal orders

For clarity, here are the symmetry and parameter checks relevant to [Price v1](https://hexagonmath.org/pdf/2612.03581v1), §§25.1–25.6. This application is conditional on the arithmetic estimates there. Tests or exclusions involving a choice of representation can be enforced in both orientations by discarding the union of the two exceptional sets. This costs at most twice the stated loss. An order vector, the number of hit ideals, and an allocation of those orders to members of a conjugate pair are unchanged when the displacement is multiplied by $-1$.

After the preliminary exclusions and the radial deletion in §1, mark at each length the segments disagreeing with a reference in their orders above $p>Y$ outside the exceptional rational primes $S_0$. Choose the reference minimizing disagreements. The marked set is closed under reversal. If $b_r$ of $a_r$ segments of length $r$ are marked, then $\sum b_r^2\le\sum a_r b_r$ is at most the total number of incompatible comparisons, $O(n^3 R^{0.09})$ by (25.3) and the low-richness estimate. Hence **every** subfamily of the marks has $q\ll R^{0.09}$.

For a reversal-stable subfamily of the marks with $J_0\le\mu/2+o(W)$, $W=\log L$, and at most $10\eta W$ further hit primes for $e^X<p\le Y$, label by all order allocations off $S_0$ at $R<\log p\le\log Y$. The bound on labels per length is $T\le 2^{\mu/2+o(W)+10\eta W}$ by the uniqueness of the hit above each such prime and the length fixing the conjugate product. At fixed color, if any orders disagree over $p>Y$ off $S_0$, (25.3) forces $k_g\le \exp(2R^{0.09})$. Otherwise the lists and unit count in §25.1 give one common list of at most $\exp(R^{1.1})$ rotations, as in §25.6. For a fixed rotation $\sum_t k_g=n^2$ over its translations. Consequently comparisons from the list with $k_g<ne^{-R^3}$ number at most $n^3\exp(R^{1.1}-R^3)$. This verifies the hypotheses of (1) with $U=R$, $V=R^3$ and $\delta=\exp(R^{1.1}-R^3)$.

In particular when $h=O(L^{-1})$, $R=L^a$, $\eta=a/10^5$, $0<a\le 10^{-5}$, and $\mu\le W+O(1)$, the fraction $\alpha$ of such marks is

$$
 \alpha\ll L^{(-1+(\log 2)/2+10\eta\log 2+3.09a)/4+o(1)}
 =o(L^{-0.16}).
$$

This is a bound on the indicated subfamily of the marks. To use it after a one-sided sieve, the segment tests outside the indicated hit ranges must be accounted for separately.
