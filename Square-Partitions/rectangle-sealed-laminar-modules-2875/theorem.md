# Independent area columns for sealed laminar corner modules

**Theorem 2875.** Let $Q$ be an open rectangle. A labeled partition $E=(E_1,\ldots,E_k)$ consists of pairwise disjoint measurable sets up to null sets, covering $Q$ up to a null set, each of finite perimeter in $Q$. Use the relative interface perimeter
\[
 P(E;Q)=\tfrac12\sum_i |D\mathbf1_{E_i}|(Q)
\]
and write $\mu_E=\tfrac12\sum_i |D\mathbf1_{E_i}|$ for its measure in $Q$. Assume that $E$ is an $L^1$-local minimizer among partitions with its same full vector of label areas. In particular, an absolute minimum is allowed. No connectedness of labels is assumed, and walls are not charged.

A **sealed corner module** consists of a Jordan domain $D\subset Q$ bounded by two initial segments of adjacent rectangle walls and a simple rectifiable crosscut $\Gamma$ having its two tips on those open sides and all other points in $Q$. The compact closure of $D$ avoids the two other sides. For some label $o$ and $\eta>0$, the set
\[
 \{x\in Q\setminus\overline D:\operatorname{dist}(x,\Gamma)<\eta\}
\]
is assigned to $o$ almost everywhere. This is an exterior collar only. There is no slice, monotonicity, regularity, or label assumption inside $D$. Require $\mu_E(\Gamma\cap Q)>0$; the whole crosscut need not carry a charge. Individual label pieces may have holes or repeat in different places.

Let $(D_j,\Gamma_j,o_j)_{j\in I}$ be a finite collection of distinct such modules. Assume every pair either has disjoint compact closures, or is strictly nested at the same geometric rectangle corner. In the nested case assume $D_j\subset D_p$ for the inner $j$ and outer $p$, and $\overline D_j\cap\Gamma_p=\varnothing$ (including the tips; shared initial wall segments are allowed). In particular, child closure is positively separated from the parent crosscut. Give each root of this containment forest a formal parent with scale one. Define
\[
 g_{ji}=|D_j\cap E_i|-\mathbf1_{\{i=o_j\}}|D_j|,\qquad
 L_j=\mu_E(D_j\cup(\Gamma_j\cap Q)).
\]
Then the vectors $g_j=(g_{j1},\ldots,g_{jk})$ are linearly independent over $\mathbb R$. In particular, for every nonempty $J\subseteq I$,
\[
 |J|\le\left|\bigcup_{j\in J}\{i:g_{ji}\ne0\}\right|-1. \tag{1}
\]
If every $g_j$ is supported on exactly two labels, its two coordinates make it a nonzero multiple of a directed incidence column on those labels. The resulting undirected multigraph, with one edge for each module, is a forest. In particular, two nested or disjoint modules with the same two supporting labels are impossible. Different exterior labels alone do not establish dependence.

## 1. One exact homothety

Fix one module and use its corner as origin; rotate or reflect axes so the local open quadrant is $H=(0,\infty)^2$, with $Q=(0,a)\times(0,b)$. Put $u_i=\mathbf1_{E_i}$ and $c_i=\mathbf1_{\{i=o\}}$. Define on $H$ the auxiliary partition $v_i$ equal to $u_i$ in $D$ and to $c_i$ everywhere else. Values on crosscuts do not matter, as the crosscut is rectifiable and hence has planar measure zero. For $x\in Q\setminus\overline D$,
\[
 \operatorname{dist}(x,\overline D)=\operatorname{dist}(x,\Gamma).
\]
Indeed, join $x$ to any sequence of points in $D$ approaching a nearest point of $\overline D$. Each segment lies in $Q$, leaves the outside of $D$, and meets $\Gamma$ first; let the points approach the nearest point. The reverse inequality follows from $\Gamma\subseteq\overline D$. Consequently $v_i=u_i$ in an open relative neighborhood of $\overline D\cap Q$ and is constant off $\overline D$. We may take this neighborhood to be a distance neighborhood of radius $\rho>0$ smaller than the exterior collar width and the clearance to the far sides. The quadrant extension is constant near and across the far sides. Locality of distributional derivatives on these two open patches shows that $v_i$ has finite perimeter in $H$ and
\[
 \tfrac12\sum_i |Dv_i|(H)=L,\qquad
 \int_H(v_i-c_i)\,dx=g_i .
\]
In particular, no separate trace term is omitted at points where an interior interface meets the outer crosscut. The entire old measure along the crosscut is already included.

