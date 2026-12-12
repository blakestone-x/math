# Ordering the projections of many progressions

*Blake Stone math project · 12 December 2026 · AI-assisted proof proposal*

This note proves a power saving over the exponent $1/3$ in [Erdős problem 709](https://www.erdosproblems.com/709) under a restriction on the spread of the moduli. The moduli can be arbitrarily large. The [unrestricted bound](../README.md) remains $O(n^{1/3})$ in this work.

**Corollary.** There is an absolute $C$ such that if $n$ distinct positive integers have maximum $M$ and all lie in

$$
[M-M n^{-1/4},M],
$$

then any interval of $\lceil C n^{8/25}\rceil M$ consecutive integers contains distinct multiples of them, one for each. The exponent $8/25=0.32$ is a convenient choice. When the width is at most $M n^{-0.29}$ the same conclusion holds with exponent $0.29$.

## 1. Projection bound with a growing number of positions

Take $m\ge1$ pairs $(x_i,y_i)\in\mathbb Z^2$ with distinct $y_i$, giving lines $x_i+j y_i$. Let $X_j$ be the set of values at position $j$, and put

$$
S=\sum_{0\le j<L}|X_j|.
$$

Write $\beta=1.67513087\ldots$ for the largest real root of $z^3-4z+2=0$. For any fixed $\eta>0$ let $a=1/(\beta+\eta)$. We claim that for all integers $L\ge t_\eta$, uniformly in the lines,

$$
S\gg_\eta \min\{mL,\;L^2(m/L)^a\}. \tag{1}
$$

Here $t=t_\eta$ is a fixed number of positions. We use the Katz–Tao rational projection theorem in the form of [Chen and Korsky, Appendix, Lemma A.3](https://pdfs.assets.alphaxiv.org/2607.26450v2.pdf). A set of integers containing progressions of length $t$ with $g$ distinct positive steps has size $\gg_\eta g^a$. One may assume all slopes positive by adding a common integer to them, since this leaves every $|X_j|$ unchanged. We may also take $t\ge2$.

To spell out the input, use the rational slopes $r\in R\subset\mathbb Q\cup\{\infty\}$ supplied by the projection theorem, with $-1\notin R$ and $\pi_r(u,v)=u+rv$, $\pi_\infty(u,v)=v$. For any finite set $G$ on which $\pi_{-1}$ is injective it gives $|G|\ll_\eta(\max_{r\in R}|\pi_r(G)|)^{\beta+\eta}$. Choose a common positive denominator $Q$ for $1/(1+r)$ over the finite slopes, and a nonnegative integer $J_0$ making $j_r=J_0+Q/(1+r)$ nonnegative. Take $j_\infty=J_0$ if needed. Choose $t$ greater than all the $j_r$. For each progression $x+jy$ use the pair

$$
(u,v)=(x+(J_0+Q)y,\ x+J_0y).
$$

Then $u-v=Qy$ distinguishes the steps. Every input projection is a nonzero fixed multiple of the value at its prescribed position, so its image has size at most that of the union of the progressions. This is the reduction in Lemma A.3.

Our step is the use of order to pass from a fixed number of positions to the factor $L^2$ and the reduced argument $m/L$ in (1).

## 2. Proof by ordering each column

Let $r_{ij}$ be the rank of line $i$ in column $j$, with equal values ordered by increasing slope. Each pair of lines changes order at most once. When a line moves by $h$ ranks it must have reversed order with at least $|h|$ others. Consequently

$$
\sum_{j=0}^{L-2}\sum_i |r_{i,j+1}-r_{ij}|\le m(m-1).
$$

Partition the first $t\lfloor L/t\rfloor$ columns into consecutive windows of $t$ columns. There is a window $J$ whose sum of internal rank changes is at most $4tm^2/L$ and with $\sum_{j\in J}|X_j|\le4tS/L$. Indeed the window averages of these two quantities after dividing by $m^2$ and $S$ respectively have sum at most $2/\lfloor L/t\rfloor\le4t/L$.

Retain lines with internal total rank change at most $8tm/L$. At least $m/2$ lines remain. In each column divide the ranks into $L$ bins by the same rule

$$
(h-1)m/L < r\le hm/L,\qquad 1\le h\le L.
$$

A retained line stays within $8t$ bins of its initial bin in $J$. Group the retained lines by that initial bin. Let $g_h$ be the size of group $h$ and $U_h$ the union of its values across $J$.

In any column $j$ the equal values form consecutive runs. Counting the pairs (value, bin occupied by that value) gives at most $|X_j|+L$ pairs, since each boundary between nonempty bins splits at most one run. For each pair, the initial bins of retained lines contributing to it have at most $16t+1$ possibilities. Thus

$$
\sum_h |U_h|\le(16t+1)\sum_{j\in J}(|X_j|+L)
\ll_t S/L+L. \tag{2}
$$

If $m\ge L$, each $g_h\le\lceil m/L\rceil\le2m/L$. Applying the fixed-length theorem in each group gives

$$
\sum_h |U_h|\gg_\eta\sum_{h:g_h>0} g_h^a
\ge (2m/L)^{a-1}\sum_h g_h
\gg L(m/L)^a.
$$

By (2), $S+L^2\gg_\eta L^2(m/L)^a$. For $m\ge C_\eta L$ with $C_\eta$ sufficiently large, the $L^2$ term can be absorbed.

In the remaining range, let $f_j(v)$ count lines at value $v$ in column $j$. Since any two lines agree in at most one column,

$$
\sum_{j,v} f_j(v)^2\le mL+m(m-1),\qquad
S\ge\frac{(mL)^2}{mL+m(m-1)}\gg_\eta mL.
$$

This proves (1).

## 3. From columns to distinct multiples

Let $D$ be any set of $m$ distinct positive integers at most $M$, covered by $K$ intervals of length at most $M/L$. Choose a covering interval containing $s\ge m/K$ moduli. In an interval of $LM$ consecutive integers starting at $z$, the first $L$ multiples of each of those moduli $d$ can be written

$$
z+b_d+jd,\qquad 0\le b_d<d,\quad 0\le j<L.
$$

Write $P$ for the largest modulus of this group. For the next estimate assume $P\ge M/2$. At column $j$ each value minus $z$ lies between $jP-M$ and $jP+M$. Thus any value occurs in at most five columns. With $B$ the union of all available multiples of $D$ we obtain from (1)

$$
|B|\gg_\eta \min\{sL,L^{2-a}s^a\}.
$$

Suppose the whole family of $n$ moduli lies in $[M/2,M]$ and is covered by $K$ such intervals. The estimate applies to every subfamily of size $m$, using $s\ge m/K$. Hall's theorem therefore supplies a full matching whenever

$$
L\ge C_\eta \max\{K,\ n^{(1-a)/(2-a)}K^{a/(2-a)}\}, \tag{3}
$$

increasing the constant so that $L\ge t_\eta$.

If the total width is at most $\delta M$, one can take $K\le1+\delta L$. For $\delta=o(1)$, (3) holds for sufficiently large $n$ as soon as

$$
L\ge C'_\eta\max\left\{n^{(1-a)/(2-a)},\;n^{1/2}\delta^{a/(2-2a)}\right\}. \tag{4}
$$

Indeed when $\delta L\le1$ use $K\le2$, and otherwise use $K\le2\delta L$ and rearrange (3). The first exponent tends to $(\beta-1)/(2\beta-1)=0.28725773\ldots$ as $\eta\downarrow0$.

For exact comparisons, fix $\beta+\eta=419/250$. This is possible since the cubic is increasing past $3/2$ and is positive at $419/250$. Then $a=250/419$. The first exponent is $169/588<29/100$. For $\delta=n^{-1/4}$ the second term has exponent $1/2-125/676<8/25$. For $\delta=n^{-29/100}$ its exponent is $1/2-145/676<29/100$. These strict inequalities prove the stated corollary, with smaller $n$ handled by greedy selection.

## 4. Limits and checks

For a whole dyadic range of moduli, $K$ may be of order $L$. In that case this covering argument loses its advantage over the [unrestricted bound](../README.md). The unresolved step is controlling repeated values at different column positions when the moduli vary by a fixed proportion.

The [fixed-length supplement](../fixed-length/README.md) defines $S_L(m)$ as the minimum of $S$ over integer lines with distinct slopes. Formula (1) thus gives a lower bound for that projection parameter with constants uniform in the growing length $L$. The classical input is Katz and Tao, [*New bounds for Kakeya problems*](https://doi.org/10.1007/BF02868476), Journal d'Analyse Mathématique 87 (2002), 231–263, [Definition 3.1 and §4](https://arxiv.org/pdf/math/0102135). The precise rational formulation used above appears in [Chen and Korsky, version 2](https://arxiv.org/abs/2607.26450v2), Appendix, Proposition A.2 and Lemma A.3.

Run `python3 -B check.py`. The [recorded diagnostics](verification.txt) test the rank changes, window and bin inequalities, and column overlaps. The theorem depends on the proof and the cited projection result.
