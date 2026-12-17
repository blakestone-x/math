# Sharp nonlinear arithmetic Kakeya exponents from ordered colorings

**Abstract.** We determine the projection exponent for families formed by attaching translated binary cubes, each with its own new variable, to a common set of binary directions. A sufficient condition is an ordered-coloring inequality on the cube footprints. For square footprints on a complete graph core with at least seven vertices, this covers every seven-colorable graph and every graph of fractional chromatic number at most four, including graphs of unbounded chromatic number. We also treat the complete eight-vertex footprint graph in the presence of just one further core triple. The argument applies to arbitrary finitely supported laws, not only linear ones. It uses total correlation at successive splits of the measurements; a whole class of vertices can share the same entropy charge.

## 1. Measurements and the result

Use the arithmetic entropy formulation of [Pohoata–Zakharov, (3)][PZ]. There are \(n\) **core** variables \(Y_i\) and \(m\ge1\) additional variables \(D_e\), with \(e=1,\ldots,m\). Write \(Y=(Y_i)\), \(D=(D_e)\). All random variables, including an additional \(X\), are jointly finitely supported and rational-valued; no independence assumptions are made. For a family \(\mathcal A\subseteq 2^{[n]}\) of core sets containing the empty set and all singletons, and footprints \(S_e\subseteq[n]\) of size \(s\ge2\), the measurements are
\[
 A_F=X+Y_F\quad(F\in\mathcal A),\qquad
 B_{e,F}=X+D_e+Y_F\quad(F\subseteq S_e),\qquad
 Y_F=\sum_{i\in F}Y_i .
\]
Here \(Y_F\) always denotes a sum; \(Y|_F=(Y_i:i\in F)\) denotes a subtuple. Footprints may repeat, with a separate variable each time. In terms of binary directions the corresponding sets are \(F\in\mathcal A\) and \(\{n+e\}\cup F\) for \(F\subseteq S_e\). Call this direction set \(R\). Write
\[
 d=n+m,\quad Q=2^s,\quad
 U=H(Y,D),\quad V=H(X\mid Y,D),\quad M=\max\{H(A_F),H(B_{e,F})\},
\]
where the maximum is over all measurements. The exponent \(\beta(R)\) is the least constant in \(U\le\beta(R)M\).

An ordered proper coloring is a partition of \([n]\) into a list of nonempty classes, such that each footprint meets each class at most once. Let \(p_i\) be the number of classes strictly before the class of \(i\). Define
\[
 b_s(p)=\sum_{j=1}^{s-1}\binom pj,\qquad
 f_s(a)=\frac1a\sum_{j=1}^{s}\binom aj
       =1+\frac1a\sum_{p=0}^{a-1} b_s(p)
       \qquad(a\ge1).
\]
Out-of-range binomial coefficients are zero.

**Theorem 1.** Suppose \(\mathcal A\) contains all subsets of size at most \(s\), and \(f_s(n)\ge Q\). If a distribution on ordered proper colorings satisfies
\[
                     \mathbb E b_s(p_i)\le Q-1\qquad(i\in[n]),       \tag{1}
\]
then
\[
 \boxed{\displaystyle
 U+\frac1Q V\le \left(d+\frac1Q\right)M,\qquad
 \beta(R)=d+\frac1Q.}                                                \tag{2}
\]
In particular a proper coloring with \(k\) classes suffices whenever
\(f_s(k)\le 2^s\le f_s(n)\), by ordering its classes uniformly.

For \(s=2\), the footprints are the edges of a graph on the core vertices, ignoring repetitions. Now \(f_2(a)=(a+1)/2\). Thus for \(n\ge7\) the full core of sets of size at most two suffices for every seven-colorable footprint graph. We will see that (1) also covers examples with arbitrarily large chromatic number.

**Theorem 2.** For \(s=2,\ n=8\), if \(\mathcal A\) contains all sets of size at most two and **any one three-element set**, then (2) holds for arbitrary edge footprints, including all 28 pairs at once. In the latter case with one additional variable per pair the exponent is \(36+1/4\).

