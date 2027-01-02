# Relative dimension is unbounded already at Boolean dimension four

Blake Stone — January 2, 2027.

## Abstract

We answer Question 5 of Dürrschnabel, Hodor, Micek, Stumme and Trotter (2026) affirmatively. There are explicit height-two posets of Boolean dimension exactly four and unbounded relative dimension. More precisely, for every fixed integer \(d\ge2\), our posets \(P_{d,m}\) have \(2m^d\) elements, Boolean dimension at most \(d+2\), and both relative and local dimension of order \((\log m)^{d-1}\). The lower bound uses a product Hilbert kernel on geometric dominance pairs together with a dyadic rectangle decomposition of the reversal graph of a partial linear extension. A matching local realizer construction uses the same dyadic geometry. Boolean dimension four is optimal for the unbounded-relative-dimension separation, since Boolean dimension at most three implies ordinary dimension at most three.

## 1. Problem and definitions

The primary source is [D] D. Dürrschnabel, J. Hodor, P. Micek, G. Stumme, W. T. Trotter, *Relative Dimension of Posets*, arXiv:2609.05166v1, September 4, 2026, https://arxiv.org/html/2609.05166v1 . The relative dimension introduced in §1.4 is
\[
             \operatorname{rdim}(P)=\frac1{|P|}
                         \min_{\mathcal L}\sum_{L\in\mathcal L}|L|
\]
for a nonempty poset. Here \(\mathcal L\) ranges over local realizers, families of partial linear extensions (PLEs), each a linear extension on its induced domain. Every pair occurs together in at least one PLE, and each ordered incomparable pair is reversed in some PLE. All comparable pairs retain their prescribed order. The local dimension \(\operatorname{ldim}(P)\) minimizes the maximum occurrence count instead of the average, so
\[
                       \operatorname{rdim}(P)\le \operatorname{ldim}(P)
                                         \le\dim(P).
\]
A Boolean realizer consists of \(b\) linear orders on the ground set (not necessarily linear extensions), and a Boolean function on their \(b\) pair-comparison bits whose output for distinct ordered elements \(x,y\) is 1 exactly when \(x<y\) in the poset. The least such \(b\) is the Boolean dimension \(\operatorname{bdim}(P)\).

[D, §4 Question 5] asks whether there exists a sequence of posets of uniformly bounded Boolean dimension and relative dimension tending to infinity. Their preceding discussion expressly distinguishes the previously established separation with local dimension. That earlier separation does not by itself imply the one here. In particular the same [D, Theorem 2] proves bounded relative dimension of the complete graph incidence posets used for the earlier local-dimension separation.

We prove the following result.

**Theorem.** Fix an integer \(d\ge2\). For each integer \(m\ge2\), let \(P_{d,m}\) have two disjoint sets of vertices \(\{A_x:x\in[m]^d\}\) and \(\{B_y:y\in[m]^d\}\), each an antichain. Its only strict comparabilities are
\[
             A_x<B_y \quad\Longleftrightarrow\quad
                               \text{some }i\in[d]\text{ satisfies }x_i>y_i .
\tag{1}
\]
Then
\[
 \operatorname{bdim}(P_{d,m})\le d+2,\qquad
 c_d(\log m)^{d-1}\le\operatorname{rdim}(P_{d,m})
 \le\operatorname{ldim}(P_{d,m})
 \le 2+(\lceil\log_2m\rceil+1)^{d-1}
\tag{2}
\]
for a positive constant \(c_d\) depending only on \(d\). In particular for \(d=2\) the Boolean dimension is exactly four for all sufficiently large \(m\). This is the smallest possible fixed Boolean dimension permitting unbounded relative dimension.

## 2. The poset and its Boolean realizer

Relation (1) defines a partial order, since no strict chain can use more than one relation and both parts are antichains. The two copies of a grid point remain distinct vertices, even when their coordinate labels coincide. The cross pair \(A_x,B_y\) is incomparable exactly when \(x_i\le y_i\) for every \(i\); call this a dominance pair. The height is exactly two for \(m\ge2\).

Use two linear orders \(L_0,L_1\) with the entire \(A\) part before the \(B\) part in both, reversing the internal order of each part between \(L_0,L_1\). For distinct vertices, the first two bits are \((1,1)\) exactly for the ordered pair \((A_x,B_y)\), are \((0,0)\) for the opposite ordered cross pair, and differ for pairs in the same part. For each coordinate \(i\), use one further linear order \(M_i\) of all vertices by decreasing \(i\)-coordinate, taking all \(B\)-vertices before all \(A\)-vertices at a tie, with arbitrary tie-breaking within a part. Its bit on \((A_x,B_y)\) is 1 precisely when \(x_i>y_i\). The Boolean function is the AND of the first two bits and the OR of the remaining \(d\). It realizes (1), including its direction. If the convention includes identical pairs with nonstrict comparison bits, the all-ones word also evaluates to 1. Hence \(\operatorname{bdim}\le d+2\).

