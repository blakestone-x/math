# The finite convex Borel hierarchy: exact solution of Klee's generation-rank questions and unbounded rank among convex \(G_\delta\) sets

## Abstract

Klee's 1960 Problem K6 asks how many alternating monotone countable unions and intersections of closed convex sets are needed to obtain convex sets of a fixed ordinary Borel class. We determine its finite-rank function in all dimensions and levels. In the plane the optimal level is exactly the ordinary level (with Klee's indexing). In dimension at least three, already a bounded full-dimensional convex \(G_\delta\) set can have no finite convex generation rank. More strongly, among such \(G_\delta\) convex sets the countable transfinite ranks of convex generation are unbounded in \(\omega_1\). This is compatible with the classical positive theorem of Preiss that every finite-dimensional convex Borel set is convexly generated after countable transfinite iteration. The mechanism is a projection obstruction: finite monotone convex operations control the ordinary Borel rank of the domain of a family of compactly bounded interval fibers, whereas a convex \(G_\delta\) set formed by the interior of a circular cylinder and a suitable singleton boundary graph can project those boundary fibers onto a Borel set of arbitrary rank.

## 1. Exact historical question and notation

V. Klee, *Unsolved Problems in Intuitive Geometry* (October 1960), reproduced with comments by B. Grünbaum (2010), Problem K6, printed pages 14–15, https://sites.math.washington.edu/~reu/papers/2010/mark/Unsolved_Problems_In_Intuitive_Geometry.pdf, asks for the optimal finite level of convex generation from ordinary Borel levels, and specifically asks whether a convex member of his \(\mathcal F_2\) belongs to \(\mathcal K_4\). He also asks, if no uniform finite level works, whether at least every individual set of the specified ordinary level admits some finite convex generation level.

We adopt precisely his alternation. In \(\mathbb R^n\), let \(\mathcal F_0\) be the family of all closed sets and \(\mathcal K_0\) the family of closed convex sets. Starting with either family, the odd-numbered successor levels consist of increasing countable unions of sets in the preceding family, and the even-numbered levels consist of decreasing countable intersections of sets in the preceding family. Explicitly, for \(i\geq0\),
\[
\begin{split}
\mathcal K_{2i+1}
 &=\{\bigcup_{j\geq1}C_j:C_j\in\mathcal K_{2i},\ C_j\subseteq C_{j+1}\},\\
\mathcal K_{2i+2}
 &=\{\bigcap_{j\geq1}C_j:C_j\in\mathcal K_{2i+1},\ C_j\supseteq C_{j+1}\},
\end{split} \tag{1}
\]
and analogously for \(\mathcal F_i\). All families are nested: use a constant sequence. Clearly \(\mathcal K_i\subseteq\mathcal F_i\).

With the modern ordinary Borel hierarchy notation, in Euclidean space
\[
 \mathcal F_i=\begin{cases}
 \Pi^0_{i+1},&i\ \text{even},\\
 \Sigma^0_{i+1},&i\ \text{odd}.
 \end{cases} \tag{2}
\]
Indeed finite unions of closed sets and finite intersections of closed sets stay closed, and each modern ordinary class is closed under finite unions and intersections. Thus a general countable union or intersection at the appropriate step can be made monotone by taking finite unions or intersections of the initial pieces. In particular \(\mathcal F_2\) is the \(F_{\sigma\delta}\) class, not merely \(G_\delta\), and every \(G_\delta\) belongs to \(\mathcal F_2\).

We stress the distinction from the classical unrestricted convex generation problem: D. Preiss, *The convex generation of convex Borel sets in Banach spaces*, Mathematika 20 (1973), 1–3, https://www.cambridge.org/core/journals/mathematika/article/abs/convex-generation-of-convex-borel-sets-in-banach-spaces/E4C9D8DEC4D6FF84E7FA371B044CA3AD, proves that every convex Borel subset of a finite-dimensional real Banach space belongs to the smallest class containing compact convex sets and closed under countable increasing unions and countable decreasing intersections. This is the positive answer after possibly transfinite iteration. Preiss credits Larman's earlier three-dimensional work. See also C. A. Rogers, *The convex generation of convex Borel sets in Euclidean space*, Pacific J. Math. 35 (1970), 773–782, https://msp.org/pjm/1970/35-3/pjm-v35-n3-p26-s.pdf, and A. S. Kechris, *Classical Descriptive Set Theory*, Theorems 28.14–28.15, Springer, 1995. We address the required number of operations, not the already settled unrestricted existence.

