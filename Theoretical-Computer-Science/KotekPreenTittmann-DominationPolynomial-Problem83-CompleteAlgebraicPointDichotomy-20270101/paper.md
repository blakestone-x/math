# Resolving both exceptional domination-polynomial evaluations: Kotek–Preen–Tittmann Problem 8.3

Blake Stone — January 1, 2027

## Abstract

We answer Problem 8.3 in Kotek, Preen and Tittmann's 2013 paper on domination polynomials: exact evaluation at both \(-1\) and \(-2\) is #P-hard, even on simple graphs. In fact, for every fixed nonzero algebraic number \(\lambda\), evaluation of the domination polynomial \(D(G;\lambda)\) is #P-hard, so the only tractable algebraic point is zero. The difficulty at \(-1\) is addressed with a private four-cycle rooted by a pendant edge, whose exact conditional weights are \(2,3,2\). Repeating this gadget gives a one-variable interpolation to the classical induced subgraph component polynomial at component weight two. At \(-2\) a private triangle with two pendant leaves gives the exact evaluation shift to \(+2\). Two smaller rooted trees handle odd-order complex roots of unity, completing the algebraic classification. The proof uses the earlier two-colour/no-cross-edge interpretation of the component polynomial, not a new claim about that interpretation.

## 1. Historical question and theorem

For a finite simple graph \(G=(V,E)\), let \(N[S]\) denote the closed neighborhood of \(S\subseteq V\), including \(S\) itself, and define
\[
 D(G;\lambda)=\sum_{\substack{S\subseteq V\\N[S]=V}}\lambda^{|S|}.
\]
Kotek, Preen and Tittmann [KPT], *Domination Polynomials of Graph Products*, arXiv:1305.1475v2 (23 December 2013), Theorem 7.1 establishes #P-hardness for every rational \(\lambda\notin\{0,-1,-2\}\), using a strong product with a clique and interpolation. Their actual PDF p. 15, Problem 8.3 explicitly asks the complexity at \(-1\) and \(-2\). We answer both and extend the classification to arbitrary fixed algebraic numbers, with exact number-field representations and polynomial-time Turing reductions.

**Theorem.** For every fixed algebraic \(\lambda\ne0\), exact evaluation of \(D(G;\lambda)\) on simple undirected loopless graphs is #P-hard. The sole tractable algebraic point is \(\lambda=0\), with value zero for every nonempty graph and one for the empty graph. Hardness also holds if the input is required to be connected, under the stated Turing reductions.

All generic rational points already treated by [KPT] are credited; the newly resolved exceptional rational points are precisely \(-1,-2\). We do not make an approximation claim or a claim of #P membership for signed or complex output values. At \(-1\) the output is an odd integer by the classical parity theorem of Brouwer [B]; this combinatorial fact is entirely consistent with the hardness established here.

## 2. Conditional domination weights

Let \(R\) be a finite simple rooted graph with root \(r\) and private vertex set \(W=V(R)\setminus\{r\}\), attached to an old graph solely by identifying \(r\) with one old vertex. Define three weights, excluding any weight for the root itself:
\[
\begin{split}
 A&=\sum_{\substack{T\subseteq W\\W\subseteq N_R[T\cup\{r\}]}}\lambda^{|T|},\\
 B&=\sum_{\substack{T\subseteq W\\W\subseteq N_R[T]}}\lambda^{|T|},\\
 C&=\sum_{\substack{T\subseteq W\\W\subseteq N_R[T]\\r\notin N_R[T]}}\lambda^{|T|}.
\end{split} \tag{1}
\]
Thus \(A\) requires all private vertices dominated with the root selected, \(B\) requires them dominated without the root selected (but permits a selected private neighbor), and \(C\) also forbids any selected private neighbor of the root. We use \(C\) for the no-private-domination weight, not for its complement.

Attach \(k\) disjoint copies of \(R\) at each vertex of an arbitrary simple graph \(G\) with \(n\) vertices, sharing only the corresponding old root. Denote the resulting simple graph by \(G\star R^k\). Conditional on the selected old set \(S\), there are three possibilities for any old vertex:
- selected: it contributes \(\lambda A^k\), since it dominates itself as well as allowing the conditional private domination;
- unselected but already dominated by another old selected vertex: it contributes \(B^k\), irrespective of which private vertices dominate the root;
- unselected and not dominated from the old graph: at least one private copy must dominate the root, contributing \(B^k-C^k\).

