# The complete algebraic-point complexity dichotomy for the subgraph component polynomial, even on line graphs of simple graphs

Blake Stone — 1 January 2027

## Abstract

In 2011 Tittmann, Averbouch and Makowsky proved the subgraph component polynomial hard to evaluate at all rational pairs except several lines. They explicitly asked about the two remaining activity lines and whether restriction to line graphs could yield extra tractable points. The rational activity -1 already follows indirectly from Hoffmann’s 2010 bivariate-chromatic evaluation theorem; we credit that antecedent and resolve the full missing activity -2 line and the algebraic classification, including the line-graph question. For every fixed algebraic pair \((x,y)\) with \(xy\ne0\) and \(y\ne1\), exact evaluation of the subgraph component polynomial is \(\#\mathrm P\)-hard, even on line graphs of finite connected simple graphs. The only tractable points in either domain are the previously known \(xy=0\) or \(y=1\). We use the known Trinks trivariate-chromatic representation on an underlying graph as a site-diluted Potts model, with a short direct polynomial identity. Parallel length-two *paths*, not parallel edges, provide unary activity gadgets and generic edge weights. For a non-root-of-unity edge interaction, an exponential-polynomial argument in a torsion-free group algebra proves that some fixed gadget has an activity ratio of infinite order. Roots of unity are resolved by explicit path bundles. The vanishing interaction is handled by the Hoffmann universal-clique shift and independent-set interpolation, presented with algebraic arithmetic. All oracle queries are line graphs of ordinary simple graphs. The theorem makes no claim of an additional planar or bounded-degree restriction.

## 1. The exact source question and the result

To avoid confusion with other graph polynomials denoted Q, define
\[
 Q(G;x,y)=\sum_{S\subseteq V(G)}x^{|S|}y^{c(G[S])},
 \qquad c(G[\varnothing])=0 .                                      \tag{1}
\]
Here \(G[S]\) is the ordinary induced subgraph, and \(c\) counts all its connected components, including singleton components. The empty subset contributes 1. This is the subgraph component polynomial, not the generating function of connected **partitions** of all vertices, nor the polynomial counting only nonempty connected subsets. Throughout, the input graph for (1) is simple.

The actual source is Tittmann, Averbouch and Makowsky [TAM11], European Journal of Combinatorics 32 (2011), 954–974, section 2, equation (2). Their Theorem 30, section 9.1, establishes fixed rational evaluation hardness away from \(xy=0,\ y=1,\ x=-1,\ x=-2\), in fact even on line graphs. Immediately after its proof they state that the two lines \(x=-1,-2\) remain unresolved, and ask whether there is a point that is hard for general graphs but easy on line graphs. We answer those two questions as a complete theorem, with an important prior-scope qualification: the rational x=-1 case already follows indirectly from Hoffmann's bivariate-chromatic evaluation theorem via the polynomial equivalence below. The new scope is the complete omitted rational line x=-2, together with the full algebraic-point classification and the resulting definitive line-graph comparison; we do not claim separate novelty at every individual point.

**Theorem 1.** For every fixed algebraic complex pair \((x,y)\) with \(xy\ne0\) and \(y\ne1\), evaluating (1) is \(\#\mathrm P\)-hard under polynomial-time Turing reductions even on line graphs \(L(G)\) of connected finite simple graphs G. Exact evaluation belongs to \(\mathrm{FP}^{\#\mathrm P}\) using fixed number-field output. At all other algebraic points it is polynomial-time computable:
\[
 Q(G;0,y)=Q(G;x,0)=1,\qquad Q(G;x,1)=(1+x)^{|V(G)|}.              \tag{2}
\]
In particular the full tractable set is the same for general graphs and for line graphs. The displayed classifications are ordinary complexity-theoretic hardness alternatives: as usual the hard alternative could itself become polynomial-time computable only under \(\mathrm{FP}=\#\mathrm P\).

If \(x=a/b,\ y=c/d\) are rational in lowest terms, with positive denominators b,d, the normalized value \(b^{|V(G)|}d^{|V(G)|}Q(G;x,y)\) is in \(\#\mathrm P\) when x,y are both nonnegative and in GapP in general; at the nontrivial points it is respectively \(\#\mathrm P\)-complete or GapP-complete under polynomial-time Turing reductions (with no first claim about the easy points). Completeness here is Turing, not parsimonious.

For source context [TAM11, Theorem 23] already relates the line-graph evaluation to the universal edge elimination polynomial \(\xi\); the generic rational hardness Theorem 30 uses Hoffmann's earlier evaluation theorem for \(\xi\). Fixed positive integral y has a site-color interpretation in [TAM11, Theorem 10], related to Widom–Rowlinson. Those are prior. The site-diluted representation also has an exact antecedent: Trinks [Tr12], equation (28) and Corollary 7, Eq. (34), gives the trivariate chromatic model and its edge-elimination substitution. Together with [TAM11, Theorem 23], these imply the identity (5) below. In particular at x=-1 the corresponding bivariate chromatic evaluation is P(G;1,y), whose rational nontrivial hardness was already proved in Hoffmann [H10, Theorem 4.19]. We give a direct self-contained derivation and extend the classification through explicit graph gadgets, not claim those representations or that rational subcase as new. We do not claim the known hardness off the omitted lines as new or classify the full three-variable \(\xi\) plane.

## 2. The exact diluted Potts identity on line graphs

Write \(G=(V,E)\) for a finite simple underlying graph, with \(n=|V|\). Its line graph has a vertex for each original edge; two line-graph vertices are adjacent exactly when their edges share an endpoint. For \(A\subseteq E\), the components of the induced graph \(L(G)[A]\) correspond exactly to components of the spanning edge-subgraph \((V,A)\) that contain at least one edge. Let \(c_+(A)\) count these non-isolated components. It follows immediately from (1) that
\[
                       Q(L(G);x,y)=\sum_{A\subseteq E}x^{|A|}y^{c_+(A)} .
                                                                    \tag{3}
\]
This is the edge-subset weight that will be transformed. Distinguish from the ordinary random-cluster polynomial, which uses all components, including isolated vertices:
\[
 Z(H;y,x)=\sum_{A\subseteq E(H)}x^{|A|}y^{c(H,A)}.                    \tag{4}
\]
For an induced subgraph \(H=G[I]\), its vertex set in (4) is exactly I; if I is empty, \(Z=1\).

In the notation of Trinks [Tr12, Eq. (28), (34)] this is the known specialization of the trivariate chromatic polynomial \(\widetilde P(G;1,y,1+x)\), by the equivalence with \(\xi(G;1,x,x(y-1))\) in [TAM11, Theorem 23]. We include a direct finite verification that also handles the exceptional values.

**Lemma 2.1 (dilution identity).** For every finite simple graph G and complex x,y,
\[
 Q(L(G);x,y)=\sum_{I\subseteq V}(1-y)^{n-|I|}\,Z(G[I];y,x).
                                                                    \tag{5}
\]

*Proof.* Expand the right side using (4) and reorder the finite sums by an edge set \(A\subseteq E(G)\). Write \(V_A\) for its endpoints, and \(r=|V_A|\). The possible I are exactly \(V_A\cup J\) where \(J\subseteq V\setminus V_A\). Within I, the edge set A has \(c_+(A)\) non-isolated components and \(|J|\) isolated vertices. Its total contribution after summing J is
\[
 x^{|A|}y^{c_+(A)}\sum_{J\subseteq V\setminus V_A}
                        (1-y)^{n-r-|J|}y^{|J|}
   =x^{|A|}y^{c_+(A)}((1-y)+y)^{n-r}
   =x^{|A|}y^{c_+(A)} .
\]
This includes the empty edge set, which contributes 1. Summing gives (3), proving the polynomial identity. \(\square\)

For positive integer \(q=y\), (4) has the ordinary spin representation
\[
 Z(H;q,x)=\sum_{\sigma:V(H)\to\{1,\ldots,q\}}
                  \prod_{ab\in E(H)}(1+x\,{\bf1}_{\sigma_a=\sigma_b}).
                                                                    \tag{6}
\]
Indeed expanding each factor into the choice of 1 or a chosen x-edge imposes equality on components of the chosen edge set, which can be colored in \(q^{c(A)}\) ways. By (5) and (6), the line-graph polynomial has the following site-diluted model on G. There is a vacancy state 0 and q active colors \(1,\ldots,q\). Each vacancy vertex has weight \(a=1-q\), each active vertex weight 1. Each edge has weight u when both endpoints have the same **nonzero** color, and weight 1 otherwise, where
\[
                            u=1+x,\qquad a=1-y .
\]
Let \(M\) be the interaction matrix, in vacancy/active-color coordinates:
\[
          M_{00}=M_{0i}=M_{i0}=1,\quad M_{ii}=u\ (i>0),\quad
          M_{ij}=1\ (i,j>0,\ i\ne j).                            \tag{7}
\]
Every statement below made with q positive integral has, by (5), an exact polynomial interpretation in arbitrary complex y. In particular, identities for conditioned terminals (one or two specified nonzero color labels, either same or different) are first calculated for infinitely many integer q large enough to provide those labels, and then yield polynomial identities after all sums are expanded. When using such conditional formulas to produce a graph identity, we will write its right side in ordinary random-cluster polynomials, so the equality extends to arbitrary fixed algebraic x,y by polynomial identity, not by treating a nonintegral y as a literal number of colors. The vacancy weight a remains \(1-y\), even when a formal active-color parameter is later shifted.

We assume throughout the remaining proof that \(x\ne0,\ y\ne0,1\). Thus \(u\ne1\), \(a\ne0\). Weight cancellations are allowed and we use exact algebraic arithmetic.

## 3. A simple-graph path bundle and its unary activities

For a vertex v of an existing graph, consider a fixed gadget consisting of another terminal w and k private middle vertices, each joined to both v and w, with no direct edge vw. Call it a bundle of k length-two paths, with root v. It is the ordinary simple graph \(K_{2,k}\), with the other terminal and all middles private. We will use both its two-terminal and its one-terminal effects in (5).

For positive integer \(q=y\), let \(D\) be the diagonal vertex-weight matrix \(\operatorname{diag}(a,1,\ldots,1)\). Summing over the state of one private middle vertex on a length-two path gives the two-terminal matrix \(N=MDM\). Its entries are particularly simple:
\[
 \begin{array}{c|c}
 \text{terminal states}&N\text{ entry}\\ \hline
 0,0 &1\\
 0,i\text{ or }i,0 &u\\
 i,i \ (i>0)&u^2\\
 i,j\ (i,j>0,\ i\ne j)&2u-1 .
 \end{array}                                                       \tag{8}
\]
For example the 00 entry is \(a+q=1\); a mixed entry is \(a+u+(q-1)=u\); an equal active-color entry is \(a+u^2+q-1=u^2\); two different active colors have entry \(a+2u+q-2=2u-1\). Define \(w_0=2u-1\), to distinguish the scalar from the other terminal vertex w. The k disjoint paths have independent private middle states conditional on the two terminals, so their entry is the k-th power of the corresponding value in (8).

For a unary gadget, also sum over the private terminal w including its vertex weight. The multiplier at a vacant root v and an active root v, respectively, is
\[
 A_k=a+y u^k,\qquad
 B_k=a u^k+u^{2k}+(y-1)w_0^k .
                                                                    \tag{9}
\]
Indeed a vacant root has private vacant terminal contribution a and y active colors each \(u^k\). An active root has private vacant terminal contribution \(a u^k\), the same active color contributes \(u^{2k}\), and the \(y-1\) different colors contribute \(w_0^k\). The root's own original vertex weight is not included in either multiplier. These are polynomial formulas in x,y and will be used at all complex values through (5).

We prove that at every \(u\ne0,1\) we can fix one k≥1 for which both \(A_k,B_k\) are nonzero and \(B_k/A_k\) is not a root of unity. The case \(u=0\) will be handled separately.

### 3.1. Nonzero roots of unity other than 1

Suppose \(u\) has finite order \(\ell\ge2\), and take k a positive multiple of \(\ell\). Then \(u^k=1\) and \(u^{2k}=1\). Thus
\[
             A_k=1,\qquad B_k=2-y+(y-1)w_0^k .                    \tag{10}
\]
Since \(|u|=1\) and \(u\ne1\), the inequality
\[
           |2u-1|^2=5-4\operatorname{Re}u>1
\]
holds, and \(y-1\ne0\). Consequently \(|B_k|\to\infty\) along the multiples of \(\ell\), so for a sufficiently large fixed k we have \(|B_k|>1\), giving the desired ratio. This works, for example, at \(u=-1\), i.e. the entire still-unknown rational line x=-2 of the original source. In this case \(w_0=-3\) and any sufficiently large even k works for every fixed \(y\ne0,1\), without a restriction on the sign of y.

### 3.2. Nonzero u of infinite multiplicative order: a torsion-free exponential argument

Suppose \(u\ne0\) is not a root of unity. In this subsection x,y are algebraic, so \(K=\mathbb Q(x,y)\) is a fixed number field, and contains \(u,w_0\). Its group \(\mu(K)\) of roots of unity is finite: an m-th primitive root of unity has degree \(\varphi(m)\) over \(\mathbb Q\), and \(\varphi(m)\to\infty\). The latter elementary fact follows, for example, from \(\varphi(m)^2\ge m/2\), verified on prime powers and multiplied. Thus only finitely many m occur in a fixed finite-degree field. We will show some ratio \(B_k/A_k\) avoids the finite set \(\{0\}\cup\mu(K)\) and has nonzero denominator.

If \(w_0\ne0\), let \(\Gamma\) be the finitely generated multiplicative abelian group generated by u and \(w_0\) inside \(K^\times\). Its torsion subgroup is finite by the finite-generation structure theorem (or the finiteness of \(\mu(K)\)). Take a positive integer M divisible by its exponent. The subgroup \(\Gamma_M=\langle u^M,w_0^M\rangle\) is torsion-free: its elements are M-th powers of elements of \(\Gamma\), and if such a power is torsion then its preimage is torsion, hence the power is 1. It is a finitely generated torsion-free abelian group, so a free abelian group of some finite rank. If \(w_0=0\), take \(M=1,\ \Gamma_M=\langle u\rangle\), and omit every term involving \(w_0^k=0\) for k≥1. In either case \(U=u^M\) has infinite order. When \(w_0\ne0\), write \(W=w_0^M\).

Use the group algebra \(K[\Gamma_M]\), whose basis elements are indexed by the group elements and whose multiplication is their group multiplication. Since the group is free abelian, this algebra is an ordinary Laurent polynomial ring over K after choice of a group basis, in particular an integral domain. Write basis elements by their group labels and regard \(U,W,1\) below as such group-algebra monomials (not yet evaluated scalars). The sequences in (9) along \(k=Mt\) correspond to the Laurent polynomials
\[
 \mathcal A=a+yU,\qquad
 \mathcal B=aU+U^2+(y-1)W                                      \tag{11}
\]
where the last term is omitted if \(w_0=0\). We verify that all the Laurent polynomials
\[
       \mathcal A,\qquad \mathcal B-r\mathcal A
          \quad(r\in\{0\}\cup\mu(K))                               \tag{12}
\]
are nonzero as formal group-algebra elements. Since U has infinite order its monomials \(1,U,U^2\) are distinct. Thus \(\mathcal A\ne0\). In \(\mathcal B-r\mathcal A\), the coefficient at \(U^2\) is 1 unless \(W=U^2\). In the latter case it is \(1+(y-1)=y\ne0\). It cannot be changed by any term from \(r\mathcal A\). This deals explicitly with all possible monomial coincidences, including W equal to 1 or U, and also the zero \(w_0\) case. Hence every factor in (12) is nonzero.

Their finite product is a nonzero Laurent polynomial in the integral domain:
\[
              \mathcal D=\mathcal A
                    \prod_{r\in\{0\}\cup\mu(K)}(\mathcal B-r\mathcal A)\ne0.
                                                                    \tag{13}
\]
When a group monomial with label \(g\in\Gamma_M\subset K^\times\) is evaluated at \(g^t\), this is a ring homomorphism into K. In this evaluation (11) become \(A_{Mt},B_{Mt}\). For a nonzero finite Laurent polynomial \(\mathcal D=\sum_{j=1}^J c_j g_j\) with distinct labels \(g_j\in K^\times\) and nonzero coefficients, the sequence \(\sum_j c_j g_j^t\) cannot vanish at every positive integer t: if it vanished for \(t=1,\ldots,J\), the resulting ordinary Vandermonde system with distinct nonzero bases \(g_j\) would force all coefficients to be zero. Choose such a t at which \(\mathcal D\) does not vanish. We obtain
\[
 A_{Mt}\ne0,\qquad B_{Mt}/A_{Mt}\notin\{0\}\cup\mu(K).
\]
The ratio belongs to K, so it is nonzero and not a complex root of unity. Fix \(k=Mt\) henceforth. This is an existence proof of a finite point-dependent gadget, sufficient for the fixed-point reduction. It does not require solving any exponential Diophantine equation, nor an effective bound uniform as x,y vary. If an explicit gadget at a fixed algebraic point is needed, simple enumeration of k and testing membership in the finite root-of-unity set of K also terminates by this proof. The argument did not assume \(w_0/u^2\) or any other scalar ratio has infinite order; torsion coincidences are precisely why the group-algebra step includes M.

Combining §§3.1–3.2 proves the following.

**Lemma 3.1.** For every fixed algebraic \(xy\ne0,\ y\ne1,\ x\ne-1\), there exists a fixed positive integer k such that the two unary activities (9) have \(A_k\ne0,\ B_k\ne0\), and their ratio \(\rho=B_k/A_k\) has infinite multiplicative order. The gadget giving these activities is a finite ordinary simple graph.

## 4. Recovery of an all-active Potts model from the line-graph oracle

Fix x,y as in Lemma 3.1, with its fixed k, and let H be a simple graph on \(N\) vertices. Attach t copies of the unary bundle \(K_{2,k}\) by identifying their roots with each vertex of H; all other vertices and edges are private, with no identifications between copies or between different vertices. The resulting graph \(H_t\) is simple: each added edge has one private endpoint and there are no repeated pair incidences. Each copy contributes \(A_k\) or \(B_k\) independently conditional on the root state; the vacancy weight a or active weight 1 of the root is counted once, as in H.

For positive integer y the diluted model (5)–(7) yields immediately
\[
 Q(L(H_t);x,y)=
   \sum_{I\subseteq V(H)}
          a^{N-|I|} Z(H[I];y,x) A_k^{t(N-|I|)} B_k^{t|I|}.
                                                                    \tag{14}
\]
Here I specifies the active original vertices and any edges between them have the ordinary interaction of (6), while all edges incident with original vacancies have weight 1. All private states have been summed using (9). Both sides of (14) are polynomials in x,y before the quotient below; hence (14) holds at all complex values by equality for all x and infinitely many positive integers y. Divide by the nonzero \(A_k^{tN}\):
\[
 A_k^{-tN}Q(L(H_t);x,y)
       = P_H(\rho^t),\qquad
 P_H(X)=\sum_{I\subseteq V(H)}
                    a^{N-|I|} Z(H[I];y,x)X^{|I|}.                   \tag{15}
\]
We use \(t=0,\ldots,N\). The N+1 powers \(\rho^t\) are distinct, so interpolate the degree-at-most-N polynomial \(P_H\). Its top coefficient is exactly
\[
                         [X^N]P_H(X)= Z(H;y,x),                    \tag{16}
\]
because the only subset of cardinality N is all of H. This forces every original vertex active but leaves the ordinary edge interactions unchanged. In particular an oracle for the fixed original subgraph component polynomial on line graphs of simple graphs computes the ordinary Potts random-cluster evaluation (4) of any simple H at the original \((y,x)\). It does not require that the fixed oracle itself be a modified activity model.

If some H is disconnected, the line graphs of its resulting components are disjoint and the value of Q is multiplicative under disjoint union, directly by splitting the vertex subsets in (1). Hence one can use the oracle only on line graphs of connected simple underlying graphs: compute each connected component separately, and multiply. Underlying isolated vertices give empty line graphs with Q=1. The same observation will apply to all later constructions.

### 4.1. Source hardness on simple graphs for generic ordinary interactions

We use the classical Jaeger–Vertigan–Welsh [JVW90] complete Tutte evaluation dichotomy, stated for algebraic points on arbitrary graphs. In its standard \((X,Y)\) variables, exact computation is \(\#\mathrm P\)-hard except the hyperbola \((X-1)(Y-1)=1\) or the eight special points
\[
  (1,1),\ (-1,-1),\ (0,-1),\ (-1,0),\ (i,-i),\ (-i,i),
                           \ (\omega,\omega^2),\ (\omega^2,\omega)
 \qquad (\omega=e^{2\pi i/3}).
                                                                    \tag{17}
\]
For fixed \(x',y\ne0\) the standard subset-expansion normalization gives
\[
 Z(G;y,x')=
       (x')^{|V(G)|-c(G)}y^{c(G)}
                     T_G(1+y/x',\,1+x').                           \tag{18}
\]
This follows by comparing the single-edge-subset terms in the definitions of Tutte and (4). Thus if \(y\ne0,1,\ x'\ne0\) and \(u'=1+x'\) is nonzero and not a root of unity, the point in (18) is hard: the hyperbola parameter is y≠1, and every second coordinate among (17) is either zero or a root of unity. The factors in (18) are nonzero and exactly removable.

We include a direct reduction showing that this ordinary Potts hardness can be taken on **simple** graphs even if [JVW90] is stated allowing parallel edges or loops. Loops give the known factor \(u'\ne0\) each, so remove them; after removal a loopless multigraph may still have labeled parallel edges. Let \(x'=v\ne0\), \(y\ne0\), and put \(\alpha=1+y/v\ne1\). Replace each original edge by a private path of length \(l\ge2\) to produce a simple graph \(G^{[l]}\). For integer y the ordinary spin interaction matrix is \(J+v I\), with \(J\) the all-ones matrix in active colors. Its l-th power between the two original endpoints is
\[
 (J+v I)^l=v^l I+\eta_l J,\qquad
       \eta_l=\frac{(v+y)^l-v^l}{y}
              =\frac{v^l(\alpha^l-1)}{y}.
\]
As usual this extends algebraically as a random-cluster identity after summing all colors. Whenever \(\eta_l\ne0\) it gives
\[
          Z(G^{[l]};y,v)=\eta_l^{|E(G)|}\, Z(G;y,v_l),
         \qquad v_l=\frac{y}{\alpha^l-1}.                           \tag{19}
\]
The graph \(G^{[l]}\) is simple because original edges have distinct private internal vertices, and loops were removed.

If \(\alpha=0\), taking \(l=2\) gives \(v_l=-y=v\) and \(\eta_l\ne0\). If \(\alpha\ne0\) is a root of unity, choose \(l\ge2\) congruent to 1 modulo its order, giving \(\alpha^l=\alpha\ne1\), hence \(v_l=v\) and \(\eta_l\ne0\). If \(\alpha\) is nonzero and not a root of unity, use \(l=2,\ldots,m+2\), where m is the number of edges; the resulting m+1 values \(v_l\) are distinct and all denominators nonzero. Interpolation of \(Z(G;y,V)\) as degree-at-most-m polynomial in its edge variable V therefore returns its value at v. All query graphs are simple and of polynomial size, with exact fixed number-field computations. This proves the required simple-graph hardness at the generic ordinary interactions in (18) without any convention about multigraph inputs in [JVW90]. It also works for connected input by paths preserving connectedness (or componentwise multiplication).

## 5. The generic and nonzero resonant cases of the line-graph theorem

### 5.1. Nonzero u of infinite order

If \(u=1+x\ne0\) has infinite multiplicative order, Lemma 3.1 and (15)–(16) reduce the all-active Potts polynomial \(Z(H;y,x)\) on simple H to the original line-graph oracle. This ordinary evaluation is hard by §4.1 with \(x'=x,\ u'=u\). Hence the line-graph oracle is \(\#\mathrm P\)-hard in this entire case, not just at rational points.

### 5.2. Nonzero roots of unity other than 1

Suppose u has finite order \(\ell\ge2\), and again let \(w_0=2u-1\) so \(|w_0|>1\). Lemma 3.1 still gives the unary gadget for pinning, but the ordinary all-active Potts evaluation at u itself might be an exceptional Tutte point. We therefore vary an edge interaction using the two-terminal version of (8), retaining the same oracle and pinning only selected graph vertices.

Fix a positive multiple \(l\) of \(\ell\) (for example \(l=\ell\)). Given any simple base graph G on n vertices and m edges, replace each edge by l private length-two paths, with no direct original edge; call the resulting ordinary simple graph \(J(G,l)\). The internal middles of different edges are private. Attach t copies of the **unary** gadget from Lemma 3.1 to each original vertex of G, but not to any of these middle vertices. This graph remains simple. Conditional on any subset of active original vertices, all private unary gadgets contribute \(A_k\) or \(B_k\) independently, so dividing by \(A_k^{tn}\) and interpolating at \(\rho^t\) for \(t=0,\ldots,n\) recovers its top coefficient, the partition sum with every original vertex active and all edge-path middles freely summed. This is the very same argument as (14)–(16), with a distinguished original vertex class instead of the entire vertex set; for integer y its right side is a polynomial in X and x,y from summing all private spin states, and for arbitrary y it extends by polynomial identity, equivalently by applying (14) with vertex-specific activity on that class only.

With all original vertices active, the l paths of each edge have same-color weight \(u^{2l}=1\) and different-color weight \(w_0^l\) by (8). Thus this top coefficient, for integer y and then as an algebraic identity, is exactly
\[
                     w_0^{lm}\, Z(G;y,w_0^{-l}-1).                 \tag{20}
\]
To see the identity without any interpretation of rational exponents as spin counts, expand the product over original edges as
\(w_0^l+(1-w_0^l){\bf1}_{\text{equal}}\), sum over original colors, and get the polynomial
\(\sum_{A\subseteq E(G)} (w_0^l)^{m-|A|}(1-w_0^l)^{|A|} y^{c(A)}\).
This equals (20) with no pole because \(w_0\ne0\).

The effective interaction is \(u'=w_0^{-l}\), satisfying \(0<|u'|<1\). Hence \(u'\ne0,1\) and is not a root of unity, and \(x'=u'-1\ne0\). The normalization \(w_0^{lm}\) is removable. By §4.1 this ordinary evaluation is hard on simple base G. This establishes line-graph hardness for **every** nonzero resonant input, including x=-2 at every algebraic \(y\ne0,1\). It uses ordinary simple path bundles and does not rely on replacing an edge by a parallel-edge multigraph.

## 6. The vanishing interaction \(u=0\), i.e. \(x=-1\)

This is the only remaining case in our self-contained classification. The rational instances of this line were already an indirect consequence of Hoffmann [H10, Theorem 4.19]: the bivariate chromatic evaluation P(G;1,y) is hard for rational y other than 0,1. Hoffmann's Lemma 4.20 and Proposition 4.21 use the same universal-vertex shift represented explicitly by the triangular clique-join system (23). We reproduce that mechanism here with fixed algebraic arithmetic; no first rational x=-1 result is claimed. This case requires a distinct transformation, since (9) need not give a non-root-of-unity activity. At \(x=-1\) the random-cluster polynomial (4) is the chromatic polynomial:
\[
                        Z(H;y,-1)=\chi_H(y).
\]
This is the usual subset expansion for the chromatic polynomial, by inclusion–exclusion on monochromatic edges (or (6) with equal-color weight zero). Thus (5) becomes
\[
 Q(L(G);-1,y)=\sum_{I\subseteq V(G)}a^{n-|I|}\chi_{G[I]}(y),
                   \qquad a=1-y\ne0.                             \tag{21}
\]
For fixed algebraic y and a, define the auxiliary polynomial in a formal active-color parameter T,
\[
               F_G(T)=\sum_{I\subseteq V(G)}a^{n-|I|}\chi_{G[I]}(T).
                                                                    \tag{22}
\]
It has degree at most n. The vacancy parameter a remains fixed as \(1-y\), not \(1-T\).

For \(t\ge0\), let \(G\vee K_t\) be the join of G with a new disjoint clique on t vertices, joining every clique vertex to every vertex of G. It is a simple graph, and \(K_0\) denotes no new vertices. If exactly s of the clique vertices are active, their induced graph is a clique, and they are adjacent to every active vertex of G. In a proper coloring they therefore use s distinct colors, which may be chosen in \((y)_s=y(y-1)\cdots(y-s+1)\) ordered ways; the active original vertices must use colors avoiding those s. Formally for every polynomial color variable T and every induced original graph \(H\),
\[
                   \chi_{H\vee K_s}(T)=(T)_s\,\chi_H(T-s).
\]
It holds for all positive integers \(T\ge s\) by the coloring argument and hence for all complex T by polynomial identity, including negative or nonintegral numbers. Thus (21) applied to the join gives the exact identity
\[
 Q(L(G\vee K_t);-1,y)=
     \sum_{s=0}^{t}\binom ts (y)_s a^{t-s}F_G(y-s).
                                                                    \tag{23}
\]
Indeed the \(\binom ts\) choices of active new clique vertices and the \(t-s\) vacant ones give precisely the displayed factors, and the original vacancy weight remains a as in (22).

If y is a positive integer \(q\ge2\), use \(t=0,\ldots,q-1\). The triangular system (23) has nonzero diagonal coefficients \((q)_t\) at all these t. Solve successively for \(F_G(q),F_G(q-1),\ldots,F_G(1)\). Since q is fixed this uses a constant number of oracle calls. If y is not a nonnegative integer, none of the falling factorials \((y)_t\) vanish. Use \(t=0,\ldots,n\), solve the triangular system to obtain \(F_G(y),F_G(y-1),\ldots,F_G(y-n)\), and interpolate the degree-at-most-n polynomial (22) at these distinct values, then evaluate at 1. The excluded cases y=0,1 were trivial already. This exhausts all algebraic \(y\ne0,1\).

Finally the chromatic polynomial at 1 equals 1 for an edgeless graph (including the empty graph) and 0 for any graph with an edge. Therefore
\[
             F_G(1)=\sum_{\substack{I\subseteq V(G)\\I\ {\rm independent}}}
                                a^{n-|I|}
                    =a^n I(G;1/a),                              \tag{24}
\]
where \(I(G;z)=\sum_{I\ {\rm independent}}z^{|I|}\) is the ordinary independence polynomial. The scalar \(a^n\) is nonzero.

For completeness, evaluation of the independence polynomial at every fixed nonzero algebraic \(z\) is \(\#\mathrm P\)-hard by a trivial interpolation from the classical independent-set count \(I(G;1)\). Replace every vertex of G by a clique on r vertices, putting all possible edges between the two cliques corresponding to any old edge of G. This is the ordinary simple lexicographic clique replacement \(G[K_r]\). An independent set chooses at most one vertex of each clique, and its nonempty used cliques must form an independent set of G. Hence
\[
                            I(G[K_r];z)=I(G;rz).
\]
Use \(r=1,\ldots,n+1\) and the distinct points rz (since \(z\ne0\)) to interpolate the original independence polynomial and evaluate at 1. Its ordinary total count is \(\#\mathrm P\)-complete, for example by taking complements of vertex covers in the classical Provan–Ball [PB83] counting theorem. All graphs used here are simple and have polynomially many vertices and edges.

Combining this with (23)–(24), the original line-graph oracle at \(x=-1\) computes a \(\#\mathrm P\)-hard quantity for every \(y\ne0,1\). The underlying joins themselves are simple graphs, so their line graphs are valid even under the ordinary simple-graph definition. Component multiplication can be used when a join with t=0 is disconnected, as discussed after (16). This resolves the second formerly exceptional activity line, including all possible nonintegral algebraic y.

## 7. Complexity bookkeeping and scope

For fixed algebraic x,y, all numbers and arithmetic above are in a fixed finite extension K of \(\mathbb Q\); even the auxiliary effective interactions in (19)–(20) belong to that field. Exact outputs may be represented in a fixed rational basis with fixed multiplication structure constants. A polynomial in x,y of degree O(N) and integer coefficients at most \(2^N\) has polynomial bit size in N in that basis, as follows by iterating multiplication by fixed rational matrices and clearing common denominators with a fixed exponential power. Every oracle output on a graph with N vertices is such an evaluation by (1). The line graph of an underlying graph with polynomially many edges can be constructed explicitly by checking pairwise endpoint incidences; even with high-degree vertices this has polynomial size and time.

The fixed gadgets in (9) have finite size depending only on x,y, and all t used for interpolation are at most the number of original vertices. Uniform edge paths in (19) have lengths O(m), and the rooted bundles in (20) have fixed l. All underlying graphs have polynomially many vertices and edges; the line-graph construction is polynomial in those sizes. The clique joins in (23), and the clique replacements in (24), likewise have polynomial size. Every arithmetic entry in the Vandermonde and triangular systems has polynomial bit size (their powers of fixed algebraic numbers have linear-in-exponent coordinate bit bounds). Using a rational field basis converts a number-field linear system into a rational one of only a fixed dimension factor larger. Exact fraction-free elimination or standard polynomial-bit rational elimination then takes polynomial time and all output bit sizes remain polynomial by determinant bounds. Thus the proof is in the standard exact Turing model, not a unit-cost real or complex arithmetic model. The point-dependent k chosen abstractly in §3.2 causes no dependence on the growing graph size, since this is a theorem for each *fixed* x,y.

The ordinary coefficient \(q_{ij}\) of (1) counts vertex bit-vectors with i chosen vertices and j connected components. This is a \(\#\mathrm P\) function under straightforward polynomial-size nondeterministic choices and graph component counting. A polynomial number of \(\#\mathrm P\) oracle queries therefore recovers all coefficients; exact number-field evaluation then proves the \(\mathrm{FP}^{\#\mathrm P}\) membership in Theorem 1. The easy formulas (2) follow from the empty choice and the fact that every nonempty induced subgraph has at least one component. They are computable in polynomial time at all those fixed algebraic points.

For rational inputs \(x=a/b,\ y=c/d\), the normalized function is the weighted sum
\[
  b^N d^N Q(G;a/b,c/d)
      =\sum_{S\subseteq V}
        a^{|S|} b^{N-|S|} c^{c(G[S])}d^{N-c(G[S])},
                  \qquad N=|V(G)|.
\]
When a,c are nonnegative these are nonnegative integer multiplicities realized by a polynomial-time nondeterministic count: independently choose among fixed integer possibilities for every selected/unselected vertex and for every component count exponent and its complement, with zero multiplicity interpreted as rejection. Negative a or c can be accommodated by absolute multiplicities and separation according to the sign, giving a difference of two \(\#\mathrm P\) counts. Nontrivial normalization factors are nonzero, computable and removable in polynomial bit time, so Theorem 1's hardness implies the claimed Turing completeness statements. The proof is exact and makes no approximation claims.

The two questions stated in [TAM11, §9.1] are therefore answered: at both listed activities x=-1 and x=-2, all points outside the three already-known easy lines are hard, and there is no additional tractable point on the line-graph domain. As noted above, the rational x=-1 case already follows from Hoffmann; the contribution here is the complete algebraic theorem, including the x=-2 line, and the resulting line-graph comparison. In fact we classify every fixed pair of algebraic complex numbers, not just rational pairs. The underlying graphs are simple, and by component multiplication the line graphs of connected simple graphs suffice for the hard reductions. We did not prove hardness for bounded-degree line graphs or for line graphs of planar graphs. Such restrictions would require further constructions, especially since the clique join is intrinsically nonplanar and the unary-attachment count may raise vertex degrees.

## 8. Exact finite diagnostic, references and prior-scope gate

The standalone Node.js diagnostic `TAMSubgraphComponentPolynomialDiagnostic.js` uses exact BigInt edge-subset and induced-subgraph evaluation, independently compares (5), enumerates the unary and two-terminal spin activities (8)–(9) for integer colors, tests pinning (14) at both positive and negative edge/component weights, and verifies the clique-join identity (23). Exact receipt: `PASS dilution 2736 unary activities 144 pinning identities 144 terminal entries 288 clique joins 64`. These finite checks supplement the all-algebraic identities, group-algebra lemma and exact complexity reductions proved above.

[TAM11] Peter Tittmann, Ilia Averbouch and Johann A. Makowsky, *The enumeration of vertex induced subgraphs with respect to the number of components*, European Journal of Combinatorics 32(7) (2011), 954–974, DOI 10.1016/j.ejc.2011.03.017. Actual open full journal text: https://www.sciencedirect.com/science/article/pii/S0195669811000680 . The exact definition is §2 Eq. (2), the edge-elimination relationship for line graphs is Theorem 23, and the earlier partial rational-point classification is Theorem 30, §9.1. The paragraph directly following Theorem 30's proof asks about the activities -1 and -2 and possible additional easy points on line graphs. Theorem 10 gives a separate ordinary vertex-state homomorphism interpretation for positive integral y. All these antecedents are explicitly credited.

[Tr12] Martin Trinks, *Proving properties of the edge elimination polynomial using equivalent graph polynomials*, arXiv:1205.2205v1 (May 10, 2012), actual PDF https://arxiv.org/pdf/1205.2205 . Section 3 Eq. (28) is the exact vacancy-weight expansion of the trivariate chromatic polynomial; Corollary 7 Eq. (34) identifies its edge-elimination substitution. Together with [TAM11, Theorem 23] this gives (5), which is not claimed as a first graph-polynomial identity. Its underlying weighted-color model also has the antecedents credited by Trinks.

[H10] Christian Hoffmann, *Computational Complexity of Graph Polynomials*, PhD thesis, Universität des Saarlandes, 2010, actual PDF https://publikationen.sulb.uni-saarland.de/bitstream/20.500.11880/26102/1/Dissertation_6052_Hoff_Chri_2010.pdf ; §4.3.2, Theorem 4.19 (citing his paper Theorem 4), Lemma 4.20 and Proposition 4.21, printed p.84. The rational bivariate chromatic-polynomial evaluation dichotomy already includes \(P(G;1,y)\) for rational \(y\ne0,1\), which is the x=-1 line of (1) on line graphs by the substitutions above. The use of a joined universal vertex to shift the color parameter is also prior.

[JVW90] F. Jaeger, D. L. Vertigan and D. J. A. Welsh, *On the computational complexity of the Jones and Tutte polynomials*, Mathematical Proceedings of the Cambridge Philosophical Society 108(1), 35–53 (1990), DOI 10.1017/S0305004100068936. Actual publisher abstract https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/abs/on-the-computational-complexity-of-the-jones-and-tutte-polynomials/0EA052341269A2816C36B15380B8AA02 and original article PDF https://gwern.net/doc/math/1990-jaeger.pdf . The full algebraic-point graph Tutte characterization, including the exact eight special points in (17), is the hardness input here.

[PB83] J. Scott Provan and Michael O. Ball, *The complexity of counting cuts and of computing the probability that a graph is connected*, SIAM Journal on Computing 12(4), 777–788 (1983), DOI 10.1137/0212053. Actual primary article PDF https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Provan.pdf . The vertex-cover counting theorem, including bipartite graphs, implies the ordinary independent-set counting hardness used in §6 by taking set complements.

The direct current primary search finds [TAM11]'s explicit unanswered lines and line-graph distinction and its already established hardness outside those lines, not a later identical full fixed-point classification. Broad fresh own GitHub searches on the names, author combination, polynomial and semantic aliases (subgraph components, Widom–Rowlinson and difficult-point property) returned only unrelated polynomials, connected subset extrema or prior graph-theory projects. The recently established connected-partition polynomial dichotomy [Stone27B] and Mol's connected-set polynomial result [Stone27C] concern distinct generating functions and are not proofs of the present theorem. Raw WRS (14,045 records) search of the author/source and exact polynomial aliases returned no matching hit; AIRR (5,183 records) returned four broader semantic hits about Widom–Rowlinson dynamics, phase coexistence, or related statistical-mechanics models, not exact evaluation complexity. The fresh adjacent checks of the equivalent edge-elimination/trivariate chromatic models produced the Trinks representation and Hoffmann rational x=-1 antecedent now credited explicitly, but no matching x=-2 classification or full algebraic line-graph dichotomy. This is scoped priority screening, not a claim of exhaustive priority. Independent mathematical cold audit completed; current prior scope is as stated above.

[Stone27B] Blake Stone, *The computational complexity of the connected-partition polynomial: a complete algebraic-point dichotomy, even on planar bipartite graphs*, January 1, 2027, https://github.com/blakestone-x/math/blob/b297ea3fdfd1a5ad95f07e3a4268c315cf37837e/Theoretical-Computer-Science/SimonTittmannTrinks-ConnectedPartitionPolynomial-CompleteAlgebraicPointComplexityDichotomy-20270101/paper.md . A different polynomial summing all connected partitions.

[Stone27C] Blake Stone, *A complete algebraic-point complexity dichotomy for the connected-set and node-reliability polynomials, even on planar bipartite graphs of maximum degree three*, January 1, 2027. A different polynomial summing only nonempty connected induced subsets. Immutable primary https://github.com/blakestone-x/math/blob/6e8705e2b6e13c9d8e59401966964634f7077304/Theoretical-Computer-Science/Mol-Brown-ConnectedSetPolynomial-NodeReliability-CompleteAlgebraicPointDichotomy-PlanarBipartiteDegreeFour-20270101/paper.md .