For $s>0$ close to one, $s\overline D$ lies in the distance neighborhood of radius $\rho/3$ about $\overline D$ and stays away from the far sides. On the neighborhood of radius $2\rho/3$ in $Q$ substitute $v_i(x/s)$ for $u_i(x)$, and keep $u_i$ elsewhere. On the relative annulus of distance between $\rho/3$ and $\rho$ both the original and modified labelings equal $c_i$ almost everywhere, so gluing adds no interfaces. Points on the adjacent walls are never charged. This construction scales the entire enclosed partition, consumes only the exterior label when needed, and fills any vacated strip with that same label. It works for both $s>1$ and $s<1$, even if $D$ is not star-shaped and the two disks are not nested after scaling. The derivative measure scales by $s$ in the quadrant (by the distributional definition and a linear change of variables), and the signed area increment scales by $s^2$. Thus the exact changes in full label areas and relative perimeter are
\[
 \Delta A=(s^2-1)g,\qquad \Delta P=(s-1)L. \tag{2}
\]
For all these operations, all components of $v-c$ belong to $L^1(H)$; their dilations tend to the original functions in $L^1(H)$ as $s\to1$, by approximation with continuous compactly supported functions and the same change of variables.

## 2. The parent correction

Choose positive **absolute** scales $s_j$ near one. Process parents before children. When the current copy of module $j$ is to be changed, it is exactly the original module and enclosed labeling scaled by $s_{p(j)}$ about its own corner: all ancestors use that corner, and earlier changes in different branches have disjoint supports. Scale the current copy by $s_j/s_{p(j)}$. Pairwise positive clearances allow sufficiently small choices of all scales on both sides of one. More explicitly, the original child closure is positively separated from the parent crosscut, so a small relative neighborhood of the child closure inside $Q$ is within the parent; any putative exterior point closer than that separation could be joined to the child by a segment in $Q$ meeting the parent crosscut. Its exterior collar is therefore inside the parent and is carried into the same exterior label by each enclosing homothety. Distinct branches have positively separated compact closures; their collars and all changes can be kept disjoint by decreasing the radii. All original wall-tip orders persist by strict separation. Since there are only finitely many pairs, these properties hold simultaneously for all the operations in a sufficiently small open neighborhood of the all-ones scale vector.

For the current copy of $j$, the vector of enclosed label areas minus the exterior-label charge is $s_{p(j)}^2 g_j$; its charged length is $s_{p(j)}L_j$. Using (2) at every step gives
\[
 \Delta A=\sum_j (s_j^2-s_{p(j)}^2)g_j,\qquad
 \Delta P=\sum_j (s_j-s_{p(j)})L_j. \tag{3}
\]
These identities count changes, not separately counted physical areas of a nested family. Put $t_j=s_j^2-1$ and take $t=0$ at each formal parent. Rearranging the length sum yields
\[
 \Delta A=\sum_j(t_j-t_{p(j)})g_j,\qquad
 \Delta P=\sum_j B_j(\sqrt{1+t_j}-1),\quad
 B_j=L_j-\sum_{p(h)=j}L_h>0. \tag{4}
\]
Child charged sets are disjoint measurable subsets of $D_j$, and the parent has positive charge on its own crosscut disjoint from them. This proves the strict inequality for each $B_j$ by additivity of the original measure $\mu_E$. The resulting partitions approach $E$ in $L^1$ as all scales approach one: each step has the $L^1$ difference between two nearby dilations of its original auxiliary partition, and the number of steps is finite.

## 3. Strict concavity and the rank consequences

If there were a nonzero relation $\sum_j\delta_jg_j=0$, take $t_j=\epsilon\sum_{h\preceq j}\delta_h$, summing over ancestors including $j$. Then $t_j-t_{p(j)}=\epsilon\delta_j$ for every $j$. At least one of the cumulative sums is nonzero because the parent-difference map is invertible. For both signs of sufficiently small $\epsilon$ the area change in (4) vanishes exactly. For nonzero $t$ with $|t|<1$ the strict midpoint inequality is $\sqrt{1+t}+\sqrt{1-t}<2$; for $t=0$ it is equality. All $B_j>0$. Adding the two perimeter changes in (4) gives a strictly negative sum. At least one of the two arbitrarily close equal-area competitors therefore has strictly smaller perimeter. This proves independence.

Every column has coordinate sum zero. For a nonempty subfamily supported within $m$ coordinates, the joint zero-sum space has dimension $m-1$, proving (1). In the two-label case rescale each nonzero column to $e_u-e_v$. An undirected cycle, including parallel edges as a two-cycle, gives a nontrivial signed sum of these incidence columns equal to zero; conversely any collection forming a forest is independent by deleting a leaf in a putative relation. Thus the forest claim uses the **two-support** assumption, not simply a list of the exterior labels.

This theorem is conditional on actual sealed geometry and its geometric separation. It does not show that an arbitrary corner graph component has a collar, that all labels are connected, or that a specified equal-area partition is globally minimizing. No priority claim is made. The optional exact rational replay checks (3)–(4) and the two-sided deficit on a test ledger; no numerical assertion is needed in the proof.

## Reproduce the optional check

With the packet files in one directory, run `sha256sum -c 2875.sha256` and `python3 -IB verify.py > /tmp/2875-replay.txt; diff -u replay.txt /tmp/2875-replay.txt`.