These private choices are independent given \(S\). Consequently, with \(U(S)=n-|N_G[S]|\),
\[
 D(G\star R^k;\lambda)=
 \sum_{S\subseteq V}
 \lambda^{|S|}(A^k)^{|S|}
 (B^k)^{|N_G[S]|-|S|}
 (B^k-C^k)^{U(S)}.
 \tag{2}
\]
This is a finite polynomial identity, valid for negative or complex \(\lambda\) just as for positive ones. In particular if \(B\ne0\),
\[
 B^{-kn}D(G\star R^k;\lambda)
 =\sum_S \left(\lambda(A/B)^k\right)^{|S|}
                  \left(1-(C/B)^k\right)^{U(S)}.
 \tag{3}
\]
Every gadget below has fixed size and the oracle queries use at most \(n+1\) copies per old vertex. No edge or vertex outside one private copy is shared except for the specified root; all graph outputs are simple.

## 3. The two-colour subgraph component transform

Write
\[
 Q(G;t,2)=\sum_{I\subseteq V} t^{|I|}2^{c(G[I])}
\]
for the earlier subgraph component polynomial of Tittmann, Averbouch and Makowsky, with \(c(\varnothing)=0\). We recall its two-colour expansion:
\[
 \sum_{S\subseteq V} t^{|S|}(1+t)^{U(S)}
 =\sum_{S,T:\,T\subseteq V\setminus N[S]} t^{|S|+|T|}
 =Q(G;t,2).
 \tag{4}
\]
The first equality expands over all possible sets \(T\) outside the closed neighborhood. The second follows by grouping according to \(I=S\cup T\): the two selected sets are disjoint and there are no edges between them. Each connected component of \(G[I]\) must belong entirely to one of \(S,T\), and it has exactly two choices. The weight depends only on \(|I|\).

This two-colour expansion is not claimed as new. It appears directly in the classical component-polynomial/Widom–Rowlinson interpretation, and was explicitly developed for the bivariate-domination transform by He, WRS-P013351-v1 (§§1–2, 27 Dec 2026), and for the trivariate-domination transform by He, WRS-P013418-v1 (§2.1, same date). The related component-product expression for the ordinary domination polynomial is in Kotek–Preen–Tittmann's *Subset-Sum Representations of Domination Polynomials*, arXiv:1207.2430, Corollary 11, and the exact cancellation of the two-colour terms is studied in He, WRS-P012458-v1 (26 Dec 2026). We explicitly credit these antecedents. The new mechanism is the rooted weighting interpolation (3) that obtains the positive/tunable two-colour count from one fixed ordinary domination-polynomial evaluation at each exceptional point.

We need only the following established hardness result: \(Q(G;1,2)\) is #P-hard even on simple graphs, by [TAM, Theorem 29 and proof (arXiv version), Theorem 30 in the published journal version], since \((1,2)\) avoids their exceptional lines and their proof works even on line graphs. No unpublished hardness input is needed.

For odd-order root-of-unity parameters below we also require a particular elementary extension. Suppose \(u=1+\lambda\) is a nonidentity root of unity of odd order. Evaluating \(Q(G;\lambda,2)\) is #P-hard in this case. To prove it, attach \(k\) private leaves at each vertex of \(G\) in the three-state interpretation of \(Q\): each vertex is vacant or selected in one of two colors, every selected vertex contributes \(\lambda\), and dissimilar chosen colors cannot be adjacent. Given a vacant old vertex, each leaf has total weight \(A_0=1+2\lambda=2u-1\); given a selected old vertex with a specified color, each has weight \(B_0=1+\lambda=u\). Thus the resulting evaluation divided by \(A_0^{kn}\) equals
\(Q(G;\lambda(B_0/A_0)^k,2)\). Since \(|u|=1,u\ne1\), one has \(|2u-1|>1\), so these nonzero activities are distinct for distinct \(k\). Interpolate the degree-\(\le n\) polynomial \(Q(G;t,2)\) and evaluate at \(t=1\). This proves the assertion with only simple graphs and the prior hard point \(Q(1,2)\).

## 4. The two outstanding rational points

### 4.1. \(\lambda=-1\)

Take \(R\) to have four private vertices forming a four-cycle, and connect the root to just one cycle vertex \(v\). The exact weights (1) at \(\lambda=-1\) are
\[
 (A,B,C)=(2,3,2). \tag{5}
\]
Indeed \(B=D(C_4;-1)=6-4+1=3\): every pair dominates the cycle, as does every triple and the whole set, but no singleton. For \(C\), omit \(v\), leaving three dominating pairs and the triple, contributing \(3-1=2\). If the root is selected, \(v\) need not be dominated from the cycle. The only extra selection dominating the other three private vertices but not \(v\) is the singleton of the opposite vertex. Its weight is \(-1\); adding it to \(B=3\) gives \(A=2\).

