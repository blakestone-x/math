# The edge-elimination algebraic-point dichotomy already holds on simple graphs

Blake Stone — January 1, 2027

## Abstract

We prove that every hard fixed-algebraic-point evaluation in the complete Averbouch–Godlin–Makowsky edge-elimination complexity classification remains #P-hard on simple loopless graphs, without any parallel edges. The full easy set, including the mixed finite-label palette extension, is unchanged. The proof replaces the parallel-edge argument by an exact finite-orbit analysis on arbitrary algebraic interactions, using rooted simple graphs with at most five vertices. An exact rational-arithmetic certificate covers every residual finite projective candidate. The weighted matching and ordinary Potts subfamilies are reduced on simple graphs by pendant leaves and path stretching respectively. This strengthens the companion answer to AGM Question 1.

## 1. Statement

Use the notation and explicit polynomial definition of the companion ordinary and labelled dichotomy [S]. In particular for \(y\ne0\), \(b=x+z/y\), \(d=x-b\), \(u=1+y\), and the polynomial is
\[
 \Psi(G;x,b,y)=\sum_{I\subseteq V} d^{|V|-|I|} Z(G[I];b,y).
\]
For reference its easy locus is:
- for \(y=0\), \(z=0\);
- for \(y\ne0\), \(b=0\);
- for \(y\ne0,d=0\), the ordinary easy graphic Tutte locus at \((1+b/y,1+y)\);
- for \(y=-2,\ b=1,\ d\in\{1,-1,i,-i\}\).

All other fixed algebraic points are #P-hard on loopless multigraphs in [S], Theorem 1. The same paper's Theorem 2 shows that the fixed finite labelled-palette model is easy if all its single-label points are easy, and otherwise hard on multigraphs. All easy algorithms also work with loops.

**Theorem.** Both these exact dichotomies hold unchanged when every input graph is required to be simple and loopless. In particular no additional tractable algebraic point arises when parallel edges are forbidden.

The hardness is polynomial-time exact Turing hardness as in the companion. We only need to prove the simple-graph hard directions, since the easy algorithms were for a larger class. The labelled hard direction follows immediately from the ordinary hard direction by putting the same hard label on every edge. We therefore focus on the ordinary polynomial.

## 2. The two directly tractable reductions to classical hard families

### 2.1. Weighted matchings