Theorems 1–2 give genuine joint-law bounds where the decreasing-weight certificate of [the simplicial note, §3][S] can fail. For example, take \(n=8\) and one footprint for each edge of \(K_8\) except a fixed pair. This graph has a seven-coloring. In the normalization of that certificate the weight of the empty face is \(1/4\) and the total must be \(d+1/4\). Each additional vertex occurs in just four faces, forcing weight \(1/4\) on every one by the singleton hit bound and monotonicity. This also forces the 27 footprint edges and all eight core singletons to have weight \(1/4\), more than the allowed core total \(8+1/4\) even before the empty face. The same obstruction holds with all 28 edges and the additional triple of Theorem 2.

The complete eight-vertex example with all 28 footprints and **no** extra core triple is not settled by these theorems. The rank calculations in [the linear projection theorem][W] are not used as upper bounds on arbitrary entropies.

## 2. The universal lower bound

For any core family as in the measurement setup, \(\beta(R)\ge d+1/Q\). Use independent scalar slots. In one slot set \(X=Y_i=0\) for all \(i\), and take the \(D_e\) independent uniform on \(\{1,\ldots,N\}\). In each of \(mQ\) other slots, one indexed by each additional measurement \(B_{e,F}\), take all \(d\) output variables independent uniform on that interval and set \(X=-D_e-Y_F\) so the indexed measurement vanishes. The joint output entropy over the slots is
\((m+mQd)\log N\). Every core measurement vanishes in the first slot and every additional measurement in its indexed slot. All remaining single-slot ranges have size \(O_d(N)\), so each measurement has entropy at most \(mQ\log N+O_{d,m}(1)\).

Pack the slots into a single integer for each variable by taking the same successive powers of a radix greater than twice the largest absolute single-slot value of any variable or measurement, plus one. All linear combinations defining the measurements commute with this packing, and extraction is unique on the used ranges by reduction modulo the radix and iteration. Letting \(N\) increase proves the bound. This is an anchored-slot construction as in [the earlier exponent note, §2][E].

## 3. A splitting estimate for total correlation

For a finite list of random measurements \(Z\), use the total correlation
\[
 {\rm TC}(Z)=\sum_{z\in Z}H(z)-H(Z).
\]
In sums over a list, positions are counted even if some random variables agree. This quantity is nonnegative, and cannot decrease on appending measurements. At any split into two sublists \(Z^0,Z^1\),
\[
 {\rm TC}(Z)={\rm TC}(Z^0)+{\rm TC}(Z^1)+I(Z^0;Z^1).
\]
If a tuple is determined by each child list separately, its entropy is a lower bound on the last term.

Fix an ordered proper coloring and one representative of each class. For an integer \(s\ge1\), retain just the following core sets:
\[
 \mathcal T_s=\{\varnothing\}\ \cup\
 \big\{\{v\}\cup F:\ v\in[n],\
 F\text{ consists of representatives of at most }s-1
                 \text{ classes earlier than }v\big\}.               \tag{3}
\]
The final vertex and its earlier representatives are uniquely identified by the set, so the number retained is \(1+\sum_i(1+b_s(p_i))\), with \(b_1=0\). In this section allow footprints of any sizes \(\le s\), including zero. Keep all their additional measurements. Fix any order of the vertices for the entropy chain rule, unrelated to the order of the classes, and any order of the additional variables. Write
\[
 t_i=H(Y_i\mid Y_j:j\text{ earlier in the chain}),\qquad
 h_e=H(D_e\mid Y,D_a:a\text{ earlier than }e).
\]

**Splitting lemma.** For the list \(Z\) just retained,
\[
 {\rm TC}(Z)\ \ge\
 \sum_i b_s(p_i)t_i+\sum_e(2^{|S_e|}-1)h_e .                        \tag{4}
\]

**Proof.** An empty footprint asks for no contribution; its measurement may be dropped using monotonicity of total correlation. We induct on the number of classes; with no vertices there is nothing to show. Split at the first class \(I\), with representative \(a\), and write \(L=[n]\setminus I\). Use as child zero the core sets avoiding \(I\), and child one the remaining core sets. The former give exactly the template of the same depth \(s\) on \(L\). The latter are the singleton sets in \(I\) and, for \(s\ge2\), all \(\{a\}\cup F\) for nonempty \(F\) in the template of depth \(s-1\) on \(L\).

