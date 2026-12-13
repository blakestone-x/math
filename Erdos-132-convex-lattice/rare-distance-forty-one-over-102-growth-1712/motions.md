# Why repeated owners are allowed in the motion estimate

This restates the counting argument of [1664, frames §2](../rare-distance-thirteen-forty-eighths-growth-1664/frames.md) with a weaker distinctness hypothesis. We give the full transfer because the earlier application had distinct owners and we may have many inverse frames agreeing at zero.

**Lemma.** Let $P$ be an ordered set of $m$ planar sites where every fixed displacement occurs on $O(B)$ ordered pairs of index gap at least $2B+2$, $B\ge1$. Let $h_i$ be $a\le m$ distinct direct plane isometries with $p_i=h_i^{-1}(0)\in P$. Owners $p_i$ may repeat. An inverse class at $w$ is the set of all indices with a given value of $h_i^{-1}w$; suppose each class has size at most $R$. For $A_i\subseteq h_i(P)$ of total size at least $dam$ and union size at most $Em$, $d>0$, one has
$$
1\ll d^{-4}E^2
\left(B/a+\sqrt{B/a}+R^2/a^2+m^{1/6}\sqrt R/a\right).
\tag{M1}
$$

## 1. Inverse-class estimates

Call classes of size above $2\sqrt a$ large. For each $w$ let $W_w$ denote the total membership in large classes there, and $S_w$ the number of ordered distinct pairs together in small classes. Then
$$
\sum_w W_w\le2a,\qquad
\sum_w S_w\le a^2,\qquad
\sum_w S_w^{3/2}\ll a^{5/2}.
\tag{M2}
$$
The first is the class-intersection argument of [pins §2](pins.md). The second counts each ordered pair at most once. In particular there are finitely many points with a nonsingleton class.

For the last bound use the projection argument of [1640, incidences §3](../rare-distance-quarter-power-growth-1640/incidences.md). Identify the plane with $\mathbb C$. The inverse graphs are distinct complex lines $v=\beta_i w+b_i$, $|\beta_i|=1$. No distinct-intercept hypothesis is needed. Rotate the $v$ coordinate by a common phase to avoid slope $-1$, again writing $\beta_i$ for the rotated slopes. In coordinates $s=v+w$, $t=-\mathrm i(v-w)$ the slopes are real, $-\mathrm i(\beta_i-1)/(\beta_i+1)$. Apply one generic real-linear functional $\mathbb C\to\mathbb R$ to both coordinates. It preserves the slopes and can simultaneously separate all distinct parallel intercepts and all distinct pairwise intersection points by avoiding finitely many directions. Incidences persist. Thus the standard rich-line bound gives $O(a^2/u^3+a/u)$ classes of size at least $u\ge2$, including any at the original $w=0$.

At each $w$ let $a_{w,v}$ denote the class sizes. The weighted power mean gives
$$
S_w^{3/2}\le\sqrt a\sum_{v:\,2\le a_{w,v}\le 2\sqrt a}a_{w,v}^{5/2}.
$$
Summed over all points, sizes in a dyadic interval $[u,2u)$ on the right before the factor $\sqrt a$ cost $O(a^2u^{-1/2}+a u^{3/2})$. Summing the geometric series through $2\sqrt a$ proves (M2).

## 2. The count

For $y\in P$ and index $k$, let $N_{yk}$ count indices $i$ for which $h_i y\in A_i\cap A_k$. Cauchy–Schwarz twice gives
$$
\sum_{y,k}N_{yk}=\sum_{i,k}|A_i\cap A_k|\ge d^2 a^2m/E,\qquad
S=\sum_{y,k}N_{yk}^2\ge d^4a^3m/E^2 .
\tag{M3}
$$
For a contribution at $i,j,y,k$ the input $h_k^{-1}h_j y\in P$ is taken into $P$ by $h_k^{-1}h_i h_j^{-1}h_k$. The input is injective in $y$ for fixed $i,j,k$.