If \(y=0\), the polynomial on a simple graph is
\(M(G;x,z)=\sum_{M\ {\rm matching}} x^{n-2|M|}z^{|M|}\).
If \(z\ne0,x=0\), it gives perfect matchings directly. If \(x z\ne0\), attach \(k\) distinct private pendant vertices at every old vertex. Every matching on the old graph extends independently at its old vertices: an already matched old vertex has all \(k\) leaves unmatched, contributing \(x^k\); an unmatched old vertex can stay unmatched (factor \(x^{k+1}\)) or use exactly one of its private leaves (factor \(kzx^{k-1}\)). Thus
\[
 M(G';x,z)=x^{kn}M(G;x+kz/x,z). \tag{1}
\]
Since \(z/x\ne0\), the shifted monomer weights are distinct. Interpolate in this variable to recover \(M(G;0,z)\), then divide its known factor to count perfect matchings on an even-order simple bipartite graph. This uses the classical #P-hardness of counting perfect matchings and only simple graphs.

### 2.2. Ordinary Potts

For \(d=0,b\ne0,y\ne0\), the companion proof reduces to the ordinary Potts/Tutte classification of Jaeger–Vertigan–Welsh. Here is the exact simple-input justification for all fixed algebraic nonzero interactions, including roots of unity.

For any fixed \(b,v\ne0\), write \(X=1+b/v\). Replacing an edge by a path of length \(\ell\) with private intermediate vertices gives the usual effective interaction
\[
 v_\ell=\frac{b}{X^\ell-1},\qquad
 D_\ell=\frac{(b+v)^\ell-v^\ell}{b}, \tag{2}
\]
provided \(X^\ell\ne1\), with scalar factor \(D_\ell\) per replaced edge. For integral \(b\), this follows by taking the \(\ell\)-th power of the color transfer matrix \(J+vI\): its different-color entries are \(D_\ell\), and its diagonal entries \(D_\ell+v^\ell\). The algebraic identity follows for general \(b\) by polynomial continuation. Equivalently expand the path's edges and distinguish whether all are selected. Loops in the old graph can first be removed with the scalar \(1+v\) per loop (if any such scalar is zero the answer is zero).

Given a multigraph with \(m\) loopless edges, replace *every* edge by a private path of length \(\ell\ge2\). This graph is simple even if the original edges were parallel. If \(X\) is a nonzero non-root-of-unity, use \(\ell=2,\ldots,m+2\); the \(v_\ell\) are pairwise distinct and \(D_\ell\ne0\), so recover \(Z(G;b,v)\) by degree-\(\le m\) interpolation. If \(X=0\), choose \(\ell=2\); then \(X^\ell=X\), hence \(v_\ell=v\). If \(X\) is a root of unity of order \(h\), \(h\ge2\) since \(b/v\ne0\); choose \(\ell=h+1\) and again \(X^\ell=X\ne1\). These cases reduce multigraph to simple graph evaluation at the original fixed point, using exact known nonzero scalars. In particular the graphic Tutte #P-hard points are hard on simple graphs at every fixed algebraic parameter appearing here. This standard stretching principle is included to settle the graph restriction without relying on an input-model convention of the classical theorem; earlier simple-graph Tutte complexity and fine-grained results are credited.

## 3. Simple rooted activity access

Assume \(b d y\ne0\). Retain the companion notation for a rooted gadget: its two conditional weights \(A,B\) exclude the root's own vacancy/active weights, with \(A\) for a vacant root and \(B\) for any one specified fixed active color. These are polynomials in \(x,b,y\) with their formal meaning for nonintegral algebraic \(b\). Ignore gadgets with both weights zero, and write \(r=B/A\in\mathbb P^1(\mathbb C)\), including 0 and infinity. Here restrict all gadgets to simple loopless graphs. Joining distinct private gadgets at a common root preserves simplicity and multiplies their conditional weights. Adding a new root adjacent to the old root by one edge also preserves simplicity; it acts by
\[
 F(r)=\frac{d+(b+y)r}{d+br}=1+\frac{yr}{d+br}. \tag{3}
\]
The companion Lemma 2 uses only repeated rooted copies; no parallel edges are needed. Accordingly, if any simple rooted gadget has finite nonzero ratio \(r\) not a root of unity, it yields arbitrary class activity interpolation, active pins, and degree-weighted interpolation. The two-edge replacements of the companion Section 4 also preserve simplicity when their old graph is simple. Thus invoke the simple Potts hardness of Section 2.2 for the hard chosen output points of that proof. In particular when \(b\ne1\), put active pins on the old vertices and vary the vacancy \(x'-b\) of the private midpoint; after summation the same-color/different-color factors are \(x'+2y+y^2,x'+2y\), giving the ordinary Potts interaction \(y^2/(x'+2y)\). When \(b=1\), use the same two-state midpoint interaction and the degree-weighted symmetric normalization of the companion. All these outputs are simple: each path has distinct private midpoint, the auxiliary rooted copies share just their own root, and no extra root-root edges are introduced.

The plane \(y=-1\) is already handled on simple graphs by the clique-join triangular interpolation in Section 5 of the companion. Joining a fresh clique to a simple graph is a simple graph. It remains to prove the generic-ratio assertion for \(y\ne0,-1\) with only the known easy exceptions.

## 4. Exhausting finite orbits without parallel edges

Suppose no simple rooted gadget yields a finite nonzero ratio that is not a root of unity. The set \(S\) of all realized projective ratios is then finite: every ratio belongs to the fixed number field, which contains finitely many roots of unity. As in the companion, it contains 1, the finite nonzero ratios form a multiplicative subgroup \(H_h\) of size \(h\), and \(F\) permutes \(S\) because it is an invertible Möbius map preserving the set. Since \(F(0)=1\), the unique preimage of 1 is 0, so \(0\in S\). Thus
\[
 S=\{0\}\cup H_h\quad\text{or}\quad S=\{0,\infty\}\cup H_h. \tag{4}
\]
Again \(h\le4\): if at least five unit-circle points are in \(S\), at least three map into the unit circle, forcing the Möbius image of the circle to be the circle, incompatible with \(F(0)=1\). Here we use no transformation with a modified joining-edge weight.

Write \(u=1+y\); our current assumptions imply \(u\ne0,1\). For a rooted triangle, direct conditional expansion (see the companion) gives
\[
 A=x^2+by,\qquad B=A+2y(x+y)+y^2u. \tag{5}
\]

