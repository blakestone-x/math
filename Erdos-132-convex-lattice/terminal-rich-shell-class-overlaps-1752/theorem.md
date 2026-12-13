# A terminal-class constraint on unions of isometric images

Let $n\to\infty$. For $m\le n$ with $m=n^{1+o(1)}$ let $P$ be a set of $m$ distinct planar points with at most $n$ distinct distances including zero. Suppose for some fixed $\beta>0$,
$$
\max_{u\ne0}\#\{y\in P:y+u\in P\}\le m n^{-\beta}.
\tag{1}
$$
For a center $v$ anywhere in the plane let $P_v(G)$ be the sites on positive-radius circles about $v$ carrying more than $n^G$ sites of $P$ each.

Use fixed powers $A,E,T,G$ satisfying
$$
\begin{gathered}
4/9<T<1/2,\qquad G\ge T,\qquad E\ge0,\\
T+2E<A<2T,\qquad A-E>\max(1-T,G),\\
11(E-T)+4<\tfrac43(A+T-1).
\end{gathered}
\tag{2}
$$
Let $0<d\le1$ satisfy $d=n^{-o(1)}$ and assume
$$
\sup_v |P_v(G)|=o(dm).
\tag{3}
$$

**Theorem.** Given $a=n^{A+o(1)}$ distinct orientation-preserving Euclidean isometries $h_i$ and sets $D_i\subseteq h_i(P)$ with $\sum_i |D_i|\ge dam$, the union cannot have size at most $mn^{E+o(1)}$ along such a sequence.

The inverse images of 0 need not lie in $P$. The sets need not be whole copies. Neither the order of $P$ nor how (1) is obtained matters. This is a structural statement about motion families, not by itself a rare-distance growth claim.

**Idea.** At a normalized point $w$ a class consists of the frames with the same inverse value $v$. Freeze classes above a threshold $n^T$ once, before restricting the family. Off large circles at their inverse values, a common pin limits every remaining class. Further pins make (1) effective. On large circles we distinguish coincident and distinct normalized centers. For distinct centers, pulling back the second circle makes its weight depend on equal-radius incidences among the normalized centers themselves.

## 1. Freezing the classes

Suppose for a contradiction that the union has size at most $mn^{E+o(1)}$. Write $S=A+T-1>0$. Choose a fixed $\varepsilon>0$ so small that
$$
4-9T+33\varepsilon<0,\qquad
11(E-T)+4-\tfrac43S+33\varepsilon<0.
\tag{4}
$$
This is possible by (2).

A class labeled by $(w,v)$ is the set of indices with $h_i(v)=w$. Distinct direct isometries agree at at most one point, so only finitely many classes contain two or more indices, and two different such classes share at most one index. Freeze the labels of **large** classes, those of size greater than $n^T$. Their total number of memberships $(i,(w,v))$ is at most $2a$ for large $n$. Indeed if $k$ classes have $M$ memberships then by Cauchy–Schwarz on the indices,
$$
M^2/a\le M+k^2,\qquad k\le M/n^T.
$$
The bound follows since $a=o(n^{2T})$.

For each such membership delete $\{w\}\cup h_i(P_v(G))$ from $D_i$. By (3) and the membership bound the total cost is $o(dam)$. Call a remaining incidence $(i,x)$ **marked** if for some large class $(w,v)$ containing $i$, the positive-radius circle centered at $v$ through $h_i^{-1}(x)$ has more than $n^T$ sites of $P$. Its occupancy is then at most $n^G$. No restriction at an unassociated center is imposed.

## 2. Unmarked incidences and repeated pinning

Suppose at least $dam/4$ unmarked incidences remain. Use just those incidences as the current image sets. Apply the following pin operation a fixed positive number $l$ of times. At each step we restrict the indices and may replace their sets by subsets, ensuring at that step a shared point in normalized coordinates.

