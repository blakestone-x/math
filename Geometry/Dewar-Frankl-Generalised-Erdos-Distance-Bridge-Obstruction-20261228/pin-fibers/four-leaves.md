# Four leaves at the endpoint of the comparison estimate

27 December 2026 · Partial result for review

Let $J$ be a fixed connected simple graph with $v$ vertices and $k\ge1$ bridges. Delete the bridges, contract each remaining component and restore the bridges. Suppose the resulting tree has at most **four leaves**. This includes trees with two vertices of degree three separated by any positive number of edges. Multiple bridges can attach at the same vertex in a component.

Use the box and geometric inputs of [the path and three-arm note](../branching-and-pins/spider.md), abbreviated below as the path note, and write $F=|\mathcal D_J(P)|$, $N=|P|$, $L_N=\log(2N)$. The initial box hypothesis means that a fixed positive fraction of the $N$ points of $P$ lie up to similarity in a box of [Price v1](https://hexagonmath.org/2612.03581v1), Definition 1.2, with degree $d\le(\log T)^3$ and sufficiently large $T\le L_N^{\delta_0/2}$, $\delta_0=10^{-14}/(k+1)$. Conditional on the indicated inputs, we obtain

$$
          F\gg N^{v-1}L_N^{-k/2} T^{-94k}.                          \tag{1}
$$

We also obtain the full comparison saving needed at the **last** arithmetic box improvement, if its input has been reached. The intermediate displacement compression works for any fixed bridge tree once the rectangle estimate holds. The missing step for four leaves is that rectangle estimate. Section 6 gives a sufficient moment hypothesis for it. Thus (1) retains a loss for growing $T$. The estimate at the last step does not license iterating it from an arbitrary initial box.

## 1. The endpoint

Use the hypotheses of §1 of the path note with the same $V,M$, paired uniform measure $\mu$ on $Q^2$, and the same matrix $A$ normalized by $n\omega$. Then

$$
       \|A\|_{4\to4}+\|A\|_{4/3\to4/3}
          \ll M(1+V)^{5/4}.                                          \tag{2}
$$

To see this, write $\delta\le\eta$ for the densities of the smaller and larger blocks in either order. Keep the intermediate estimates in the proof of (3) of that note. The rectangle integral is bounded by a constant times

$$
 M(1+V)\big[
    \delta^{4/5}\eta^{1/5}
   +{\bf1}_{\delta/\eta>e^{-V}}\delta^{3/4}\eta^{1/2}
 \big].                                                               \tag{3}
$$

Indeed, for the smaller ratios the term $e^{o(V)}\delta^{19/20}\eta^{1/20}$ is absorbed by the first term. For the larger ratios the terms from small matches fit there too. The multiplicative incidence estimate for the other matches gives the second term and an $O(\delta)$ term per dyadic range, as $V=o(\log n)$. Here $\delta\le\delta^{4/5}\eta^{1/5}$.

Use the decreasing rank blocks of the path note. Test $A$ against nonnegative vectors from $L^{4/3}$ on the output and $L^4$ on the input. Write $a_i,b_j$ for the respective block maxima multiplied by their own density powers $3/4,1/4$. Their sequence norms are bounded by constant multiples of the original norms. After division by those density powers, the first term in brackets in (3) gives $2^{-|i-j|/20}$ or better. Sum by Hölder at each index difference. For the second term, when the input is the smaller block the quotient is $(\delta/\eta)^{1/2}\eta^{1/4}$, also summable. When the output is smaller the quotient is $\eta^{1/4}$. For fixed input block $j$ there are $O(1+V)$ admissible output indices. Thus the remaining sum is at most

$$
 C(1+V)^{1/4}\|a\|_{4/3}\sum_j b_j(2^j/n^2)^{1/4}
 \ll (1+V)^{1/4}\|a\|_{4/3}\|b\|_4.
$$

Transpose to obtain both estimates. Summing only the weaker rectangle estimate (3) stated in the path note would lose the extra factor $\eta^{1/4}$ used here.

## 2. Two possible arrangements of branching components

Use the drawing families, component collision measures $\nu_C$ and bounded marginals from §2 of the path note. For the first estimate we can assume $F\ll N^{v-1}L_N^{-k/2}$ since otherwise (1) is immediate. Restrict first to the portion inside the box and use the working subsets $Q$, of size $n$ comparable to $N$, from §2 of the path note. For degree four, [the geometric construction](../branching-and-pins/star-new.md) §1 works with a fourth mark. Its open-path and cycle estimates use fixed products with each free position in $S$ or $P$ and the same line cap $o(|S|)$. For the rotation count it still suffices to select two free positions, as each further original position determines its image. Intersect the bounded-multiplicity constructions from all marked vertices with smaller fixed initial losses. For the family with a prescribed incoming mark and all other marks in a set of size at least $N/5$, the count before omissions is at least $5^{-3}N^{w-1}$ for a component on $w$ vertices. The initial losses can again be taken arbitrarily small. This gives the required extension of both drawing properties assuming the same geometric inputs.

Suppose the comparison matrices in either orientation cost $O(B)$ on $L^4$ and $L^2$. Each branch ending in a leaf can be propagated through degree-two components in $L^4$, paying one such factor per bridge. At a single degree-four component, integrate the four arriving functions by Hölder using the bounded marginals. In the other four-leaf arrangement there are two degree-three components. Each has two leaf branches. If $f_1,f_2$ arrive at one of them and $z_3$ is the connector mark, its message $h$ toward the other is defined by

$$
 \int h(z)\phi(z)\,d\mu(z)
  =\int f_1(z_1)f_2(z_2)\phi(z_3)\,d\nu_C .
$$

Hölder with $4,4,2$ gives $\|h\|_2\ll_J\|f_1\|_4\|f_2\|_4$, even with coincident marks. Propagate it in $L^2$ along the intervening path and pair with the other message by Cauchy–Schwarz. These are all possibilities since the sum of the excesses $\deg(C)-2$ over branching vertices is the number of leaves minus two. The collision bound in (4) of the path note therefore holds in this range too, namely

$$
              C_J n^{v+1-k}(n\omega)^k B^k.                         \tag{4}
$$

For the high test of [Price v1](https://hexagonmath.org/2612.03581v1) §§26–27 with the §27.1 exclusions and §27.2 labels, take $V=T^{110}$ and $M=O(T^6)$ as in §1 of the path note. This gives $B=T^{144}$ since $6+110\cdot5/4=143.5$. The full-family lower drawing count of §3 there uses only the degree pruning and one prescribed incoming position per component. It gives $\gg n^v\omega^k$ drawings. Since each record has boundedly many color lifts, (4) gives

$$
       F\gg n^{v-1}(\omega T^{-144})^k
          \gg n^{v-1}L^{-k/2}T^{-94k},
       \qquad L=\log(2n).
$$

This proves (1) after the fixed-density restriction. A real field is handled directly by the collinear argument of the path note. If $F\ll N^{v-1}L_N^{-k/2}$, then $\omega\ll T^{144}/\sqrt L$. This recovers (27.2), which permits exponent $170$.

## 3. Once the rectangle estimate holds, no further small-class estimate is needed

This step works for **any fixed bridge tree**, assuming the same component inputs extended to its fixed number of marked vertices. Keep the graph upper bound $F\ll N^{v-1}L_N^{-k/2}$. Suppose the rectangle estimate of Price §28 has been established at the current parameter. Use §§29–30.2 and [the parameter check](../branching-and-pins/scale.md) with a target exponent $\xi>0$ for (30.1).

Apply the exclusions of §§27.1, 30.1 and 30.2 **before** trying to restrict the number of lengths. These are estimates of the total lost mass and of the number of possible allocations **per length**. Their proofs up to this point do not sum an error over lengths. Their cost is $O_\xi(\omega n^2/(\log T)^{14})$. We may impose both orientations by also deleting the reversed exclusions. On the remaining passing segments the number of possible displacement vectors at each fixed length is at most

$$
                         D_0=\exp(T^{\xi/20}).                       \tag{5}
$$

Indeed, above $\log p>X$ the number of allocations is bounded as in §27.2. On the other primes the log list cost in (30.2) and §30.2 is $O_\xi(d S^{\gamma/3}\log T)$ where $S^{\gamma/3}=T^{\xi/300}$. The unit count adds $O(d^2+d\log T)$ as in §30.3. Their sum is $o(T^{\xi/20})$. In particular from **any fixed point** at most $D_0$ segments have a prescribed length in this family.

Prune vertices of outgoing or incoming degree less than $n\omega/8$ in the remainder as in §3 of the path note. This removes $O_\xi(n/(\log T)^{14})$ points. To see it, stop if the removed set reaches $\lceil C_\xi n/(\log T)^{14}\rceil$, still $o(n)$ as $T$ grows. In at least one of the two directions half of them failed at the moment of deletion, hence also against the final remainder. The original lower bound of (26.5) across that product exceeds the degree threshold by at least $n\omega/4$ per such vertex on average, contradicting the total exclusion cost for sufficiently large $C_\xi$. By the upper estimate of (26.5) the additional cost on segments is $O_\xi(\omega n^2/(\log T)^{14})$, enlarging the deleted set to this threshold if necessary for that estimate.

Choose any fixed bridge as first coordinate. For **each** surviving length $r$ place one surviving segment of this length there. The component drawing property with prescribed incoming position gives $\gg n^{w-1}$ distinct local records on a component with $w$ vertices, keeping all other marks in the pruned set and avoiding all occupied positions except the prescribed one. In detail, before excluding those positions we have this many drawings, and bounded multiplicity at a prescribed mark. The loss of drawings is $O_J(N^{w-2})$ for $w>1$. For $w=1$ use the empty record. Keep one placement for each local record. At each subsequent bridge, there are $\gg n\omega$ possible segments avoiding occupied positions, hence $\gg n\omega/D_0$ distinct length choices by (5). Keep a placement for each. Root the two subtrees on either side of the first bridge and continue outward. All local and bridge choices use disjoint record coordinates. Thus even one occurrence of $r$ supplies at least

$$
                 c_J n^{v-1-k}(n\omega/D_0)^{k-1}
$$

full records. Summing over surviving lengths and using the assumed upper bound on $F$ gives at most

$$
     C_J n\omega D_0^{k-1}(\omega\sqrt L)^{-k}
             \ll_J n\omega D_0^{k-1}
$$

such lengths, since $\omega\sqrt L\gg1$. Their displacements therefore form a set of size at most $C_J n\omega D_0^k\le n\omega\exp(T^{\xi/10})$ for large $T$ and fixed $J$. This is exactly the list size needed for the two common-neighbor counts in §30.3, with the required total loss. This bypasses estimating the mass on lengths of multiplicity at most $nT^{-C}$ for this step. It does not apply before the allocation bounds of §§30.1–30.2 are available.

## 4. A small operator bound for the errors

We use the **§32 application** of [the box construction](../hinge-transfer/improve.md), §§1–3 and 5, assuming its arithmetic hypotheses including the actual overlap and displacement estimates there. Work after the relabeling in (31.1), with $R=T_{\rm new}^{1/10000}$ and final parameter $\omega$ (denoted $\omega_*$ in that construction). Consider the same-color comparison matrix restricted to $Z\setminus\mathcal E$. Its main part costs $O(R^{0.2625})$ on $L^4$ and $L^2$ by (2) and the path note with $V=R^{0.21}, M=O(1)$. To obtain the same bound on the entire matrix we need extra control on errors at this endpoint. A small first moment alone would not imply the error estimate below.

Here is a useful direct estimate. For a fixed rotation $u$, let $g(z)=uz+t$ range over translations of that rotation. Each match $(x,gx)$ is a paired index. For this $u$, the sets of such matches partition $Q^2$. Consider products of two parts of the match set for a motion $g$, at most $H$ products per motion. Test the normalized comparison matrix against nonnegative $f\in L^{p'}$ on rows and $h\in L^p$ on columns, $p=4$ or $2$, or their transposes. We may upper bound the entries on a product by the test of passage for the source segment alone, still normalized by $n\omega$. Expand $f,h$ by their superlevel sets on the respective parts. Let $b,c$ be the two superlevel sizes.

Suppose the all-sizes upper bound for passing segments is $R^{C}\omega n^{1/10}(bc)^{19/20}$. For a cutoff $m=ne^{-W}$, the terms where $\min(b,c)\le m$ cost, after summing all products and rotations in a list of size $D$,

$$
            O\big(R^{C}HD e^{-W/5}\big)\|f\|_{p'}\|h\|_p.           \tag{6}
$$

Indeed, with counting norms on a motion and $r=4,2,4/3$,

$$
 \int_{b(s)\le m} b(s)^{19/20}\,ds
    \le \int_0^\infty \min(m,\|f\|_{\ell^r}^r s^{-r})^{19/20}\,ds
    \ll m^{19/20-1/r}\|f\|_{\ell^r}.
$$

Use $m=n$ on the larger side. Both exponents are at least $1/5$ and their sum is $9/10$. This cancels $n^{1/10}/n$ in the normalized product bound. Bound each counting norm by the one over all matches for that motion, use Hölder over $t$ at fixed $u$ and restore the $1/n^2$ averaging to obtain (6).

On the remaining levels suppose the passing bound is $R^C\omega bc$. Integrate this by enlarging back to all levels on each product. The result is at most $R^C$ times the bilinear form of the unrestricted product matrices divided by $n$, counted with multiplicity. If every row and column meets at most $n\varepsilon$ entries of those products, this costs

$$
                    R^C\varepsilon\|f\|_{p'}\|h\|_p                 \tag{7}
$$

by Hölder, or the row and column sum test. We check this sparsity **before** imposing passage. We count all products supporting the relevant errors, including any diagonal they introduce.

* For the failures of (22.3) use the rotation lists with $\sum_u |U\cap u^{-1}U|\le n e^{-R^{0.15}}$ up to a constant, $U=Q-Q$, from the verification of (32.1) in §5 of the box construction. There is a single full product per motion. At a fixed row, the rotation and the source displacement determine the column, and conversely at a fixed column. Thus (7) applies. In (6) use $D\le\exp(T_{\rm new}^{108})$, $W=T_{\rm new}^{110}$ and the relaxed high-test bound of that same §5 on larger levels. This uses only a fixed polynomial loss in $R$.
* For heights $h(u)\le R^2$ with fewer than $ne^{-R^4}$ matches, or $h(u)\le R^{0.2}$ with fewer than $ne^{-R^{0.21}}$ matches, use (6) alone with $H=1$ and $W=R^4,R^{0.21}$ respectively. In both cases the height list gives $\log D=o(W)$.
* For the remaining middle rotations satisfying (22.3), use the partition in the first paragraph of Price §22.6. There are at most $\exp(R^{11})$ parts for each motion, so $H\le\exp(2R^{11})$. Retain only the products in the exceptional cases of §§22.4–22.5. The offset pair and the required projection are fixed on each such product. Thus **all** distinct source points in each retained product satisfy the exceptional displacement conditions after dropping passage and color. This implication from §22.6 matters for (7). The count in §22.5, summed over offsets including the one-rotation cases, is at most $n\exp(-R^{0.18})$ pairs of a rotation and source displacement. At any row or column such a pair again determines the opposite index. For fixed rotation and row or column there is only one motion and the parts are disjoint. The diagonal adds at most $D$ per index, $D\le\exp(O(d^2(R^2+1)))$. Apply (6) with $W=R^{30}$ and (7) with $\varepsilon\le\exp(-R^{0.18})+D/n$, using (22.2) on both size ranges.

All costs are $O_A(R^{-A})$ for any fixed $A>0$ because $R\le L^{0.01}$ and $d=R^{o(1)}$. The same bounds hold for subfamilies of comparisons by positivity. In particular (4) applies here with $B=R^{0.2625}$.

## 5. Consequence for the last improvement and the remaining gap

Assume $F\ll N^{v-1}L_N^{-k/2}$ and the working set has comparable size to $N$. Write $|Z\setminus\mathcal E|=\lambda\omega n^2$. Suppose $\lambda\ge R^{-0.045}$. The rectangle selection, degree truncation and independent sampling in each tree of the bridge forest in §5 of the path note use no bound on the number of leaves. With the drawing properties above, they give $\gg n^v(\omega\lambda^{1.01})^k$ injective drawings. In the union bound for the local drawing losses take $t\le4$ and choose the initial fixed loss correspondingly small. The color multiplicity is at most $R^{0.04}$ per bridge length and $\omega\sqrt L\ge R^{0.4}$. Hence (4) implies

$$
 F\gg n^{v-1}L^{-k/2}
     \big(\lambda^{2.02}R^{0.4-0.2625-0.04}\big)^k .
$$

The exponent $0.4-0.2625-0.04-2.02\cdot0.045=0.0066$ is positive. This contradicts the assumed upper bound for large $R$. Thus the fraction outside the exceptional relation is $O(R^{-0.045})$, sufficient for the $O(R^{-0.04})$ requirement in §32.4. With the same retention and arithmetic inputs, this gives the single improvement to parameter $R^{20}$ on all but $O(nR^{-0.03})$ points.

The missing step in using this repeatedly is earlier. For a special leaf family with comparison mean $q$, the other three incoming branches can each need an $L^4$ estimate. Interpolating the special branch between $L^1$ and $L^4$ then gives no positive power of $q$. In particular (2) alone does not prove the averaged length energy lower bound of §28 for four leaves. Section 3 above removes the separate need for a small-class bound at §30.3. Thus, conditional on the cited arithmetic and geometric inputs, the rectangle bound at every required working set suffices for the four-leaf iteration of §6 of the path note. The single final improvement above assumes the progression and arithmetic conclusions feeding §31. It does not establish the sharp four-leaf theorem for all slowly growing initial boxes, or a pinned distance bound.

## 6. A sufficient condition involving only one vector

There is a concrete sufficient condition for the missing step. In §28 take the enlarged high test at $T'=T^{10}$ as in §4 of the path note. Use the full retained family after §27.1, the labels of §27.2, and both directions, removing reversals of exclusions too. Thus its matrix $A$ is symmetric. Write $d=A{\bf1}$ for the normalized paired degree. Impose the following additional hypothesis at each working set with the graph upper bound.

* For at least a fixed positive probability of the uniform sieve choices, $\|d\|_8\le T^{C_0}$, with $C_0$ fixed.

This is an **extra hypothesis**. For instance a polynomial bound on $\max_x\sum_\ell a_\ell(x)^2/(n\omega_*)$, where $a_\ell(x)$ is the number of outgoing arms of color $\ell$, suffices by Cauchy–Schwarz. The moment condition allows large individual entries. We give the implication since it requires no estimate on products of matrices as an additional hypothesis, even for arbitrarily long branches.

Take $p=11/2$. The hypothesis gives a polynomial bound on $A$ on $L^p$. Indeed when the output block is smaller, its rectangle against $A$ is at most $T^{C_0}\delta^{7/8}$. Return to the estimates preceding (3) to avoid any subexponential loss. When $\delta/\eta\le e^{-V}$ use the original small-ratio bound to get $O(\delta^{9/10}\eta^{1/10})$. On the remaining ratios keep the $O(\delta)$ term and the small-match contribution $e^{o(V)-3V/20}\delta^{4/5}\eta^{1/5}$ from the path note. The latter is $O(\delta^{9/10}\eta^{1/10})$ since $\eta/\delta\le e^V$. Thus, after polynomial factors, we need only bound the minimum of $\delta^{3/4}\eta^{1/2}$ and $\delta^{7/8}$. Use the geometric mean with exponents $2/5,3/5$, giving
$$
                        \delta^{33/40}\eta^{1/5}.
$$
Since $33/40>9/11$ and $1/5>2/11$, dividing by $\delta^{9/11}\eta^{2/11}$ leaves geometric decay in the rank difference. The terms $\delta$ and $\delta^{9/10}\eta^{1/10}$ also have that property. For the reversed order the original (3) suffices. The same rank summation as before gives $\|A\|_{p\to p}\ll T^C$ for some fixed $C\ge1$. This includes every entrywise submatrix by positivity. Use $B=T^C$ below, increasing $C$ to cover all the exponents used.

At a special first leaf the output has $L^1$ bound $O(q)$, $L^p$ bound $O(B)$ and hence $L^{11/5}$ bound $O(q^{1/3}B^{2/3})$. Propagate in these last two branch exponents, using $11/5$ on the special branch. For one four-way meeting $5/11+3(2/11)=1$. For two three-way meetings propagate the pair of ordinary branches in $L^{11/4}$ after they meet, using the bounded marginals and Hölder as in §2. At the other meeting $5/11+2/11+4/11=1$. All intermediate exponents other than $p$ lie in the range of the path note. This proves its special collision estimate (5) with $\beta=1/3$.

Use its notation $\sigma,q,Y_r$ with $\omega_*$ at the enlarged cutoff. Equations (6)–(7) there, now with $\beta=1/3$, give for the first segments in lengths with $Y_r\le\tau n^{v-1-k}(n\omega_*)^{k-1}$
$$
              \sigma\ll B^{(3k-1)/4}\tau^{1/4}
                              (\omega_*\sqrt L)^{-k/2}.
$$
Take $\tau=T^{-6Ck}\rho^4$. The right side is $o(\rho)$ as $T$ grows.

For clarity the positive probability of good choices is enough. On **every** choice before the extra cutoffs the union of rectangles has passing mass $\gg\rho n^2\omega_*$ by (26.5) summed over the rectangles. The expected loss from the hit-count and line cutoffs is $o(\rho n^2\omega_*)$ by the proof of (28.3), and the §27.1 exclusions and degree pruning are uniformly negligible. Restricting to a fixed positive fraction of choices therefore still leaves expected mass $\gg\rho n^2\omega_*$, counting other choices as empty. This convention keeps the selection probability at most $w$ on each first segment.

Use the length support bound and Cauchy–Schwarz on the averaged counts exactly as in §4 of the path note. For four leaves $k\ge4$, giving
$$
        Q_w\gg T^{-6Ck}\rho^6 n^3 L\omega_*^3.
$$
For a fixed $G$ sufficiently large in terms of $C,k$, use $S=T^G$, $\delta_0=10^{-6}/G$ and the same identities $S\le L^{10^{-6}}$, $\gamma=\xi/(100G)$ in the parameter check. Choose $G\ge10^8(k+1)$ with $0.12+6Ck/G<0.60\cdot3/13$. The upper bound of [the two-orientation estimate](../hinge-transfer/next/pathmarks.md) §4.1 then forces $\eta>S^{-0.60}$. Thus §§3–5 and the iteration in the path note give $F\gg N^{v-1}L_N^{-k/2}$ whenever the additional moment hypothesis holds at the required working sets and the initial box meets this smaller exponent.

The [exact checks](check_four_leaves.py) compare 896 contractions with direct enumeration, including both branching arrangements and repeated triangle marks. They also check the exponent margins. The [output](four-leaves-results.txt) provides finite diagnostics only. In particular these checks do not verify the eighth moment hypothesis.