### 4.1. The two-point orbit without infinity

If \(S=\{0,1\}\), permutation forces \(F(1)=0\), so \(x=-y\). Then (5) gives \(A=y(y+b)\ne0\), since equality would imply \(x=b\), i.e. \(d=0\). Its ratio is \(1+y^2u/A\), which cannot equal 1 as \(y,u\ne0\). Hence it equals 0 and \(A=-y^2u\), or \(b=-y(2+y)\). Consider the simple rooted diamond whose root 0 is adjacent to all three other vertices \(1,2,3\), and whose private edges are \(12,13\). It is the complete graph on four vertices with just the nonroot edge \(23\) removed.

For a vacant root its private path gives
\[
 A_D=x^3+2byx+by^2=y^3u.
\]
For an active root, expand which of its three incident interaction terms \(y\) are selected. None contributes \(A_D\). Only edge \(01\) contributes \(y(x+y)^2=0\); selecting only \(02\) or only \(03\) contributes \(y[x^2+by+y(x+y)]=-y^3u\) each. Selecting \(01,02\) or \(01,03\) contributes \(y^2u(x+y)=0\) each. Selecting \(02,03\) pins the two private leaves to the same active color and gives \(y^2(x-1+u^2)=y^3u\), since the private center is vacant, has one of the other \(b-1\) colors, or the common selected color. All three root interactions selected give \(y^3u^2\). Summing gives \(B_D=y^3u^2\). Since \(y^3u\ne0\), the ratio is \(u\notin\{0,1\}\), a contradiction. This handles the only orbit with fewer than three projective points.

### 4.2. The remaining seven finite sets: exact parameter enumeration

Write
\[
 F(r)=(1+\alpha r)/(1+\beta r),\qquad
 \alpha=(b+y)/d,\quad\beta=b/d.
\]
Thus \(\alpha\ne\beta,\beta\ne0\), and the normalized parameters are
\[
 D=d/y=1/(\alpha-\beta),\quad
 B_0=b/y=\beta D,\quad X_0=x/y=(1+\beta)D. \tag{6}
\]
For each of the seven sets \(S\) left in (4), prescribe \(F(0)=1\), and the images of two other distinct points (one may be infinity). Enumerate ordered distinct images in \(S\setminus\{1\}\). The two linear equations in \(\alpha,\beta\) are exactly those in companion Section 6: for finite nonzero input \(r\) and finite image \(w\), \(r\alpha-rw\beta=w-1\); finite input with infinite image, \(r\beta=-1\); infinite input with finite image, \(\alpha=w\beta\); infinite input with infinite image, \(\beta=0\). Discard singular systems, noninvertible maps, or those failing the full permutation test. Each permissible Möbius map is in the field generated by the points of \(S\), which is \(\mathbb Q\), \(\mathbb Q(i)\), or \(\mathbb Q(\omega)\).

For every remaining map the exact list has \(X_0^2+B_0\ne0\); this is checked in the finite arithmetic certificate below. Divide (5) by \(y^2\). The triangle ratio is therefore finite and must be some \(w\in S\setminus\{\infty\}\). Consequently
\[
 u=(w-1)(X_0^2+B_0)-2X_0-2. \tag{7}
\]
For each choice of \(w\), discard \(u=0,1\) (already handled), set \(y=u-1\), then \(x=yX_0,b=yB_0\).

At this point the parameter enumeration is finite and exact: there are 39 candidate rows, allowing duplicate actual parameter triples from different \(S\). The six rows not contradicted by the additional fixed rooted graphs give precisely the four already easy parameter triples \(y=-2,\ b=1,\ x\in\{0,2,1+i,1-i\}\).