Set \(z_k=(2/3)^k\) in (3). The normalized fixed-point oracle outputs are
\[
 3^{-kn}D(G\star R^k;-1)
            =\sum_S (-z_k)^{|S|}(1-z_k)^{U(S)}.
 \tag{6}
\]
The right-hand side is a polynomial in \(z_k\) of degree at most \(n\), since \(|S|+U(S)\le n\). The \(n+1\) rational nodes \(z_k\), \(k=1,\ldots,n+1\), are distinct. Interpolate this polynomial and evaluate at \(-1\). By (4), its value is \(Q(G;1,2)\), a known #P-hard problem. This proves hardness at \(-1\).

In fact replacing \(-1\) by an arbitrary evaluation point \(-t\) after interpolation recovers the whole polynomial \(Q(G;t,2)\), not just its coefficient sum. The fact that every raw \(D(G;-1)\) is odd is no obstacle: the reduction uses exact signed integers and rational interpolation, not a claim that the hard numerical target itself is an odd count.

### 4.2. \(\lambda=-2\)

The private graph consists of a triangle on vertices \(a,b,c\), with two private pendant leaves at \(a\). The root is adjacent exactly to \(b,c\). At \(\lambda=-2\) its exact conditional weights are
\[
 (A,B,C)=(2,-2,-2). \tag{7}
\]
To check \(B\), split by whether \(a\) is selected. If it is, all four other private vertices are dominated and optional, contributing \(\lambda(1+\lambda)^4=-2\). If it is not selected, both leaves must be selected (which dominate \(a\)), and among \(b,c\) at least one is selected to dominate both. This contributes \(\lambda^2((1+\lambda)^2-1)=0\). For \(C\) require neither \(b\) nor \(c\) selected. Only the case \(a\) selected is possible, and it contributes \(\lambda(1+\lambda)^2=-2\). For \(A\) the root dominates \(b,c\), so their choices are optional also when \(a\) is not selected. The \(a\)-selected case still contributes \(-2\), and the \(a\)-unselected case gives \(\lambda^2(1+\lambda)^2=4\), yielding \(A=2\).

Now \(C=B\ne0\), so (3) at \(k=1\) receives no contribution when \(U(S)>0\), hence
\[
 D(G\star R;-2)=(-2)^n D(G;2). \tag{8}
\]
The value at \(2\) is #P-hard by [KPT, Theorem 7.1]. This proves hardness at \(-2\). All graphs in this explicit shift are simple, with five private vertices per old vertex.

## 5. Arbitrary algebraic points

Put \(u=1+\lambda\) and assume \(\lambda\ne0\), so \(u\ne1\). The clique replacement in [KPT, Theorem 2.2] is
\[
 D(G[K_k];\lambda)=D(G;u^k-1), \tag{9}
\]
where each old vertex becomes a \(k\)-clique and old adjacency becomes cross-complete. This follows because each nonempty block selection dominates its own block and all neighboring blocks; thus the old vertices supporting a nonempty selection must form a dominating set, and each nonempty choice has total weight \(u^k-1\). This formula is prior; its use below extends by exact number-field interpolation.

If \(u=0\), then \(\lambda=-1\) is already proved. If \(u\ne0\) is not a root of unity, the activities \(u^k-1\), \(k=1,\ldots,n+1\), are distinct. Equation (9) gives interpolation to the #P-complete dominating-set count \(D(G;1)\). If \(u\) is a root of even order \(h\), take \(k=h/2\) in (9), so \(u^k=-1\) and the shifted activity is \(-2\); this is #P-hard by Section 4.2. The clique size is a constant depending only on the fixed point.

Suppose finally \(u\) has odd order \(h\ge3\). We exhibit a rooted tree with \(A=B\ne0\) and \(r=C/B\) finite and nonzero, with modulus unequal to 1.

If \(h\ge5\), choose the rooted two-edge path with root at an endpoint, so the private graph is one edge \(ab\) and the root sees \(a\). To dominate the private edge, with or without the root selected, the private selection must be nonempty: even if the root dominates \(a\), vertex \(b\) needs \(a\) or \(b\). Thus \(A=B=\lambda(2+\lambda)=\lambda(1+u)\). To have no selected private neighbor \(a\), only \(\{b\}\) is possible, giving \(C=\lambda\). The ratio is \(r=1/(1+u)\). It is defined and nonzero. Its modulus is 1 only when \(u=e^{\pm2\pi i/3}\), which is excluded by \(h\ge5\).

For \(h=3\), choose the private two-leaf star with center \(a\), adding the root as one more leaf adjacent to \(a\). The private leaves must be dominated: either \(a\) is selected and the two leaves are optional, or both leaves are selected and \(a\) is not. This also ensures \(a\) is dominated, regardless of root selection. Thus
\[
 A=B=\lambda u^2+\lambda^2=2-2u,\qquad C=\lambda^2=-3u,
\]
using \(u^2+u+1=0\). The ratio is nonzero with modulus \(3/(2\sqrt3)=\sqrt3/2\ne1\).

