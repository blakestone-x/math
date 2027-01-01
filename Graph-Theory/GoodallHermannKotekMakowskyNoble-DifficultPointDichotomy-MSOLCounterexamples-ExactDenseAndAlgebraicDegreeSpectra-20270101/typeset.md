# Counterexamples to the Difficult Point Dichotomy for monadic-second-order graph polynomials: natural coronas, infinite and dense easy spectra, and exact degree cutoffs

Blake Stone — January 1, 2027

## 1. Exact question and scope

Goodall, Hermann, Kotek, Makowsky and Noble [1], §1.4, define the Difficult Point Dichotomy (DPD) by two requirements on the fixed-point evaluation complexity of a univariate graph polynomial: every point is either polynomial-time evaluable or #P-hard, and the easy set is either the whole coefficient field or a subset of the nonnegative integers. Their Problem 1.6(i), printed preprint page 8, asks whether it holds for every MSOL-definable graph polynomial. Immediately above it they discuss an earlier finite-or-all easy-set conjecture for MSOL polynomials, already known false for the broader SOL class by the harmonious coloring example. The coefficient field in [1, §1.1] contains the rationals; exact field operations are used, and the polynomial-time exponent may depend on the fixed point. Our hardness statements hold in this convention and in ordinary bit complexity at every fixed algebraic point. As usual, separating easy and #P-hard sets literally uses the standard assumption \(\mathsf{FP}\ne\#\mathsf P\). Without that assumption the algorithms and reductions below are still unconditional.

The negative result for the overly broad MSOL class can be seen without encoding a Turing machine or constructing sparse hard input languages. First, an entirely ordinary graph operation gives a natural multiplicative counterexample, with only order-free monadic subset quantification and nonnegative integer coefficients. Then the more general syntax of invariant logical terms actually permits exact dense easy/hard spectra and arbitrarily prescribed algebraic-degree cutoffs. The latter examples are deliberately constructed to test the syntax, not asserted to be natural chromatic polynomials.

**Theorem 1 (natural counterexamples and a complete family).** For any fixed finite simple graph \(H\), let
\[
 P_H(G;x)=I(G\circ H;x),
 \qquad I(G;x)=\sum_{S\subseteq V(G):\,S\ {\rm independent}}x^{|S|},
\]
where \(G\circ H\) attaches a private copy of \(H\) to each base vertex and joins that vertex to all its private vertices. This polynomial is order-free MSOL-definable, of degree linear in the order of \(G\), multiplicative on disjoint unions, with nonnegative integer coefficients. Its fixed-algebraic-point evaluation is in polynomial time for
\[
 \{0\}\ \cup\ \{x:I(H;x)=0\},
\tag{1}
\]
and #P-hard at every other point. In particular even the fixed single-leaf corona gives the counterexample with easy points \(0,-1\) and hard points all others. Taking \(H=K_m\) gives the easy set \(\{0,-1/m\}\), for each \(m\ge1\). More generally any fixed finite set of negative reciprocal integers can be realized through disjoint cliques. Even the natural subclass of independence polynomials of vertex-decorated graphs therefore fails the proposed DPD.

**Theorem 2 (finite prescription and infinite spectra).**
1. For every finite set \(E\) of algebraic numbers that is closed under algebraic conjugacy, there is an order-free, disjoint-union-multiplicative MSOL graph polynomial with exactly \(E\) easy algebraic evaluation points and #P-hard evaluation elsewhere (under the separation assumption). Its degree is linear in the order. For an arbitrary finite subset of the negative rationals, it can be chosen with nonnegative integer coefficients.
2. There is an order-invariant MSOL polynomial that is an ordinary independence polynomial of a graph obtained by adjoining explicitly specified cliques, has nonnegative integer coefficients and linear degree, is easy exactly at \(0,-1,-1/2,-1/3,\dots\), and hard at all other fixed algebraic points.
3. There is an order-invariant MSOL polynomial with nonnegative integer coefficients for which both the easy and the hard rational points are dense in the negative real half-line. There is also a signed-integer version for which both are dense on the whole real line.
4. For every fixed integer \(d\ge1\), there is an order-invariant MSOL polynomial that is easy at each fixed algebraic point of degree over \(\mathbb Q\) at most \(d\), and hard at every fixed algebraic point of degree greater than \(d\). Its evaluations at every fixed rational point are easy, but evaluating at a rational point supplied as part of the input is #P-hard, even when that point is the positive integer \(n+1\) specified by the order \(n\) of the graph.