**The pin estimate.** If the current family has $f\le n^2$ indices, density $n^{-o(1)}$ relative to $fm$ and union of size at most $mn^{u+o(1)}$ for a fixed $u\ge0$, we can keep at least $f n^{-u-o(1)}$ indices, still with density $n^{-o(1)}$, and union of size at most $mn^{u/2+o(1)}$. This is the single-pin argument of [1731 §1](../three-dimensional-two-pin-motion-1731/theorem.md#1-pinning). To recall why it needs no owner hypothesis, discard points of multiplicity below half the current mass divided by the union size. Split the rest dyadically by multiplicity; some layer $V$ with multiplicities in $[b,2b)$ carries $fm n^{-o(1)}$ mass, $b\ge f n^{-u-o(1)}$. Thus $|V|=(fm/b)n^{-o(1)}$, with constant factors absorbed.

Write $B_i$ for the current sets restricted to $V$. Then $\sum_{x\in V}\sum_{i:x\in B_i}|B_i|=\sum_i|B_i|^2\ge fm^2 n^{-o(1)}$. Each inner sum is at most $2bm$. Consequently $|V|n^{-o(1)}$ choices of $x$ have inner sum at least $bm n^{-o(1)}$ (use half the average as threshold). The pairs in $V$ occurring together in a $B_i$ have at most $n$ distances. [Guth–Katz, Proposition 2.2](https://arxiv.org/pdf/1011.4105v3#page=5) and Cauchy–Schwarz bound their count without multiplicity by $O(\sqrt{n|V|^3\log(2n)})$, adding diagonals and using $|V|\le n^3$. One of the indicated $x$ therefore has at most $\sqrt{n|V|}n^{o(1)}\le mn^{u/2+o(1)}$ co-occurring partners. Retain the sets containing this $x$, restricted to $V$. This proves the estimate.

After the first pin, all inverse classes among surviving indices have size at most $n^T$. For an originally large class, the pin $x$ is not $w$ by the deletions. Its preimages in that class are distinct, because the inverse maps already agree at $w$. They lie on the circle at $v$ of radius $|x-w|$, of occupancy at most $n^T$ because we used only unmarked incidences. For all other classes the cap held initially. It persists under further restrictions, whether or not an earlier pin remains in the image sets.

Choose $l\ge1$ fixed with $2E/2^l<\beta/2$. Write $e_l=E/2^l$. Iterating the pin estimate gives a family of size
$$
f\ge n^{A-2E+2e_l-o(1)}
$$
with sets $U_i\subseteq h_i(P)$ of total size $fm n^{-o(1)}$ and union size at most $mn^{e_l+o(1)}$.

**Elementary motion count.** For $y\in P$ and surviving $k$ let $N_{yk}$ count $i$ with $h_i y\in U_i\cap U_k$. Cauchy–Schwarz on the union gives $\sum_{y,k}N_{yk}=\sum_{i,k}|U_i\cap U_k|\ge f^2m n^{-e_l-o(1)}$. Then
$$
\sum_{y,k}N_{yk}^2\ge f^3m n^{-2e_l-o(1)}.
\tag{5}
$$
For fixed $i,j,k$ a contribution requires the input $p=h_k^{-1}h_j y\in P$ to map into $P$ under $h_k^{-1}h_i h_j^{-1}h_k$. The input determines $y$. Diagonal pairs $i=j$ cost at most $f^2m$. When $h_i h_j^{-1}$ is a nontrivial translation, so is its conjugate, costing at most $mn^{-\beta}$ per triple by (1).

Otherwise fix $i,j$ yielding a nonidentity rotation of matrix $U$ about $w$. For each target $k$ the conjugate is $p\mapsto Up+(I-U)v_k$ with $v_k=h_k^{-1}w$. Let $F_k$ be the inputs in $P$ mapped into $P$ and $Z=\sum_k|F_k|$. If $v_k\ne v_{k'}$ for two targets $k,k'$, their outputs on a common input differ by a fixed nonzero vector, because $I-U$ is invertible. The first output determines the input. If the inverse values agree, there are at most $n^T$ choices of the second target for each first. Hence
$$
Z^2/m\le\sum_{k,k'}|F_k\cap F_{k'}|\le n^T Z+f^2m n^{-\beta},
\qquad Z\le m n^T+fm n^{-\beta/2}.
$$
Summing and comparing with (5) gives
$$
n^{-2e_l-o(1)}\ll n^T/f+n^{-\beta/2}.
$$
This is impossible since $A-2E>T$ and $2e_l<\beta/2$. This rectangular count is the argument of [1731, motions §3](../three-dimensional-two-pin-motion-1731/motions.md#3-the-rectangular-count) with the uniform nonzero displacement bound in place of a short-gap analysis.

## 3. Marked incidences and the number of true centers

It remains to treat at least $dam/2$ marked incidences. Assign each to **one** witnessing large class. Dyadically split the incidences by the size of that class (before any deletion) and by the occupancy of the witnessing circle in $P$. Keep a layer of mass $am n^{-o(1)}$, possible since there are only $O(\log^2 n)$ layers. On a subsequence the two scales are $n^{c+o(1)}$ and $n^{\tau+o(1)}$ with
$$
T\le c\le A,\qquad T\le\tau\le G .
$$
Write $B_0$ for the lower endpoint of the occupancy interval, so it is $[B_0,2B_0)$, and put $B_0=n^{\tau+o(1)}$.

For each true center $v$ let $\mathcal R_v$ be all positive radii about $v$ of occupancy in this interval. Its cardinality is at most $m/B_0$. If the layer mass is $p_0am$, discard associations with $v$ for which these circles together contain fewer than $p_0m/4$ sites. This costs at most $p_0am/2$, by the frozen bound of $2a$ memberships. Use only the remaining nonempty labels, numbering $k\le n^{A-c+o(1)}$. Let $q$ count their distinct true centers $v$. Passing to a subsequence we can write $q=n^{x+o(1)}$.

We use two incidence estimates throughout the rest of the proof.

* At $m$ points, positive-radius circles of total integer weight $W\le n^3$ and maximum weight $R$ have weighted incidence count
  $$
  I\ll_\varepsilon m^{2/3}W^{2/3}R^{1/3}
  + n^{3\varepsilon}m^{6/11}W^{9/11}R^{2/11}+mR+W .
  \tag{6}
  $$
  This is [Sharir–Zahl, Theorem 1.3 and Definition 3.1](https://arxiv.org/pdf/1604.07877v1#page=13) for the fixed three-dimensional family of all circles, as in [1738 §1](../uniform-radial-shell-weighted-circles-1738/theorem.md#1-reduction-and-incidence-input). Apply the unweighted theorem to distinct circles of weight at least each integer $j\le R$. Their counts $b_j$ sum to $W$, so $\sum b_j^\theta\le R^{1-\theta}W^\theta$ for $0<\theta<1$, and $b_j^\varepsilon\le n^{3\varepsilon}$. Distinct positive-radius circles share no component.
* For $p$ distinct points and $b$ distinct circles of a **single** positive radius the bound is $O((pb)^{2/3}+p+b)$ by the crossing argument in [1703 §6, equation (20)](../rare-distance-four-elevenths-manuscript-1703/rare-distances.pdf). Its constant is independent of the radius, by scaling.

The circles at these $q$ true centers, with the respective lists $\mathcal R_v$, are distinct. There are at most $qm/B_0$ of them and at least $qp_0m/4$ incidences. In (6) use $R=1$. The four upper powers relative to the lower bound are
$$
(1-x-2\tau)/3,\quad
(4-2x-9\tau)/11+3\varepsilon,\quad -x,\quad -\tau .
$$
The second is negative by (4). Thus
$$
x\le\max(0,1-2\tau)\le X:=1-2T.
\tag{7}
$$

## 4. Equal normalized centers

Regard each retained membership as a row labeled by $(i,w,v)$ with $h_i(v)=w$. Its set consists of the normalized points assigned to it in this layer. There are at most $2a$ rows, and their total mass is $am n^{-o(1)}$. A frame can occur in several rows; its points were assigned only once each. The sum of ordered intersections of row sets, with diagonal, is at least
$$
a^2 m n^{-E-o(1)}
\tag{8}
$$
by Cauchy–Schwarz on the original union.

At fixed normalized center $w$ and point $y$ in the rows, one has $y\ne w$. For a given true center $v$ the preimages of $y$ in this class are distinct, on a single circle of occupancy below $2B_0$. There are no more than $q$ true centers. Thus the contribution to (8) of pairs of rows at the same $w$ is at most
$$
2B_0 q \cdot 2am\le am n^{\max(\tau,1-\tau)+o(1)}.
$$
Here (7) was used **before** replacing $\tau$ by either endpoint. This is negligible by $A-E>\max(G,1-T)$.

## 5. Different normalized centers: weights of pulled-back circles

For an ordered pair of rows $(i,w,v),(j,w',v')$ with $w\ne w'$, every common normalized point $y$ gives $h_i^{-1}(y)\in P$ on a circle centered at
$$
b=h_i^{-1}(w')\ne v
$$
of radius in $\mathcal R_{v'}$. For that row pair this mapping is injective. Include all circles of that list at $b$, with multiplicity over the ordered row pairs. Their total weight is at most
$$
W\le 4a^2m/B_0\le n^{2A+1-T+o(1)}\le n^3
$$
eventually. We show that their maximum weight satisfies
$$
R\le n^{2A-T-2S/3+o(1)}.
\tag{9}
$$

Fix $b$. For each pair of class labels $(w,v),(w',v')$ the first frame must send $v$ to $w$ and $b$ to $w'$. Since $b\ne v$, there is at most one such direct frame. A necessary condition is
$$
|w-w'|=|v-b|.
$$
The second frame has at most $n^{c+o(1)}$ choices. For a fixed pair of rows each prescribed radius occurs at most once in its list. Thus it suffices to count label pairs, even allowing all their radii.

Fix one $v\ne b$ and let $k_v$ count its represented labels. Their $w$ values are distinct, giving $k_v$ distinct circles centered at $w$ of common positive radius $|v-b|$. Count their incidences with the $w'$ values of all $k$ possible second labels, where a repeated $w'$ has weight at most $q$ (one label per true center). The equal-radius estimate summed over integer point-weight thresholds gives
$$
O\big((k_v k)^{2/3} q^{1/3}+k_v q+k\big).
$$
Indeed the numbers of distinct points at the thresholds sum to $k$. Summing over the at most $q$ possible first true centers, and using $\sum k_v^{2/3}\le q^{1/3}k^{2/3}$, gives
$$
O(k^{4/3}q^{2/3}+kq)
$$
label pairs. Multiplying by the second-frame count, the two exponents are bounded using (7) by
$$
c+\tfrac43(A-c)+\tfrac23 X\le 2A-T-\tfrac23 S,\qquad
A+X=2A-T-S
$$
because $S=A-T-X$ and $c\ge T$. This proves (9). The count allows even the same underlying frame in two differently labeled rows.

## 6. Contradiction

Apply (6) to the circles of §5 and the original $m$ points of $P$. This bounds from above the remaining contribution to (8). With (9), the four relative upper powers are bounded by
$$
E+1/3-T-2S/9,\qquad
E+4/11-T-4S/33+3\varepsilon,\qquad
E-T-2S/3,\qquad E-T.
$$
The second is negative by (4), the first is smaller, and the last two are negative since $T+2E<A<2T$. This contradicts (8), completing the proof.

**Checks.** Run `python3 -B verify.py` with assertions enabled. The finite counts and rational ledger are diagnostics, not a formal verification or an extrapolation from finite data. No priority or external review is asserted.