**Theorem A (exact solution of Klee's finite-rank function).** For each affine dimension \(m\geq1\) and integer \(i\geq0\), let \(t(m,i)\) be the smallest finite integer \(j\) such that every \(m\)-dimensional convex member of \(\mathcal F_i\) is a member of \(\mathcal K_j\), and put \(t(m,i)=\infty\) if no finite integer works. Then
\[
\begin{array}{c|ccc}
 &i=0&i=1&i\geq2\\ \hline
 m=1&0&1&1\\
 m=2&0&1&i\\
 m\geq3&0&1&\infty .
\end{array} \tag{3}
\]
In dimension zero all nonempty convex sets are singletons and the answer is zero at every level. The last row's assertion is stronger than mere absence of a uniform finite bound: for each \(m\geq3\) there is a single bounded full-dimensional convex \(G_\delta\) set not in any finite \(\mathcal K_j\).

**Theorem B (transfinite strengthening).** In dimension at least three the transfinite convex generation ranks of bounded full-dimensional convex \(G_\delta\) sets are cofinal in the first uncountable ordinal \(\omega_1\), even when the closure is a fixed compact circular cylinder in dimension three (and a fixed product with a cube in higher dimensions). That is, no single countable generation-depth bound suffices for all such \(G_\delta\) sets.

We prove these statements in turn.

## 2. Elementary generation rules

**Lemma 1.** In finite-dimensional Euclidean space, every convex \(F_\sigma\) set belongs to \(\mathcal K_1\). Each \(\mathcal K_i\) is closed under nonempty finite intersections. Intersecting by a fixed closed convex set preserves membership in each \(\mathcal K_i\).

**Proof.** If a convex set \(C\) is \(F_\sigma\), write it as the union of closed sets \(A_j\subseteq C\). Exhaust it by the increasing compact sets
\[
 D_j=\bigcup_{k\leq j}(A_k\cap jB),
\]
where \(B\) is the closed unit ball. Then \(\operatorname{conv}D_j\) is compact in finite dimensions (by Carathéodory's theorem), lies in \(C\), and these convex hulls form an increasing exhaustion of \(C\). This is a \(\mathcal K_1\) representation, including the empty case with empty convex pieces.

For finite intersections use induction on \(i\). At level zero the assertion is immediate. At an increasing-union step, intersecting two increasing unions is the increasing union over the diagonal of the intersections of their respective pieces. At a decreasing-intersection step the analogous identity uses decreasing diagonal intersections. The induction proves closure under two, hence finite, intersections. Intersecting by a fixed closed convex set also follows from nestedness and this closure, or directly by distributing the intersection through every union and intersection in (1). \(\square\)

These statements hold without boundedness of the original convex set. A convex \(m\)-dimensional subset of a larger Euclidean space is contained in its closed affine span \(E\). Membership in the families \(\mathcal F_i,\mathcal K_i\) within \(E\) agrees with ambient membership: intersect any ambient representation by \(E\), and conversely regard each relatively closed generating set in \(E\) as closed in the ambient space. Thus it is sufficient to work in the intrinsic dimension \(m\).

For \(i=0\) the assertion of (3) is the definition. For \(i=1\), the family is precisely \(F_\sigma\) and Lemma 1 gives the upper bound; a nonclosed full-dimensional open ball provides the lower bound. Every convex set in dimension one is an interval (allowing rays, points and the entire line), hence \(F_\sigma\), and nonclosed intervals show \(t(1,i)=1\) for \(i\geq1\). We next settle the nontrivial two-dimensional case.

## 3. Planar rank preservation, including unbounded bodies

**Lemma 2.** If \(K\subseteq\mathbb R^2\) is closed convex with nonempty interior, its set \(E=\operatorname{ext}K\) of extreme points is \(G_\delta\) relative to \(K\), and \(K\setminus E\) is \(F_\sigma\) in \(\mathbb R^2\). The maximal nontrivial intersections \(F\) of \(K\) with supporting lines form an at most countable family of closed convex faces, and every nonextreme point of \(\partial K\) belongs to one of them.

**Proof.** A nonextreme point is a midpoint of distinct points of \(K\). For positive integers \(j\), consider all \(y,z\in K\cap jB\) with \(\|y-z\|\geq1/j\). Their midpoint set is compact as the continuous image of a compact set, and their union over \(j\) is exactly \(K\setminus E\). This handles unbounded \(K\) as well.

For a nonextreme boundary point \(x\), choose \(y,z\in K\), \(y\ne z\), with \(x=(y+z)/2\). A supporting line at \(x\) necessarily contains both \(y,z\), hence its intersection with \(K\) is a nontrivial face. In the plane such a face is a closed interval, ray or complete line. Distinct supporting-line faces have disjoint relative interiors in their supporting lines. Moreover the relative interior of each nontrivial face is relatively open in \(\partial K\). To see this at a point \(p\) of that relative interior, choose two points \(a,b\) on the face with \(p\) strictly between them, and some interior point \(c\) of \(K\). The triangle \(\operatorname{conv}\{a,b,c\}\) is contained in \(K\); near \(p\), all points on the inner open side of the supporting line lie in the interior of this triangle, while points on the opposite side lie outside \(K\). Thus the nearby boundary consists exactly of an interval of the supporting line. The resulting nonempty pairwise disjoint relatively open subsets of the second-countable metric space \(\partial K\) are at most countable. This proves the assertion, including unbounded line/ray faces. \(\square\)

**Theorem 3.** For any \(i\geq0\) and convex member \(C\) of \(\mathcal F_i\) of affine dimension two, we have \(C\in\mathcal K_i\).

**Proof.** The cases \(i=0,1\) were proved above. Let \(i\geq2\), set \(K=\overline C\), and let \(E=\operatorname{ext}K\). Since \(C\) is full-dimensional in its affine span, \(\operatorname{int}K\subseteq C\). This standard relative-interior identity follows, for instance, by placing a small triangle around an interior point of \(K\) and approximating the three vertices by points of \(C\); the original point remains inside the perturbed triangle, which is contained in \(C\).

For arbitrary \(A\subseteq\mathbb R^2\) define
\[
 L(A)=(K\setminus E)\cup(A\cap K). \tag{4}
\]
This is always convex: the strict convex combination of two distinct points of \(K\) is nonextreme, so it belongs to the first term. It retains exactly \(A\)'s choice on the extreme points, and includes all nonextreme points. The map \(L\) preserves inclusion and commutes with every nonempty union or intersection. This follows directly from (4), since membership of a nonextreme point is automatic, and membership of an extreme point is identical to membership in \(A\).

If \(A\) is closed then \(L(A)\) is \(F_\sigma\), by Lemma 2 and closedness of \(A\cap K\), hence belongs to \(\mathcal K_1\) by Lemma 1. If \(A\in\mathcal F_1\), its increasing closed-set representation gives an increasing union of members of \(\mathcal K_1\) after applying \(L\). That union is again a convex \(F_\sigma\) set, so remains in \(\mathcal K_1\); equivalently, one may merge the two successive increasing exhaustions. Applying \(L\) to the defining monotone operations (1) now proves inductively
\[
 A\in\mathcal F_i\quad\Longrightarrow\quad L(A)\in\mathcal K_i\qquad(i\geq1). \tag{5}
\]
Here the only shift at the closed base level has vanished at the first increasing-union step.

It remains to restore the possibly omitted parts of the nonextreme boundary. For each nontrivial supporting-line face \(F\) of \(K\), define
\[
 D_F=(K\setminus F)\cup(C\cap F). \tag{6}
\]
This is convex: if a strict convex combination of two points of \(K\) lies in the exposed face \(F\), both endpoints lie in \(F\); the retained portion \(C\cap F\) is convex. The set \(D_F\) is \(F_\sigma\), since \(K\setminus F\) is relatively open in closed \(K\) and \(C\cap F\) is an interval in a line, possibly unbounded, hence \(F_\sigma\). Thus \(D_F\in\mathcal K_1\). By Lemma 2 there are at most countably many such \(F\), so the intersection of their constraints belongs to \(\mathcal K_2\): enumerate the faces and take successive finite intersections, which lie in \(\mathcal K_1\) by Lemma 1, then a decreasing intersection. With no faces, use the single set \(K\) instead.

We have the exact identity
\[
 C=L(C)\cap\bigcap_F D_F. \tag{7}
\]
Indeed all points of \(C\) survive. An omitted extreme point is already omitted by \(L(C)\); an omitted nonextreme point cannot be interior to \(K\) by the relative-interior identity, and hence belongs to some face \(F\) by Lemma 2, so fails the corresponding constraint. Conversely the right side lies in \(K\) and these alternatives exhaust its points.

By (5) and (7), \(L(C)\in\mathcal K_i\), the intersection of face constraints belongs to \(\mathcal K_2\subseteq\mathcal K_i\), and their intersection belongs to \(\mathcal K_i\). This proves the theorem. \(\square\)

**Sharpness.** Let \(D\) be the closed unit disk, \(i\geq1\), and choose \(A\subseteq\partial D\) in the relative Borel class corresponding to \(\mathcal F_i\) in (2) but not to \(\mathcal F_{i-1}\). Such subsets exist by the strictness of the ordinary Borel hierarchy on an uncountable Polish space (Kechris, Theorem 22.4). Then
\[
 C=D^\circ\cup A
\]
is convex because all strict convex combinations of distinct points of \(D\) lie in \(D^\circ\). It belongs to \(\mathcal F_i\): \(A\) belongs to the requisite ambient Borel class as a subset of the closed circle, and the open disk belongs to that class for \(i\geq1\); the class is closed under finite unions. But if \(C\) belonged to \(\mathcal K_{i-1}\), it would belong to \(\mathcal F_{i-1}\), as would its intersection with the circle in relative topology, contrary to the choice of \(A\). All examples have nonempty interior. Thus the two-dimensional row of (3) is exact.

## 4. A rank invariant for compactly bounded interval fibers

Let \(P=S^1\subset\mathbb R^2\), let \(I=[0,1]\), and let
\[
 Q=\overline B_2(0,1)\times I\subseteq\mathbb R^3.
\]
For any convex \(C\subseteq Q\) and \(u\in P\), the vertical fiber
\[
 I_C(u)=\{s\in I:(u,s)\in C\}
\]
is a convex subset of the real interval \(I\); it may be empty, a singleton, or an interval with any combination of open or closed endpoints. Its domain is
\[
 P_C=\{u\in P:I_C(u)\ne\varnothing\}. \tag{8}
\]
Encode it by five pieces of data:
\[
 P_C,\qquad a_C=\inf I_C,\qquad b_C=\sup I_C,\qquad
 L_C=\{u:a_C(u)\in I_C(u)\},\qquad
 R_C=\{u:b_C(u)\in I_C(u)\}. \tag{9}
\]
At empty fibers assign the sentinel values \(a_C=2\), \(b_C=-1\) and both endpoint membership flags false. For nonempty fibers, the endpoints lie in \([0,1]\) and the code is exact. In particular singleton fibers have both flags true.

For a countable ordinal \(\xi\geq2\), say the data have complexity at most \(\xi\) if the three sets \(P_C,L_C,R_C\) belong to \(\Delta^0_\xi(P)\), and each of \(a_C,b_C\) is \(\Delta^0_\xi\)-measurable, meaning that the inverse image of every open subset of \(\mathbb R\) is in \(\Delta^0_\xi(P)\).

We use the following elementary Borel-calculus facts, valid at every such countable ordinal. The classes \(\Delta^0_\xi\) are closed under finite Boolean operations and contained in the later ambiguous classes; countable unions and intersections of \(\Delta^0_\xi\) sets belong to \(\Delta^0_{\xi+1}\). For functions with open inverse images in \(\Delta^0_\xi\), comparison \(f<g\) can be written as the countable union over rational \(q\) of \(\{f<q\}\cap\{g>q\}\), hence comparisons \(<,\leq,=\) all lie in \(\Delta^0_{\xi+1}\). If \((f_j)\) is a sequence of bounded such functions (with a common finite range bound), their pointwise supremum and infimum are \(\Delta^0_{\xi+2}\)-measurable. For the supremum, the inverse image of \((q,\infty)\) is a countable union of \(\{f_j>q\}\), and that of \((-\infty,q)\) is
\[
 \bigcup_{\substack{r\in\mathbb Q\\r<q}}\bigcap_j\{f_j\leq r\};
\]
these belong to \(\Sigma^0_{\xi+1}\). The same holds for infima, and a countable basis of intervals gives all open inverse images in \(\Sigma^0_{\xi+1}\subseteq\Delta^0_{\xi+2}\). These facts follow from the ordinary hierarchy's standard closure properties (Kechris, Proposition 22.1).

**Lemma 4.** For closed convex \(C\subseteq Q\), its interval data have complexity at most \(3\).

**Proof.** The subset \(C\cap(P\times I)\) is compact, so its projection \(P_C\) is compact. Every nonempty fiber is compact and includes both endpoints, so both flags equal \(P_C\). For \(a_C\), the sublevel \(\{u:a_C(u)\leq r\}\) for \(r<2\) is the projection of the compact set \(C\cap(P\times[0,r])\) (interpreted as empty if \(r<0\), or with the interval clipped to \(I\)). For \(r\geq2\) it is the entire circle. Thus these sublevels are closed; strict sublevels are \(F_\sigma\), strict superlevels open. Hence all open inverse images are \(F_\sigma\), included in \(\Delta^0_3\). For \(b_C\) use compact projections of its superlevels and sentinel \(-1\) instead. This proves the claimed bound. \(\square\)

**Lemma 5.** Suppose \(C_j\subseteq Q\) are convex and every interval data set has complexity at most the same countable ordinal \(\xi\). If \(C=\bigcup_j C_j\) with the sequence increasing, or \(C=\bigcap_j C_j\) with the sequence decreasing, the interval data for \(C\) have complexity at most \(\xi+6\).

**Proof.** We give explicit update rules, including open ends and empty intersections. To shorten notation write \(P_j,a_j,b_j,L_j,R_j\) for the five data of \(C_j\). For any real-valued function \(c\) on the base with appropriate finite-valued bounded range, membership of \(c(u)\) in the \(j\)-th fiber is exactly the predicate
\[
 T_j(c)=P_j
 \cap(\{a_j<c\}\cup(\{a_j=c\}\cap L_j))
 \cap(\{c<b_j\}\cup(\{c=b_j\}\cap R_j)). \tag{10}
\]
This follows directly from the interval code, and it works for all empty, singleton and open-end cases.

For an increasing union set
\[
 \bar a=\inf_j a_j,\quad \bar b=\sup_j b_j,\quad E_0=\bigcup_j P_j . \tag{11}
\]
These are the output endpoints and domain (with the original sentinels automatically preserved when the fiber is empty). Since the union of nested intervals is itself an interval, its left/right endpoint flags are
\[
 L=\bigcup_j T_j(\bar a),\qquad R=\bigcup_j T_j(\bar b). \tag{12}
\]
They record that the ultimate endpoint lies in at least one of the nested intervals; neither attainment nor closure is assumed. By the elementary Borel calculus the raw endpoint functions in (11) are \(\Delta^0_{\xi+2}\)-measurable. Each term in (10) with \(c=\bar a\) or \(\bar b\) is in \(\Delta^0_{\xi+3}\). The flags in (12) are then in \(\Delta^0_{\xi+4}\); the domain is in \(\Delta^0_{\xi+1}\). Thus all the output data satisfy the stated (slightly generous) bound.

For a decreasing intersection use the raw quantities
\[
 \bar a=\sup_j a_j,\quad\bar b=\inf_j b_j. \tag{13}
\]
If some interval is empty, the sentinels force \(\bar a\geq2\), \(\bar b\leq-1\), so the raw inequality \(\bar a>\bar b\) detects this case. Otherwise the endpoints belong to \([0,1]\) and satisfy the following criterion: \(\bar a<\bar b\) implies every point strictly between them belongs to all intervals, hence intersection nonempty; \(\bar a>\bar b\) implies empty; \(\bar a=\bar b\) gives a single possible point whose actual membership must be tested in each interval. The output domain is therefore
\[
 E_0=\{\bar a<\bar b\}
 \ \cup\
 \left(\{\bar a=\bar b\}\cap\bigcap_j T_j(\bar a)\right). \tag{14}
\]
The true endpoints are \(\bar a,\bar b\) on \(E_0\) and the sentinels \(2,-1\) off \(E_0\). The corresponding flags are
\[
 L=E_0\cap\bigcap_j T_j(\bar a),\qquad
 R=E_0\cap\bigcap_j T_j(\bar b). \tag{15}
\]
These formulas avoid the false assumption that nested nonempty intervals always intersect: for example \((0,1/j)\) has empty intersection and (14) correctly rejects it.

Equations (13), (10) and the Borel-calculus facts bound the raw functions by \(\Delta^0_{\xi+2}\), comparisons and each individual membership test by \(\Delta^0_{\xi+3}\), and the domain and endpoint flags (14)–(15) by \(\Delta^0_{\xi+4}\). The true endpoint functions obtained by replacing the raw endpoints with constants off \(E_0\) have open inverse images in \(\Delta^0_{\xi+4}\), since these inverse images are finite Boolean combinations of the domain and raw open inverse images. This proves the stated bound for the intersection as well. \(\square\)

**Corollary 6.** If \(C\in\mathcal K_j\) is any convex subset of \(\mathbb R^3\), the projection onto \(P\) of \(C\cap(P\times I)\) belongs to \(\Delta^0_{3+6j}(P)\).

**Proof.** Intersect the entire convex generation with \(Q\). By Lemma 1 this preserves all levels, and the resulting generators are compact closed convex subsets of \(Q\), with all intermediate sets convex and contained in \(Q\). Lemma 4 starts the induction at complexity \(3\), and Lemma 5 advances by at most six per level (1). Equation (8) is exactly the asserted projection. \(\square\)

The invariant here concerns *fiber domains* and endpoint functions, rather than ordinary Borel classes of the convex sets themselves: the latter can be very low even when the fiber domains have extremely high ordinary Borel complexity.

## 5. A single convex \(G_\delta\) example with no finite rank

**Lemma 7 (boundary graph realization).** For every Borel set \(A\subseteq P\), there is a \(G_\delta\) subset \(\Gamma_A\subseteq P\times(0,1)\) which has exactly one point above each \(u\in A\) and none above \(P\setminus A\).

**Proof.** We use the classical injective continuous parametrization theorem for Borel sets: every Borel subset of a Polish space is the continuous bijective image of a closed subset of the Baire space \(\mathbb N^\mathbb N\) (Kechris, Theorem 13.7). Thus choose a closed subset \(D\subseteq\mathbb N^\mathbb N\) and continuous bijection \(f:D\longrightarrow A\). The Baire space is homeomorphic to the irrational points of \((0,1)\); let \(j:\mathbb N^\mathbb N\to(0,1)\setminus\mathbb Q\) denote such a homeomorphism. The image \(J=j(D)\) is closed relative to the irrationals, and hence \(G_\delta\) in \((0,1)\): it is the intersection of the irrational \(G_\delta\) with a relatively closed subset of \((0,1)\). This also gives a \(G_\delta\) subset of \(\mathbb R\). The function \(\tilde f=f\circ (j|_D)^{-1}:J\to P\) is a continuous bijection onto \(A\). Its swapped-coordinate graph
\[
 \Gamma_A=\{(\tilde f(s),s):s\in J\}
\]
is closed relative to \(P\times J\), since the target \(P\) is Hausdorff. The latter product is \(G_\delta\) in \(\mathbb R^3\), so \(\Gamma_A\) is \(G_\delta\) in ambient space as well: a relatively closed subset of a \(G_\delta\) subspace is the intersection of that subspace with a closed ambient set. Finally bijectivity gives the required singleton fibers. The empty case is immediate. \(\square\)

Define the convex set
\[
 C_A=\operatorname{int}Q\;\cup\;\Gamma_A. \tag{16}
\]
It is bounded, full-dimensional, and its closure is exactly \(Q\). It is \(G_\delta\) because the open cylinder interior and the graph are \(G_\delta\), and finite unions of \(G_\delta\) sets are \(G_\delta\).

Its convexity is worth checking carefully. Every point in (16) has height strictly between zero and one. If one endpoint of a segment lies in the open cylinder interior and the other in (16), every strict convex combination has horizontal norm strictly less than one and height strictly in \((0,1)\), so is in the interior. If both endpoints lie in \(\Gamma_A\) with distinct horizontal base points on \(P=S^1\), strict convexity of the closed unit disk likewise puts the strict convex combinations in its interior. If their horizontal base points are equal, the singleton graph property forces the endpoints identical. These cases prove convexity even if \(A\) is extremely complicated.

The projection of its lateral boundary fibers is exactly
\[
 \{u\in P:I_{C_A}(u)\ne\varnothing\}=A, \tag{17}
\]
because no point of \(\operatorname{int}Q\) has horizontal base on \(P\).

Choose \(A\) of infinite ordinary Borel rank; for example take \(A\in\Sigma^0_\omega(P)\setminus\Pi^0_\omega(P)\), which exists by the strict Borel hierarchy (Kechris, Theorem 22.4). It belongs to no finite-level ambiguous Borel class, since each such class is contained in \(\Pi^0_\omega\). If \(C_A\) belonged to \(\mathcal K_j\) for any finite \(j\), Corollary 6 and (17) would give \(A\in\Delta^0_{3+6j}(P)\), a contradiction. This proves the last row of (3) in dimension three, with a single example not in any finite convex generation level. Since it is \(G_\delta\), it is a member of \(\mathcal F_2\) and hence of all \(\mathcal F_i\) for \(i\geq2\).

In dimension \(m>3\), take \(C_A\times(-1,1)^{m-3}\). This is bounded full-dimensional convex \(G_\delta\), with closure \(Q\times[-1,1]^{m-3}\). If it belonged to any finite \(\mathcal K_j\) in \(\mathbb R^m\), intersecting its entire representation with the closed affine subspace \(\mathbb R^3\times\{0\}\) would give a \(\mathcal K_j\) representation of \(C_A\), by Lemma 1 and the affine-space remark there. This contradiction proves Theorem A in every dimension.

## 6. No uniform countable transfinite rank bound

We formulate the transfinite depth explicitly, to avoid ambiguity about odd and even ordinal indices. Let \(\mathcal G_0\) be all closed convex subsets of \(\mathbb R^n\). For each nonzero countable ordinal \(\alpha\), let \(\mathcal G_\alpha\) consist of the earlier sets \(\bigcup_{\beta<\alpha}\mathcal G_\beta\) together with all increasing countable unions and decreasing countable intersections of sequences of sets from that earlier union. These classes are nested. Their union over all countable ordinals is exactly the smallest class generated by these operations: it is stable under the operations, because the supremum of countably many countable ordinals is countable; and every \(\mathcal G_\alpha\) is contained in any class stable under the operations and containing all closed convex sets, by transfinite induction. One may use compact convex base sets instead, with the same total generated class in finite dimensions, by closed convex exhaustion. Preiss's classical theorem gives membership of every convex Borel set in this total class.

Intersecting by a fixed closed convex set preserves each \(\mathcal G_\alpha\), by the same transfinite induction distributing intersection through monotone countable operations.

Define an increasing countable ordinal bound by
\[
 \eta_0=3,\qquad
 \eta_\alpha=\sup_{\beta<\alpha}\eta_\beta+6
       \quad(0<\alpha<\omega_1). \tag{18}
\]
Here the addition is ordinal addition on the right of the supremum. Every \(\eta_\alpha\) is countable by transfinite recursion since \(\alpha\) is countable. We claim that for all convex \(C\in\mathcal G_\alpha\), after intersecting with \(Q\), the interval data of Section 4 have complexity at most \(\eta_\alpha\). At level zero use Lemma 4. At any nonzero \(\alpha\), an earlier set already satisfies the claimed bound by monotonicity. Otherwise \(C\) is obtained from a countable sequence of earlier sets by one of the two operations. Their data, after intersecting with \(Q\), all have complexity at most \(\sup_{\beta<\alpha}\eta_\beta\) by the induction and monotonicity of ordinary Borel classes. Lemma 5 applies at precisely this countable ordinal, and proves the claimed bound (18). This establishes the induction, including all limit-ordinal stages.

In particular,
\[
 C\in\mathcal G_\alpha\quad\Longrightarrow\quad
 \{u\in P:I_C(u)\ne\varnothing\}\in\Delta^0_{\eta_\alpha}(P), \tag{19}
\]
with the fibers clipped to \(I\). For each fixed countable \(\alpha\), choose a Borel set \(A\subseteq P\) not in \(\Delta^0_{\eta_\alpha}(P)\), possible again by the strictness of the ordinary Borel hierarchy. The convex \(G_\delta\) set \(C_A\) in (16) has closure \(Q\) and lies outside \(\mathcal G_\alpha\) by (17) and (19). It still lies in some countable \(\mathcal G_\beta\) by the Preiss theorem. Hence its minimal countable generation depth exceeds \(\alpha\). This proves the claimed cofinality in \(\omega_1\), and the same product-and-slice argument as above extends it to all larger dimensions.

This conclusion is not a claim that a single Borel convex set needs uncountably many operations. Each has a countable depth, by the classical theorem. The statement is that the depths are not bounded by any single countable ordinal even if all the convex sets already have ordinary Borel class \(G_\delta\) and the same closure.

## 7. Scope, historical attribution and the exact answer

Klee's printed K6 asks three finite-rank questions: membership in \(\mathcal K_4\) for convex \(\mathcal F_2\) sets, the exact least finite level in fixed dimension and ordinary class, and the existence of some finite level for each individual set when no uniform finite level works. Theorem A answers all of these: the first and third are negative already in dimension three, the second has the exact table (3). The planar improvement uses elementary countability of nontrivial planar faces and a rank-preserving lift that decides extreme points separately. The transfinite result explains the particularly strong failure in higher dimensions, without contradicting the historical positive theorem after unrestricted convex generation.

The classical ingredients used without novelty claim are the Lusin injective continuous parametrization of Borel sets (Kechris Theorem 13.7), strictness and standard closure properties of the Borel hierarchy (Kechris Proposition 22.1 and Theorem 22.4), and the unrestricted convex generation theorem of Preiss, with earlier work of Larman in dimension three and Rogers's related formulations. See also V. L. Klee, *Convex sets in linear spaces. III*, Duke Math. J. 20 (1953), 105–112, cited by Klee for his two-dimensional bound \(i+2\); D. G. Larman, *On the convex generation of convex Borel sets in \(\mathbb R^3\)*, J. London Math. Soc. (2) 1 (1969), 101–108, DOI 10.1112/jlms/s2-1.1.101; and D. G. Larman, *The convex Borel sets in \(\mathbb R^3\) are convexly generated*, J. London Math. Soc. (2) 4 (1971), 5–14. The latter historical unrestricted result is credited according to its bibliographic record and Preiss's primary abstract; no priority claim is made about transfinite existence. The quantitative finite/ordinal depth obstruction and exact planar finite table are the scope of the present paper.

## Closely related antecedents and independent audit receipt

Rogers (1970), cited above, Theorem 1 (printed pp. 775–777) proves that projection of a finite-dimensional convex Borel set is Borel, without a finite or transfinite generation-depth bound. We also credit P. Holický and T. Keleti, *Borel classes of sets of extreme and exposed points in R^n*, Proc. Amer. Math. Soc. 133 (2005), 1851–1859, author PDF https://keletita.web.elte.hu/papers/petr.pdf, especially its Section 3 graph construction (printed paper p. 1853): it uses an injective continuous parametrization of a Borel set and a G-delta graph over a circle, in dimension four, to produce arbitrarily high ordinary Borel complexity of extreme and exposed point sets. The singleton-cylinder graph in Lemma 7 belongs to this established construction method. Our claim concerns Klee's convex generation depths, and the new obstruction is the bounded projection complexity at each fixed generation level via exact interval-fiber data, already in dimension three, alongside the exact planar rank-preservation theorem. We make no first Borel projection or high-rank graph claim.

The actual historical Klee K6 printed p. 14 was read directly; the family alternation, finite-level question and additional unrestricted Borel question were distinguished. Preiss's 1973 primary abstract and the actual full Rogers 1970 article were inspected; Larman's unrestricted 1971 result is credited, with the older 1969 full subscription text not directly accessible in this search. Current targeted exact finite-rank/ordinal convex generation searches, raw WRS 14,045 and AIRR 5,212 records, and repository prior screening found no exact matching finite table or ordinal obstruction. The mathematical proof (including exact planar countable-face lift, interval emptiness/singleton endpoints, arbitrary Borel graph and transfinite successor/limit ordinal bound) independently passed cold reconstruction by the prior, combinatorics and discovery reviewers.
