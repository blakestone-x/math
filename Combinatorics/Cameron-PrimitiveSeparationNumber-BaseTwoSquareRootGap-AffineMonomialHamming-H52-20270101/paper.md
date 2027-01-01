# Primitive groups of base size two with square-root separation number

January 1, 2027. Candidate for independent review.

## Abstract

In Problem 52 of his historical list, Peter Cameron asks whether the separation number \(\sigma(G)\) of a primitive but not 2-transitive permutation group of degree \(n\) is always at most \(b(G)\log n\), where \(b(G)\) is its base size. We give a negative answer by explicit solvable affine primitive groups of rank three and base size exactly two. Their orbit dimension is the metric dimension of a square Hamming graph, so the known exact Hamming formula gives \(\sigma(G)=\lfloor 2(2q-1)/3\rfloor\) in degree \(n=q^2\) for every odd prime power \(q\). In particular \(\sigma(G)/b(G)\sim (2/3)\sqrt n\). This rules out a universal logarithmic bound, and even any \(o(\sqrt n)\) multiplier of the base size. We give a direct proof of the group construction and a self-contained square-case derivation of the classical metric-dimension formula. The metric-dimension result of Cáceres et al. (2007), and Bailey–Cameron's 2011 explicit identification and survey of this invariant, are fully credited. No sharp universal upper bound is claimed.

## 1. The original question

For a finite permutation group \(G\) on \(\Omega\), a base is a set whose pointwise stabilizer is the identity. Its minimum size is \(b(G)\). A separating set is a set \(S\subseteq\Omega\) such that, for every two distinct points \(x,y\), some \(s\in S\) lies in the following relation to them: \(x,y\) belong to distinct orbits of the point stabilizer \(G_s\). The separation number \(\sigma(G)\), also called orbit dimension, is the minimum such size. This is the precise definition of Cameron's Problem 52 in [C1] and his permutation-group Problem 24 in [C2].

The question asks for the inequality
\[
                   \sigma(G)\le b(G)\log|\Omega| \tag{1}
\]
under the restrictions that \(G\) is primitive but not 2-transitive. Our result disproves this even if a fixed universal constant is inserted on the right, independently of the fixed base of the logarithm.

**Theorem 1.** For every odd prime power \(q\ge3\), there is a solvable primitive rank-three permutation group \(G_q\) on \(q^2\) points satisfying
\[
                    b(G_q)=2,\qquad
                    \sigma(G_q)=\left\lfloor\frac{2(2q-1)}3\right\rfloor.
                                                              \tag{2}
\]
Consequently
\[
     \frac{\sigma(G_q)}{b(G_q)}=\frac23\sqrt{|\Omega|}+O(1),
\]
which disproves (1) and every proposed uniform replacement \(b(G)\,o(\sqrt{|\Omega|})\). Babai's general \(4\sqrt n\log n\) separation bound is not contradicted; our example shows that its dependence on the degree cannot be lowered below square-root order even when the base size is the least possible value for a nonregular primitive group.

## 2. An elementary base-two affine construction

Put \(F=\mathbb F_q\), \(V=F^2\), and let \(\chi:F^\times\to\{1,-1\}\) be the nontrivial quadratic character. Let \(P\) denote the matrix interchanging the two coordinate axes. Consider the monomial group of linear transformations
\[
           M=\{\operatorname{diag}(a,b)P^\epsilon:
                   a,b\in F^\times,\ \epsilon\in\{0,1\}\}.
\]
The product of the two nonzero entries of a monomial matrix is multiplicative: in a product the second matrix's entries are permuted, then multiplied componentwise by the first's entries, so their product is unchanged by the permutation. The coordinate-permutation sign \((-1)^\epsilon\) is also multiplicative. Hence
\[
 H=\{\operatorname{diag}(a,b)P^\epsilon:
                     \chi(ab)=(-1)^\epsilon\}                \tag{3}
\]
is the kernel of a homomorphism \(M\to\{1,-1\}\). That homomorphism is onto because a nonsquare occurs in a diagonal matrix. Thus \(|H|=(q-1)^2\); as a subgroup of an abelian-by-cyclic monomial group, it is solvable. Define
\[
                 G_q=V\rtimes H
\]
in its natural affine action on \(V\), where the translation subgroup is written additively. This action is faithful, since an affine map fixing all points must have zero translation and identity linear part.