All polynomials above have polynomial degree and polynomial coefficient bit bounds. Parts 2–3 also refute the older finite-or-all proposed property, already over the rational field without using any nonreal evaluation point. The counterexamples do not refute a more limited measure-theoretic assertion about almost all complex numbers, nor the bare easy-versus-hard dichotomy without a restriction on the easy set. They show why an exception-set theorem requires more than logical definability.

## 2. Two exact elementary ingredients

### 2.1. Weighted independent-set evaluation

For every fixed nonzero algebraic number \(\lambda\), exact evaluation of \(I(G;\lambda)\) on simple graphs is #P-hard. To recall the direct proof, replace each vertex of \(G\) by a clique of \(k\) private twins; between two old cliques put all edges exactly when the two old vertices were adjacent. A chosen independent set picks either no vertex or one of \(k\) vertices from each old clique, and the chosen old vertices must be independent. Thus the resulting simple graph \(G[K_k]\) satisfies
\[
 I(G[K_k];\lambda)=I(G;k\lambda).
\tag{2}
\]
Use \(k=1,\dots,n+1\), obtaining distinct points because the field has characteristic zero and \(\lambda\ne0\). These values determine the polynomial \(I(G;x)\) of degree at most \(n=|V(G)|\) by interpolation. In particular they give \(I(G;1)\), the #P-complete counting-independent-sets problem (classical Provan–Ball [4] and its equivalent vertex-cover formulation). The graphs have polynomial order. The interpolation is also polynomial in exact binary field complexity: coefficients of \(I\) have at most \(n+1\) binary digits, the fixed number field coordinates of the powers \(k^j\lambda^j\) have polynomial bit lengths, and the Vandermonde denominators can be computed by multiplying polynomially many such differences. No sign, magnitude, root-of-unity, or nonreal exception is used in (2).

The value at \(\lambda=0\) is \(1\), including the empty graph.

### 2.2. The exact two-weight lemma

Let \(A,B\in\mathbb Z[x]\) be fixed. Define
\[
 {\cal P}_{A,B}(G;x)=
 \sum_{S\subseteq V:\,S\ {\rm independent}}
      A(x)^{|S|} B(x)^{n-|S|}.
\tag{3}
\]
Under the zero-exponent convention, this includes zero values of either activity. At a fixed algebraic \(a\):
* If \(A(a)=0\), the only contributing independent set on a nonempty graph is the empty one, giving \(B(a)^n\).
* If \(B(a)=0\), the only possible contribution on a nonempty graph is \(A(a)^n\) if \(V\) is independent and zero otherwise.
* If both are nonzero, (3) is \(B(a)^n I(G;A(a)/B(a))\), and (2) proves #P-hardness.

The empty graph is assigned value 1 in all cases, and when both activities vanish every nonempty graph gives zero. In particular the exact easy loci and complementary hard loci are the union of roots of the activity polynomials and its complement, with the possible identically zero activity cases giving only easy evaluations.

Polynomial (3) is plainly multiplicative on disjoint unions. Its formal order-free MSOL expression is
\[
 \sum_{S\subseteq V:{\rm Indep}(S)}
        \left(\prod_{v\in S} A(x)\right)
        \left(\prod_{v\in V\setminus S} B(x)\right).
\tag{4}
\]
The independent-set predicate is a first-order formula with a monadic free predicate \(S\). Both activity polynomials are fixed constants in the polynomial-ring syntax. The sum over subsets is the permitted large sum, and each product is over individual vertices. In particular there is no encoding of a cardinality by any nonmonadic variable, no order, and no graph-dependent evaluation field.