## 3. A weighted dominance biclique estimate

Give every incomparable cross pair the positive weight
\[
                       w(x,y)=\prod_{i=1}^d\frac1{y_i-x_i+1}
                             \quad (x_i\le y_i\text{ for all }i).
\tag{3}
\]
Its total weight is
\[
 \begin{aligned}
 W_{d,m}
   &=\sum_{x\le y}w(x,y)\\
   &=\left(\sum_{a=1}^m\sum_{b=a}^m\frac1{b-a+1}\right)^d
     =\left((m+1)H_m-m\right)^d,
 \end{aligned}
\tag{4}
\]
where \(H_m=\sum_{j=1}^m1/j\). The symbol \(\le\) in (4) is coordinatewise. In particular \(W_{d,m}\asymp_d m^d(\log m)^d\).

We show that for any nonempty sets \(U,V\subseteq[m]^d\) with \(x\le y\) for every \(x\in U,y\in V\),
\[
              \sum_{x\in U,y\in V}w(x,y)
                    \le 4^d\sqrt{|U||V|}
                    \le \frac{4^d}{2}(|U|+|V|).
\tag{5}
\]
The hypothesis is exactly that the rectangle \(U\times V\) is a biclique of the dominance graph.

For each coordinate put \(c_i=\max_{x\in U}x_i\le\min_{y\in V}y_i\). Then the maps \(x\mapsto u=c-x\), \(y\mapsto v=y-c\) are injective into \(\mathbb Z_{\ge0}^d\). The kernel in (3) becomes
\[
                    K(u,v)=\prod_{i=1}^d\frac1{u_i+v_i+1}.
\]
This is the tensor product of ordinary Hilbert matrix kernels. We supply a direct Schur bound without needing the exact Hilbert matrix operator norm. For integers \(a\ge0\) put \(p_a=(a+1)^{-1/2}\). Then
\[
 \sum_{b=0}^{\infty}\frac{p_b}{a+b+1}
 \le \frac{\sum_{b=0}^{a}(b+1)^{-1/2}}{a+1}
            +\sum_{b=a+1}^{\infty}(b+1)^{-3/2}
 \le 4p_a .
\tag{6}
\]
The first sum is at most \(2\sqrt{a+1}\) by integration, and the second at most \(2/\sqrt{a+1}\). With \(p(u)=\prod_i p_{u_i}\), multiplying these inequalities and using nonnegative summation proves
\(\sum_v K(u,v)p(v)\le4^d p(u)\); the symmetric column estimate also holds. For finite-support nonnegative vectors \(f,g\), apply Cauchy–Schwarz to the sum of
\[
 \left(K(u,v)^{1/2} f(u)\sqrt{\frac{p(v)}{p(u)}}\right)
 \left(K(u,v)^{1/2} g(v)\sqrt{\frac{p(u)}{p(v)}}\right).
\]
The two squared sums are respectively at most \(4^d\|f\|_2^2\) and \(4^d\|g\|_2^2\), so the bilinear form is at most \(4^d\|f\|_2\|g\|_2\). Take the two vectors to be indicators of the injective images of \(U,V\). This yields (5). Empty rectangles have zero weight and can always be discarded.

## 4. Every PLE has only bounded weighted reversal capacity per dyadic scale

Let \(L\) be a PLE of \(P_{d,m}\), containing \(a\) vertices from the \(A\) part and \(b\) from the \(B\) part. Its reversal edges are the cross pairs with \(B_y\) before \(A_x\) in \(L\). They are necessarily dominance pairs, since all actual comparabilities are in the opposite direction. If either part is empty there are no reversal edges.

Otherwise list the \(A\)-vertices in the order in which they appear in \(L\), indexing them \(1,\ldots,a\). For each included \(B\)-vertex, its reversal neighbors in \(A\) are exactly a suffix of this list. They may form the empty suffix. This is the standard Ferrers (difference) graph representation of reversals in height-two posets, credited to [K] below.

