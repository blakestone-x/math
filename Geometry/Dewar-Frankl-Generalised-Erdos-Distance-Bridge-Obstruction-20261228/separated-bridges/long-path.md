# A logarithmic improvement along every path of bridges

27 December 2026 · Conditional argument for independent review

Let $G$ be a fixed connected simple graph of order $v$ with $k\ge3$ bridges. Assume the tree obtained by contracting the components left after removing the bridges is a **path**. The two attachments in each internal component may coincide or differ. Write $\mathcal D_G(P)$ for the labeled edge-length lists of injective drawings on $N$ planar points and $L_N=\log(2N)$. The proposed bound is

$$
 |\mathcal D_G(P)|\gg_G N^{v-1}/L_N^p,\qquad p=(4k-3)/5.                 \tag{1}
$$

For a three-edge path the denominator is $L_N^{9/5}$. The conjectured exponent is $3/2$. We actually obtain divergence of $L_N^p|\mathcal D_G(P)|/N^{v-1}$ for fixed $G$ under the inputs below. This concerns all drawings, without a claim for arbitrary dense subfamilies.

**Scope.** We assume the incidence and arithmetic inputs in the [hinge proof map](../hinge-transfer/README.md) through the production of a segment family in [the direct sieve](../hinge-transfer/direct-sieve.md), §§1–3, with the numerical substitutions in §§3–5 here. These include substantive arguments from [Price v1](https://hexagonmath.org/pdf/2612.03581v1), §§2–21 and §§23–25. No later box improvement or iteration is used. We use the weighted incidence lemma in [the box norm note](../hinge-transfer/boxnorm.md), §1. For nonsingleton components we also use the [dense drawing theorem](../beyond-bridgeless/dense.tex) and for distinct terminals the [mixed terminal lemma](mixed-terminals.md). All these are separate dependencies. The proof below checks a transfer, without certifying those manuscripts.

## 1. A graph estimate with a single energy factor

Suppose (1) has a sequence of examples with the reverse inequality up to a fixed constant. The maximum line occupancy is $o(N)$ by drawing a spanning tree on a line. Remove the interiors of the two end components, leaving their attachment vertices. That is, replace each end component by a single vertex. Denote the internal components by $B_j$ in path order, $1\le j<k$, with sizes $w_j$, and put $h=\sum_j(w_j-1)$. The remaining graph has $k+1+h$ vertices.

As in [the two-bridge proof, §2](two-bridges.md), both end components can be filled at every pin in one common set missing an arbitrarily small fixed fraction of points, even with boundedly many forbidden positions. Use this set as ambient $P$ for the remaining graph, changing $N$ by a fixed factor. Its number $J$ of records satisfies

$$
                     J/N^h\ll N^k/L_N^p .                           \tag{2}
$$

Take a common $P_0\subseteq P$ of size at least $0.9N$. For each internal component with distinct terminals impose the mixed terminal lemma with small fixed error. For a component with a common terminal, at each $x\in P_0$ fix a family of $\gg N^{w_j-1}$ injective drawings pinned there with distinct records. This is possible by the dense theorem with sufficiently small fixed error. A singleton gives the empty record.

Use a working set $Q\subseteq P_0$ of size $n\ge cN$, $c>0$ fixed, and put $L=\log(2n)$. Keep $P$ for filling the components, applying any similarity to all sets. For a directed family $U$ of nonzero segments in $Q$ use the [connector notation](connector.md) for its colored comparison matrix $A_U$, with $b$ extra labels per length at most. Write

$$
 m=|U|,\quad \alpha=m/n^2,\quad q=n^{-3}\sum_r m_r(U)^2,\quad
 f=\|A_U\|_{2\to2}/n.
$$

Here $m_r$ counts by length alone. For $\alpha\ge L^{-2}$ we claim

$$
 \frac{J}{N^h}\gg \frac{n^k\alpha^{2k}}{q(bf)^{k-1}},
 \qquad
 \frac{J}{N^h}\gg \frac{n^k\alpha^{2k}}{(bf)^k}.                     \tag{3}
$$

If $U=X\times Y$ for disjoint sides, the right sides may both be multiplied by $\alpha^{-(k-1)/2}$.

## 2. Proof by repeating the ordered list of components

Use the extraction in [the connector proof, §2](connector.md) with fixed $0<\delta<1/100$ and the mixed terminal lemma with $a=1$. For clarity, maximize $|U\cap(X\times Y)|/(|X||Y|)^\delta$ over sides in $P_0$. Put $z=|X||Y|/N^2$. Then $z\ge(m/N^2)^{1/(1-\delta)}$ and the selected count is at least $mz^\delta$. For a complete product the original sides maximize. Trim high-degree vertices and vertices incident to too many inadmissible terminal pairs for **any** of the distinct-terminal components. The sum of their losses is below half the selected count by choosing the lemma error sufficiently small in terms of $k$ and the trimming constant. Denote the remaining count by $m'\ge mz^\delta/2$, or $m'\ge m/2$ for a complete product. Each side $S$ of size $s$ has $s\ge N/L_N^8$. The marginal $\pi_S$ of a uniform retained edge has maximum $O(1/s)$, and for each distinct-terminal component there is the coupling of the connector proof, supported on admissible pairs and bounded by $2\pi_S\otimes\pi_S$.

Traverse a uniform retained edge in a uniformly chosen initial orientation and alternate orientations thereafter. Insert between consecutive edges the components
$B_1,\ldots,B_{k-1},B_1,\ldots$ in this order, **repeating with period $k-1$**. At every transition the new edge is uniform in its phase. There are two rules at the intervening side $S$.

* For distinct terminals use their coupling, a uniform retained drawing on the chosen admissible pair, and a uniform next edge at its prescribed start. The added conditional entropy of the drawing and next edge is at least $\log m'+(w_j-2)\log N-O_G(1)$, by the pointwise probability estimate of the connector proof. The comparison kernel $K_j$ between pairs of terminal positions has norm $O_G(N^{w_j-1}s/N)$ by its row and column bounds.
* At a common terminal keep the current endpoint $x$, draw its component uniformly from the chosen rooted family, and take a uniform next edge there, independently. The kernel is diagonal on pairs $(x,x')$ and has norm $O_G(N^{w_j-1})$ since records at a fixed root do not repeat. The entropy bound is now at least $\log m'+(w_j-2)\log N+\log(N/s)-O_G(1)$. Indeed the mean log degree under $\pi_S$ is at least $\log(m'/s)$ by convexity.

The entropy bounds are averaged given the initial phase, using uniform edges at each fixed time. For a block of $k$ edges starting with the transition list $B_1,\ldots,B_{k-1}$, the chance of any unintended repeated position is $O_G(L_N^{16}/N)$. At a distinct-terminal step the next edge law given the preceding history **before sampling the new terminal** is bounded by twice uniform, and the free component positions given the terminals have atoms $O_G(1/N)$. At a common-terminal step each old position has conditional probability at most the reciprocal degree of being the new endpoint. Its expectation is at most $s/m'$ by the marginal law. The chosen rooted family has atoms $O_G(1/N)$ at other positions. A union bound proves the assertion, including coincidences between a new endpoint and a new free component vertex by their conditional independence. A shared terminal denotes just one vertex of the graph.

Consider $t$ full periods with $l=1+t(k-1)$ edges and condition on the initial phase. As in [the connector proof, §3](connector.md), the number of pairs of chains agreeing in every inserted record and every edge color is at most

$$
                   N^2 (nf)^l \prod_{\rm transitions}\|K_j\|.
$$

Use twice the drawing entropy minus the log of this bound as a lower bound on word entropy, then subtract at most $l\log b$ to remove labels. Each transition contributes, apart from the edge terms, at least $(w_j-3)\log N+\log(N/s)-O_G(1)$, since common terminals give twice the displayed saving in $\log(N/s)$. Average over the initial phase and remove conditioning. For every transition the mean of $\log(N/s)$ is $-\tfrac12\log z$.

Write $E$ for the entropy of the first edge length, equal to that at every fixed edge. Splitting the word into $t$ successive overlapping blocks with one shared edge each, the chain rule gives the upper bound

$$
             E+t(\log J+O_G(1)-E).
$$

Indeed each block has entropy at most $\log J+O_G(1)$ by the repeat estimate and the polynomial bound on the number of words including failures. Conditional entropy after the shared length can only decrease given the earlier history. Divide by $t$ and let $t$ tend to infinity for fixed sets. We get

$$
 \log J\ \ge\ E+h\log N+
 (k-1)\left(2\log(m'/N)-\log(bnf)-\tfrac12\log z\right)-O_G(1).
$$

Collision entropy gives $E\ge\log((m')^2/(n^3q))$. For the second estimate in (3) use instead $E\ge\log((m')^2/(n^3bf))$, since the sum of squared length counts on retained edges is at most $b$ times the corresponding colored sum, which is at most $bn^3f$. Thus the gain $z^{-(k-1)/2}$ absorbs the loss $z^{2k\delta}$, or is retained in full for complete products. This proves (3), with constants allowed to depend on $c$.

## 3. Comparison and reference estimates for compression

Use just length as color. The [restricted matrix estimate](../hinge-transfer/hinges.tex), §3, bounds $f$ by $O(\sqrt L+L^{2/3}q^{1/3})$ by adding reversals, which at most quadruples the energy. From (2)–(3) we therefore have

$$
        \alpha^{2k}\ll L^{-p}q(\sqrt L+L^{2/3}q^{1/3})^{k-1}.       \tag{4}
$$

For all families, including the trivial case $\alpha<L^{-2}$, put $r=(k+2)/(6k)$ and $x=(p-2(k-1)/3)/(2k)=0.05+0.1r$. Then

$$
 \alpha\ll L^{-x}\max(L^{0.1},q)^r
          \le L^{-1/12}\max(L^{0.1},q)^{1/3}.                       \tag{5}
$$

This follows by replacing $q$ on the right of (4) by the maximum. At the floor both expressions in (5) equal $L^{-0.05}$ and $r\le1/3$. Thus at areas $\alpha\gg L^{-u}$ for fixed $u<0.05$, one has $q\gg L^{1/4}\alpha^3$.

This also controls forbidden comparisons, with the **same** floor. Given at most $t n^3$ forbidden ordered comparisons within length classes, independently choose a uniform reference in each nonempty class, marking segments forbidden to that reference. If $b_i$ of $m_i$ segments are marked in class $i$, then $\mathbb E\sum_i b_i^2\le\mathbb E\sum_i m_i b_i\le t n^3$. Apply (5) to the marked family and Jensen to $(L^{0.1}+q)^{1/3}$. The sum of class means divided by $n^2$ is $O(L^{-1/12}\max(L^{0.1},t)^{1/3})$. The minimum choices satisfy the same estimate. So does the event probability for a uniform first segment among all directed nonzero segments followed by a uniform second one of its length, up to $n/(n-1)$. Segments of multiplicity at most $n$ have area $O(L^{-0.05})$ directly by (5).

## 4. Removing the need for a uniform pin cap

On $P_0$ every ordinary straight line contains $O(N/L_N^{p/(k+h)})$ points by drawing the remaining graph entirely on it and (2). For a bound independent of the number of internal vertices we argue separately. For any conjugation-stable subfield $E\subseteq\mathbb C$ and affine line $a+bE$, $b\ne0$, any outsider sees at most two points of the line per radius. Indeed three would be noncollinear, and in coordinates normalizing the line to $E$, the two perpendicular bisector equations solve for the outsider and its conjugate over $E$. This includes ordinary lines by taking $E=\mathbb R$.

In $P_0$ take the complete product between the trace of this line and its complement, with the latter as initial side. Then $q\le2\alpha$ since no length occurs more than $2n$ times. By the product improvement in (3),

$$
         \alpha^{(3k+1)/2}\ll L^{-p}\alpha
                   (\sqrt L+L^{2/3}\alpha^{1/3})^{k-1}.
$$

The $\sqrt L$ term gives exponent $(p-(k-1)/2)/((3k-1)/2)=1/5$ in the resulting upper bound on $\alpha$. The other gives $(p-2(k-1)/3)/((7k-1)/6)=6(2k+1)/(15(7k-1))>0.1$. This also covers products smaller than the threshold by the trivial bound in that case. Thus every such trace is either of size $O(NL_N^{-0.1})$ or missing only $O(NL_N^{-0.1})$ points of $P_0$. Ordinary lines must be in the first case, by $o(N)$ occupancy.

Choose a trace of **minimum cardinality among those larger than half** of $P_0$, allowing $E=\mathbb C$. Denote it by $P_*$. It is nearly full in $P_0$. The intersection of any two nearly full traces is again such a trace. Normalize two common points to $0,1$, then the intersection of the affine lines is the intersection of their two fields in those coordinates. Hence $P_*$ is contained in every nearly full trace.

For any working $Q\subseteq P_*$ of size $\gg N$, normalize two points to $0,1$ and take $F=\mathbb Q(Q)$ in the normalized coordinates. For any proper conjugation-stable subfield $E\subset F$, an affine $E$-line cannot contain $Q$ since then it would contain $0,1$ and be $E$ itself. Pulling it back to the original coordinates, it cannot have a nearly full trace in $P_0$, since that would contain $P_*$. Thus the proper subfield line cap $O(n L^{-0.1})$ holds uniformly on all the working sets. This argument does not assume in advance that $F$ is closed under conjugation.

## 5. Numerical substitutions in the arithmetic argument

Start with $P_*$. Use [the compression argument](../hinge-transfer/compression.md) conditional on the imported implications there. We specify the changes to its numerical inputs.

* The straight and proper subfield line caps give the required $O(n^2 L^{-0.1})$ deletion at richness $L^{0.1}$ by the same line incidence bounds. The rich-multiplier generation test uses area tending to one, so the exponent $1/4$ in comparisons still exceeds $0.2$. This works afresh after positive-density restrictions.
* Equations (3) and (5) of compression hold with the floor changed from $1$ to $L^{0.1}$. The loss for $O(n^3)$ or $O(n^3\log L)$ comparisons in §§5–8 is now $O(L^{-0.05})$. It still fits the common $O(L^{-0.03})$ loss in §6, and its square root is smaller than the allowed $O(L^{-0.0025})$ in §8. For the tests with costs $n^3L^{0.15}$ and $n^3L^{0.16}$ nothing changes. In §8.7 the low-class discard costs $O(L^{-0.05})$, still negligible at the entropy scale.
* The §10 and §16 reference losses at $n^3L^{0.1}$ are unchanged. In §§11–17 the exponents $0.19$ at area $L^{-0.02}$ and $0.13$ at area $L^{-0.04}$ are both retained. In §18 the witness and low-class deletions are $o(1)$ in area, as required. The §21.3 cost $O(n^3(1+L^{3\tau}))$ for $0<\tau<0.0025$ gives $O(L^{-0.05})$ in area. These substitutions are the only changes needed to the quoted numerical tests for (21.1).

For the [first sieve](../hinge-transfer/direct-sieve.md), take $a=10^{-5}$, $R=L^a$, $\eta=a/10^5$, $W=\log L$ and the other parameters there. At comparison cost $O(n^3 R^{0.09})$ the unconditioned marks now have area $O(L^{-0.05})$. This suffices for the large-discriminant case. In the other case **the sharper estimate on the specified marks must be redone**.

Use precisely the restricted marks of [short scales, §5](../hinge-transfer/short-scales.md), so $q\ll R^{0.09}$, $b\le 2^{W/2+o(W)+10\eta W}$, and $f\ll R^3$ by its equation (4) with the stated exceptional count. From (2) and the first part of (3) their area is at most

$$
 O\left(L^{[-p+0.09a+(k-1)((1/2+10\eta)\log 2+3a)]/(2k)+o(1)}\right)
 =o(L^{-0.16}).
$$

The saving before the $o(1)$ exceeds $0.18$ at $k=3$ and increases thereafter. Marks of area below $L^{-2}$ already satisfy the conclusion. The expectation calculation after (1) of the first sieve therefore applies unchanged. Import its preliminary arithmetic exclusions, list estimates, and the product estimate of its §3. At this point the only output we require is the following family $U$ in the current $Q$.

1. $\alpha\gg\omega$ where $1\ge\omega\gg\sqrt{R/L}$.
2. There are $b\le R^{0.04}$ auxiliary labels per length. The rotation ratios for all comparisons with identical colors belong to a common list of size $\le\exp(2R^{1.1})$.
3. Whenever $B,C\subseteq Q$ have sizes at least $ne^{-2R^3}$, we have $|U\cap(B\times C)|\ll\omega R^{5/2}|B||C|$.

## 6. Finishing without a box iteration

We record why those properties give $f\ll\omega R^{11/2}$. Put $D=2R^{1.1}$, $V=R^3$ and $K=ne^{-V}$. Use [the weighted incidence estimate](../hinge-transfer/boxnorm.md), §1, equation (3), for the current rotation list and the motions $g$ matching at least $K$ points. Its proof needs only $1\le D\le V$, $e^D\le n$ and $K\ge2$, all satisfied. For nonnegative weights on $Q^2$, expand the bilinear form in the two weights by integrating their level sets on each $S_g=\{(x,gx):x,gx\in Q\}$. Each comparison has a unique direct motion. Upper bound by requiring only its source segment to be in $U$.

For sizes $b_1,b_2\ge K$ of the two levels on $S_g$, their projected sizes are identical to these, so use property 3 and integrate. Cauchy–Schwarz and the weighted incidence estimate bound the cost by $O(n\omega R^{5/2}(1+V))$ times the product of the two norms. For smaller levels use $b_1 b_2$ instead. A level size $b(t)$ of a vector $F$ satisfies

$$
 \int_{b(t)\le M} b(t)\,dt\le \int_0^\infty\min(M,\|F\|_2^2/t^2)\,dt
                       \le 2\sqrt M\|F\|_2 .
$$

Use $M=K$ on the small side and $M=n$ on the other. For each rotation the sets $S_g$ partition $Q^2$ over translations, so summation by Cauchy–Schwarz gives total cost $O(ne^{D-V/2})$ times the product of the norms. This is negligible since $1/\omega$ is bounded by a fixed power of $R$. This proves the asserted norm bound without an estimate on passing density on arbitrarily small sets.

Now $\alpha\ge L^{-2}$ for large sizes. The second part of (3) gives

$$
 \frac{J}{N^h}\gg n^k\omega^k R^{-5.54k}
      \gg n^k L^{-k/2} R^{-5.04k}.
$$

This contradicts (2), since $n\asymp N$ and $p-k/2=0.3(k-2)>5.04ak$ for $k\ge3$. This proves the stated conditional improvement. The slack in this last step cannot be taken as a proof with $p=k/2$, since that change would reduce the comparison counts needed in §§3–5.

## 7. Finite diagnostics

The [checker](check_long_path.py) and [output](long-path-results.txt) compare direct enumeration with paired matrix counts for a mixture of common and distinct terminals over one and two periods. They include repeated positions, phases, labels and independent injective counts for one period. Exact rational exponent identities are checked for $3\le k\le200$. The arguments above apply symbolically for fixed $k$ and do not depend on a numerical extrapolation.