For clarity, the relevant syntax is exactly the one in Makowsky–Ravve–Kotek [2, §6.2, clauses (i),(ii),(iv),(v), footnote 7]. It begins with ring polynomials, permits ordinary ring operations, small sums and products over tuples of individual vertices satisfying a formula, and large sums over sets (when restricted to monadic relation variables). The formula for independent-set counting is already standard in that literature. The logical expression (4) is directly in this syntax, whether or not auxiliary vertex orders are permitted.

## 3. The canonical corona counterexample and all fixed corona decorations

For a fixed graph \(H\), condition an independent set of \(G\circ H\) on its chosen base vertices \(S\). Necessarily \(S\) is independent. If \(v\in S\), every vertex in its private copy of \(H\) is excluded, leaving weight \(x\) for that base vertex. If \(v\notin S\), its private copy can contain any independent set and contributes \(I(H;x)\). Therefore
\[
 I(G\circ H;x)=
 \sum_{S\ {\rm independent\ in}\ G}x^{|S|} I(H;x)^{n-|S|}.
\tag{5}
\]
This is the classical corona identity of Gutman (1992), explicitly stated in Levit–Mandrescu [3], Theorem 1.2. We credit that identity, not a new graph operation. Its unsimplified form (5) is valid at the zeros of \(I(H;x)\) too, before dividing. Applying (3) with \(A=x\), \(B=I(H;x)\) proves Theorem 1, including all exceptional points. Since \(I(H;0)=1\), the zero and the other easy points are disjoint. The graph operation and (5) show nonnegative coefficients and linear degree.

In the particularly simple whiskered case \(H=K_1\), the same polynomial has the natural nested-subset description
\[
 P_{K_1}(G;x)=\sum_{U\subseteq V(G)} I(G[U];1)x^{|U|}
 =\sum_{S\subseteq U\subseteq V(G):\,S\ {\rm independent}}x^{|U|}.
\tag{6}
\]
Indeed for each independent \(S\) the sum over \(U\supseteq S\) is \(x^{|S|}(1+x)^{n-|S|}\). Equivalently in the corona, \(U\) is the set of base sites whose vertex or private leaf was chosen; at each such site exactly one was chosen. This gives an entirely unweighted interpretation for every coefficient. At \(-1\) the answer is \((-1)^n\) for the edgeless graph of order \(n\) and zero otherwise. At \(0\) it is 1. The #P-hardness at every remaining point follows directly from (2). As \(-1\notin\mathbb N\) and there are hard points such as \(1\), this natural order-free MSOL polynomial contradicts DPD(ii) under the standard complexity separation assumption, answering the yes/no Problem 1.6(i) negatively.

This does not contradict the source's individual generalized chromatic classifications. An independence polynomial of a corona has a different enumerated combinatorial object than a generalized chromatic polynomial, and the source explicitly asks about the broader class of MSOL graph polynomials.

## 4. Prescribing finite exception sets without order

Let \(E\) be as in Theorem 2(1). Choose a nonzero polynomial \(A\in\mathbb Z[x]\) whose distinct algebraic roots are exactly \(E\): for nonempty \(E\) take the product of the distinct primitive integer minimal polynomials of its conjugacy classes; for empty \(E\) take \(A=1\). Completeness of the conjugacy classes ensures there are no additional roots. Define the graph polynomial (3) with \(B=1\). By the two-weight lemma its fixed-algebraic-point complexity has precisely the stated partition, even when the field is extended to contain more algebraic numbers. Every coefficient has polynomial bit length: the degree is at most \(n\deg A\) and the sum of absolute values of coefficients is at most \(2^n\max(1,\|A\|_1)^n\).

If \(E\) is any finite set of negative rationals, write its members as \(-p/q\) in positive coprime integers and take
\[
 A(x)=\prod_{-p/q\in E}(p+qx).
\]
This gives nonnegative integer coefficients. Thus arbitrary prescribed finite negative rational exceptional sets can occur even in the order-free positive two-state weighted subset family; there is no universal restriction to nonnegative integer points. This does not assert realization by a fixed unweighted corona for every such rational number. The ordinary unweighted clique coronas account for the reciprocal cases in Theorem 1.