To reproduce the finite conclusion, the accompanying self-contained Python script `EdgeEliminationSimpleGraphFiniteOrbitCertificate.py` uses Fraction arithmetic in the two fields \(\mathbb Q(i)\) and \(\mathbb Q(\omega)\). It enumerates all coefficient solutions just described, checks \(X_0^2+B_0\ne0\), then checks (7) for every finite \(w\). Each of the 33 non-easy rows is contradicted by one of the following five actual rooted simple graphs. Index vertices \(0,\ldots,n-1\) with root 0. Enumerate all unordered pairs of distinct vertices lexicographically; a mask selects precisely the pairs whose bits (least-significant first) are 1:
\[
 (n,\text{mask})\in\{(4,27),(4,30),(4,31),(4,63),(5,127)\}. \tag{8}
\]
No loops or parallel edges can occur in these masks. For each rooted graph the script evaluates the two conditional factors by the explicit rank-free expansion: for root vacant, delete incident edges and sum all selected edge subsets of the private graph with isolated factor \(x\), covered-component factor \(b\), and edge factor \(y\). For root active, expand all selected edge subsets, assigning factor 1 (fixed active color) to its root component, and \(x\) or \(b\) to the other isolated or covered components as appropriate. This is exactly the conditional-weight expansion in the companion. Check that the resulting ratio is outside the hypothesized set \(S\) (ignore a zero pair of conditional weights). The script verifies all 33 non-easy rows in under a second, and prints
\[
\begin{array}{l}
\texttt{witnessed non-easy candidate rows 33}\\
\texttt{classical easy candidate rows 6}\\
\texttt{PASS}.
\end{array}
\]
This proves genuine contradiction for each non-easy candidate separately; it is not merely a floating-point heuristic for finding a good activity. An outside ratio could conceivably be 0, infinity, or a root of unity *not* in the hypothesized \(S\); this is already a contradiction since \(S\) was the set of all realized ratios. The existence of a non-root-of-unity ratio then follows from exclusion of every finite set (4), not from assuming the individual witness ratio itself is necessarily non-root.

We conclude that all nondegenerate points outside the known Gauss-sum easy quartet admit generic activity access by simple rooted graphs. This reasoning includes the prior isolated hard point \(x=0,b=2,y=-2\), independently of the multigraph finite-orbit classification. Its separate occupancy-copy proof in the companion likewise happens to be simple.

Combining Sections 2–4 proves the theorem in full.

## 5. Complexity and scope

All finite algebraic parameters are fixed; the certificate is only an exhaustive constant-size case analysis. An actual generic simple gadget can be found by enumerating finite rooted simple graphs and testing their polynomial weights exactly in the fixed field, terminating by Section 4. Once fixed, all interpolations are polynomial time as in the companion; path stretches have polynomial lengths for interpolation and constant length in the algebraic-root cases. The highest-degree activity profiles depend only on degrees of the simple input graphs. The matching reduction uses private degree-one leaves. The labelled extension is immediate because a hard single-label instance uses simple graphs, while the easy mixture algorithms from the companion already work on general multigraphs.

The result concerns the full pointwise algebraic evaluation classification with simple graphs as inputs. No bounded-degree, planar, or approximation classification is asserted.

[AGM] I. Averbouch, B. Godlin, J. A. Makowsky, *A most general edge elimination graph polynomial*, arXiv:0712.3112, https://arxiv.org/abs/0712.3112, §8 Question 1 for ordinary and labelled tractable points.

[S] Blake Stone, *Complete algebraic-point complexity of the universal edge-elimination polynomial*, 1 January 2027, companion proof. Its original general rooted activity identities, exact multigraph dichotomy and labelled palette theorem are used explicitly, https://github.com/blakestone-x/math/blob/6155a4f1cabf0542882289cd452c344dc63ff1dc/Theoretical-Computer-Science/AverbouchGodlinMakowsky-Hoffmann-UniversalEdgeEliminationPolynomial-CompleteAlgebraicPointComplexityDichotomy-20270101/paper.md.

[JVW] F. Jaeger, D. L. Vertigan, D. J. A. Welsh, *On the computational complexity of the Jones and Tutte polynomials*, Math. Proc. Cambridge Phil. Soc. 108 (1990), 35–53, https://doi.org/10.1017/S0305004100068936. See also H. Dell, T. Husfeldt, D. Marx, N. Taslaman, M. Wahlén, *Exponential Time Complexity of the Permanent and the Tutte Polynomial*, ACM TALG 10(4) (2014), arXiv:1206.1775, the earlier simple-graph stretching and complexity literature. The ordinary simple-graph Tutte reduction and ordinary weighted matching hardness are not claimed new.

Independent mathematical review reconstructed and checked the entire proof and certificate source. The exact Python checker also ran successfully. Targeted current searches for fixed algebraic evaluation on simple graphs identified the original generic multigraph result, prior ordinary simple-graph Tutte literature, and equivalent-form studies, but not the same full simple-graph edge-elimination classification. The broad own-repository and raw source gates of the pinned companion apply here as well.

