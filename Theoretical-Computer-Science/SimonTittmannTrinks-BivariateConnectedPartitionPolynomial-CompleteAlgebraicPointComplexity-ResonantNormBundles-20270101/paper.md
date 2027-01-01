# The full two-variable connected-partition polynomial: exact algebraic-point complexity classification

Blake Stone — 1 January 2027

## Abstract

For the bivariate connected-partition polynomial of Simon, Tittmann and Trinks,
\[
         Q(G;x,y)=\sum_{\pi\in\Pi_c(G)}
                      x^{|\pi|}y^{\sum_{B\in\pi}|E(G[B])|},
\]
we determine the complexity of exact evaluation at every fixed pair of algebraic complex numbers. The only polynomial-time cases are the coordinate axes; every point with \(xy\ne0\) is \(\#\mathrm P\)-hard, even on connected simple planar bipartite graphs. Their original result established hardness of computing the complete bivariate polynomial, rather than every fixed-point evaluation. The separate companion univariate theorem is recovered by setting \(y=1\). A two-variable path-subdivision identity gives the reduction at generic points and an exact cancellation on the root-of-unity locus. The resonant line \(x=-y\) is resolved for every nonzero algebraic y by a new family of parallel-path bundles. An elementary norm-polynomial and Chinese-remainder construction chooses a fixed even path length for which the two interpolation bases are multiplicatively independent. Distinct exponential bases then reveal the homogeneous top-degree part of an auxiliary polynomial, recovering the planar connected spanning-subgraph count. All reductions use polynomial-sized exact algebraic arithmetic.

## 1. Exact scope

Let G be a finite simple graph. Its connected set partitions \(\Pi_c(G)\) are partitions of V(G) such that each nonempty block induces a connected graph, with singletons permitted. Define the bivariate polynomial
\[
       Q(G;x,y)=\sum_{\pi\in\Pi_c(G)}x^{|\pi|}
                              y^{m_G(\pi)},
 \quad m_G(\pi)=\sum_{B\in\pi}|E(G[B])|.             \tag{1}
\]
The empty graph contributes one. This is exactly the two-variable refinement introduced in §6, equations (15)–(16), of Frank Simon, Peter Tittmann and Martin Trinks [STT10], *Counting Connected Set Partitions of Graphs*, Electronic Journal of Combinatorics 18(1), P14, DOI 10.37236/501 (2010–2011), actual PDF arXiv:1005.1726v2. The exponent of y counts **all intra-block edges**, not selected edges of a spanning tree for each block and not edges crossing blocks. In particular the all-singleton partition has weight \(x^{|V|}\) and zero y-degree, consistent with the actual equation (16). The abstract of that paper establishes hardness of computing the bivariate polynomial and Theorem 21 gives the original hardness argument. That result is prior. We establish the stronger complete classification by individually fixed algebraic evaluation points.

The companion univariate theorem [Stone27] addresses their explicit original open question about \(Q(G;x,1)\), and also answers the exact graphic-flat counting question in [N20]. That result and its path-subdivision proof are prior within the present research program, and are credited directly; the new ingredient in the companion below is a size-weighted version of the identity and, especially, the norm-polynomial resolution of the whole line \(x=-y\). We include the complete two-variable proof instead of requiring readers to infer it by substitution. This remains an exact counting result, not an approximation or sampling classification.

Fix algebraic complex constants \(x,y\). The output \(Q(G;x,y)\) is represented by exact rational coordinates in a fixed basis of the number field \(K=\mathbb Q(x,y)\). The pair of constants is not part of the input. All reductions are polynomial-time Turing reductions.

**Theorem 1 (complete fixed-point dichotomy).** If \(x=0\) or \(y=0\), evaluating (1) is polynomial-time computable. If \(xy\ne0\), then it is \(\#\mathrm P\)-hard, even on connected simple planar bipartite graphs. At every fixed algebraic pair its evaluation is in \(\mathrm{FP}^{\#\mathrm P}\).

For rational nonzero \(x=a/b,\ y=c/d\), with integers \(a,c\ne0,b,d>0\), the integer normalized value \(b^{|V|}d^{|E|}Q(G;a/b,c/d)\) lies in \(\#\mathrm P\) and is \(\#\mathrm P\)-complete if \(a,c>0\), and lies in GapP and is GapP-complete in all other rational nonzero sign cases, under the Turing-reduction convention.

The proof uses a single classical hard source problem, counting connected spanning subgraphs of a planar graph. Its hardness follows from Vertigan [V05] at the Tutte point (1,2), which is neither on the two easy hyperbolas nor at a listed exceptional point. For a connected G, \(T_G(1,2)=C(G)\), the count of edge-distinguished subsets A with \((V(G),A)\) connected, by the ordinary Tutte rank expansion. The base graph may be assumed connected and loopless; connecting separate components with bridges multiplies this Tutte value by 1, and removing a loop divides it by 2, standard elementary rank-expansion identities. Planarity is preserved. Parallel base edges may remain distinct; all output graphs in our reductions will be simple. This source-hardness statement is established prior, not new here.

## 2. The flat identity with edge weight

A connected set partition is equivalent to a flat of the graphic matroid, in exact bijection: take all edges internal to its blocks. A flat is precisely an edge set F whose omitted edges all have endpoints in different components of the spanning subgraph \((V,F)\). Conversely for such F, its components are the connected blocks and its selected edges are exactly their full induced-edge sets. Thus
\[
                 Q(H;x,y)=\sum_{F\text{ flat in }H}
                                     x^{c(F)}y^{|F|}.        \tag{2}
\]
This is the standard bond-lattice correspondence used by [STT10], now retaining edge size. It is not an unrestricted spanning-subgraph sum.

For a loopless base graph G with m edges, let \(G^{[l]}\) replace each edge by a private length-l path, \(l\geq2\). Even if G has parallel edges the new graph is simple. If l is even, it is bipartite by placing every original vertex into one color class. Planarity and connectedness are preserved.

For \(A\subseteq E(G)\), write \(c(A)\) for the spanning component count, \(i(A)\) for the number of omitted base edges whose endpoints lie in the same A-component, and \(j(A)\) for the number of omitted base edges whose endpoints lie in distinct A-components. Then
\[
                 |A|+i(A)+j(A)=m.                 \tag{3}
\]
For \(xy\ne0\), define
\[
       u=1+x/y,\qquad
       W_l=\frac{u^l-1}{x}
            =\sum_{h=1}^l\binom lh x^{h-1}y^{-h}. \tag{4}
\]

**Lemma 2 (edge-weighted subdivision).** For \(xy\ne0\),
\[
       y^{-lm}Q(G^{[l]};x,y)
          =\sum_{A\subseteq E(G)}x^{c(A)}
                        W_l^{j(A)}(W_l-l/y)^{i(A)}.           \tag{5}
\]

**Proof.** In a flat F of the replacement graph, let A consist of the base edges whose paths are fully selected. The F-connectivity between original vertices is precisely A-connectivity: any route through a replacement path can only enter or leave it at its endpoints. If the path has \(h\geq1\) missing edges, it is broken into two endpoint pieces and \(h-1\) internal components detached from the original vertices. There are \(\binom lh\) choices of the missing positions, and the path contributions to the total weight, beside that of the original-vertex components, are \(x^{h-1}y^{l-h}\). When \(h=1\), the omitted edge joins the endpoint pieces and is allowed in a flat exactly if the original endpoints are in different A-components. When \(h\geq2\), every omitted path edge meets a detached piece and thus its endpoints lie in distinct F-components, even if the two outer pieces are connected externally. All detached pieces are private.

A fully selected path contributes \(y^l\) and no new component. Divide this common factor \(y^l\) out of every base edge's contributions. Then a cross-component omitted edge gives (4), and an internal omitted edge gives the same sum minus its forbidden \(h=1\) term \(l/y\). Once A is fixed all choices are independent, and original-vertex components give \(x^{c(A)}\). This is exactly (5), counting each flat once. \(\square\)

The internal correction is essential. Omissions lying in an existing A-component are excluded only when exactly one edge of the private path is missing. In contrast to ordinary Tutte stretching, it therefore generates a separate variable for the closure of the original subgraph.

## 3. The cases \(1+x/y\ne0\)

Define the auxiliary polynomial
\[
           B_G(X,Y)=\sum_{A\subseteq E(G)}
                                x^{c(A)}X^{j(A)}Y^{i(A)}
                       \in K[X,Y],\qquad \deg B_G\leq m.    \tag{6}
\]
If G is connected, \(j(A)=0\) if and only if \((V,A)\) is connected. Indeed a disconnected A in a connected G has at least one original edge crossing two A-components, which is necessarily omitted. Consequently
\[
                          B_G(0,1)=x C(G).                  \tag{7}
\]

### 3.1. Infinite order

Suppose \(u=1+x/y\ne0\) is not a root of unity. Put \(z=u^2\) and query (5) at \(l=2t\), \(t=1,2,\ldots,D_0=(m+1)(m+2)/2\). The values are
\[
 y^{-2tm}Q(G^{[2t]};x,y)
       =H_G(z^t,t),\quad
 H_G(Z,T)=B_G\left(\frac{Z-1}{x},
                 \frac{Z-1}{x}-\frac{2T}{y}\right).         \tag{8}
\]
The total degree of H is at most m. Its unknown coefficients correspond to the \(D_0\) independent exponential-polynomial terms \((z^a)^t t^b\), \(0\leq a\leq m,\ 0\leq b\leq m-a\).

For clarity, the evaluation matrix on these \(D_0\) consecutive positive integers is invertible over K. Here the bases \(z^a\) are distinct and nonzero, since u has infinite multiplicative order. A linear combination of the terms is annihilated by
\[
              \prod_{a=0}^m(E-z^a)^{m-a+1}
\]
where E shifts t to \(t+1\). Indeed \(E-\lambda\) lowers the degree of the polynomial multiplying \(\lambda^t\) by one. This monic operator has degree \(D_0\) and nonzero constant coefficient, so zeros on \(D_0\) consecutive indices force zeros at every integer index by recurrence. For a nonzero term with base \(\lambda=z^a\), apply all factors for the other bases; they annihilate those terms but on \(\lambda^t p(t)\), \(E-\mu\) for \(\mu\ne\lambda\) preserves a nonzero polynomial's degree and multiplies its leading coefficient by \(\lambda-\mu\). Thus the surviving term cannot vanish identically. The indicated evaluations are linearly independent, proving invertibility.

From the recovered H we compute \(H_G(1,-y/2)=B_G(0,1)\), then divide by x in (7). This is a polynomial-time exact reduction, because the query lengths \(2t\) and their number are polynomial in m. The algebraic arithmetic bit bounds are detailed below.

### 3.2. Nontrivial root of unity

If \(u\ne0\) is a root of unity of order q, then \(q\geq2\) since \(u=1\) would require \(x=0\). Choose \(l=2qt\), \(t=1,\ldots,m+1\), so \(W_l=0\). Equation (5) cancels all terms with \(j(A)>0\), leaving, for connected G,
\[
            y^{-lm}Q(G^{[l]};x,y)
                  = x\sum_{A\text{ connected}}
                                (-l/y)^{m-|A|}.             \tag{9}
\]
As usual the zeroth power of a polynomial variable equals one, including at zero. The right side is x times the value of a polynomial \(C_G(T)=\sum_{A\text{ connected}}T^{m-|A|}\) at \(T=-l/y\). These \(m+1\) field-valued nodes are distinct because \(y\ne0\). Ordinary polynomial interpolation gives \(C_G(1)=C(G)\). The root order q is a constant depending only on the fixed point.

This cancellation covers the entire nontrivial-root-of-unity locus, not just real points. The only remaining nonzero-coordinate line is \(u=0\), that is, \(x=-y\). One cannot use (8) there because its exponential bases coalesce. We now treat all points on this line by a different gadget.

## 4. A path-bundle construction on \(x=-y\)

For integers \(l\geq2,t\geq1\), replace each base edge by t private parallel paths of length l, meaning all paths have the same original endpoints but pairwise disjoint new internal vertices. Denote the resulting graph by \(G^{[l,t]}\). It is simple because \(l\geq2\), and is bipartite for even l by alternating the internal vertices and using the same color at all original vertices. Planarity holds by drawing the t paths through parallel thin strips inside the original edge's neighborhood. The graph remains connected when G is connected.

Fix \(x=-y\) with \(y\ne0\), and set
\[
                       \alpha=1-l,\qquad \beta=y+1-l.       \tag{10}
\]
We will choose l as a fixed even constant depending on y. For a single path, the sum of weights of all partial configurations for separated original endpoint components is
\[
        \sum_{h=1}^l\binom lh x^{h-1}y^{l-h}
           =y^{l-1}\sum_{h=1}^l\binom lh(-1)^{h-1}
           =y^{l-1}.                                      \tag{11}
\]
Here \(h\) again counts missing path edges. If the endpoints are connected, omit \(h=1\) to obtain \((1-l)y^{l-1}=\alpha y^{l-1}\). The fully selected path has weight \(y^l\).

For a flat of \(G^{[l,t]}\), let A consist of base edges whose bundles have at least one fully selected path. Original-vertex connectivity is exactly that of \((V,A)\). In an active bundle the endpoints are necessarily connected, so each of its t paths may be full (weight \(y^l\)) or partial with at least two missing edges (total weight \(\alpha y^{l-1}\)); at least one must be full. Thus this bundle contributes
\[
                y^{(l-1)t}\big((y+\alpha)^t-\alpha^t\big)
                     =y^{(l-1)t}(\beta^t-\alpha^t).
\]
In an inactive internal bundle each path is partial with at least two missing edges, giving \(y^{(l-1)t}\alpha^t\). In an inactive cross bundle every path is partial with arbitrary \(h\geq1\), giving \(y^{(l-1)t}\). This is a direct count with signed weights, not a positivity argument: (11) may arise through cancellation. The same flat condition used in Lemma 2 applies to each path; all detached internal pieces of all paths are private. These three cases exhaust the possibilities.

Multiplying by the weight \(x^{c(A)}\) of original-vertex components, we obtain the exact identity
\[
 y^{-(l-1)tm} Q(G^{[l,t]};-y,y)
       =\sum_{A\subseteq E(G)}
          (-y)^{c(A)}(\beta^t-\alpha^t)^{|A|}
                                  \alpha^{t i(A)}.          \tag{12}
\]
The cross factor is one. This is a two-base exponential interpolation if \(\alpha,\beta\) are multiplicatively independent. The next lemma guarantees this for every nonzero algebraic y, including rational, nonreal, and root-of-unity values.

## 5. Choosing a fixed even length: an elementary norm argument

**Lemma 3.** For every nonzero algebraic complex number y, there exists an even integer \(l\geq2\) such that the two numbers \(\alpha=1-l\) and \(\beta=y+1-l\) are nonzero and multiplicatively independent: \(\alpha^a\beta^b=1\) for integers a,b implies \(a=b=0\). Such an l can be found effectively from exact algebraic data for y; it is independent of the input graph.

**Proof.** Let \(L=\mathbb Q(y)\) have degree \(r=[L:\mathbb Q]\). Choose a positive integer D such that \(Dy\) is an algebraic integer. Then
\[
               f(U)=N_{L/\mathbb Q}(D(y+U))\in\mathbb Z[U]  \tag{13}
\]
is a nonconstant polynomial of degree r with leading coefficient \(D^r\) and \(f(0)\ne0\). For example f is obtained by multiplying \(D(y'+U)\) over all conjugates \(y'\) of y, so its coefficients can be calculated directly from y's minimal polynomial. They are rational algebraic integers, hence integers. In particular no prime-ideal theory is required.

We use the elementary Schur fact that infinitely many rational primes divide some nonzero integer value of any nonconstant integer polynomial f. Here is the short proof. Suppose all prime divisors belonged to a finite set with product M (use \(M=1\) if empty). Choose an integer n with \(f(n)=A\ne0\). Because f has integer coefficients, for any integer T the difference \(f(n+AMT)-f(n)\) is divisible by AM, so
\[
                  \frac{f(n+AMT)}{A}=1+M g(T)
\]
for an integer \(g(T)\). This quotient is an integer congruent to 1 modulo every prime dividing M. Its absolute value tends to infinity along sufficiently large T, since f is nonconstant. Some such nonzero value of absolute value greater than one has a prime divisor outside the finite set, contradiction.

Choose an odd prime q not dividing \(D f(0)\) and an integer \(u_0\) with \(q\mid f(u_0)\), possible by Schur's fact. Then \(u_0\not\equiv0\pmod q\), since otherwise \(f(u_0)\equiv f(0)\ne0\pmod q\). Choose another odd prime p, distinct from q, not dividing \(D f(0)\). The Chinese remainder theorem gives an odd negative integer \(\alpha\) satisfying
\[
                    \alpha\equiv0\pmod p,\qquad
                    \alpha\equiv u_0\pmod q,\qquad
                    \alpha\equiv1\pmod2 .
\]
Choose any negative representative of the congruence class with \(\alpha\leq-1\). Set \(l=1-\alpha\); it is even and at least two.

The norm of \(\beta=y+\alpha\) is \(f(\alpha)/D^r\). Since \(f(\alpha)\equiv f(0)\ne0\pmod p\), the p-adic valuation of this rational norm is zero; it follows also that \(\beta\ne0\). On the other hand the norm of \(\alpha\) is \(\alpha^r\), which has strictly positive p-adic valuation. At q the roles reverse: \(q\nmid\alpha\) but \(q\mid f(\alpha)\) and \(q\nmid D\), so the q-adic valuation of \(N(\beta)\) is strictly positive while that of \(N(\alpha)\) is zero.

If \(\alpha^a\beta^b=1\) with a,b integers, apply the multiplicative field norm to get
\[
                   (\alpha^r)^a
                    \big(f(\alpha)/D^r\big)^b=1 .
\]
Taking the ordinary rational p-adic valuation gives \(a=0\), and taking the q-adic valuation then gives \(b=0\). This proves independence. The argument is effective: compute f, enumerate integer values and their prime divisors until a suitable q is found (the existence proof guarantees termination), take a suitable p, and use CRT. For each fixed y all these operations are independent of G's size, so l is a constant in the ensuing fixed-point complexity bound. \(\square\)

For example, at \(y=2\) one may directly choose \(l=6\), giving \(\alpha=-5,\beta=-3\), independent by the valuations at 5 and 3. At \(y=\sqrt2\) choose \(l=40\), so \(\alpha=-39,\ N(\beta)=(-39)^2-2=1519=7^2\cdot31\). The norm of \(\alpha\) is \(39^2\), and valuations at 3 and 7 certify independence. These are sample exact constants, not assumptions on general y.

## 6. Exponential Vandermonde recovery on the resonant line

Choose l from Lemma 3 for the fixed y. For a connected G, define
\[
                  J_G(X,Y)=
                  \sum_{A\subseteq E(G)}
                    x^{c(A)}X^{|A|}Y^{i(A)},\qquad x=-y.     \tag{14}
\]
Its total degree is at most m, and a particular A contributes degree exactly m if and only if \(|A|+i(A)=m\), i.e. \(j(A)=0\) by (3). This is precisely the connected case. Therefore if \(J_G^{[m]}\) denotes the homogeneous component of degree m,
\[
                          J_G^{[m]}(1,1)=x C(G).            \tag{15}
\]
The proper degree component, not the whole univariate restriction of J, matters.

Set
\[
                 H_G(U,V)=J_G(U-V,V)
                           =\sum_{a+b\leq m}h_{a,b}U^aV^b.
\]
By (12),
\[
        y^{-(l-1)tm}Q(G^{[l,t]};x,y)
             =H_G(\beta^t,\alpha^t)
             =\sum_{a+b\leq m}h_{a,b}
                                 (\beta^a\alpha^b)^t.       \tag{16}
\]
There are \(D_0=(m+1)(m+2)/2\) unknown coefficients. All the bases \(\beta^a\alpha^b\) are nonzero and mutually distinct by Lemma 3: equality of two bases would give an integer multiplicative relation with their exponent differences, requiring identical indices. The D0 by D0 ordinary Vandermonde-type matrix obtained by taking \(t=1,\ldots,D_0\) is nonsingular over K. Explicitly factor one copy of each nonzero base from its column; the remaining powers \(0,\ldots,D_0-1\) form the ordinary Vandermonde matrix at distinct field elements.

Solve for all the coefficients in (16). The linear substitution \(X=U-V,Y=V\) is invertible and degree-preserving, so \(J_G^{[m]}(1,1)=H_G^{[m]}(2,1)\). Compute this homogeneous component exactly and divide by x in (15). We have recovered \(C(G)\) on the whole resonant line \(x=-y\), completing the missing case.

Unlike a one-variable interpolation with coincident bases, (16) contains two exponentially varying bases with a provably injective monomial support map. The norm-polynomial choice of l prevents collisions regardless of the arithmetic of the fixed algebraic point. It also permits use of only a polynomial number of small graph queries; no large path length growing exponentially with m is needed.

## 7. Polynomial bit bounds, axes and membership

The generic and root-of-unity reductions of §3 use \(l=O(m^2)\) or \(O_\xi(m)\), respectively, so their output vertex and edge counts are polynomial in the explicit base size. In §6 l is a constant for fixed y and t ranges through \(D_0=O(m^2)\), giving \(n+(l-1)tm\) vertices and \(ltm\) edges per query. All are connected simple planar bipartite whenever the base is connected planar and loopless. The original base's parallel edges are distinguished, but their private paths eliminate parallel edges in the output.

Number-field degrees and the multiplication table in a rational basis of \(\mathbb Q(x,y)\) are fixed constants. Powers of x,y, \(\alpha,\beta,z\) appearing in the scaled values, matrix entries and transformations have exponents polynomial in m (and the base graph input size). Rational coordinates of fixed algebraic constants to integer powers of polynomial magnitude have polynomial bit lengths, by elementary repeated exact multiplication; negative powers of a fixed nonzero value have the same property. The oracle outputs also have polynomial bit lengths, since every coefficient of an N-vertex M-edge graph's polynomial (1) is at most \(N^N\) for \(N\geq1\), and its x- and y-degrees are at most N and M. Thus the integer coefficients, fixed-field coordinates of powers and finitely many sums are polynomial-sized. Solving either interpolation system can be accomplished by expanding the fixed field basis into a rational-linear system of dimension \(D_0[K:\mathbb Q]\), then using exact rational elimination with determinant bit bounds or a fraction-free algorithm. The homogeneous-component operations and division by the fixed nonzero x are polynomial bit computations. This establishes all promised Turing reductions without any precision or generic-position assumption on x,y.

For the axes, if \(x=0\), all nonempty graphs have \(Q=0\) and the empty graph has \(Q=1\). If \(y=0\), only partitions with no intra-block edge contribute. A connected induced block of size at least two must contain an edge, so the sole surviving partition is the all-singleton partition. Thus \(Q(G;x,0)=x^{|V|}\), including the empty graph. Both axes are polynomial-time computable in the fixed-field model, proving the easy half of the theorem.

The coefficient of \(x^k y^j\) in (1) is a \(\#\mathrm P\) count: guess a canonical partition, verify its block connectivity, block count k and total intra-block edge count j. There is a polynomial number of coefficients, so exact evaluation is in \(\mathrm{FP}^{\#\mathrm P}\). For rational \(a/b,c/d\) as in the theorem, the normalized summand for a partition is \(a^k b^{|V|-k} c^j d^{|E|-j}\). Its absolute value is an integer multiplicity that a nondeterministic machine realizes by independent choices among fixed positive integers. Positive sign parameters give a \(\#\mathrm P\) function; otherwise the difference of the positive and negative summand counts lies in GapP. Since the normalization is computable and removable in polynomial bit time and evaluation is hard for all nonzero-coordinate points, membership gives the respective completeness claims under Turing reductions, as in the univariate companion.

## 8. Exact finite diagnostics and prior scope

The companion JavaScript check exhausts small loopless base graphs with at most four vertices and at most three edges, including two explicit parallel-edge examples. For several path lengths and multiplicities it compares the full two-variable coefficient arrays from direct flat enumeration to the independent factor formulas. It also tests the resonant-line specialized identity and the root-of-unity cancellation at several positive and negative integer y values, together with direct norm-valuation fixtures. Exact Node.js receipt: `PASS bivariate bundles 280 resonant evaluations 1680 root-of-unity evaluations 192 norm fixtures 3`. Run the standalone `node SimonTittmannTrinksBivariateBondPolynomialDiagnostic.js`. These finite checks cover the local component/edge bookkeeping; §§2–7 prove the general identities and interpolation claims.

The original paper [STT10] is credited for the polynomial, its flat interpretation and general bivariate polynomial computation hardness. The explicit unknown univariate complexity is answered in [Stone27]; the current extension addresses the independently meaningful fixed-point evaluation dichotomy over the entire algebraic plane, not merely the known hardness of computing every coefficient. Broad fresh own-repository searches, raw WRS (14,045 records) and AIRR (5,183 records) searches on the source, connected-partition polynomial, bond lattice, and graphic-flat counts found no matching fixed algebraic pair classification. Current exact primary/author searches on the two-variable fixed evaluation yielded the source and adjacent concepts but no matching full algebraic-point theorem. In particular the differently named bivariate connected-component generating polynomial of induced **vertex subsets**, used in earlier community-structure graph polynomials, is not (1), and the Tutte evaluation dichotomy concerns all spanning edge subsets rather than flats. These scoped searches do not claim exhaustive priority. The only classical hardness input of the new proof is the exact planar Tutte point (1,2), explicitly credited.

## References

[STT10] Frank Simon, Peter Tittmann and Martin Trinks, *Counting Connected Set Partitions of Graphs*, Electronic Journal of Combinatorics 18(1), P14 (2011 issue; publication metadata date 2010), DOI 10.37236/501. Actual full text https://arxiv.org/pdf/1005.1726 ; publisher https://www.combinatorics.org/ojs/index.php/eljc/article/view/v18i1p14 . Equations (15)–(16) define the bivariate polynomial in §6 and Theorem 21 proves hardness of computing that complete polynomial. §3 gives the bond-lattice/component correspondence.

[Stone27] Blake Stone, *The computational complexity of the connected-partition polynomial: a complete algebraic-point dichotomy, even on planar bipartite graphs*, 1 January 2027, companion univariate paper. It establishes the exact fixed-algebraic-point classification of \(Q(G;x,1)\) via the unweighted subdivision and parallel two-path identities. Immutable primary companion: https://github.com/blakestone-x/math/blob/b297ea3fdfd1a5ad95f07e3a4268c315cf37837e/Theoretical-Computer-Science/SimonTittmannTrinks-ConnectedPartitionPolynomial-CompleteAlgebraicPointComplexityDichotomy-20270101/paper.md .

[V05] Dirk Vertigan, *The Computational Complexity of Tutte Invariants for Planar Graphs*, SIAM Journal on Computing 35(3), 690–712 (2005 issue; published online 2006), DOI 10.1137/S0097539704446797, actual primary publisher characterization https://epubs.siam.org/doi/10.1137/S0097539704446797 . Exact hardness of \(T_G(1,2)\) on planar graphs follows because this point is outside its listed polynomial-time exceptions.

[N20] Elle Najt, *Uniformly sampling or counting connected graph partitions with any number of blocks*, Theoretical Computer Science Stack Exchange, April 8, 2020, https://cstheory.stackexchange.com/questions/46590/uniformly-sampling-or-counting-connected-graph-partitions-with-any-number-of-blo/48011 . The graphic-flat counting question is resolved by the univariate companion; the posted answer treated general bicircular flats through a forest-counting reduction. Sampling and approximation remain distinct.

[Schur] I. Schur (1912), classical infinitude of prime divisors of values of a nonconstant integer polynomial. We have provided the elementary proof used in Lemma 3 so this step requires no external distribution theorem.