## 5. Infinite and dense easy sets within the actual order-invariant syntax

This section uses the established convention of introducing an auxiliary vertex linear order, provided the polynomial result is independent of it. For example [2, §6.2, Example 6.2(iii)] explicitly uses such an order to express \(x^{k(G)}\), by taking the first representative of each component. In our examples the only order-dependent term is the initial-segment count
\[
 r(v)=\sum_{u\in V:u\le v}1 .
\tag{7}
\]
It is a small first-order-indexed sum. As \(v\) runs over the vertices the value \(r(v)\) runs exactly once over \(1,\dots,n\), so a product indexed by these ranks is exactly invariant under every choice of order. Nested products over any fixed number of vertices are allowed small products, not a product over all subsets. The number of such factors is polynomial in \(n\). Independence counting, if used, introduces one monadic large sum, as before. These facts ensure the examples are actual MSOL polynomials in the same order-invariant sense, not an appeal to arbitrary numerical computations outside the logical formalism.

### 5.1. A linear-degree ordinary graph polynomial

Define
\[
 Q(G;x)=I(G;x)\prod_{i=1}^{n}(1+ix).
\tag{8}
\]
Equivalently \(Q(G;x)\) is exactly the independence polynomial of the simple graph \(G\sqcup K_1\sqcup K_2\sqcup\cdots\sqcup K_n\). The factor is a small product over vertices \(v\), using \(i=r(v)\) in (7). Its degree is at most \(n+\alpha(G)\le2n\), and all coefficients are nonnegative integers. Even though the appended graph contains \(\Theta(n^2)\) vertices, its independence polynomial contribution has degree \(n\).

At each fixed \(a=-1/m\), \(m\in\mathbb N_{>0}\), (8) vanishes for all graphs of order \(n\ge m\). For the finitely many smaller sizes, direct enumeration evaluates it; this is polynomial time at the fixed point, exactly in the nonuniform sense of [1, §1.2]. At zero the value is 1. At every other fixed nonzero algebraic point the prefactor is nonzero for every size, computable in polynomial time, and exact evaluation of (8) allows division by it to evaluate \(I(G;a)\), which is #P-hard by (2). This proves Theorem 2(2). In particular the old finite-or-all conjecture fails even for a linear-degree nonnegative graph polynomial derived from the independence polynomial of a transparent graph modification.

### 5.2. Dense arithmetic spectra

Use instead
\[
 Q_+(G;x)=I(G;1)\prod_{i,j=1}^n\big(2i+(2j-1)x\big).
\tag{9}
\]
It is order-invariant MSOL-definable by (7) and the small product over two individual vertices; \(I(G;1)\) is simple monadic subset counting. The coefficients are nonnegative integers. For every rational number of the form \(-2i/(2j-1)\), \(i,j\ge1\), the prefactor is zero for all sufficiently large graphs. For every algebraic point not of this form it is nonzero at every graph size, and division gives \(I(G;1)\) directly. Thus the exact easy set is the negative rationals whose reduced numerator (in absolute value) is even and whose reduced denominator is odd, and the complementary algebraic points are hard. Reduction to reduced fractions preserves these parity requirements because any common divisor of an even numerator and odd denominator is odd, and conversely every reduced fraction of the specified parity already has the displayed form.

Both that rational set and its rational complement are dense on the negative real half-line. For any open interval of positive reals, take an odd denominator \(q\) sufficiently large that the interval dilated by \(q\) contains an even and an odd positive integer. The resulting fractions lie in the interval, and cancelling a common odd divisor maintains numerator parity and denominator odd. Reflect to the negative line. Hence even restricting to fixed rational points there is no finite exception set or full easy field, and no interval around a negative point isolates either computational behavior.