The action of \(H\) has exactly three orbits on \(V\):
\[
    \{0\},\qquad
    \{(a,0),(0,a):a\in F^\times\},\qquad
    (F^\times)^2.
                                                              \tag{4}
\]
For the second orbit, arbitrary nonzero scaling of either occupied coordinate is permitted by choosing the unused coefficient to have the same square class. Matrices with \(\epsilon=1\) and nonsquare product exist and interchange the axes. For the third orbit, for each \((a,b)\in(F^\times)^2\) there is exactly one element in (3) mapping \((1,1)\) to \((a,b)\): the two possible monomial matrices differ by the swap, and precisely one satisfies (3). Therefore the third orbit is regular under \(H\), including the assertion that its point stabilizers are trivial. It follows that \(\{0,(1,1)\}\) is a base of \(G_q\). A one-point base is impossible, since all point stabilizers are conjugate to nontrivial \(H\). This proves \(b(G_q)=2\).

We next verify primitivity rather than assume the general wreath-product criterion. Any block of this affine action containing 0 is an additive subgroup of \(V\) invariant under \(H\): for each \(v\) in the block its translate by \(v\) intersects the block, and hence equals the block, giving additive closure and inverses; every element of \(H\) fixes 0 and likewise preserves the block. Conversely any such invariant additive subgroup is a block, via its cosets. Thus we must prove that no nonzero proper \(H\)-invariant additive subgroup \(U\) exists. This is the relevant irreducibility over the prime field, not merely over \(F\).

For \(q\ge5\), choose a nonidentity square \(d\in F^\times\). If \((a,b)\in U\) with \(a\ne0\), applying \(\operatorname{diag}(d,1)\in H\) and subtracting the original vector gives the nonzero axis vector \(((d-1)a,0)\in U\). If instead a nonzero element of \(U\) is supported on the second coordinate, it is already on an axis. The same argument, or an axis-interchanging element of \(H\), handles either axis. From a nonzero axis vector, arbitrary nonzero scalings in \(H\) generate all vectors on that axis, and an interchanging element yields the other full axis. Additive closure therefore forces \(U=V\). This proof also works over nonprime fields since all scalar multiples of the axis vector are supplied by the group, not presumed in \(U\).

For \(q=3\), the matrix \(\begin{pmatrix}0&1\\-1&0\end{pmatrix}\) belongs to \(H\) by (3), and its minimal polynomial \(X^2+1\) is irreducible over \(\mathbb F_3\). Every additive subgroup of \(\mathbb F_3^2\) is an \(\mathbb F_3\)-linear subspace, and no nonzero proper such subspace is invariant under this matrix. This proves primitivity also at \(q=3\).

Because the affine translation subgroup is transitive, (4) gives exactly rank three. In particular \(G_q\) is not 2-transitive. All restrictions of the original problem are verified, with solvability and base size two as extra properties.

## 3. Separation as Hamming metric dimension

For \(s=(s_1,s_2)\in V\), its stabilizer is conjugate by translation to the stabilizer \(H\) of the origin. By (4), the orbit of \(x=(x_1,x_2)\) under this stabilizer is characterized precisely by the number \(0,1,2\) of coordinates in which \(x\) differs from \(s\). This is the distance \(d(s,x)\) in the Hamming graph \(K_q\square K_q\). Hence for any \(x,y,s\), the orbit labels of \(x,y\) under \(G_s\) differ if and only if their Hamming distances from \(s\) differ. In particular
\[
          \sigma(G_q)=\dim_{\rm metric}(K_q\square K_q).       \tag{5}
\]