In both cases (3) becomes
\[
 B^{-kn}D(G\star R^k;\lambda)=
              \sum_S \lambda^{|S|}(1-r^k)^{U(S)}.
 \tag{10}
\]
Interpolate the degree-\(\le n\) polynomial in \(w=1-r^k\) at \(k=1,\ldots,n+1\); nonzero \(r\) of modulus not 1 ensures distinct nodes. Evaluate at \(w=1+\lambda=u\). By (4) the result is \(Q(G;\lambda,2)\), which is #P-hard at these odd-order root activities by Section 3. This completes every algebraic case.

## 6. Complexity, exact fixture, and scope

All constructions are polynomial size and all interpolation nodes belong to a fixed number field with polynomial bit sizes. In the rational exceptional cases the scalar factors are explicit integers and the interpolation in (6) is rational. At a fixed algebraic point, the output has polynomial binary length in a rational basis; exact fixed-field interpolation and evaluation takes polynomial time. The case \(\lambda=0\) is immediate by definition. The polynomial is multiplicative on disjoint unions, so an oracle for connected graphs suffices to evaluate it on arbitrary graphs by separate queries to the connected components. This gives the stated connected hardness for the same Turing reductions.

The accompanying standalone exact diagnostic `DominationPolynomialExceptionalPointDiagnostic.js` directly checks the conditional weights (5), (7), the cubic-root star weights, and the full rooted substitution formula (2) on every simple base graph of order at most three (plus additional powers on one vertex). It also checks the subgraph-component identity (4) at three integer activities on every labelled simple graph of order at most five. It uses exact integers and Eisenstein-integer pairs, not floating-point interpolation. Running it with Node returned:
\[
\begin{array}{l}
\texttt{integer rooted substitution checks 48}\\
\texttt{cubic-root substitution checks 12}\\
\texttt{subgraph-component substitution checks 3300}\\
\texttt{PASS}.
\end{array}
\]
These diagnostics are supplemental; the deductions above prove the result without extrapolation from finite tests.

We do not claim a first proof that the generic rational evaluations are hard, nor first discovery of the component-polynomial/two-colour identity, nor a solution to the other graph-product questions in [KPT]. Problem 8.3 is the exact historical question answered here, with a full algebraic extension.

## Primary sources

[KPT] T. Kotek, J. Preen, P. Tittmann, *Domination Polynomials of Graph Products*, arXiv:1305.1475v2, 23 December 2013, https://arxiv.org/pdf/1305.1475v2. Theorem 2.2 (clique product), Theorem 7.1 (generic rational hardness), Problem 8.3 (PDF p. 15, both exceptional negative evaluations).

[TAM] P. Tittmann, I. Averbouch, J. A. Makowsky, *The Enumeration of Vertex Induced Subgraphs with respect to the Number of Components*, European J. Combin. 32 (2011), 954–974, https://arxiv.org/abs/0812.4147. Theorem 29 and proof in the actual arXiv PDF (journal Theorem 30) give hardness at \(Q(1,2)\).

[B] A. E. Brouwer, *The domination polynomial at −1*, https://homepages.cwi.nl/~aeb/math/domin.pdf (2009). The parity theorem and its scope are prior.

[H1] Z. He, *Two-colour counts and the bivariate domination polynomial*, WRS-P013351-v1, 27 December 2026, https://worldresearchstate.com/research/papers/WRS-P013351/v/1/paper.pdf, §§1–2. Exact transformation and equal-activity component interpretation.

[H2] Z. He, *Boundary and isolate counts in the trivariate domination polynomial*, WRS-P013418-v1, 27 December 2026, https://worldresearchstate.com/research/papers/WRS-P013418/v/1/paper.pdf, §2.1.

[H3] Z. He, *Dominating sets, even components and cancellation in the domination polynomial*, WRS-P012458-v1, 26 December 2026, https://worldresearchstate.com/research/papers/WRS-P012458/v/1/paper.pdf. The earlier Kotek–Preen–Tittmann ordinary domination component expansion (arXiv:1207.2430) and two-colour cancellation are prominently cited there.

Broad own-repository and current searches for the exact two exceptional evaluations found the 2013 open source question, the earlier parity result, and the cited component-polynomial antecedents, no matching resolution. Raw WRS14,045/AIRR5,189 metadata search found several related structural records; the three especially relevant WRS papers above were read directly and credited. They concern the two-colour transformation or cancellation itself, not hardness from a fixed domination-polynomial evaluation. The unrelated own Kelvin bounded-degree log-concavity result was also identified. The scope of the new contribution is precisely the fixed-evaluation gadget interpolation, not the earlier two-colour identity. The complete proof and exact diagnostic were independently cold-reviewed; the reviewer reconstructed all conditional identities, shifts and interpolation arguments. No mathematical blocker was found.

