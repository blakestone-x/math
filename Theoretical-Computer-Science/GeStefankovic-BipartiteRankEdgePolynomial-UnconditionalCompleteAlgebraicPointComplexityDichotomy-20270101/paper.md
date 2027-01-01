# Unconditional complete algebraic-point complexity dichotomies for the two Ge–Štefankovič rank-edge polynomials

Blake Stone — January 1, 2027

## Abstract

Ge and Štefankovič introduced a graph polynomial encoding bipartite independent sets and proved a rational-point complexity dichotomy in 2010–2012, with most hardness cases conditional on the generalized Riemann hypothesis (GRH). We remove that number-theoretic hypothesis and extend the dichotomy to every fixed pair of complex algebraic parameters. For simple bipartite graphs with a supplied bipartition, exact evaluation is polynomial-time computable at precisely the same four families of points as in their rational theorem, namely rank parameter zero or one, edge parameter zero, and the isolated point \((1/2,-1)\); all other points are #P-hard under polynomial-time Turing reductions. Even restricting every vertex of one bipartition class to degree at most two retains the full dichotomy. For the ordinary symmetric adjacency-rank polynomial on all simple graphs, the only easy points are rank parameter zero or ±1 and edge parameter zero. Its two residual algebraic points, which cannot be settled from the bipartite transformation, are #P-hard even on graphs made bipartite by deleting one specified edge. This completes both algebraic-point classification questions explicitly posed in the 2012 journal paper. The main mechanism is exact rooted-activity interpolation, replacing the original modular prime-density argument by ordinary polynomial interpolation and a two-terminal ghost-color transformation. The original rank/component calculation is credited explicitly.

## 1. Source and statement