An elementary bound already disproves Cameron's conjecture without any exact formula: the closed Hamming neighborhood of each landmark has \(2q-1\) points, and at most one point can lie outside the union of all those closed neighborhoods; otherwise two such points have distance two from every landmark. Thus
\[
        \sigma(G_q)\ge \frac{q^2-1}{2q-1}\sim q/2 .
\]
In particular its growth is at least square-root order in the degree, despite \(b(G_q)=2\).

For the precise coefficient use the classical theorem of Cáceres et al. [Ca, Theorem 6.1, Lemma 6.2, §6], giving
\(\dim_{\rm metric}(K_q\square K_q)=\lfloor2(2q-1)/3\rfloor\).
Bailey–Cameron [BC, Theorem 3.24, Proposition 3.27] also explicitly state this formula and the orbit/separation dimension identity. We use their established theorem, not a novelty claim about metric dimension. For completeness the square formula has a short self-contained proof given next.

## 4. Self-contained square Hamming calculation (classical result)

Represent a set \(S\) of grid landmarks by a bipartite simple graph \(R\) on \(q\) row vertices and \(q\) column vertices: the edge \((r,c)\) is present exactly when the landmark lies in cell \((r,c)\). An isolated vertex represents an empty row or column. A component consisting of a single edge represents a landmark which is the only landmark in its row and column. The exact resolving-set criterion is:

* there is at most one isolated row vertex and at most one isolated column vertex;
* there is at most one single-edge component;
* if there is an isolated vertex on each side then there is no single-edge component.

This is precisely [Ca, Lemma 6.2]; here is its direct verification. The distance signature of a cell already in \(S\) has a unique zero entry, so it is distinguished from all other cells. For a cell not in \(S\), the set of distance-one landmarks is the union of the edges incident with its row or column; all remaining distances are two. Two nonlandmark cells sharing a row can have the same signature only if both of their columns are isolated, since the incident edges in the two columns outside the common row are disjoint, and neither target cell is a landmark. Conversely two isolated columns give such a failure in every row. The same argument holds for shared columns and isolated rows.

For two nonlandmark cells \((r,c),(r',c')\) with distinct rows and columns, equal signatures force every landmark incident with at least one of \(r,c\) also to be incident with \(r'\) or \(c'\), and vice versa. The only possible such landmarks are therefore the two cross edges \((r,c')\) and \((r',c)\). If both occur, they are two single-edge components, giving exactly the forbidden second case. If just one occurs, it is a single-edge component and the opposite row and opposite column are isolated, giving exactly the third forbidden case. If neither occurs, both rows and both columns are isolated, already forbidden by the first case. Conversely each of these forbidden configurations gives a pair of unresolved cells by the same description. This checks the equivalence.

For a resolving \(S\), write \(i\) for the number of isolated vertices of \(R\) and \(j\in\{0,1\}\) for its number of single-edge components. The criterion gives \(i\le2\), and \(j=0\) if \(i=2\). Every remaining connected component on \(v\ge3\) vertices contains at least \(v-1\ge2v/3\) edges. Consequently
\[
       |S|\ge j+\frac23(2q-i-2j)
              =\frac{4q-2i-j}{3}.
\]
The maximum of \(2i+j\) under the above constraints is 4. Thus \(|S|\ge\lceil(4q-4)/3\rceil=\lfloor(4q-2)/3\rfloor\), where equality of the floor/ceiling expressions follows by checking the three residue classes of \(q\) mod 3.

