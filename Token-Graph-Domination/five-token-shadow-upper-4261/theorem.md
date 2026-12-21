# A smaller upper correction for five-token domination

**Theorem.** For \(m\ge33\), let \(T_5=T(m,5,4)\), \(T_4=T(m,4,3)\), \(C=\binom m3\), and \(s_3(m)=\lfloor m/3\rfloor\lfloor(m+1)/3\rfloor\lfloor(m+2)/3\rfloor\). Then
\[
\gamma(F_5(K_{2,m}))
\le T_5+T_4+\frac{1-T_4/C}{2}s_3(m)+\frac16\binom m2 .
\]
In particular the asymptotic overhead above \(T_5+T_4\) is at most \(((1-t_4)/9+o(1))\binom m3\), where \(t_4=\lim T_4/\binom m3\). This improves the previously supplied \((1/4+o(1))\binom m3\) for that overhead. The [matching lower correction](../fixed-k-second-order-lower-4260/theorem.md) up to \(o(m^3)\) does not have this overhead; closing the gap remains open.

## Proof

Choose a minimum family \(\mathcal H\) of four-sets hitting every five-set of the \(m\)-point large side. Let \(\mathcal M\) be the family of triples lying in no member of \(\mathcal H\). As a three-uniform hypergraph, \(\mathcal M\) contains no \(F_5=\{123,124,345\}\). Otherwise, on these five vertices every four-set contains at least one of the three triples (their intersection is empty), so none of the four-sets belongs to \(\mathcal H\). This contradicts covering the five-set.

By the exact [Keevash–Mubayi generalized triangle theorem](https://people.maths.ox.ac.uk/keevash/papers/cancellative-stability-journal.pdf), Theorem 1.4, which improves the earlier Frankl–Füredi range, \(|\mathcal M|\le s_3(m)\) for \(m\ge33\). Let \(\mathcal P\) be a uniform relabeling of a minimum family of triples hitting every four-set. For some relabeling,
\[
|\mathcal M\setminus\mathcal P|\le(1-T_4/C)|\mathcal M|,
\]
by expectation for each fixed triple. Among \(\mathcal M\setminus\mathcal P\), greedily pair two triples sharing two vertices. Each pair is contained in one four-set, their union. At termination the remaining triples share no pair, so there are at most \(\binom m2/3\) unpaired triples. Assign each remaining triple an arbitrary one-vertex extension to a four-set. Thus at most \(|\mathcal M\setminus\mathcal P|/2+\binom m2/6\) extra four-sets are used. After adjoining them, \(\mathcal H'\) still hits all five-sets, and every triple outside \(\mathcal P\) lies in some member of \(\mathcal H'\).

Let the small side be \(\{x,y\}\). Select configurations \(\{x\}\cup H\) for \(H\in\mathcal H'\) and \(\{x,y\}\cup P\) for \(P\in\mathcal P\). Every type-zero five-set can move to a chosen four-set with \(x\). Every type-one configuration can move one of its large-side vertices to the unused small-side vertex using a triple of \(\mathcal P\) in its large-side four-set. Every unselected type-two configuration has its triple outside \(\mathcal P\), so can move \(y\) to extend that triple to a member of \(\mathcal H'\) with \(x\) retained. Hence the chosen configurations dominate. Substituting their cardinalities proves the theorem; the asymptotic statement uses \(s_3(m)/C\to 2/9\).

## A strict asymptotic gap from the comparison maximum

For minimum \(\mathcal H\) there is an absolute \(\delta>0\) such that \(|\mathcal M|\le(2/9-\delta)C\) for all sufficiently large \(m\). Suppose instead there is a sequence with \(|\mathcal M|/C\to2/9\). By Keevash–Mubayi Theorem 1.5, all but \(o(m^3)\) missing triples lie across a tripartition \(A,B,C'\), whose product of sizes must then be \(m^3/27+o(m^3)\). Hence the three part sizes are \(m/3+o(m)\), and all but \(o(m^3)\) transversal triples are missing from the four-cover's shadow.

Call a five-set with all three parts represented bad if any of its transversal triples is not in \(\mathcal M\). The number of bad five-sets is \(o(m^5)\), since each exceptional transversal extends in \(O(m^2)\) ways. A nonbad five-set of type \(2A,2B,1C'\) requires that its unique four-set not touching all three parts (the \(2A,2B\) set) belong to \(\mathcal H\). Thus almost every \(2A,2B\) four-set is selected: if not selected, every extension by a vertex of \(C'\) is bad, with \(|C'|=\Theta(m)\). Sum over part pairs. These edges have normalized density \(2/9-o(1)\) among all four-sets.

For \(U\in\binom A3\) let \(b_U,c_U\) count vertices in \(B,C'\) whose respective extensions \(U+b,\ U+c\) are unselected. If both such extensions are unselected, the five-set \(U+b+c\) is bad: every other candidate four-set contains a transversal triple. Consequently \(\sum_U b_Uc_U=o(m^5)\). Using \(b_U+c_U\le\max(|B|,|C'|)+\sqrt{b_Uc_U}\) and Cauchy, the number of selected four-sets of type \(3A,1B\) or \(3A,1C'\) is at least \(\binom{|A|}{3}\min(|B|,|C'|)-o(m^4)\). Sum over the three triple-bearing parts to get normalized density \(4/27-o(1)\), disjoint from the previous \(2/9-o(1)\). Thus the minimum four-cover would have density at least \(10/27-o(1)\). This contradicts Giraud's \(5/16+O(1/m)\) upper construction, reproduced in [Sidorenko, §2](https://arxiv.org/pdf/2009.12955). The strict shadow gap follows and improves the asymptotic overhead to \(((1-t_4)(1/9-\delta/2)+o(1))C\) for some \(\delta>0\); no numerical value of \(\delta\) is asserted.

**Source and scope.** The prior overhead is the \(C(m,4,3)\) covering-design term from [Benítez-Bobadilla, Contreras-Mendoza, Gómez-Galicia and Trujillo-Negrete, Theorem 1.4](https://arxiv.org/html/2611.15124v1#S3.SS2), whose density is asymptotically \(1/4\) in the same normalization. [Suvagiya](https://arxiv.org/abs/2612.00048) obtained exact compatible minimum covers for four tokens; this argument only improves five tokens and does not prove full compatibility. Relevant primary work checked December 21, 2026. Independent internal audit reconstructed the shadow-forbidding argument, pair repair and all configurations. Not externally peer reviewed; no priority assertion.
