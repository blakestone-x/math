# Complete algebraic-point complexity of the universal edge-elimination polynomial

Blake Stone — January 1, 2027

## Abstract

We answer Averbouch–Godlin–Makowsky's 2007 Question 1 for fixed algebraic parameters and fixed finite palettes, and complete the fixed-algebraic-point exact complexity classification of the Averbouch–Godlin–Makowsky universal edge-elimination polynomial on loopless undirected multigraphs. Hoffmann's 2008–2010 results establish hardness away from several planes and lines; the present theorem describes all exceptional loci, including complex algebraic points. In the covered-components coordinates \(b=x+z/y\), \(d=x-b\) for \(y\ne0\), the polynomial is the diluted Potts partition function. Besides the degenerate \(b=0\) case and the ordinary Potts subfamily \(d=0\), its only tractable evaluations are \(y=-2,\ b=1,\ d\in\{1,-1,i,-i\}\), computable by a binary quadratic Gauss sum. The main mechanism is an exact interpolation theorem for rooted activity ratios: failure of interpolation forces a finite projective orbit, eliminated by two different edge interactions except at \(y=-1,-2\). The latter exceptional case reduces to a finite enumeration of Möbius permutations on at most six projective points and one occupancy-copy reduction to independent sets. When \(y=0\), the polynomial reduces to weighted matchings and is hard except for the trivial \(z=0\). The labelled extension in Section 9 proves that no additional mixture obstructions occur across a fixed finite algebraic palette, and the same classification allows loops. We credit the earlier covered-components and chromatic representations and the rational generic hardness theorem. All claims concern exact Turing evaluation, not approximation.

## 1. Statement, definitions, and prior results

For a finite undirected loopless multigraph \(G=(V,E)\), the universal edge-elimination polynomial \(\xi(G;x,y,z)\) is determined by deletion, contraction, extraction, and multiplicativity, with \(\xi(K_1)=x\). Its subset expansion in [AGM], Equation (13) (numbering in arXiv manuscript), is equivalently
\[
 \xi(G;x,y,z)
 =\sum_{\substack{A,B\subseteq E\\ V(A)\cap V(B)=\varnothing}}
 x^{k(A\cup B)-k_{\rm cov}(B)}
 y^{|A|+|B|-k_{\rm cov}(B)}z^{k_{\rm cov}(B)} .
 \tag{1}
\]
Here \(k(A\cup B)\) counts components including isolated vertices of the spanning graph, and \(k_{\rm cov}(B)\) counts components of the edge-supported graph on \(V(B)\); in particular \(k_{\rm cov}(\varnothing)=0\). All choices of parallel edges are distinguished. We exclude loops in the input; the expansion remains well-defined even where contraction creates loops. The theorem concerns this standard multigraph model, not a claim that every hardness restriction remains true for simple graphs.

For \(y\ne0\), set
\[
 b=x+z/y,\qquad d=x-b,\qquad u=1+y .
\]
Given a fixed union of selected edges, every nontrivial component is assigned entirely to \(A\) or \(B\), with respective weights \(x\) and \(z/y\), while isolated vertices have weight \(x\). Thus (1) equals
\[
 \Psi(G;x,b,y)=\sum_{F\subseteq E}x^{\operatorname{iso}(F)}
       b^{c_{\rm cov}(F)}y^{|F|}. \tag{2}
\]
This is the prior covered-components representation of Trinks. In particular it has the prior diluted Potts form (also obtained by the subgraph counting polynomial and trivariate chromatic identity of Trinks)
\[
 \Psi(G;x,b,y)=\sum_{I\subseteq V}d^{|V|-|I|} Z(G[I];b,y),
 \qquad Z(H;b,y)=\sum_{F\subseteq E(H)} b^{k(F)}y^{|F|}.
 \tag{3}
\]
Indeed, conditional on \(F\), all its incident vertices belong to \(I\); an isolated vertex in \((V,F)\) can be in \(I\) with factor \(b\), or outside with factor \(d\), totaling \(x\). Neither this identity nor the thickening identity below is claimed as new.

**Theorem 1.** Fix arbitrary algebraic \(x,y,z\) in the binary Turing model. The following are precisely the polynomial-time evaluation loci of \(\xi\), with #P-hardness at every other point:
- if \(y=0\), the locus \(z=0\);
- if \(y\ne0\), the locus \(b=0\);
- if \(y\ne0\), \(d=0\), the usual tractable graphic Tutte locus at \((X,Y)=(1+b/y,1+y)\), namely \(b=1\) or one of the points
\[
(X,Y)\in\{(1,1),(-1,-1),(0,-1),(-1,0),(i,-i),(-i,i),
(\omega,\omega^2),(\omega^2,\omega)\},
\quad \omega=e^{2\pi i/3};
\]
- if \(y=-2\), \(b=1\), \(d\in\{1,-1,i,-i\}\).

The first bullet also includes isolated empty-graph conventions. The \(b=0\) case is already covered irrespective of \(d\). The \((1,1)\) point in the Tutte list cannot occur under \(y\ne0\), but is written to match the classical list. All easy evaluations have explicit algorithms below or are classical graphic Tutte evaluations. All hardness reductions use polynomial-time exact Turing oracle access. No separation of FP from #P is assumed beyond the customary meaning of a complexity dichotomy.