For a bipartite graph \(G=(U\sqcup W,E)\), write \(M_F\) for the \(U\)-by-\(W\) bipartite adjacency matrix of the spanning edge set \(F\subseteq E\), with entries in \(\mathbb F_2\). Ge–Štefankovič [1] define
\[
 R'_2(G;\lambda,\mu)=\sum_{F\subseteq E}\lambda^{\operatorname{rank}_{\mathbb F_2}M_F}\mu^{|F|}.
\tag{1}
\]
We always take \(0^0=1\). The journal version [1], Theorem 2.4 and Section 4 (author's PDF), gives the rational dichotomy, explicitly requiring GRH in its second and third cases as stated in that version. Immediately after Theorem 2.4, §2.2 explicitly asks for hardness classifications of both ordinary and bipartite rank polynomials at algebraic parameters. The arXiv full version 0911.4732v4 [2], Theorem 2, Lemmas 3 and 5–8, Eqs. (15)–(28), gives the same result and explicitly uses GRH for the positive prime-density lemma underlying the reduction. The source's easy cases and rational \(\lambda=1/2\) hardness are antecedents; the arXiv full version actually proves the latter without GRH, although the journal theorem includes it in the stated hypothesis. Our contribution is unconditional hardness for every former conditional rational point, extending simultaneously to all fixed complex algebraic points and to one-side degree two. The ordinary polynomial's remaining algebraic exceptional points are settled by the rank-defect projection and terminal-separation identity in §8. No new approximation or Markov-chain result is asserted.

**Theorem 1.** Fix \(\lambda,\mu\in\overline{\mathbb Q}\). Exact evaluation of (1), in a fixed number field containing them, is in FP if
\[
 \lambda\in\{0,1\},\qquad\text{or}\qquad \mu=0,
 \qquad\text{or}\qquad (\lambda,\mu)=(1/2,-1).
\tag{2}
\]
At every other point it is #P-hard under deterministic polynomial-time Turing reductions, already on simple bipartite graphs with a supplied bipartition satisfying \(\deg(w)\le2\) for every \(w\in W\).

As usual for such a dichotomy, the statement that the remaining points are outside FP is conditional on FP not computing all #P functions. Algebraic values are encoded exactly in fixed number-field coordinates over \(\mathbb Q\), not by floating-point approximations.

## 2. Pure components and rooted pairs (source antecedent)

Suppose each column vertex has degree at most two. Given \(F\), discard its isolated column vertices, which contribute rank zero. The remaining columns have one or two incident selected edges. A column of degree two is an ordinary edge between its two row endpoints; a degree-one column pins its row endpoint. Thus the selected two-edge columns define a multigraph on all U, including isolated row vertices. Call each component pure if it has no pinned row. Its GF(2) left null constraints are equality along every two-edge column and zero at every pin. Consequently its nullity is one exactly when pure and zero otherwise. Writing \(p(F)\) for the number of pure row-containing components, we have
\[
 \operatorname{rank} M_F=|U|-p(F).
\tag{3}
\]
This is [2, Lemmas 5–6]; the explicit omission of isolated column vertices prevents any convention ambiguity about empty row sets.

From now on assume \(\lambda\ne0\), and put
\[
 t=\lambda^{-1},\qquad a=t-1,\qquad
 \zeta=1+\mu,\qquad \beta=1+\mu^2 .
\tag{4}
\]
For a rooted bipartite gadget \(B\) with the root in its row class, define \(X,Y\) as follows. For each selected edge set use weight \(\mu^{|F|}t^p\), where \(p\) counts pure components *not* containing the root. The sum restricted to root-pure sets is \(X\); the unrestricted sum with this same stripped-root weight is \(Y\). Thus \(X\) equals \(\lambda Z'_p\) of [2, (15)], and \(Y=\lambda Z'_p+Z'_m\) of [2, (16)–(17)]. A root with no internal edges has pair \((1,1)\). A root with one private degree-one column has pair \((1,\zeta)\).

If two gadgets are glued together only at their row roots, their contributions multiply:
\[
 (X,Y)=(X_1 X_2,Y_1 Y_2).
\tag{5}
\]
Indeed the combined root component is pure if and only if both original root components are pure; all other components are unchanged. In the unrestricted stripped-root sum even a merged mixed component carries no root factor. This also proves the identity for any number of copies.

Let \(H=(V,E_H)\) be a loopless multigraph, possibly with isolated vertices. Its 2-stretch has old vertices as row class, and one private degree-two column per edge. Attach a separate rooted gadget at every old vertex \(v\), with pair \((X_v,Y_v)\). The resulting graph is simple and has all column degrees at most two, even if H had parallel edges. In a selected subset of the 2-stretch, form its full-edge row graph from columns with both halves selected. Its connected components \(C\) include isolated row vertices. Mark a component mixed when at least one selected half-column pins a vertex in it. A pure component receives factor
\[
 \prod_{v\in C} Y_v + a\prod_{v\in C}X_v,
\]
and a mixed one \(\prod_{v\in C}Y_v\). This follows by independently summing the attached gadget states: even a pure component contributes weight 1 initially to the stripped-root sums, and the additional factor \(t-1=a\) applies only if it was pure and every attached gadget root is also pure. This is the exact characteristic-zero form of [2, (20)–(23)], before the source's reduction modulo primes.

For \(X_v\ne0\), let \(r_v=Y_v/X_v\). Divide the resulting oracle value by \(\lambda^{|U_{\rm all}|}\prod_v X_v\), where \(U_{\rm all}\) includes every private row vertex and every old row vertex. By (3) the normalized answer is the polynomial
\[
 F_H(a,\mu;\boldsymbol r)=
 \sum_{D\subseteq E(\widehat H)} \mu^{|D|}
 \prod_{C\ {\rm pure}}\left(\prod_{v\in C}r_v+a\right)
 \prod_{C\ {\rm mixed}}\prod_{v\in C}r_v .
\tag{6}
\]
The full-edge row component definition is always on V, and a column with no selected halves does not enter any factor. In particular (6) is multiaffine in the \(r_v\).

At all \(r_v=0\), every mixed row component vanishes, so only full-edge and empty-edge column selections survive. Each surviving component has weight a. Hence
\[
 F_H(a,\mu;0)=Z(H;a,\mu^2)
       :=\sum_{A\subseteq E_H}a^{k(A)}\mu^{2|A|},
\tag{7}
\]
where \(k(A)\) counts components of \((V,A)\). Equation (7) is the exact Tutte reduction objective of [2, Lemma 7]; their congruence condition (17) is replaced below by exact interpolation.

## 3. Uniform activity realization without GRH

We prove the needed rooted gadget statement.

**Lemma 2.** Fix algebraic \(\lambda\ne0,1\) and \(\mu\ne0,-1\). There is a fixed simple rooted bipartite gadget \(B\), column degrees at most two, with \(X_B\ne0\) and \(r_B=Y_B/X_B\ne0\) not a root of unity.

*Proof.* If \(\zeta=1+\mu\) is not a root of unity, the single private column works; \(\zeta\ne0\) by assumption. Otherwise let \(h\ge2\) be its order (order one would mean \(\mu=0\)).

We use a gadget extension as follows. Given an old row root and its gadget pair \((X,Y)\), create a fresh row root and k fresh columns each adjacent to both row roots. Regard the old root as private. Its normalized pair before gluing is independent of these new columns. With no full column and no singleton pin at the fresh root, the old root is free to have any old-side singleton selections: this contributes \(\zeta^kY+aX\) to root-pure weight. If at least one full column appears and the merged component is pure, no singleton pins occur and the original old root is pure: this contributes \((\beta^k-1)X\). These cases exhaust fresh-root pure states. For the unrestricted stripped-root weight, distinguish no full column (the old root component is separate and its extra pure contribution survives exactly when no old-side selected half occurs) and at least one full column (all extra root factors stripped). Summing over all four states per new column gives total \(\zeta^{2k}Y+a\zeta^k X\). Therefore the new pair is
\[
 X'=\zeta^kY+(a+\beta^k-1)X,\qquad
 Y'=\zeta^{2k}Y+a\zeta^kX .
\tag{8}
\]
For k=1 this is an elementary extension by a length-two path. It agrees with the corresponding one-column extension implicit in [2, Eq. (25)]; we use it over the exact coefficient field rather than modulo primes.

If \(h=2,3,4\), then \(|\beta|>1\): for \(\zeta=-1\), \(\beta=5\); for primitive cubic roots \(\mu^2=-3\zeta\), \(|1-3\zeta|^2=13\); for \(\zeta=\pm i\), \(\mu^2=\mp 2i\), \(|\beta|^2=5\). Use (8) with \(X=Y=1\) and k a sufficiently large positive multiple of h. Then \(Y'=1+a=t\ne0\) and \(X'=a+\beta^k\) tends to infinity in modulus. Thus \(X'\ne0\) and \(0<|Y'/X'|<1\), as desired.

Consider now \(h\ge5\). Suppose contrary to the assertion that all nonzero finite rooted ratios are roots of unity. They lie in the fixed field \(K=\mathbb Q(\lambda,\mu)\), whose roots of unity form a finite cyclic group (the possible orders m have \(\varphi(m)\le [K:\mathbb Q]\)). The realized nonzero finite ratios form a subgroup \(D\) of this group: 1 is realized, products are realized by (5), and in a finite group powers give inverses. In particular \(\zeta\in D\), so \(|D|\ge h\ge5\).

Extending each of those gadgets by one column as in (8) gives the projective transformation
\[
 f(r)=\frac{\zeta(\zeta r+a)}{\zeta r+a+\mu^2}.
\tag{9}
\]
The underlying linear map is invertible because its determinant is, up to sign, \(\zeta^2\mu^2\ne0\). Thus its pair never becomes \((0,0)\) on a nonzero pair. At most one distinct input maps to zero and at most one maps to infinity. Every remaining \(r\in D\) maps to a finite nonzero realized ratio and hence by assumption has \(|f(r)|=1\). There are at least three such r. Since \(|\zeta|=|r|=1\), for \(z=\zeta r\) the equality of moduli implies
\[
 |z+a|^2=|z+a+\mu^2|^2,
 \quad
 2\operatorname{Re}(z\overline{\mu^2})
   =-2\operatorname{Re}(a\overline{\mu^2})-|\mu|^4 .
\tag{10}
\]
This is a real affine line in the z-plane because \(\mu\ne0\), meeting the unit circle in at most two points. The three distinct inputs are impossible. This contradiction proves the lemma. Every construction uses private new row/column vertices and never creates parallel edges in the queried bipartite graph. \(\square\)

There is no computational dependence on finding the gadget efficiently as the algebraic point varies: the parameters of the theorem are fixed. One can nevertheless enumerate rooted finite gadgets and test exact finite nonzero ratios against the finite root group to find a witness effectively.

**Lemma 3 (interpolation).** Under Lemma 2, for any fixed number \(s\) of activity bases \(c_1,\ldots,c_s\) in a fixed algebraic number field, (6) can be evaluated with
\[
 r_v=\prod_{\ell=1}^s c_\ell^{d_{v\ell}}
\tag{11}
\]
where each exponent \(d_{v\ell}\) is a nonnegative input integer and each sum \(D_\ell=\sum_v d_{v\ell}\) is polynomially bounded in the input size.

*Proof.* Regard the right side of (11) first as a function of variables \(c_\ell\). By multiaffinity in the row activities, the composed expression is a polynomial of degree at most \(D_\ell\) in variable \(c_\ell\). Let \(r\) be the nonzero nonroot ratio of Lemma 2. For each grid point \((r^{j_1},\ldots,r^{j_s})\) with \(0\le j_\ell\le D_\ell\), attach \(\sum_\ell j_\ell d_{v\ell}\) copies of the fixed gadget at row v. Formula (5) realizes precisely the stipulated activity; the nonzero normalization \(\lambda^{|U_{\rm all}|}\prod_v X_v\) is explicitly known. Since \(r\) is not a root of unity, the powers are pairwise distinct, and each Vandermonde system is invertible. Successive univariate interpolations determine the composed polynomial with at most \(\prod_\ell(D_\ell+1)\) oracle calls, a polynomial for fixed s. Evaluation at the desired \(c_\ell\), including zero, follows. All graph sizes are polynomial; no degree powers are encoded in exponentially large graph gadgets. In a fixed-number-field basis, input power coordinates have polynomial bit size for polynomial exponents, normalized oracle answers have polynomial coordinate bit size by (1), and exact linear systems of polynomial dimension and polynomial bit size have polynomial bit complexity (reduce number-field linear algebra to rational linear algebra in fixed dimension). \(\square\)

When \(\mu=-1\), the single leaf itself has \(X=1,Y=0\). Thus (7) is directly evaluable without interpolation. When \(\mu\ne0,-1\) the same conclusion follows by taking \(s=1\) and \(c_1=0,d_{v1}=1\). This already unconditionally proves every rational case of the original conditional Tutte reduction, including \(\mu=-2\) (where Lemma 2 uses \(h=2\)). In particular the source's positive-density GRH argument is eliminated rather than assumed, and no asymptotic or probabilistic oracle is needed.

## 4. A ghost-color representation for all algebraic a

To extend the rational result we must treat possible complex exceptional Tutte points. The following elementary exact identity makes this possible.

For positive integers a, interpret (6) as a spin partition function on H with states \(0,1,\ldots,a\), where state 0 is a distinguished ghost and each other state is an ordinary color. A vertex v has weight \(r_v\) if ghost, and weight 1 otherwise. An edge between vertices of spins \(i,j\) has weight
\[
 M_{ij}=1+\mu\,1_{\{i=0\}}+\mu\,1_{\{j=0\}}+\mu^2\,1_{\{i=j\}}.
\tag{12}
\]
Equivalently
\[
 M_{00}=\zeta^2,\quad M_{0i}=M_{i0}=\zeta\ (i>0),
 \quad M_{ii}=\beta\ (i>0),\quad M_{ij}=1\ (i,j>0,\ i\ne j).
\tag{13}
\]
Indeed, expand the four terms on every edge in (12) and identify them respectively with no selected half, a singleton selected half at either endpoint, or both selected halves. A full edge requires equal colors and a singleton pins the corresponding color to zero. For each pure full-edge component all vertices receive a common color, contributing either the product of ghost activities or one of a ordinary colors; a mixed one is forced ghost. This is precisely (6).

We do not imply the existence of a nonintegral number of spin states. Whenever a subsequent calculation gives a polynomial identity for every positive integer a, with coefficients polynomial in the remaining formal variables, it holds identically in a and therefore at any complex algebraic a. This rule will justify the two-edge path calculation when a is arbitrary. In the case a=1 used below the spin representation is literal.

## 5. Hardness at every \(\lambda\ne0,1,1/2\), \(\mu\ne0\)

Here \(a\ne0,1\). If \(\mu=-1\), Eq. (7) directly gives the random-cluster partition function at \((a,1)\).

For \(\mu\ne-1\), we give a reduction to that same point even when the original \(\mu^2\) is an exceptional complex Tutte activity. Begin with an arbitrary loopless multigraph \(H\), replace each edge by a length-two path with its own private midpoint, and call this new graph \(H^{(2)}\). In (6) on \(H^{(2)}\), set the activities of all old vertices to 0 and all private midpoints to a common scalar c. These are evaluable by Lemma 3 using two activity classes. In positive integer a, the old vertices are restricted to ordinary colors. For fixed colors at the endpoints of a path, summing the midpoint spin gives a weight
\[
 S=c\zeta^2+\beta^2+a-1
      \quad\text{if the two ordinary endpoint colors agree},
\]
\[
 D=c\zeta^2+2\beta+a-2
      \quad\text{if they differ}.
\tag{14}
\]
The ghost contribution is \(c\zeta^2\) in both cases. Ordinary midpoint colors consist of the one shared color and \(a-1\) others in the first case, or the two endpoint colors and \(a-2\) others in the second. Thus for integer a the entire sum is
\[
 F_{H^{(2)}}(a,\mu;\boldsymbol r)
 = \sum_{A\subseteq E_H} a^{k(A)}(S-D)^{|A|}D^{|E_H|-|A|}.
\tag{15}
\]
This expansion is polynomial in \(a,\mu,c\), including if D vanishes. It therefore holds for every complex a by polynomial identity, with no integer-color assumption. Importantly,
\[
 S-D=(\beta-1)^2=\mu^4\ne0 .
\]
Choose the fixed algebraic value
\[
 c=\frac{\mu^4-2\beta-a+2}{\zeta^2},
\tag{16}
\]
which is well-defined since \(\mu\ne-1\). Then \(D=S-D=\mu^4\), and (15) gives exactly \(\mu^{4|E_H|} Z(H;a,1)\). Divide the explicit nonzero factor. Every queried graph is the 2-stretch with private rooted row gadgets of Section 2, not \(H\) itself; the intermediate \(H^{(2)}\) is merely the abstract interaction graph. Thus every oracle graph is simple with column degrees at most two.

The classical Jaeger–Vertigan–Welsh algebraic-point Tutte dichotomy [3] makes \(Z(H;a,1)\) #P-hard whenever \(a\ne0,1\). Indeed the Tutte coordinates are \(x=1+a,y=2\), via
\[
 Z(H;a,v)=(x-1)^{k(E_H)}(y-1)^{|V|}
                    T(H;x,y),\qquad (x-1)(y-1)=a,\ y-1=v .
\tag{17}
\]
At \(y=2\) none of the isolated exceptional algebraic points occurs, and the only tractable hyperbola with \(v=1\), \(a\ne0\), is \(a=1\). The exact factors in (17) are nonzero. Allowing loops in the source theorem does not matter: each loop contributes the factor \(1+v=2\) in the random-cluster model, so we can remove loops and restore the known factor. Parallel source edges are allowed, since our final stretches have distinct private columns. This proves the stated hardness in every case of this section.

## 6. The remaining rank parameter \(\lambda=1/2\)

Now \(a=1\). Suppose \(\mu\ne0,-1\), so \(\zeta\ne0\) and \(\beta\ne1\). The model (13) has exactly two spin states, ghost 0 and ordinary 1. We will transfer an arbitrary fixed nonzero/nonunit interaction to unweighted independent sets with no appeal to positivity.

First note a gauge normalization: take the ghost activity \(r_v=\zeta^{-\deg_H(v)}b_v\) in (6). Split this degree factor across incident edges. Each new edge matrix becomes
\[
 N=\begin{pmatrix}1&1\\1&\beta\end{pmatrix},
\tag{18}
\]
and the residual ghost weight is \(b_v\), ordinary weight one. This is exact for any loopless H. The required degree exponents are realizable by Lemma 3 using the base \(\zeta^{-1}\). Every sum of degrees is polynomial in graph size.

Choose once and for all a positive integer w for which
\[
 A=w+1,\qquad B=w+\beta,\qquad C=w+\beta^2
\]
are nonzero and
\[
 b=\frac{AC}{B^2}
\tag{19}
\]
is not a root of unity. Such w exists: \(b(w)\to1\) as \(w\to+\infty\), while \(b(w)-1=w(\beta-1)^2/(w+\beta)^2\) is nonzero for every positive w with B nonzero. All \(b(w)\) belong to a single fixed number field, with only finitely many roots of unity; after excluding finitely many w for nonzero conditions, every sufficiently large w is acceptable. This argument includes \(\beta=0\) and every root-of-unity case; \(b\ne0\) by the choice.

Let \(H\) now be any simple graph with m edges. For each integer \(k=0,1,\dots,m\), replace every edge by k internally disjoint length-two paths, yielding \(H_k\) (for k=0 keep only the old vertices). In the normalized model (18), give each new midpoint ghost activity w. Summing out its spin yields exactly the pair interaction matrix \(\left(\begin{smallmatrix}A&B\\B&C\end{smallmatrix}\right)\). Give each old vertex v additional ghost activity \(b_v=(B/A)^{\deg_{H_k}(v)}\). Distributing these factors across paths, the effective weight for both ghosts is \(A(B/A)^2=B^2/A\); for one ghost it is \(B(B/A)=B^2/A\); for two ordinary spins it is C. Hence, with \(L_0=B^2/A\ne0\), the sum equals
\[
 L_0^{km}\sum_{S\subseteq V(H)} b^{k e_H(S)},
\tag{20}
\]
where \(S\) is the set of ordinary-spin vertices and \(e_H(S)\) counts edges with both ends in S.

All required original activities in (6) on \(H_k\) are realizable by Lemma 3 with three fixed bases \(\zeta^{-1},B/A,w\). The first exponent is the full degree of the vertex, the second its degree for old vertices and zero for new ones, and the third is one on a midpoint and zero otherwise. Thus (20) is computable by polynomially many oracle calls for each k, with total graph size polynomial: \(k\le m\) and the required degree sums are \(O(m^2)\). If \(m=0\), the independent set count is already \(2^{|V(H)|}\).

Divide the factor \(L_0^{km}\). The result is the degree-at-most-m polynomial \(\sum_S z^{e_H(S)}\) evaluated at \(z=b^k\). Lemma 2 is used here for row activity interpolation, while the separate nonroot b of (19) enables this outer Vandermonde interpolation. Recover the polynomial and evaluate at \(z=0\), giving exactly the number of independent sets of H. This function is #P-complete [4], proving hardness for all remaining nonzero \(\mu\ne-1\) at \(\lambda=1/2\). The source [2, Theorem 5 and Lemma 4] already proved the rational case via permissive #BIS; our alternative proof is exact for the full complex algebraic parameter plane and retains the degree-two column restriction.

## 7. Easy cases, normalizations, and real consequences

At \(\lambda=0\), rank zero means the selected adjacency matrix is zero, hence the empty edge set is the only contributing subset of a simple bipartite graph. At \(\mu=0\) only the empty edge set contributes, and at \(\lambda=1\) every subset contributes just its edge weight. Thus
\[
 R'_2(G;0,\mu)=1,\quad R'_2(G;\lambda,0)=1,\quad
 R'_2(G;1,\mu)=(1+\mu)^{|E|}.
\tag{21}
\]
For the isolated point \((\lambda,\mu)=(1/2,-1)\) one may use the exact source formula [2, Eq. (11)]. We reproduce its short direct proof to emphasize that it holds on arbitrary simple bipartite graphs, not just columns of degree at most two. For a selected matrix M,
\(2^{-\operatorname{rank} M}=2^{-|U|}|\{z\in\mathbb F_2^U:z^\top M=0\}|\).
Sum column subsets independently. For a fixed z, a column with d neighbors contributes
\[
 \sum_{S\subseteq N(w):\,\sum_{u\in S}z_u=0\bmod2}(-1)^{|S|}
 =\tfrac12\left(\prod_{u\in N(w)}(1-1)
              +\prod_{u\in N(w)}(1-(-1)^{z_u})\right).
\tag{22}
\]
For \(d=0\) this is 1; for \(d>0\), it equals \(2^{d-1}\) when every neighbor has \(z_u=1\), and zero otherwise. Thus all nonisolated row coordinates must be one, isolated rows remain free, and
\[
 R'_2(G;1/2,-1)=2^{|E|-|V|+\iota(G)}
\tag{23}
\]
where \(\iota(G)\) is the number of isolated vertices. The exponent may be negative (for example, it is −1 on a single edge); the exact rational power of two remains polynomially computable. No new assertion of complexity at this point is claimed.

Together Sections 2–7 prove Theorem 1. In particular the precise rational dichotomy of [1, Theorem 2.4] is unconditional at every point where its proof invoked GRH, and every nontrivial hard rational point retains hardness on the same low column-degree class. We now settle the corresponding full ordinary graph problem, including the two algebraic points that the bipartite transformation cannot address.

## 8. The full ordinary symmetric adjacency-rank dichotomy

For a simple undirected graph G with no loops and spanning edge subset F, let \(A_F\) be its symmetric adjacency matrix over \(\mathbb F_2\). Define the ordinary source invariant
\[
 R_2(G;\lambda,\mu)=\sum_{F\subseteq E(G)}
       \lambda^{\operatorname{rank}_{\mathbb F_2}A_F}\,\mu^{|F|}.
\tag{24}
\]
This is [1, Eq. (1.2)] or [2, Eq. (2)] with the source's usual notation. Its rank is even because a symmetric zero-diagonal matrix over GF(2) represents an alternating bilinear form; a nonzero off-diagonal entry gives a two-dimensional nondegenerate block which can be split off, inductively. In particular \(\lambda=\pm1\) gives \((1+\mu)^{|E|}\), while \(\lambda=0\) or \(\mu=0\) gives 1 by the same empty-edge-set argument used in (21).

For bipartite G, the adjacency form is \(\left(\begin{smallmatrix}0&B\\B^\top&0\end{smallmatrix}\right)\), with rank twice \(\operatorname{rank}B\). Hence \(R_2(G;\lambda,\mu)=R'_2(G;\lambda^2,\mu)\), exactly the source relation [1, Eq. (2.2)]. Theorem 1 implies hardness for the ordinary polynomial at all points outside its stated easy families except
\((\lambda,\mu)=(1/\sqrt2,-1),(-1/\sqrt2,-1)\).
These are the genuinely new ordinary-graph cases not reachable through the source's bipartite mapping. We prove both at once.

**Theorem 4.** For fixed algebraic parameters, the ordinary polynomial (24) on simple loopless graphs is in FP at \(\lambda\in\{-1,0,1\}\) or \(\mu=0\), and #P-hard under deterministic polynomial-time Turing reductions everywhere else. At every hard point the graph can be chosen to become bipartite, with a supplied bipartition having column degrees at most two, by deleting at most one specified edge.

The only remaining proof is for \(\lambda^2=1/2,\mu=-1\). Begin with an undirected loopless graph H on n vertices, with distinct specified terminals s and t. Let \(U=V(H)\). Form its 2-stretch (one private column for each edge of H), add a fresh private degree-one column adjacent to each \(u\in U\), and finally add a single direct edge st between the two row vertices. Denote this simple graph by \(G_H\). Its size is linear in the vertex and edge count of H, and deletion of st gives the stated bipartite graph. We will prove the exact single-query identity
\[
 \boxed{\quad
 R_2(G_H;\lambda,-1)
    = 2^{1-n}\big|\{A\subseteq E_H:
                  s,t\text{ lie in different components of }(U,A)\}\big|
 \qquad(\lambda^2=1/2).
 \quad}
\tag{25}
\]

We need a rank identity. For any alternating matrix \(A=A^\top\) with zero diagonal on a row space \(U_0\), and any rectangular matrix B pairing that row space with a column space \(W_0\),
\[
 \operatorname{rank}
 \begin{pmatrix}A&B\\ B^\top&0\end{pmatrix}
       =2\operatorname{rank}B
          +\operatorname{rank}\big(A|_{\ker B^\top}\big).
\tag{26}
\]
The restriction denotes the matrix of the bilinear form on the indicated subspace, in any basis, not an arbitrary coordinate principal submatrix. To verify the identity over GF(2), write a kernel vector as \((x,y)\). Then \(B^\top x=0\), and the remaining equation \(Ax+By=0\) is solvable in y exactly when \(Ax\in\operatorname{im}B=(\ker B^\top)^\perp\), equivalently when x belongs to the radical of the restricted A form. For each such x the solution y has \(\dim W_0-\operatorname{rank}B\) homogeneous degrees of freedom. The whole block kernel consequently has dimension
\[
 [\dim U_0-\operatorname{rank}B-\operatorname{rank}(A|_{\ker B^\top})]
       +\dim W_0-\operatorname{rank}B,
\]
giving (26) by rank-nullity.

Fix the selected halves of every stretched edge of H. Call the components of the resulting full two-half edge graph C, including all original isolated vertices. Its column span constraints are as in (3), so any vector in \(\ker B^\top\) is constant on each full-edge component, and zero on every component with a singleton selected half-column. Call such a component pinned. Additional selected private leaves also pin the corresponding row components. In particular \(\operatorname{rank}B=n-\#\{\text{unpinned components}\}\).

The sole possible direct selected row–row edge is st. Its alternating form restricts to the bilinear form \(x_s y_t+x_t y_s\) on the component-coordinate nullspace. If s and t belong to the same component, this expression vanishes identically over GF(2), even when that component is unpinned (the two identical products add to zero). It also vanishes identically when either component is pinned. If their components are distinct and both are unpinned, the form is the rank-two off-diagonal block on their two independent component coordinates. Consequently in (26) this restriction has rank 0 in the first two cases for either choice of st, and rank 0 when st is absent versus 2 when st is present in the last case.

First eliminate every selection that already had a singleton selected half-column of a stretched edge. Its component C is pinned before choosing any private leaves. For any fixed selections outside the private leaves at vertices in C, adding or removing any of those leaves changes neither \(\ker B^\top\), its rank, nor the restricted direct-edge form. Their signed sum in (24) at \(\mu=-1\) thus contains the zero factor \((1-1)^{|C|}\), since \(C\) is nonempty. Every such contribution vanishes exactly, including if s or t lies in C. No independence of matrix entries beyond the specified spanning subset is assumed.

Only subsets formed by selecting both or neither half of each original edge remain. They are in bijection with \(A\subseteq E_H\); their edge sign is \((-1)^{2|A|}=1\). Let k be the number of components of \((U,A)\). Before choosing private leaves these all are unpinned, and \(\operatorname{rank}B=n-k\).

For each component C the private leaves can all be absent (sign weight 1, component unpinned), or at least one can be selected (sum of signs \(\sum_{\varnothing\ne S\subseteq C}(-1)^{|S|}=-1\), component pinned). In the latter case the first term in (26) raises the block rank by 2, which multiplies the weight by \(\lambda^2=1/2\). These two possibilities have signed weights 1 and \(-1/2\) after factoring out \((1/2)^{n-k}\) for the initial column rank.

If s and t belong to the same full component, the direct-edge switch has rank-zero effect in every case, so its signed sum vanishes. If their full components are distinct but either is pinned by private leaves, the same cancellation holds. The only surviving case has distinct terminal components both unpinned; the direct edge contributes the signed sum \(1-\lambda^2=1/2\). The private leaves at the terminal components all must be absent, with sign weight 1. The other \(k-2\) components have independent summed weight \(1-1/2=1/2\). The rank discussion above shows that none of these other leaf choices changes the direct-edge effect. Thus for each A separating s and t the total surviving weight is
\[
 (1/2)^{n-k}\,(1/2)\,(1/2)^{k-2}=2^{1-n}.
\]
All other A vanish, proving (25), including when H has isolated vertices or empty edges.

Valiant [4, actual Problem 11 and Theorem 1, p.414] proves that counting edge subsets connecting two terminals in undirected graphs is #P-complete, in precisely the edge probability one-half convention. The separating count in (25) determines the connecting count by complementing against \(2^{|E_H|}\). Formula (25) is an exact one-query reduction with a known dyadic scaling; it gives hardness at both signs of \(\lambda\), because all alternating ranks are even. Thus Theorem 4 follows. Importantly the ordinary polynomial remains hard at the two parameters for which its restriction to *all* bipartite graphs is easy (Theorem 1 and (23)). Only a single specified row–row edge is required to cross this tractability boundary.

This completes both algebraic-point classifications requested after the 2012 source Theorem 2.4, as well as removing the GRH hypothesis from the rational statements. Neither an ordinary rank polynomial for looped graphs (where alternating rank can fail) nor arbitrary edge-dependent parameters are included.

## 9. References and priority scope

[1] Q. Ge and D. Štefankovič, *A Graph Polynomial for Independent Sets of Bipartite Graphs*, Combinatorics, Probability and Computing 21 (2012), 695–714, https://doi.org/10.1017/S0963548312000296. Author-hosted journal PDF https://www.cs.rochester.edu/u/stefanko/Publications/CPC12.pdf . Theorem 2.4 and Section 4 state the rational dichotomy with GRH; §2.2 explicitly asks for the algebraic classifications of both polynomials immediately afterward.

[2] Q. Ge and D. Štefankovič, same title, extended preprint arXiv:0911.4732v4, https://arxiv.org/pdf/0911.4732 . Theorem 2, Lemmas 3–8 and Eqs. (15)–(28) were read directly. In particular the modular source reduction, its rooted pure/mixed weights, stretch-sum construction, and GRH-based positive density of primes are exact antecedents. We replace the modular step with characteristic-zero interpolation; the ghost-color transformation further handles complex exceptional points.

[3] F. Jaeger, D. L. Vertigan and D. J. A. Welsh, *On the computational complexity of the Jones and Tutte polynomials*, Mathematical Proceedings of the Cambridge Philosophical Society 108 (1990), 35–53. Full algebraic point dichotomy for graphic matroids, with exact number-field computation. Standard black-box complexity input; no new Tutte classification claimed.

[4] L. G. Valiant, *The complexity of enumeration and reliability problems*, SIAM Journal on Computing 8 (1979), 410–421. Classical exact #P-completeness of counting independent sets (equivalently satisfying assignments of monotone two-literal CNF under complementation, Problem 7), and two-terminal connectivity (Problem 11). Actual primary scan https://www.math.cmu.edu/~af1p/Teaching/MCC17/Papers/enumerate.pdf , p.414 and Theorem 1 directly state both problems, including undirected terminal connectivity with edge probability one-half.

The contemporary publisher record still describes the 2012 exact hardness theorem as conditional on GRH; the actual author-hosted journal §2.2 explicitly asks for both algebraic classifications. The classical graphic Tutte algebraic dichotomy is directly [3, Proposition 1, p.45–46]. Direct exact-source web searches for removal of that hypothesis, the algebraic classification question, rank-edge evaluation and unconditional complexity returned the original paper and its earlier proceedings/preprints, not a subsequent unconditional classification. Broad own-repository searches for the authors, bipartite rank polynomial and arXiv ID yielded no matching packet. Raw WRS (14,045 entries) and AIRR (5,189 entries) searched by authors/source ID and semantic rank-edge/graph-polynomial terms yielded no corresponding record. This is a scoped current prior check, not a claim of exhaustive historical precedence. Independent internal mathematical review reconstructed the bipartite and ordinary proofs and agreed with their stated scope.

Exact finite diagnostic: `GeStefankovicRankEdgePolynomialDiagnostic.py`, standard-library Python, exited zero. Counts: rooted GF(2) pair extensions 160; rank/component/ghost-color identities 132; formal-a path-to-Tutte equations 165 (including nonpositive a); two-spin gauge and path thickening 198; alternating block rank identity 4,865; exceptional symmetric terminal-separation identity 57, including a parallel-edge source fixture and every terminal pair of each small fixture except a single selected pair for the complete four-vertex test. All exact integers or fractions, PASS. These finite calculations cross-check the identities; the symbolic proof above establishes the general theorem.
