# A common-image pencil at the terminal pin

A large family of direct isometries with dense images in a small union contains many maps agreeing at a point. When the original sites used in the images lie on a short list of concentric circles, the agreement point has to be the center of those circles in the range below. This gives a terminal estimate without a general weighted point–circle bound.

## 1. A finite inequality

Let $P$ be $m$ distinct planar points. Let $R$ be the largest number of ordered pairs in $P$ realizing a fixed nonzero displacement, or zero for $m=1$. Take $f\ge1$ distinct orientation-preserving Euclidean isometries $g_i$ and sets $D_i\subseteq g_i(P)$ with total mass $M>0$ and union size $V$. A pencil is a class of maps with $g_i(v)=w$ for one specified pair of points $v,w$. Write $B$ for the maximum pencil size; neither point is required to be a site. Then
$$
 \frac{M^4}{fm V^2}\le 2f^2mB+f^3\sqrt{mR}.
 \tag{1}
$$

This is the conjugation count of [1809 §8, unmarked incidences](https://github.com/blakestone-x/math/blob/b67f8e775f611e5686ab1f57890fa9df47b75574/Erdos-132-convex-lattice/rare-distance-beyond-square-root-manuscript-1809/beyond-square-root.tex) used in the opposite direction. Here are details. For $y\in P$ and a frame $k$, let $N_{yk}$ count $i$ with $g_i(y)\in D_i\cap D_k$. Then
$$
 \sum_{y,k}N_{yk}=\sum_{i,k}|D_i\cap D_k|\ge M^2/V,\qquad
 \sum_{y,k}N_{yk}^2\ge M^4/(fm V^2).
$$
In the square count, a contribution for $i,j,k$ requires that $p=g_k^{-1}g_j(y)$ be in $P$ and that $g_k^{-1}g_i g_j^{-1}g_k(p)$ also be in $P$. Here $p$ fixes $y$ for the given indices. The diagonal $i=j$ costs at most $f^2m$. For a nonidentity translation $g_i g_j^{-1}$ each conjugate is also a nonidentity translation, costing at most $R\le\sqrt{mR}$ per $k$.

Otherwise $g_i g_j^{-1}$ is a nonidentity rotation of matrix $A$ about $w$. Its conjugate acts as $p\mapsto Ap+(I-A)v_k$ with $v_k=g_k^{-1}(w)$, since planar rotation matrices commute. Let $F_k\subseteq P$ be the inputs mapped into $P$, and $Z=\sum_k|F_k|$. If $v_k\ne v_l$, outputs on a common input differ by a fixed nonzero displacement since $I-A$ is invertible. The first output determines the input, so $|F_k\cap F_l|\le R$. For $v_k=v_l$ there are at most $B$ choices of $l$ per $k$. Consequently
$$
 Z^2/m\le\sum_{k,l}|F_k\cap F_l|\le B Z+f^2R,\qquad
 Z\le mB+f\sqrt{mR}.
$$
Sum this bound over rotation pairs, using the translation bound for the other off-diagonal pairs and $B\ge1$ for the diagonal. This proves (1).

In particular let $n\to\infty$, $R\le mn^{-\beta}$ for a fixed $\beta>0$, $M\ge fm n^{-o(1)}$ and $V\le mn^{U+o(1)}$ for fixed $U\ge0$. If $4U<\beta$, then some pencil has size
$$
 B\ge f n^{-2U-o(1)}.
 \tag{2}
$$
Indeed the lower side of (1) is at least $f^3m n^{-2U-o(1)}$ and its last upper term is at most $f^3m n^{-\beta/2}$, negligible by the strict gap. No statement about weighted pencil cardinality is being assumed.

## 2. Agreement away from the shell center

Suppose additionally $m=n^{1+o(1)}$, $f=n^{a+o(1)}$ and **each** $|D_i|\ge m n^{-o(1)}$ uniformly. Suppose all preimages $g_i^{-1}(D_i)$ lie on a common list of $k\le n^{1-\tau+o(1)}$ positive-radius circles about some $u$. Let $z_i=g_i(u)$. Assume
$$
 4U<\beta,\qquad \tau>U,\qquad a>3U,\qquad a+2\tau>1+5U.
 \tag{3}
$$
Then (2) holds for a pencil with $v=u$. In particular one value of $z_i$ has at least $f n^{-2U-o(1)}$ occurrences.

**Proof.** Take the pencil in (2). If $v=u$, the assertion is immediate, regardless of $w$. Suppose instead $v\ne u$. The $h\ge f n^{-2U-o(1)}$ maps in that pencil send $u$ to **distinct** $z_i$, since two direct isometries agreeing at two distinct points coincide. These $z_i$ lie on the circle about $w$ of positive radius $|u-v|$.

Fix one index $i$ in the pencil. The $h$ centers $b_j=g_i^{-1}(z_j)$ are distinct and lie on the circle about $v$ of that same positive radius. For each of these centers take the $k$ listed radii. These $hk$ circles are distinct; two different points lie together on at most two of them, because their perpendicular bisector meets the circle of possible centers in at most two points and the center fixes the radius. By the elementary crossing estimate [1809 (10)](../rare-distance-beyond-square-root-manuscript-1809/beyond-square-root.pdf#page=9), their incidence count with $P$ is
$$
 O((mhk)^{2/3}+m+hk).
$$
For every $j$ each point of $D_i\cap D_j$ pulls back by $g_i^{-1}$ to such an incidence, with the corresponding center $b_j$. This is injective over all $j$ for the fixed $i$, including $j=i$.

Sum over the $h$ choices of $i$. The ordered overlap within the pencil is at least $h^2m n^{-U-o(1)}$ by Cauchy–Schwarz on the union, since each set is large. The three relative upper powers, multiplying the first by three, are at most
$$
 1+5U-a-2\tau,\qquad 3U-a,\qquad U-\tau ,
$$
using $h\ge n^{a-2U-o(1)}$. All are negative by (3), ruling out $v\ne u$. This proves the assertion.

## 3. Terminal dominance of common centers

**Theorem.** Under the size, union, displacement, shell and individual density assumptions of §§1–2, suppose
$$
 4U<\beta,\qquad \tau>U,\qquad a>4U,\qquad a+2\tau>1+6U.
 \tag{4}
$$
Then for some $\xi>0$,
$$
 \sum_{i,j:z_i\ne z_j}|D_i\cap D_j|
 \le f^2m n^{-U-\xi}
 \tag{5}
$$
eventually. In particular equal-center pairs supply at least $f^2m n^{-U-o(1)}$ overlap. No common multiplicity bin or polynomial upper bound on the number of distinct distances is needed.

**Proof.** Choose $d>0$ so small that $a>4U+2d$ and $a+2\tau>1+6U+2d$. Write $N_z$ for the number of frames with normalized center $z$, and put
$$
 c=a-3U-2d .
$$
Call a center small if $N_z<n^c$. Fewer than $f n^{-U-d}$ frames are at small centers eventually. Indeed otherwise restrict to them along a subsequence and take a limit of their count exponent $a'\ge a-U-d$. All individual densities persist, the union does not increase and (3) holds with $a'$ in place of $a$. Thus by §2 some center among them has at least $n^{a'-2U-o(1)}\ge n^{a-3U-d-o(1)}$ frames, a contradiction. This application explains the extra slack in (4).

Pairs with a small first center contribute at most $f^2m n^{-U-d}$. For a remaining ordered pair of distinct centers $z,z'$, the $N_z$ points $g_i^{-1}(z')$ for $z_i=z$ are distinct: their inverse maps already agree at $z$. The points lie on a positive-radius circle about $u$, of radius $|z-z'|$. The same crossing argument now bounds the overlap for this center pair by
$$
 O\big(N_{z'}[(m N_z k)^{2/3}+m+N_z k]\big).
$$
Here a common image gives an incidence by pulling back through $g_i$ as before, and the factor $N_{z'}$ permits all second indices $j$ at $z'$.

Use $N_z\ge n^c$ and sum with $\sum_{z,z'} N_z N_{z'}=f^2$. Relative to $f^2m n^{-U}$ the three upper powers, multiplying the first by three, are
$$
 1+3U-c-2\tau,\qquad U-c,\qquad U-\tau.
$$
Each is strictly negative by the choices of $d,c$. This proves (5) with a fixed positive power saving. The final conclusion follows by Cauchy–Schwarz on the whole union.

**Scope.** If one starts with only average density $n^{-o(1)}$, discard sets of size below half the average. At least half the mass remains on $f n^{-o(1)}$ or more indices. The theorem applies to this subfamily with the same exponents, not necessarily to the discarded sets. In a pinning argument where $a\ge\Lambda+2U$, $\tau\ge T>0$ and $U$ can be chosen sufficiently small, (4) follows from $\Lambda>0$, $\beta>0$ and $\Lambda+2T>1$. This replaces a terminal estimate only; earlier pins must still be justified independently. No rare-distance exponent, priority, external review or formal proof claim is made here.

**Reproduction.** Run `python3 -B verify.py` with assertions enabled and compare with [replay.txt](replay.txt). The exact finite checks cover arbitrary subimages in (1), both pencil alternatives, circle multiplicities, unequal center classes and the power calculations. The general argument is analytic.