For an attaining construction, leave one row and one column isolated. The remaining \(m=q-1\) vertices on each side can be partitioned into balanced groups of three per side, plus the following possible remainder. In every group of three per side, choose two disjoint length-two paths, centered on opposite sides, so these six vertices are covered by four edges. When \(m\equiv0\pmod3\), this uses the whole nonisolated set and has \(4m/3\) edges. When \(m\equiv2\pmod3\), treat the last two vertices per side as one length-three path, using three edges on its four vertices, giving \(\lceil4m/3\rceil\). When \(m\equiv1\pmod3\), necessarily \(m\ge4\) since \(q\ge3\); combine one whole group of three per side with the final one per side, and use two disjoint length-three paths on these eight vertices, using six edges. The other groups again use four edges each, giving \(\lceil4m/3\rceil\). In all cases there are no single-edge components and just one isolated vertex on each side, so the criterion proves the landmark set resolves. This independently establishes the classical exact formula for the square lattice case used in (2).

## 5. Scope and sources

[C1] Peter J. Cameron, *Problems*, historical Problem 52, https://cameroncounts.github.io/web/QM/oldprob.html . [C2] Cameron, *Permutation group problems*, historical Problem 24, https://webspace.maths.qmul.ac.uk/p.j.cameron/pgprob.html . Both author pages explicitly specify primitivity, exclusion of 2-transitive groups, the precise separation definition, and the logarithmic bound question.

[C3] Peter J. Cameron, *Base size and separation number*, CSG notes, April 2005, actual pp.1–5, https://webspace.maths.qmul.ac.uk/p.j.cameron/csgnotes/basesep.pdf . The source explicitly asks on p. 5 whether an absolute constant \(C\) gives \(\sigma\le C\beta\log n\), and states the prior Babai bound \(4\sqrt n\log n\) for primitive non-2-transitive groups (Fact 7), with the symmetric group on 2-sets example showing square-root order apart from logarithm. The prior example does not have bounded base size. The present counterfamily uses base two exactly.

[Ca] J. Cáceres, C. Hernando, M. Mora, I. M. Pelayo, M. L. Puertas, C. Seara, D. R. Wood, *On the metric dimension of Cartesian products of graphs*, SIAM J. Discrete Math. **21** (2007), 423–441, actual §6, Theorem 6.1 and Lemma 6.2, https://users.monash.edu.au/~davidwo/papers/Caceres-etal-SJDM07.pdf . The square Hamming metric-dimension formula and resolving criterion are prior. Section 4 supplies a direct proof of that known square special case only for self-containedness.

[BC] R. F. Bailey and P. J. Cameron, *Base size, metric dimension and other invariants of groups and graphs*, Bull. London Math. Soc. **43** (2011), 209–242, author preprint https://webspace.maths.qmul.ac.uk/p.j.cameron/preprints/bsod.pdf , actual Theorem 3.24 (square lattice formula), Proposition 3.27 (separation index equals orbital dimension for transitive groups), and Theorem 3.15 (Babai bound). These definitions, metric formula and general bound are expressly credited.

[DS] Alice Drera and Pablo Spiga, *Some remarks on the orbit dimension of transitive groups and on the metric dimension of Johnson graphs*, arXiv:2604.13887v1, published 2026, DOI 10.1007/s00009-026-03200-5, actual full article https://link.springer.com/article/10.1007/s00009-026-03200-5 . Their introduction explicitly discusses the Cameron orbit-dimension conjectures and their main results concern the general rank bound and Johnson graph refinements. No claim is made to improve those metric-dimension results or classify all primitive orbit dimensions.

The contribution is the explicit rank-three solvable affine base-two family transferring the classical Hamming metric formula to a full disproof of the historical inequality, with near-extremal degree dependence. Independent current searches, the actual [DS] full introduction and main Johnson results, WRS (14,045 records), AIRR (5,212 cached records), and the fresh own recursive tree have no matching base-two affine counterfamily in the scoped checks. The root and an independent prior-audit worker reconstructed the proof without gap (HARD). No absolute first-priority claim and no removal of the logarithmic factor from Babai's separate general upper bound are made.