For dense easy and hard rational sets on the whole real line, take the signed variant
\[
 Q_{\pm}(G;x)=I(G;1)\prod_{i,j=1}^n
 [\, (2j-1)^2 x^2-4i^2\,] .
\tag{10}
\]
Its easy points are the two signs of the preceding even-numerator odd-denominator rationals, and no others. Both easy and hard rational sets are dense in all of \(\mathbb R\), including at zero. These are positive/negative graph polynomial coefficients in the integer ring allowed by [2]; no positivity is claimed for (10).

All products and powers in (8)–(10) have polynomial bit length at a fixed algebraic evaluation, because each factor is an integer linear or quadratic expression with coefficients \(O(n^2)\), their count is polynomial, and the exact field is fixed. The usual brute-force finite-size computation at each easy point is justified precisely as for (8).

## 6. Arbitrary algebraic-degree cutoffs and uniform hardness

Fix \(d\ge1\) and let
\[
 L_{d,n}(x)=
 \prod_{\substack{1\le a_d\le n\\-n\le a_0,\dots,a_{d-1}\le n}}
        (a_dx^d+a_{d-1}x^{d-1}+\cdots+a_0),\qquad
 T_d(G;x)=I(G;1)L_{d,n}(x).
\tag{11}
\]
For \(n=0\), the product is empty and \(I(G;1)=1\), so \(T_d=1\). Every factor for \(n\ge1\) is a nonzero degree-\(d\) integer polynomial. Equation (11) is order-invariant MSOL-definable. To see the signed zero coefficients without any auxiliary relation variables, use a small product over a vertex tuple of length \(d+1\), with ranks \(r(v)\), for each of the finitely many fixed vectors of signs \(\varepsilon=(\varepsilon_0,\dots,\varepsilon_{d-1})\in\{-1,0,1\}^d\). Choose \(a_j=\varepsilon_jr(v_j)\) for \(j<d\) and \(a_d=r(v_d)\); any duplicated zero coefficients give extra copies of the same nonzero factor. If exact multiplicities in (11) rather than duplicates are desired, require \(v_j\) to be the first vertex when \(\varepsilon_j=0\), a first-order predicate. Then every coefficient tuple in (11) occurs exactly once. The finite product over \(\varepsilon\) is part of the fixed syntax, since \(d\) is fixed.

If \(a\) is algebraic of degree at most \(d\), its primitive minimal integer polynomial, multiplied by a power of \(x\) if necessary so that it has degree \(d\), is one of the factors for all sufficiently large \(n\), after choosing its leading sign positive. Thus \(T_d(G;a)\) is identically zero at all graph sizes beyond a fixed threshold depending only on \(a\). It is polynomial-time evaluable at that fixed \(a\).

If \(a\) has algebraic degree greater than \(d\), no factor can vanish. Exact \(L_{d,n}(a)\) is computable in polynomial time for fixed \(d,a\), so division recovers \(I(G;1)\), yielding #P-hardness. Its degree is \(dn(2n+1)^d\), polynomial in \(n\), and the coefficient sum of absolute values is at most \(((d+1)n)^{n(2n+1)^d}\). Multiplying by \(I(G;1)\le2^n\) keeps the coefficient bit lengths polynomial. These bounds also ensure polynomial bit complexity of exact field evaluation.