If a footprint misses \(I\), give all its measurements to child zero. Otherwise let \(i\) be its unique vertex in \(I\); separate its measurements by absence or presence of \(i\) into children zero and one. Each child determines \(D_e\) for every split footprint: take \(B_{e,\varnothing}-X\) in child zero and \(B_{e,\{i\}}-A_{\{i\}}\) in child one. For \(s\ge2\) both children also determine the entire tuple \(Y|_L\), the latter by subtracting \(A_{\{a\}}\) from \(A_{\{a,j\}}\) for \(j\in L\). Thus the mutual information of the two children pays at least
\[
 \mathbf1_{\{s\ge2\}}\sum_{j\in L}t_j+\sum_{\text{split }e}h_e .
\]
This follows by the chain rule, since omitting conditioning variables only increases each entropy.

In child zero use the induction hypothesis with the residual footprints \(S_e\setminus I\) and \(X\) unchanged. In child one drop the singleton measurements in \(I\) other than the representative, for the estimate of that child's total correlation only. For \(s\ge2\) the remaining core is the depth \(s-1\) template with base \(X'=X+Y_a\), and the additional variables of split footprints become \(D'_e=D_e+Y_i-Y_a\), with footprints \(S_e\setminus I\). Apply induction there too. If \(s=1\), child one needs no inductive contribution since all its residual footprints are empty.

Use the restricted chain orders in both children. Each core chain entropy for a remaining vertex is at least its original \(t_j\). The corresponding additional chain entropy in either child is at least \(h_e\): further condition on all original \(Y\) and all earlier original \(D\)'s, making all shifts known and all conditioning variables of the child determined. Hence a split footprint of size \(b>0\) receives \(1+2(2^{b-1}-1)=2^b-1\) copies of \(h_e\); an unsplit one receives the full amount in child zero. For a later vertex with \(p\ge1\) earlier classes, the accumulated coefficient for \(s\ge2\) is
\[
 1+b_s(p-1)+b_{s-1}(p-1)=b_s(p)
\]
by Pascal's identity; for \(s=1\) it is zero. First-class vertices require no core contribution. This proves (4). \(\square\)

## 4. Balancing the order, and proof of Theorem 1

We first strengthen (1) to equality by changing the distribution. Write \(b=b_s\), \(c=Q-1\), and let \(p_*\) be the first nonnegative integer with \(b(p_*)\ge c\). Such an integer exists among \(0,\ldots,n-1\) by the assumption on \(f_s(n)\).

We claim the constant vector \(c\mathbf1\) belongs to the convex hull of the vectors \((b(p_i))_{i\in[n]}\) from ordered proper colorings. It suffices to show that for every list of real weights \(w_i\) there exists such a vector with
\[
                   \sum_i w_i(b(p_i)-c)\le0 .                       \tag{5}
\]
Indeed, otherwise if the constant vector is outside the hull, the vector pointing from it to a nearest point of the compact convex hull has strictly positive inner product with every displacement from the constant vector to the hull, by differentiating squared distance on segments.

Let \(P=\{i:w_i>0\}\). If \(|P|\ge p_*\), the assumed distribution gives a coloring for which the sum in (5) over \(P\) alone is nonpositive. Restrict it to \(P\), deleting empty classes; positions cannot increase. If fewer than \(p_*\) classes remain, split them further to exactly \(p_*\) nonempty classes. This still gives a nonpositive sum over \(P\) because now every position there is less than \(p_*\). Leave a list already of length at least \(p_*\) unchanged. Append all remaining vertices as singletons. Each appended vertex now has \(b(p_i)\ge c\) and nonpositive weight.

If \(|P|<p_*\), put the vertices of \(P\) first as singletons and append all other vertices as singletons in uniformly random order. Each initial position has \(b(p_i)<c\). Each remaining vertex sees on average at least the mean of \(b\) on \(0,\ldots,n-1\), since it sees the final segment of this nondecreasing list. That mean is \(f_s(n)-1\ge c\). Thus (5) holds on average and hence for some order. This proves the claim.

Take a distribution with \(\mathbb E b_s(p_i)=Q-1\) for all \(i\). For each outcome use the list in (3) with arbitrary representatives, and all the additional measurements. Its joint entropy is \(U+V\) because it determines \(X,Y,D\) and conversely. The expected number of measurements is
\[
                 1+\sum_i(1+\mathbb E b_s(p_i))+Qm=1+Qd.
\]
On averaging (4), their sum of individual entropies is at least
\[
 U+V+(Q-1)\left(\sum_i t_i+\sum_e h_e\right)=QU+V .
\]
It is at most \((1+Qd)M\), proving (2) by §2. This argument in fact only requires the supports of (3) for a distribution giving equality in (1), not the full core skeleton used to guarantee that every template is available.

**Beyond bounded chromatic number.** When \(s=2\), let the footprint graph have fractional chromatic number at most four. Equivalently, it has a distribution on independent sets covering each vertex with probability at least \(1/4\): normalize a fractional cover of weight at most four, or multiply the probabilities by four in the converse direction. Draw independent sets independently in successive rounds. Assign every vertex to the first round covering it, then discard empty rounds. All vertices are covered almost surely since there are finitely many. Each \(p_i\) is at most the number of failures before the first success at vertex \(i\), with expectation at most three. This proves (1).

For example take the shift graph on ordered pairs \((a,b)\) with \(1\le a<b\le N\), joining \((a,b)\) to \((b,c)\) whenever \(a<b<c\). Give the indices independent fair bits; pairs with first bit zero and second bit one form an independent set with the required probabilities. But in any coloring with \(k\) colors, let \(P_a\) be the set of colors on pairs beginning at \(a\). For \(a<b\), the color of \((a,b)\) belongs to \(P_a\) but not to \(P_b\); hence \(N\le2^k\). This gives unbounded chromatic number. The graph examples and the coloring argument are elementary; we make no priority claim for the graph facts.

## 5. A single extra triple: proof of Theorem 2

Write the distinguished triple as \(\{r,k,b\}\), and let \(L=[8]\setminus\{r,b\}\), of size six, containing \(k\). For compactness write \(A_i,A_{ij},A_{rkb}\) for the corresponding core measurements. We construct a list with **32 core measurements**, together with all the additional measurements. Split the core list as follows:
\[
 \begin{array}{ll}
 Z^0:&X,\ A_b,\ (A_i)_{i\in L},\ (A_{ij})_{\{i,j\}\subset L};\\
 Z^1:& A_r,\ A_{rb},\ (A_{ri})_{i\in L},\ A_{rkb}.
 \end{array}                                                        \tag{6}
\]
The first line has 23 entries and the second has nine. For each footprint:
* if it contains \(r\), separate its four measurements by absence or presence of \(r\) between \(Z^0\) and \(Z^1\);
* if it is contained in \(L\), put all four in \(Z^0\);
* if it is \(\{b,i\}\) with \(i\in L\), put all four in \(Z^1\).

Both lists determine the seven \(Y\)-variables off \(r\), and each \(D_e\) with \(r\in S_e\), as in §3. Their mutual information is at least \(\sum_{j\ne r}t_j+\sum_{r\in S_e}h_e\).

In child zero first use the complete graph core on \(L\) and the footprints contained there, as well as the residual singleton footprints from \(\{r,i\}\), \(i\in L\). By (4) with \(s=2\) and singleton classes ordered with \(k\) last, this gives core coefficients \(0,1,2,3,4,5\) on \(L\) in that order, and three copies of \(h_e\) for edges in \(L\) and one for residual singletons. To include \(A_b\) and the pairs from \(\{r,b\}\), give the previously used list also \(B_{e,\varnothing}\) from every such pair. It can only increase its total correlation. A second list consisting of \(A_b\) and the corresponding \(B_{e,\{b\}}\) determines these same \(D_e\)'s as the first list by subtraction of the anchor. Thus joining the lists pays a further \(h_e\) for every \(\{r,b\}\) footprint.

In child one split again:
\[
 \text{low core: } A_r,A_{rb};\qquad
 \text{high core: } (A_{ri})_{i\in L},A_{rkb}.
\]
For the additional measurements in this child send those with no index in \(L\) in their subscript \(F\) to the low list; send the rest to the high list. Both determine \(Y_b\), by \(A_{rb}-A_r\) and \(A_{rkb}-A_{rk}\). For an edge \(\{r,i\}\) with \(i\in L\), both determine \(D_e\) by subtracting \(A_r\) or \(A_{ri}\). For an edge \(\{b,i\}\), both determine \(D_e-Y_r\), by subtracting those same anchors from \(B_{e,\varnothing}\) or \(B_{e,\{i\}}\). The mutual information therefore pays at least \(t_b\) and one \(h_e\) for every edge of these two types: for the shifted variables further condition on all \(Y\) and all earlier \(D\)'s as in §3.

The low list contains a pair of additional measurements for every edge \(\{r,b\}\) and every edge \(\{b,i\}\) with \(i\in L\). Each pair has difference \(Y_b\); its first measurement is \(A_r+D_e\) or \(A_r+D_e-Y_r\), respectively. The core pair \(A_r,A_{rb}\) therefore gives one further \(h_e\) for each such pair by (4) at depth one on the axis \(b\). The high list has a pair for each \(\{b,i\}\), now with first measurement \(A_{rk}+D_e+Y_i-Y_r-Y_k\) and the same difference \(Y_b\). Use the core pair \(A_{rk},A_{rkb}\) to get one \(h_e\) per such pair in the high list. Any unused measurements in these child estimates can be ignored by monotonicity of total correlation.

In all, the additional variables receive exactly the required three charges each: three in child zero for \(L\)-edges; the first split and one in each child for \(r\)-edges; the second split and its two lists for the remaining edges. The core coefficients from the estimates on (6) are
\[
             0,\ 2,\ 6\quad\text{on }r,b,k,\qquad
             1,2,3,4,5\quad\text{on the five other vertices}.
\]
Permute the three distinguished roles uniformly and the other five vertices uniformly in their slots. As a second list use the complete graph core (37 measurements) and all the same footprints. By (4) with eight singleton classes, we may assign coefficients \(0,6,7\) to the distinguished triple in uniformly random order, and \(1,2,3,4,5\) to the other vertices in uniformly random order. Use (6) with probability \(4/5\) and the second list with probability \(1/5\). Each ordinary vertex has mean coefficient three, and so does each distinguished vertex because
\[
                   \frac45\frac{8}{3}+\frac15\frac{13}{3}=3 .
\]
The expected core count is \(33\), and each list determines \(X,Y,D\). As in §4 this gives \(4U+V\le(33+4m)M\). The lower bound of §2 completes the proof. \(\square\)

## Scope and references

The estimates use subadditivity, the entropy chain rule and explicitly shared measurements. No linearity, uniformity or independence of the input law is needed in the upper bounds. The proof neither classifies every possible footprint graph nor resolves all simplicial complexes. The comparison is with the stated earlier bounds and proof methods, not a claim of exhaustive literature priority. Sources checked December 17, 2026.

[PZ]: https://arxiv.org/pdf/2411.13395v1#page=2
[S]: https://github.com/blakestone-x/math/blob/5ab2099245d61378fe33fbf6fb38b5668bf123a3/Katz-Tao/simplicial-kakeya-and-graph-exponents-3494/theorem.md
[E]: https://github.com/blakestone-x/math/blob/f9e94f770096c3130acceb70b5d67a60a67423d5/Katz-Tao/exact-generalized-arithmetic-kakeya-exponents-3488/theorem.md
[W]: https://github.com/blakestone-x/math/blob/7efb47e2edddb28f26c8b4b2f4a95f3ec2b6e564/Katz-Tao/all-configurations-linear-kakeya-3507/theorem.md