**Prior scope.** In [AGM, §8, Question 1, PDF p. 16], the authors explicitly ask for the set of easy points for both the ordinary and edge-labelled polynomials. Theorem 1 answers the ordinary fixed-algebraic-point question and Theorem 2 in Section 9 answers its labelled fixed-finite-palette counterpart. We do not claim a model with an arbitrary graph-dependent infinite list of new parameters. Hoffmann's thesis §4.4 also explicitly retains the unresolved extended bivariate chromatic and interlace cases. The 2007 AGM paper and Hoffmann's 2008 preprint / 2010 article *A Most General Edge Elimination Polynomial – Thickening of Edges* establish generic hardness outside \(x=0,z=-xy,(x,z)\in\{(1,0),(2,0)\},y\in\{-2,-1,0\}\) at rational points (see Hoffmann's actual doctoral thesis Theorem 4.22, printed p. 84, for the refined version; Theorem 4.19 and Proposition 4.21 already treat the rational bivariate chromatic line). Trinks's covered-components and trivariate chromatic formulas are prior. We close the remaining cases and extend the exact classification to arbitrary fixed algebraic numbers, not claim the first generic hardness theorem. Jaeger–Vertigan–Welsh's graphic Tutte theorem is used as a black box in its standard fixed-algebraic-point form.

## 2. Easy and matching cases

For \(y=0\), in (1), any nonzero term requires \(A=\varnothing\) and \(|B|=k_{\rm cov}(B)\). On a loopless graph this is exactly a matching of individually chosen edges. Therefore
\[
 \xi(G;x,0,z)=\sum_{M\text{ matching}}x^{|V|-2|M|}z^{|M|}.
 \tag{4}
\]
If \(z=0\) this is \(x^{|V|}\). If \(z\ne0,\ x=0\), it counts perfect matchings of an even-order graph times a known nonzero factor, so is #P-hard by Valiant's permanent theorem for bipartite graphs. For \(x\ne0,\ z\ne0\), replace every edge by \(k\) parallel edges. A matching selects at most one of these copies, giving \(z\mapsto kz\). The \(kz/x^2\) are distinct, so interpolate the ordinary matching generating polynomial and recover its top coefficient on even-order graphs, again #P-hard.

Henceforth \(y\ne0\). If \(b=0\), (2) is \(x^{|V|}\). If \(d=0\), (3) is ordinary \(Z(G;b,y)\). Its relationship to \(T_G(1+b/y,1+y)\) is
\[
 Z(G;b,y)=b^{k(G)}y^{|V|-k(G)}T_G(1+b/y,1+y).
\]
At \(b\ne0\) the scalar is nonzero. The complete graphic Tutte dichotomy of Jaeger–Vertigan–Welsh gives exactly the third bullet of Theorem 1; the hyperbola parameter is \(b\). We therefore need only \(b d y\ne0\).

Finally if \(b=1,y=-2\), the model in (3) becomes the two-state expression
\[
 \Psi(G;x,1,-2)=\sum_{I\subseteq V}d^{n-|I|}(-1)^{|E(G[I])|}.
 \tag{5}
\]
When \(d\in\{\pm1,\pm i\}\), write \(d=i^\ell\). Factor \(d^n\), and express the sum as \(\sum_{v\in\mathbb F_2^n} i^{Q(v)}\) for the quadratic form modulo 4
\[
 Q(v)=-\ell\sum_j v_j+2\sum_{ij\in E}v_i v_j.
\]
Repeated edges count modulo 2 in the sum of quadratic terms. This Gauss sum is computable by elementary exact elimination. A variable of odd linear coefficient \(a\) appears in a local phase \(av+2vL\), where \(L\) is a parity of other variables. Its sum over \(v\) is \((1+i^a)i^{-aL}\); the parity \(L\) interpreted modulo 4 is a linear sum minus twice its pairwise products, so the remaining expression is still quadratic of the same form. If a chosen variable has even coefficient \(a\), its sum is \(2\) when \(L+a/2=0\) modulo 2 and zero otherwise. If this parity condition is nonconstant, solve for any participating variable by XOR substitution; if constant, the decision and factor are immediate. Substitution preserves the stated quadratic form because all mixed coefficients are even and XOR modulo 4 is quadratic with even mixed coefficients. Each elimination decreases the number of variables and uses polynomial arithmetic over \(\mathbb Z[i]\). This proves the last easy locus.

## 3. Rooted activity interpolation

We describe a two-state formalism valid even when \(b\) is not a nonnegative integer. Give each vertex arbitrary vacancy weight \(d_v\) and common activity multiplier \(w_v\) for every active color. Define
\[
 {\cal Z}(G)=\sum_{I\subseteq V}
       \left(\prod_{v\notin I}d_v\right)\left(\prod_{v\in I}w_v\right)
       Z(G[I];b,y).
 \tag{6}
\]
For integral \(b\ge1\), it sums over one vacant state and \(b\) active colors. An edge contributes \(u=1+y\) if both endpoints have the same active color and 1 otherwise. All the forthcoming rooted calculations extend to arbitrary \(b\) by polynomial identities: one can expand selected interaction terms \(y\), and give each non-root-pinned active color component weight \(b\). A component touching a specified active root color has factor 1, not \(b\). In particular conditioning on the root vacancy or a specified active color gives polynomials, denoted \(A,B\), in fixed parameters, with the root's own state weight excluded.

Disjoint rooted graphs joined at the root multiply the two factors separately. Ignore gadgets with \(A=B=0\); otherwise their projective ratio is \(r=B/A\in\mathbb P^1\), including \(0,\infty\). The empty rooted graph gives \(r=1\).

If one more root is attached to that gadget's old root by an edge with interaction parameter \(v\), the new pair is
\[
 (A',B')=(dA+bB,\ dA+(b+v)B).
 \tag{7}
\]
Indeed, the old root is vacant with weight \(dA\) or active with the sum of \(b\) color weights \(B\), and the extra interaction with an active new root adds \(vB\). Thus the projective ratio transforms by
\[
 F_v(r)=\frac{d+(b+v)r}{d+br}=1+\frac{vr}{d+br}.
 \tag{8}
\]
If \(v\ne0\), this map is invertible, since \(d\ne0\). The original graph oracle permits \(v=u^k-1\) by replacing the joining edge by \(k\) parallel copies; this follows also from the earlier thickening identity, which holds with \(x,b\) fixed.

**Lemma 2 (activity access).** If a finite rooted gadget has \(A B\ne0\) and ratio \(r=B/A\) not a root of unity, the fixed oracle for \(\Psi\) can evaluate (6) with arbitrary vertex activities specified by a fixed number of bounded-degree exponent profiles. In particular it can give arbitrary uniform weights per fixed number of vertex classes, can force a class of vertices active, and can additionally multiply active weights on a class by \(s^{\deg_G(v)}\) for any fixed algebraic \(s\ne0\).

**Proof.** Attach \(k\) copies of the gadget at a vertex. After dividing the known \(A^k\) factor, its vacancy weight remains \(d\) and the active multiplier is \(r^k\). For exponent profiles \(e_j(v)\) taking nonnegative integer values and having polynomially bounded totals \(\sum_v e_j(v)\), attach \(\sum_j k_j e_j(v)\) copies. The normalized partition function is the polynomial in \(z_j=r^{k_j}\) with activity \(w_v=\prod_j z_j^{e_j(v)}\), of degree at most \(\sum_v e_j(v)\) in each variable. Distinct \(r^k\) give interpolation in a fixed number of variables. We can evaluate this polynomial at arbitrary fixed field values, and recover its highest coefficient in a class-indicator variable to force every vertex of that class active. All sizes and interpolation dimensions are polynomial.

By homogeneity one can also set a different nonzero vacancy weight \(d'\) on a class, with target active multiplier 1: choose active multiplier \(d/d'\), then rescale each vertex factor by \(d'/d\). The zero-vacancy case is exactly the active pin above. Similarly, to set vacancy 1 and active multiplier \(s^{\deg_G(v)}\) on a class, first use multiplier \(d s^{\deg_G(v)}\) and then divide by \(d\) per vertex. Indicator and degree profiles suffice. The field extension containing any fixed target activities is harmless, because the oracle interpolates coefficients in the original fixed field; afterwards evaluate them in the extension. \(\square\)

**Lemma 3.** If \(bdy\ne0\) and \(u=1+y\notin\{0,1,-1\}\), a gadget as in Lemma 2 exists.

**Proof.** Suppose not. Every finite nonzero realized ratio is a root of unity in the fixed number field \(\mathbb Q(x,b,y)\). This field has finitely many roots of unity (their orders have bounded Euler totients). The set \(S\) of realized projective ratios is thus finite and contains 1. It is stable under \(F_y\) and \(F_{u^2-1}\), by (7) and the parallel-edge construction. Both maps are invertible because \(y\ne0\) and \(u^2-1\ne0\), so they permute \(S\). Since \(F_v(0)=1\) and the preimage of 1 is uniquely 0, \(0\in S\). The composition
\[
 F_{u^2-1}\circ F_y^{-1}(z)=1+(1+u)(z-1)
 \tag{9}
\]
also permutes \(S\). Write \(c=1+u\). The orbit of 0 under (9) is \(1-c^j\), \(j\ge0\). It is finite only if \(c\) is a root of unity, since \(c\ne0\); \(c\ne1\) because \(u\ne0\). For a nontrivial root of unity there is a power with real part \(\le-1/2\), hence \(|1-c^j|\ge\sqrt3>1\). That orbit value is finite, nonzero, and not a root of unity, contrary to the defining property of \(S\). This proves existence of a fixed finite gadget. \(\square\)

There is no requirement that the constant-gadget construction be uniform in the input algebraic parameters: the complexity assertion fixes the parameters. If desired, enumerate finite rooted multigraphs, evaluate \(A,B\) by their exact expansion, and test nonzero and non-root-of-unity in the fixed number field (the degree bounds the possible orders). The proof guarantees termination.

## 4. Hardness from generic activity access

Assume \(bdy\ne0\), and suppose Lemma 2 applies. Let the input to a hard graphic Tutte evaluation be a loopless graph \(G\). Replace each edge by a private two-edge path. Give each midpoint common active multiplier 1 and a freely chosen vacancy weight \(x'-b\), so its total unconditional weight is \(x'\).

For both endpoints active, the integrated interaction weights are
\[
 C=x'+2y+y^2\quad\text{if the same active color},\qquad
 D=x'+2y\quad\text{if different active colors}. \tag{10}
\]
This follows by expanding the two factors \(1+y\mathbf1_{\rm equal\,active}\). The two single interactions each give \(y\), and both give \(y^2\) if the active endpoint colors agree. If \(b\ne1\), force all old vertices active, using Lemma 2. Choose \(x'\) so \(D\ne0\). Then the oracle yields
\[
 D^{|E(G)|} Z(G;b,y^2/D). \tag{11}
\]
As \(x'\) varies, the interaction \(y^2/D\) is nonconstant. With fixed \(b\ne0,1\) we can choose a fixed rational \(x'\) avoiding the finitely many easy graphic Tutte points on the hyperbola parameter \(b\). Hardness follows from Jaeger–Vertigan–Welsh. No approximation or positive-parameter restriction is used.

If \(b=1\), there are two states (vacant and active). The two-edge path, integrated at its midpoint with total weight \(x'\), has interaction matrix
\[
 \begin{pmatrix}A&B\\B&C\end{pmatrix},
 \qquad A=x',\quad B=x'+y,\quad C=x'+2y+y^2 .
\]
Choose \(x'\) with all three nonzero. Set \(s=\sqrt{A/C}\ne0\) in a fixed algebraic extension, and multiply each occupied old vertex by \(s^{\deg_G(v)}\) with vacancy weight 1, possible by Lemma 2. Then every effective edge has same-state weight \(A=s^2 C\) and different-state weight \(sB\), since the added activity factors distribute once to each incident endpoint. Divide the known \((sB)^{|E|}\) to recover
\(Z(G;2,A/(sB)-1)\). The square of the interaction ratio, \(AC/B^2\), is nonconstant in \(x'\), because \(AC-B^2=y^2(x'-1)\) and \(y\ne0\). Thus choose \(x'\) avoiding the finitely many easy graphic Tutte ratios at parameter 2. This proves hardness for \(b=1\) as well.

For completeness, when we force a class active with Lemma 2, that operation retains total weight \(b\) per independent color component as required in (11). It does not fix an individual active color. The midpoint vacancy weight is arbitrary by homogeneity, and incidence-degree exponent profiles are polynomially bounded; the interpolation uses a fixed number of variables (at most two class weights and one degree profile). This addresses the potential obstacle that the old graph may have arbitrarily many distinct vertex degrees.

Together Lemmas 2–3 and Section 4 prove all nondegenerate cases except \(y=-1,-2\).

## 5. The bivariate chromatic plane \(y=-1\)

On this plane (3) is the bivariate chromatic polynomial of Dohmen–Pönitz–Tittmann. Write \(P_b(G)=\Psi(G;b+d,b,-1)\). The vacancy weight \(d\) is fixed and nonzero. At \(b=1\),
\[
 P_1(G)=d^{|V|} I(G;1/d),
\]
where \(I\) is the independent-set polynomial. Evaluating \(I(G;\lambda)\) at any fixed nonzero algebraic \(\lambda\) is #P-hard on simple graphs: replace each vertex by a clique of \(k\) twins with cross-complete original edges to get activity \(k\lambda\), then interpolate. This is a standard independent-set evaluation argument.

For a graph \(G\), make \(G^+\) by adding a universal vertex. The conditional vacancy term contributes \(dP_b(G)\), and a selected active color cannot be used by any old neighbor, so contributes \(bP_{b-1}(G)\). Hence
\[
 P_b(G^+)=dP_b(G)+bP_{b-1}(G).
 \tag{12}
\]
This is Hoffmann's prior universal-vertex identity (thesis Lemma 4.20 and Proposition 4.21). For \(b\) a positive integer, repeated reduction gives \(b=1\). For \(b\notin\mathbb Z_{\ge0}\), none of \(b,b-1,\ldots\) is zero. Use clique joins to perform the successive reductions in polynomial time, rather than exponential nested queries:
\[
 P_b(G\vee K_k)=
 \sum_{j=0}^{k}\binom{k}{j}(b)_j d^{k-j}P_{b-j}(G),
 \tag{13}
\]
where \((b)_j=b(b-1)\cdots(b-j+1)\). This can be proved by selecting the active clique vertices, which must all have distinct active colors; the same polynomial identity holds at algebraic \(b\). The triangular system for \(k=0,\ldots,n\) is invertible. With fixed \(d\), \(P_b(G)\) is a polynomial of degree at most \(n\) in \(b\), so the computed values at \(b,b-1,\ldots,b-n\) recover \(P_1(G)\). For positive integer \(b\), use \(k\le b-1\), a constant. This proves every \(b d\ne0\) case on \(y=-1\). The rational case is the earlier Hoffmann result; we include its direct algebraic extension and explicit polynomial-time interpolation for completeness.

## 6. Finite activity orbits on \(y=-2\)

Let \(b,d\ne0,\ y=-2\). Suppose Lemma 2 does not apply. As in Lemma 3 the projective ratio set \(S\) is finite. Gluing disjoint rooted pieces at their root multiplies finite nonzero ratios; they form a finite subgroup of the unit circle, thus the entire set \(H_h\) of \(h\)-th roots of unity for some \(h\ge1\) (any finite subgroup of the complex multiplicative group is cyclic). Moreover \(F=F_{-2}\) permutes \(S\), and \(F(0)=1\) forces \(0\in S\). Consequently
\[
 S=\{0\}\cup H_h\quad\text{or}\quad S=\{0,\infty\}\cup H_h .
 \tag{14}
\]
If \(h\ge5\), at least three distinct points of \(H_h\) map into \(H_h\) (only 0 and \(\infty\) are off-circle). Any Möbius map sends a generalized circle to a generalized circle, so the image of the unit circle is the unit circle. This is impossible because \(F(0)=1\), taking a point off the unit circle to a point on it. Hence \(h\le4\). If \(h=1\) and infinity is absent, \(F(1)=0\), so \(x=b+d=2\). For the rooted triangle calculated below, \(A=4-2b\ne0\) (otherwise \(d=0\)), \(B=-2b\ne0\), and \(B/A\ne1\). This contradicts \(S=\{0,1\}\).

The remaining seven possibilities have at most six projective points each. We give an exact finite certificate for the allowed parameters after also using a rooted triangle. For this triangle the private vertices are joined by an edge, so the vacant conditional factor is \(A=x^2+by\). If the root is active, expansion of its two incident edges gives the same term, two single-edge terms \(2y(x+y)\), and both selected \(y^2(1+y)\) because the private endpoints are pinned to the same active color. Thus at \(y=-2\),
\[
 A=x^2-2b,\qquad B=A+4-4x. \tag{15}
\]
If both vanish, ignore the gadget; otherwise its ratio must belong to \(S\).

Write \(F(r)=(1+\alpha r)/(1+\beta r)\) where \(\alpha=(b-2)/d,\ \beta=b/d\). They satisfy \(\alpha\ne\beta,\ \beta\ne0\). Conversely \(d=-2/(\alpha-\beta)\), \(b=\beta d\), \(x=(1+\beta)d\). Specify \(F(0)=1\), and the images of 1 and one other distinct nonzero or infinite point of \(S\). Enumerate all ordered distinct images in \(S\setminus\{1\}\). These determine \(F\) uniquely if it exists. The exact two-by-two linear equations in \(\alpha,\beta\) are:
- finite nonzero \(r\), finite image \(w\): \(r\alpha-rw\beta=w-1\);
- finite nonzero \(r\), infinite image: \(r\beta=-1\);
- \(r=\infty\), finite image \(w\): \(\alpha-w\beta=0\);
- \(r=\infty\), infinite image: \(\beta=0\) (already excluded).
Discard singular systems or noninvertible maps and check the full permutation of \(S\). Since the three distinctly prescribed points and their images uniquely determine a Möbius map, no valid map is lost by this test.

After retaining only cases satisfying (15), the exact list is:
\[
\begin{array}{c|c|c|l}
h&\infty\in S&\#\text{Möbius permutations before triangle}
 & (x,b)\text{ after triangle}\\\hline
1&\text{yes}&1&(0,2)\\
2&\text{no}&2&(1,3/2)\\
2&\text{yes}&2&(0,1),(2,1)\\
3&\text{no}&3&\varnothing\\
3&\text{yes}&0&\varnothing\\
4&\text{no}&0&\varnothing\\
4&\text{yes}&4&(0,1),(2,1),(1+i,1),(1-i,1).
\end{array}
\tag{16}
\]
For reproducibility the accompanying `EdgeEliminationFiniteOrbitCertificate.py` is a self-contained exact Fraction-arithmetic verification of this entire table, using pairs in \(\mathbb Q(i)\) or \(\mathbb Q(\omega)\). Specifically multiplication in the field with generator \(\zeta^2=-1-e\zeta\) (\(e=0\) or 1) is
\((a,b)(c,d)=(ac-bd,ad+bc-ebd)\) and inversion uses the conjugate \((a-eb,-b)\) divided by the rational norm. Every candidate image and coefficient is in the appropriate field, because the two equations determine the coefficients by rational field operations. Thus this finite enumeration is exact for arbitrary complex algebraic input, not a numerical sample or search heuristic. The point list is exhaustively generated from (14); no assumption on other algebraic conjugates is required.

The four \(b=1\) points are precisely the Gauss-sum easy cases in Section 2. For \(x=1,b=3/2\), attach a leaf at one of the two non-root triangle vertices. The root-vacant private graph is a two-edge path and gives \(A=x^3+2b y x+b y^2=1\). For root active, expand its two incident edges: neither contributes \(A=1\); only the edge to the leaf-bearing neighbor contributes \(y(x+y)^2=-2\); only the edge to the other neighbor contributes
\(y[x^2+by+y(x+y)]=0\); both contribute \(y^2(1+y)(x+y)=4\). Thus \(B=3\). The ratio 3 is not a root of unity, contradicting the hypothesis of finite \(S\). Lemma 2 then applies and gives hardness. It remains solely \(x=0,b=2,y=-2\).

## 7. The last rank-degenerate point: an occupancy-copy construction

At \(x=0,b=2,y=-2\), the vacancy has weight \(d=-2\) and each of the two active colors has weight 1. All edge interactions equal 1 except on a diagonal active-color pair, where the weight is \(-1\). Attaching one private leaf to a vertex multiplies its vacant state by \(x=0\) and each active color by \(x+y=-2\). Thus it pins the vertex active with known common factor \(-2\), without fixing its color.

For two endpoints, attach a private length-two path whose middle vertex is pinned active. Divide the factor \(-2\) from the pin. The resulting two-endpoint interaction is:
- both vacant: 2;
- exactly one active: 0, since the sum of one diagonal \(-1\) and one off-diagonal \(1\) is zero;
- both active: 2 if the colors agree, \(-2\) if they differ.

Two such paths in parallel with distinct middle vertices (and their private leaves) therefore give weight 4 if the two endpoints have the same occupancy status, and 0 otherwise, regardless of active colors, after division by the two pin factors. This gadget is a genuine simple graph between its endpoints. It creates exact equality of *occupancy*, not equality of their colors.

Given any simple graph \(G\), for each vertex make an odd-sized block consisting of a center, one distinct port for each incident edge, and if required one additional dummy port. Tie every port to the center by an independent copy of the occupancy equality gadget. Replace each original edge by one ordinary edge between its corresponding two distinct ports. These ordinary edge pairs are vertex-disjoint as edges on the port vertices. Divide the known product of pin factors and equality scalars. Then each block must have uniform occupancy. Conditional on this occupancy, the active colors of its constituent vertices may be summed independently except across the one ordinary edge incident to a port. If both blocks of such an edge are occupied, the sum over its two independent active colors is \(-1+1+1-1=0\). If one or both blocks are vacant the interaction is 1 and every occupied port has two freely available colors. Therefore the only surviving occupancy subsets are independent sets of the original graph. If a block of odd size \(k_v\) is vacant, weight \((-2)^{k_v}\); if occupied in a surviving configuration, weight \(2^{k_v}\). Their ratio is \(-1\). If \(K=\sum_v k_v\), the normalized evaluation of the constructed graph is exactly
\[
 (-2)^K I(G;-1).
 \tag{17}
\]
As explained in Section 5, independent-set evaluation at \(-1\) is #P-hard by clique-twin interpolation. All factors divided out are nonzero known integers. This proves hardness of the final point (indeed on simple input graphs for this point). Theorem 1 follows.

## 8. Bit complexity, scope, and sources

Graphs of polynomial size have outputs of polynomial bit length in the rational-basis representation of the original fixed algebraic field, since (1) has integer coefficients of at most exponential magnitude and polynomial degrees. All interpolations use a fixed number of variables of polynomial degree, distinct nodes of polynomial bit length, and exact rational or fixed-field arithmetic. The constant algebraic extension for the square root in Section 4 is of degree at most two over the chosen field. All rooted gadget sizes are constants depending only on the evaluation point. Polynomially many copies of them suffice; no exponential nested simulation is made. As auxiliary information, every fixed point lies in \(\mathrm{FP}^{\#P}\), by counting edge subsets according to isolated-vertex count, covered-component count, and size in (2), or by the coefficient version of (1) if \(y=0\).

The exact algebraic dichotomy here is on loopless **multigraphs**, where parallel edges are permitted. Some constructions, including the ordinary chromatic plane and the isolated point in Section 7, use only simple graph inputs. The full classification on simple graphs alone is not asserted here. The parallel-edge mechanism is explicitly used in Lemma 3 and in the matching-polynomial interpolation. We do not claim a first proof of the generic rational result, the covered-components identity, the thickening identity, the bivariate chromatic classification, or the usual Potts/Tutte classification. The new content is the exhaustive remaining-locus analysis and projective activity-orbit argument, including its complex-algebraic scope.

Primary references:

[AGM] I. Averbouch, B. Godlin, J. A. Makowsky, *A most general edge elimination graph polynomial*, arXiv:0712.3112, https://arxiv.org/abs/0712.3112 ; European J. Combin. 31 (2010), 1–17. Subset expansion and complexity section.

[H] C. Hoffmann, *A Most General Edge Elimination Polynomial — Thickening of Edges*, arXiv:0801.1600, https://arxiv.org/abs/0801.1600 ; Fundamenta Informaticae (2010), doi:10.3233/FI-2010-233. The author thesis https://research.enn-hoch.de/dissertation_christian_hoffmann_pflichtexemplar.pdf , Chapter 4, Theorem 4.19 and Proposition 4.21 (bivariate chromatic line), Theorem 4.22 (generic rational edge-elimination hardness).

[T] M. Trinks, *The Covered Components Polynomial: A New Representation of the Edge Elimination Polynomial*, EJC 19(1) (2012), P50; *Proving properties of the edge elimination polynomial using equivalent graph polynomials*, arXiv:1205.2205, https://arxiv.org/abs/1205.2205 (the subgraph-counting and trivariate chromatic equivalent forms). The component reweighting in (2)–(3) and the spin coloring representation are credited to these equivalent forms.

[DPT] K. Dohmen, A. Pönitz, P. Tittmann, *A new two-variable generalization of the chromatic polynomial*, Discrete Math. Theor. Comput. Sci. 6 (2003), 69–90. Earlier bivariate chromatic polynomial, including independence-polynomial specialization.

[JVW] F. Jaeger, D. L. Vertigan, D. J. A. Welsh, *On the computational complexity of the Jones and Tutte polynomials*, Math. Proc. Cambridge Phil. Soc. 108 (1990), 35–53, https://doi.org/10.1017/S0305004100068936.

[L] L. G. Valiant, *The Complexity of Computing the Permanent*, Theoretical Computer Science 8 (1979), 189–201, and *The Complexity of Enumeration and Reliability Problems*, SIAM J. Comput. 8 (1979), 410–421, https://doi.org/10.1137/0208032.

The original AGM subset expansion (13), matching and chromatic specializations, and explicit §8 Question 1 were checked in the actual arXiv manuscript. The earlier Hoffmann paper Theorem 5 (arXiv:0801.1600, p. 4) and thesis p. 84 Theorem 4.22 and p. 85 §4.4 were inspected directly. Broad own-repository author/semantic searches and raw World Research State (14,045 entries)/AIRR (5,189 entries) checks for the original source IDs, covered-components, trivariate chromatic, edge-elimination, and diluted Potts found no matching complete classification. Current literature searches identified only the earlier generic hardness and equivalent-form work already credited. This is a scoped, not exhaustive, priority check.

The finite enumeration checker `EdgeEliminationFiniteOrbitCertificate.py` ran under Python 3 and returned the seven rows of (16) followed by PASS. It uses only the standard library and exact fractions.



## 9. The labelled polynomial: complete fixed-palette dichotomy

Let \(\Lambda\) be a fixed finite set and let \((t_a)_{a\in\Lambda}\) be fixed algebraic numbers. The input is a finite undirected multigraph \(G\), with label \(c(e)\in\Lambda\) on each edge; loops are permitted. Put \(t_e=t_{c(e)}\). Following Averbouch–Godlin–Makowsky, the labelled polynomial has deletion, contraction and extraction coefficients \(1,yt_e,zt_e\). Its edge subset formula is
\[
 \xi_{\rm lab}(G;x,y,z,\bar t)=
 \sum_{\substack{A,B\subseteq E\\V(A)\cap V(B)=\varnothing}}
 x^{k(A\cup B)-k_{\rm cov}(B)}
 y^{|A|+|B|-k_{\rm cov}(B)}
 z^{k_{\rm cov}(B)}
 \prod_{e\in A\cup B}t_e. \tag{18}
\]
The source is [AGM, Section 5, Equation (31) and the confluence discussion, and Equation (19) for the subset formula]. Its Question 1 asks for the easy point sets for the ordinary and labelled polynomials. Here all point coordinates \(x,y,z,(t_a)\) are fixed, and the labelled graph is the input. We do not infer a classification for a different model in which unbounded-degree algebraic parameters or infinitely many label values are separately part of the input.

**Theorem 2.** Fix algebraic \(x,y,z,(t_a)_{a\in\Lambda}\). Exact evaluation of (18) is polynomial-time computable if and only if all the unlabelled point evaluations with triples \((x,yt_a,zt_a)\), \(a\in\Lambda\), belong to the tractable loci of Theorem 1. Otherwise the labelled evaluation is #P-hard. More explicitly:

- If \(y=0\), the easy cases are \(zt_a=0\) for every label.
- If \(y\ne0\), put \(b=x+z/y,\ d=x-b,\ v_a=yt_a,\ u_a=1+v_a\). If all \(v_a=0\), or if \(b=0\), evaluation is easy.
- For \(y\ne0,\ b\ne0,\ d\ne0\) and at least one \(v_a\ne0\), the only easy cases have \(b=1,\ d\in\{\pm1,\pm i\}\), and \(v_a\in\{0,-2\}\) for all labels.
- For \(y\ne0,\ b\ne0,\ d=0\), evaluation is easy precisely on the following mixed ordinary Potts families: \(b=1\) with arbitrary interactions; \(b=2\) with all \(u_a\in\{0,1,-1,i,-i\}\); \(b=3\) with all \(u_a\in\{1,\omega,\omega^2\}\) for \(\omega=e^{2\pi i/3}\); \(b=4\) with all \(u_a\in\{1,-1\}\); or all \(v_a=0\) for any \(b\).

The hard directions follow directly from the unlabelled dichotomy (Theorem 1 above) by restricting all input edge labels to a single value. We prove that no new hard cases arise from mixtures of the individually tractable labels. All the stated hard cases remain hard on loopless multigraphs. As usual, exact fixed-algebraic evaluation is represented in a rational basis of a fixed number field.

### 9.1. Reduction to the labelled diluted Potts function

For \(y=0\), the nonzero contributions to (18) select only a matching, with a loop treated as a one-edge covered component incident to a single vertex. If every \(zt_a=0\), only the empty selection survives and the polynomial is \(x^{|V|}\). For any label with \(zt_a\ne0\), restriction to loopless graphs of that single label gives the weighted matching hard case of Theorem 1, so no extra easy cases arise from loops.

For \(y\ne0\), group selected components as before. For every covered component, choosing \(A\) rather than \(B\) supplies \(x\) rather than \(z/y\), and the product of multipliers is unaffected by that choice. Thus the labelled analogue of (2) and (3) above is
\[
 \xi_{\rm lab}(G)=
 \sum_{F\subseteq E}x^{\operatorname{iso}(F)}b^{c_{\rm cov}(F)}
 \prod_{e\in F}v_e
 =\sum_{I\subseteq V}d^{|V|-|I|} Z(G[I];b,\bar v).
 \tag{19}
\]
Here \(v_e=yt_e\), \(Z(H;b,\bar v)=\sum_{F\subseteq E(H)}b^{k(F)}\prod_{e\in F}v_e\), and an isolated vertex is one not incident to any selected edge, including loops. The grouping identity works also if some \(t_e=0\): such edges simply cannot be selected. For positive integral \(b\), (19) is the standard spin model in which a vacant vertex has weight \(d\), each active color weight 1, and an edge of label \(e\) contributes \(u_e=1+v_e\) when both endpoint colors are equal and active, otherwise 1. The formula is a polynomial identity for general algebraic \(b\). Loops give the same rule at their single endpoint.

If \(b=0\), only the empty selected-edge set survives, giving \(x^{|V|}\). If every \(v_e=0\), the answer is also \(x^{|V|}\). If \(b d\ne0\) and some nonzero \(v_a\) is permitted, the unlabelled Theorem 1 requires \(v_a=-2,b=1,d\in\{\pm1,\pm i\}\) for tractability. In that case labels \(v=0\) have unit interaction, and can be discarded. Equation (19) specializes to the binary quadratic phase sum of Section 2 above, now allowing loops: a loop of interaction \(-1\) contributes a linear phase \((-1)^{x_i}\) to an occupied vertex and 1 to a vacant vertex. Parallel edges add their quadratic terms. The same quadratic Gauss algorithm applies.

This also proves that permitting loops in the unlabelled theorem cannot change its complexity classification: all hard inputs there are loopless, and the labelled easy algorithms here work with loops. In the remaining case \(d=0\), the model is ordinary labelled Potts, treated next.

### 9.2. Mixed ordinary Potts exceptions

Suppose \(d=0,\ b\ne0\), so \(\Psi=Z(G;b,\bar v)\). The unlabelled graphic Tutte dichotomy, translated to each individual label, gives precisely the candidate families in the final bullet of Theorem 2. We spell out the translation: the Tutte hyperbola parameter is \(b\), and for \(v\ne0\) the coordinates are \((1+b/v,1+v)\). The isolated tractable points give \(b=2\) at \(u\in\{0,-1,i,-i\}\), \(b=3\) at \(u\in\{\omega,\omega^2\}\), and \(b=4\) at \(u=-1\). The \(b=1\) hyperbola is easy for every \(v\); \(v=0\) is harmless at every \(b\). There are no other simultaneous candidates. The point \(b=0\) was already handled.

If \(b=1\), the exact value is \(\prod_e u_e\), including loops, so trivial. If \(b=4\), remove all edges with \(v_e=0\); every remaining edge has \(v_e=-2\), so the problem is precisely the previously tractable ordinary binary-matroid Tutte point \((-1,-1)\), multiplied by the usual nonzero conversion factor \(4^{k(G)}(-2)^{n-k(G)}\). Loops in this graph contribute the scalar \(u=-1\) to \(Z\) and can be removed first; this is also a direct polynomial-time algorithm on arbitrary multigraphs.

The two genuinely mixed families are as follows.

#### Binary family: \(b=2\): binary quadratic phase with affine constraints

Write the color of each vertex as \(a_i\in\mathbb F_2\). A label \(u_e=0\) is a hard disequality constraint: it requires \(a_i+a_j=1\) for an edge \(ij\). A loop with this label makes the sum zero. Solve all such constraints by Gaussian elimination over \(\mathbb F_2\). For every other label write \(u_e=i^{q_e}\) with \(q_e\in\{0,1,2,3\}\). Its edge contribution is \(i^{q_e \mathbf1_{a_i=a_j}}\); for an ordinary edge
\[
 \mathbf1_{a_i=a_j}=1-a_i-a_j+2a_i a_j,
\]
interpreting the bits as integers 0 or 1. For a loop the indicator is 1. Hence the product is \(i^{Q(a)}\), where \(Q\) is quadratic modulo 4, with all mixed coefficients even. The partition function is its sum over the affine solution set of the disequality constraints.

If the constraints are inconsistent, the answer is zero. Otherwise express each old variable as the XOR of a subset of free variables plus a fixed bit. The resulting phase is still a quadratic modulo 4 with even mixed coefficients: an XOR is its linear sum minus twice the pairwise products modulo 4, and an even mixed coefficient needs only the mod-2 expressions of its two arguments. Thus the Gauss elimination algorithm in Section 2 above applies on the free variables. Every step is exact in \(\mathbb Z[i]\), with polynomial bit size.

In particular the simultaneous presence of proper-coloring edges (\(u=0\)) and Gaussian-phase edges does not introduce extra complexity.

#### Ternary family: \(b=3\): ternary quadratic phase

Write the color of each vertex as \(a_i\in\mathbb F_3\). Each label has \(u_e=\omega^{q_e}\), \(q_e\in\{0,1,2\}\). Its interaction is
\[
 \omega^{q_e\mathbf1_{a_i=a_j}}=
 \omega^{q_e(1-(a_i-a_j)^2)},
\]
because every nonzero element of \(\mathbb F_3\) has square 1. This formula includes loops. Therefore the value is exactly a quadratic Gauss sum over \(\mathbb F_3^{|V|}\). It can be evaluated by diagonalizing the associated symmetric form over \(\mathbb F_3\) (the characteristic is odd): choose a vector of nonzero quadratic value if the form is nonzero, split it off using its orthogonal complement, and iterate. If no coordinate vector has nonzero value while some off-diagonal coefficient is nonzero, the sum of the corresponding coordinate pair has nonzero value, since 2 is invertible. This gives a polynomial-time elimination. Linear terms, if written in a more general representation, are handled by completing squares on the nonsingular part and cancellation on any radical where they are nonzero; no linear terms apart from scalar constants are needed here. Each diagonal factor is one of \(3,1+2\omega,1+2\omega^2\), multiplied by any constant phase. Their product is computed exactly in \(\mathbb Z[\omega]\).

This proves that all mixed tractable families are jointly tractable and completes Theorem 2. The finite palette is fixed in advance; no arbitrary graph-dependent infinite parameter list is claimed. The proportionality of contraction and extraction multipliers is precisely the source's confluent labelled model. The ordinary mixed Tutte algorithms are included to show why no joint obstruction occurs, not to claim the first classical quadratic Gauss-sum evaluations. Related coloured-Tutte difficulty classifications are due to Bläser, Dell and Makowsky, *Complexity of the Bollobás–Riordan Polynomial. Exceptional Points and Uniform Reductions*, Theory Comput. Syst. 46 (2010), 690–706; their ordinary coloured-Tutte setting is distinct from the diluted family. The multivariate matching hardness precedent is Averbouch–Makowsky, *The Complexity of Multivariate Matching Polynomials* (2007).



Research audit, 1 January 2027: independent internal mathematical reconstruction of the full ordinary and fixed-palette theorem passed, including the finite projective-orbit enumeration, exact mixed Gauss sums, and final occupancy gadget. The accompanying exact finite-orbit checker was independently replayed successfully. No external peer review is asserted.