Notably for \(d=1\) over the rational coefficient field every individual evaluation is easy, since every rational number has degree at most one. Indeed this is true for every fixed \(d\) over the rationals. Still there is no single uniform polynomial-time algorithm with the rational parameter as part of the input unless \(\mathsf{FP}=\#\mathsf P\). Given \(G\) on \(n\ge1\) vertices, evaluate (11) at \(a=n+1\). Each factor is nonzero because its leading term is at least \((n+1)^d\), whereas the absolute value of the sum of the lower terms is at most
\[
 n\sum_{j=0}^{d-1}(n+1)^j=(n+1)^d-1 .
\]
The integer \(L_{d,n}(n+1)\) has polynomial bit length and is computable by the same explicitly polynomial number of multiplications. A single uniform evaluation, followed by exact integer division, therefore gives the #P-complete value \(I(G;1)\). This sharpens the distinction in [1, §1.2] between the fixed-point nonuniform quantifiers and polynomial-time computation of the coefficient vector or variable-point evaluation. It does not involve a noncomputable coefficient, large hidden constant, or superpolynomial input evaluation point.

## 7. Source boundaries

[1] A. Goodall, M. Hermann, T. Kotek, J. A. Makowsky, S. D. Noble, *On the complexity of generalized chromatic polynomials*, Advances in Applied Mathematics 94 (2018), 71–102, DOI 10.1016/j.aam.2017.04.005. Primary arXiv:1701.06639, §1.1–1.4, especially Problem 1.6(i), https://arxiv.org/pdf/1701.06639 . The exact field convention, nonuniform fixed-point quantifiers, DPD clauses and the earlier finite-or-all conjecture are from this source. The paper already disproves the latter for broad SOL by the harmonious polynomial; our counterexamples are MSOL, including an order-free natural family, and distinguish the older and revised claims.

[2] J. A. Makowsky, E. V. Ravve, T. Kotek, *A logician's view of graph polynomials*, arXiv:1703.02297v2, §6.2, https://arxiv.org/pdf/1703.02297v2 . Actual clauses (i), (ii), (iv), (v) and footnote 7 define the syntax, and Example 6.2(iii) permits order-invariant auxiliary ranks. Their Theorem 7.1 and Lemma 7.2 on engineering dense *roots* via prefactors are explicitly prior; the predicates here engineer fixed-point *evaluation complexity* by the eventual-zero and exact-divisibility tests, not a first arbitrary-root construction.

[3] V. E. Levit and E. Mandrescu, *On f-symmetries of the independence polynomial*, arXiv:1303.2564, Theorem 1.2, https://arxiv.org/pdf/1303.2564 . The general corona identity there credits I. Gutman, *Independence vertex sets in some compound graphs*, Publications de l'Institut Mathématique 52 (1992), 5–9. This identity and its familiar whisker case are classical. We explicitly use them as known to determine the complexity spectrum and answer the broad DPD question, not as new independence-polynomial identities.

[4] J. S. Provan and M. O. Ball, *The complexity of counting cuts and of computing the probability that a graph is connected*, SIAM Journal on Computing 12 (1983), 777–788, DOI 10.1137/0212053. Their counting vertex covers hardness is the complement-equivalent counting independent sets problem. The weighted all-nonzero interpolation is classical in mechanism; the short direct argument (2) is given to avoid reliance on any complexity exceptions.

[5] T. Kotek, *Definability of Combinatorial Functions*, Technion PhD thesis PHD-2012-11 (June 2012), Chapter 6, Conjectures 6.1.1–6.1.2, printed p.89, https://janos.cs.technion.ac.il/RESEARCH/kotek-PhD.pdf . The earlier rational-input formulation permits a finite union of semialgebraic exceptional loci of lower dimension; in its strong form those exceptional evaluations are easy. In the univariate case such a locus is finite, so our infinite rational easy sets with hard evaluations elsewhere contradict this finite-locus formulation under the same complexity assumption.

The broader older "almost all" or weak difficult point property in other models must be phrased with its own meaning of small exceptional set: a countable set can be dense yet have zero Lebesgue measure. Nothing here contradicts that observation. The exact source question is about *all* MSOL graph polynomials under the quoted stronger DPD condition, and about an older finite-or-all easy spectrum. We do not assert a negative answer for all natural generalized chromatic polynomials or claim a failure of the bare evaluability-versus-#P-hardness alternative. Indeed every example satisfies that latter alternative exactly. The obstruction is instead the proposed restriction on the exceptional set.

Current searches for the exact source term, MSOL difficult/easy points, corona evaluation and prefactor constructions located the original question and the credited classical identities and semantic-root results, but no exact matching complexity-spectrum counterexample theorem. An independent internal mathematical reconstruction has been completed; the source definitions and relevant prior claims have been checked separately.