Put \(h=\lceil\log_2a\rceil\), pad the list to length \(2^h\) with formal dummies, and use the complete dyadic subdivision of positions. Each suffix of the real list is a contiguous integer interval, and it has a disjoint decomposition into dyadic blocks contained entirely in the suffix. Use the maximal dyadic blocks contained there. There are at most two at each of the \(h+1\) levels. For a maximal block other than the root, its dyadic parent is not contained in the contiguous suffix, so the parent crosses one of the two suffix boundaries. At a given level there are at most two such parents, each with at most one child wholly contained in the suffix if the parent is not. The root contributes at most one block. The bound \(2(h+1)\) suffices, including \(a=1\) and non-power-of-two list lengths.

For each dyadic block \(J\) occurring in at least one suffix decomposition, take the rectangle \(U_J\times V_J\), where \(U_J\) consists of the \(A\)-vertices at its positions and \(V_J\) consists of the included \(B\)-vertices whose suffix decomposition contains \(J\). Every such pair is a reversal of \(L\), hence a dominance pair. These rectangles partition its reversal edges: each suffix is partitioned into its chosen blocks. The total occurrence cost of the rectangles satisfies
\[
               \sum_J |U_J|\le a(h+1),\qquad
               \sum_J |V_J|\le 2b(h+1).
\tag{7}
\]
The first inequality is because each \(A\)-position lies in at most one dyadic block at a given level (regardless of how many \(B\)'s choose it); the second holds by the individual suffix block-count bound. Summing (5) for these rectangles and applying (7) proves
\[
 \sum_{\substack{A_x,B_y\in L\\ B_y<_L A_x}} w(x,y)
                \le 4^d (h+1)(a+b)
                \le 4^d(1+\lceil d\log_2 m\rceil)|L|.
\tag{8}
\]
The argument also proves (8) when a part is empty, since the left side is zero. This is a bound for arbitrary partial linear extensions, including ones that do not extend to a single prescribed full linear order on the same two parts.

For any local realizer \(\mathcal L\), every dominance pair must occur as \(B_y<_L A_x\) in at least one PLE. Sum their positive weights and use (8):
\[
        W_{d,m}\le \sum_{L\in\mathcal L}
                \sum_{\substack{A_x,B_y\in L\\B_y<_L A_x}}w(x,y)
           \le 4^d(1+\lceil d\log_2m\rceil)\sum_{L\in\mathcal L}|L|.
\]
Now minimize the total cost and divide by \(2m^d\), the exact size of \(P_{d,m}\). Equation (4) gives
\[
  \operatorname{rdim}(P_{d,m})\ge
   \frac{((m+1)H_m-m)^d}
                {2m^d\,4^d(1+\lceil d\log_2m\rceil)}
     \ge c_d(\log m)^{d-1}
\tag{9}
\]
for a positive constant \(c_d\), after reducing it to cover finitely many small \(m\). Thus even the average frequency is necessarily unbounded. No inference from unbounded maximum frequency is made.

## 5. Matching local realizer

Use a dyadic binary subdivision of a list of length \(2^\ell\), \(\ell=\lceil\log_2m\rceil\), padded past \(m\). The one-dimensional relation \(\{(u,v)\in[m]^2:u\le v\}\) partitions into rectangles as follows. Each internal node contributes the left-half by right-half rectangle, restricted to real positions; each real leaf contributes its singleton diagonal rectangle. Every unequal pair \(u<v\) is in the unique rectangle of the first separating node, and each equal pair in its diagonal rectangle. Every coordinate value occurs on either specified side of at most \(\ell+1\) rectangles: at most one per internal depth and one diagonal.

Take all products of these rectangles in the first \(d-1\) coordinates. Each product defines a left set \(U\subseteq[m]^{d-1}\) and right set \(V\subseteq[m]^{d-1}\), with \(u_i\le v_i\) for all their cross pairs. Omit empty products. Define one PLE containing precisely all \(A_x\) with \(x_{1:d-1}\in U\) and all \(B_y\) with \(y_{1:d-1}\in V\), leaving their last coordinates unrestricted. Order the domain by decreasing last coordinate, with the \(B\) part preceding the \(A\) part at each tie, and arbitrary order within a tied part. This is a PLE: by (1) and the fixed first-coordinate inequalities, the only comparabilities in its domain are the cross pairs with \(x_d>y_d\), and these have \(A_x\) before \(B_y\) in the specified order.

Every dominance pair has its first \(d-1\) coordinate pairs in the unique appropriate product rectangle, and its last coordinates satisfy \(x_d\le y_d\). Hence its reversal \(B_y<A_x\) occurs in this PLE. Every vertex appears in at most \((\ell+1)^{d-1}\) of the product PLEs: in each coordinate the relevant role (left if an \(A\)-vertex, right if a \(B\)-vertex) occurs in at most \(\ell+1\) input rectangles, and the product choices multiply.

Finally add two full linear extensions, both placing the whole \(A\) part before the whole \(B\) part, with their orders reversed within each part. These are genuine full linear extensions by (1); they cover all pairs, realize both orientations inside each antichain, and provide the opposite orientation for every dominant cross pair. Thus the assembled family is a local realizer with the claimed maximum frequency at most \(2+(\ell+1)^{d-1}\), completing (2).

## 6. Exact Boolean dimension threshold

For \(d=2\) the family has Boolean dimension at most four and (9) tends to infinity. Trotter and Walczak [TW, statement A and proof §2] establish the small-dimension coincidence for their reflexive convention, without the restrictive formula assumption of the older antecedent. Under the distinct-pair convention, Boolean dimension one may also describe an antichain (ordinary dimension at most two); for dimensions two and three the same ordinary-dimension bound holds, as stated explicitly in [BC, §1]. Therefore Boolean dimension at most three implies local and relative dimension at most three. Our family has Boolean dimension at least four whenever its relative dimension exceeds three, hence exactly four for all sufficiently large \(m\). This proves the affirmative answer to Question 5 at the optimal bounded Boolean-dimension threshold. Note that [TW] already gave Boolean dimension four and unbounded **local** dimension using complete graph incidence posets; the minimum threshold for the newly introduced **relative** dimension did not follow from that result.

## 7. Sources and scope

[D] above, actual §1.3–1.4 definitions, Theorem 2 on relative dimension of the incidence layers, and §4 Question 5 read directly. The present result answers that exact question, not the separate open questions on relative dimension of planar diagrams or arbitrary interval orders.

[TW] W. T. Trotter and B. Walczak, *Boolean dimension and local dimension*, arXiv:1705.09167v1 (2017), https://arxiv.org/pdf/1705.09167 , actual pp. 2–4, statements A and D and their proofs. Statement A supplies the exact small-Boolean-dimension threshold; statement D establishes earlier bounded Boolean but unbounded local dimension. We fully credit both. The earlier complete-graph incidence construction does not have unbounded relative dimension, by [D, Theorem 2].

[BC] F. Barrera-Cruz, T. Prag, H. Smith, L. Taylor and W. T. Trotter, *Comparing Dushnik-Miller Dimension, Boolean Dimension and Local Dimension*, arXiv:1710.09467, actual p. 2 of PDF, https://arxiv.org/pdf/1710.09467 . Their distinct-pair convention allows the antichain endpoint at Boolean dimension one; the stated ordinary-dimension bound for Boolean dimension at most three remains valid.

[K] R. Kim, R. R. Martin, T. Masařík, W. Shull, H. C. Smith, A. J. Uzzell and Z. Wang, *On difference graphs and the local dimension of posets*, European J. Combin. 86 (2020), 103074, arXiv:1803.08641. The Ferrers/difference-graph encoding of PLE reversals is established prior work. See also G. Damásdi, S. Felsner, A. Girão, B. Keszegh, D. Lewis, D. T. Nagy and T. Ueckerdt, *On covering numbers, Young diagrams, and the local dimension of posets*, SIAM J. Discrete Math. (2021), DOI 10.1137/20M1313684, on local biclique and Ferrers cover connections. We do not claim the first use of these graph classes in order dimension, or the Hilbert matrix inequality as a new analytic theorem. The quantitative contribution is the dominance complement family, its weighted reversal bound and matching explicit PLEs, specifically for the relative average cost in [D].

## 8. Independent verification and prior receipts

The Director, independent discovery reviewer, and independent prior reviewer each cold reconstructed the full 15,630-byte mathematical core, including the Boolean type bits, product Hilbert Schur estimate, injective grid shifts, maximal dyadic suffix partitions and occurrence accounting, weighted reversal lower bound, exact matching tensor PLE upper, and the constant Boolean-dimension threshold. All found no gap. A minor editorial distinction concerning the Boolean-dimension-one convention and its antichain exception was clarified using [BC], without changing any argument or bound.

Fresh current searches for relative dimension versus bounded Boolean dimension, dominance complements, and the actual Question 5 found [D], [TW] and the previously credited local-dimension and Ferrers-cover antecedents, and a recent answer to the separate Question 4, but no matching resolution of Question 5. Broad raw title sweeps at 07:58 and 08:05 UTC among 14,045 WRS and 5,366 AIRR records found no matching relative-dimension paper. The Director's own canonical tree at 44a1689f was likewise clear of matching Dürrschnabel, relative dimension, and Boolean relative aliases. This is scoped novelty screening, not external refereeing or exhaustive priority certification.

Final proof frozen after these receipts.