**Translations.** Write $h_i(y)=U_i(y-p_i)$ with $U_i$ a rotation matrix. At fixed $U_i=U$ the owners are distinct, since the isometries are. For a subset $V\subseteq P$ let $r_V(u)$ count ordered pairs of displacement $u$. We have $\|r_V\|_2\ll\sqrt B\,|V|$: long-gap pairs have multiplicity $O(B)$ per vector, and there are $O(B|V|)$ short-gap pairs of multiplicity at most $|V|$ each. Here the gap is measured in $P$. For $U_i=U_j=U$ the conjugate is translation by $U_k^{-1}U(p_j-p_i)$. At fixed $k,U$ use Cauchy–Schwarz on the displacement counts of $P$ and $V_U=\{p_i:U_i=U\}$, costing $O(Bm|V_U|)$. Since $\sum_U |V_U|=a$ this gives $O(Bma^2)$, including identity translations. Across orientations the sets $V_U$ may overlap.

**Small source classes.** For $U_i\ne U_j$, $h_i h_j^{-1}$ is a rotation of nonzero angle about $w$ with $h_i^{-1}w=h_j^{-1}w$. This includes $w=0$. At this $w$ write $v_k=h_k^{-1}w$. The conjugate is a rotation of the same angle about $v_k$. Let $F_k$ be the inputs in $P$ it takes into $P$.

Let $i,j$ be in a common small class. Sum $Z=\sum_{k\ {\rm small}} |F_k|$ over indices in small classes at $w$. Then $Z^2/m\le\sum_{k,l}|F_k\cap F_l|$ for those indices. For fixed $k,l$ the two outputs on a common input differ by a fixed vector and the first output is injective, so long-gap outputs contribute $O(Ba^2)$ in all. For short gaps fix an input and weight each output by the number of contributing $k$. Distinct centers produce different outputs at the common nonzero angle. The sum of squared weights is at most $a+S_w$. Each output has $O(B)$ short-gap neighbors, including itself. Bound twice the product of two weights by their sum of squares. Thus this part is $O(Bm(a+S_w))$. As $a\le m$ it follows that $Z\ll m\sqrt B\sqrt{a+S_w}$. Summing over the $S_w$ pairs and then over $w$ costs $O(m\sqrt B\,a^{5/2})$ by (M2). The remaining $k$ in large classes contribute $O(ma^{5/2})$ since $S_w\le2a^{3/2}$ and $\sum_w W_w\le2a$.

**Large source classes.** Let $E_w$ count ordered distinct pairs together in large classes at $w$; thus $E_w\le R W_w$. Allow every $k$. For each such $i,j$ let $Z_{ij}=\sum_k|F_k|$, $U=U_i U_j^{-1}$. Cauchy–Schwarz over inputs and the split into equal and unequal centers yield
$$
Z_{ij}^2/m\le R Z_{ij}
+\sum_{k,l:\ v_k\ne v_l} r_P((1-U)(v_k-v_l)).
$$
Indeed at equal centers there are at most $R$ choices of $l$ per $k$; otherwise use the displacement of the two outputs. For $u=v_k-v_l\ne0$, the vectors $(1-U)u$ for distinct rotations are distinct points on the circle of radius $|u|$ centered at $u$. The sum of $r_P$ there is $O(m^{4/3})$ by the equal-radius incidence bound [1640 (I1)](../rare-distance-quarter-power-growth-1640/incidences.md) on circles about $x+u$ for $x\in P$. At fixed $w$ a rotation occurs at most $W_w$ times among the source pairs, since the motion and $i$ determine $j$. Summing over the indicated source pairs and applying Cauchy–Schwarz, for $Z_w=\sum Z_{ij}$ and $E_w>0$,
$$
Z_w^2/(mE_w)\le R Z_w+O(a^2W_w m^{4/3}),\qquad
Z_w\ll mR^2 W_w + m^{7/6}a\sqrt R\,W_w.
$$
Sum with (M2). Combining the estimates gives
$$
S\ll Ba^2m + m\sqrt B\,a^{5/2}+mR^2a +m^{7/6}a^2\sqrt R.
$$
Comparison with (M3) proves (M1).
