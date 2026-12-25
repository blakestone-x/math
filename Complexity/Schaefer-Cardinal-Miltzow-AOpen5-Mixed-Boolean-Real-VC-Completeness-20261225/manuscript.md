# VC dimension of semialgebraic families: exact mixed Boolean–real quantifier complexity, even for finite algebraic fibers

**Priority correction (25 December 2026):** David Ganz, [*Closed cubes in the real hierarchy and the complexity of geometric matching*, Hexagon 2612.02200v1, 15 December 2026](https://hexagonmath.org/pdf/2612.02200v1), Theorem 14.1 (pp. 35–36), already establishes this same mixed real–Boolean VC completeness, including a single nonnegative quartic, finite members of at most k+1 points, and the same anchor-mask strategy. Ganz additionally puts the points on a fixed sphere and extends the classification to subspaces and great spheres in §19. The present work is an independently reconstructed proof, **not an original solution or improvement claim**. The original source and mathematical audit records are retained unchanged; the fully real universal-block case remains unresolved by this result.

Blake Stone, December 25, 2026. Candidate manuscript for independent mathematics and priority review.

## 1. Question, encoding, and main result

Schaefer, Cardinal and Miltzow, *The Existential Theory of the Reals as a Complexity Class: A Compendium*, arXiv:2407.18006, entry A-Open5, p.84 (PDF p.83 in zero-based indexing), ask the computational complexity of testing whether a family of semialgebraic sets has Vapnik–Červonenkis dimension at least a given integer. Their formulation has an existential real block (shattered points), a universal selection of subsets of the points, and an existential real block (family parameter). They explicitly point out that the middle quantifier is discrete, unlike the usual real \(\exists\forall\exists\mathbb R\) class, and note the analogous finite-domain third-level polynomial-hierarchy completeness. The earlier Schaefer–Štefankovič paper *Beyond the existential theory of the reals*, arXiv:2210.00571v6, §4 p.45 including footnote 6, already singles out exactly this Boolean-universal hybrid VC problem; its authors explicitly suggest a mixed discrete/real complexity class and leave the oracle interpretation of a proposed notation unspecified. Thus the mixed-quantifier viewpoint and membership are prior. We give an exact hardness and completeness classification retaining the middle Boolean quantifier. We do not claim completeness for the class with an unrestricted real universal block or a separation of these mixed and pure-real classes.

Use the usual binary/Turing encoding. A semialgebraic family is specified by a quantifier-free Boolean formula \(\phi(p,y)\) of polynomial equality/inequality atoms with binary rational or integer coefficients, where \(p\in\mathbb R^n\) is a ground point and \(y\in\mathbb R^m\) a parameter. Define
\[
 S_y=\{p\in\mathbb R^n:\phi(p,y)\},\qquad \mathcal F_\phi=\{S_y:y\in\mathbb R^m\}.
\]
An integer k≥0 is given in binary (unary also allowed). A set P of k distinct points is shattered when every subset \(P'\subseteq P\) is \(P\cap S_y\) for some y. The question is whether there are k such points; k=0 is always yes. This is the standard quantifier-free membership encoding of the semialgebraic family in the source. Explicit dense or sparse polynomials with binary exponents and arithmetic circuits using addition, subtraction and multiplication also satisfy the degree bound used below. Exponentially succinct arbitrary program encodings with no polynomial bound on logarithmic degree or description size of the Boolean formula are outside this claim.

Define \(\exists\forall_{\mathrm{Bool}}\exists\mathbb R\) here to mean the class of problems polynomial-time many-one reducible to truth of sentences
\[
 \tag{1}
 \exists x\in\mathbb R^a\quad
 \forall b\in\{0,1\}^k\quad
 \exists z\in\mathbb R^c\quad \psi(x,b,z),
\]
where \(\psi\) is a quantifier-free rational polynomial Boolean formula in the same standard encoding, and the variables in the displayed blocks are explicitly listed, so the number of Boolean variables k is polynomial in the input length. This is a definition of the natural mixed-quantifier class for this classification; not an assertion about historical terminology or a novel complexity-theoretic separation. It is contained in the pure-real \(\exists\forall\exists\mathbb R\) class by making the universal variables real and guarding them by \(b_i(b_i-1)=0\), and contains \(\exists\mathbb R\) and \(\Sigma_3^{\mathrm P}\) by using empty blocks or Boolean guards in the existential blocks, respectively.

**Theorem.** The VC dimension decision problem for quantifier-free semialgebraic families is complete for \(\exists\forall_{\mathrm{Bool}}\exists\mathbb R\), under polynomial-time many-one reductions. Hardness holds even for the following severe restrictions:
- each member of the family is a finite (hence compact) real algebraic subset of the ground Euclidean space;
- membership is given by a **conjunction of quadratic-or-lower-degree polynomial equations** in the ground point and family parameters, with no inequalities or disjunctions;
- equivalently, hardness holds if membership is given by one nonnegative polynomial of degree at most four equated to zero.

The same completeness holds if the shattering size k is given in unary or binary. The hard instances have an explicit bound on the size of each member (the shattering threshold itself), not just a dimension bound. The quadratic-equations restriction is a conjunction; a single quadratic equation is not claimed hard. The result gives the exact natural mixed-quantifier complexity of A-Open5; it does not assert that the problem is not complete for the pure-real class, which would require additional complexity information.

## 2. Membership and the binary-k issue

If k is polynomially bounded in the input, write
\[
 \tag{2}
 \exists p_1,\ldots,p_k\in\mathbb R^n\
 \forall c\in\{0,1\}^k\
 \exists y\in\mathbb R^m:
 \ \bigwedge_{i<j}\|p_i-p_j\|^2>0
 \ \land\
 \bigwedge_{i=1}^k\left(\big(\phi(p_i,y)\land c_i=1\big)
          \lor\big(\neg\phi(p_i,y)\land c_i=0\big)\right).
\]
The first requirement makes distinct points. The rest specifies exactly one parameter for each Boolean subset, as required. Polynomial-size encodings allow substitution of variables without increase other than polynomially many formula copies. If \(\phi\) is given by circuits for its defining polynomials, simply copy arithmetic circuits or introduce standard arithmetic gate variables in the final existential block; gate values are uniquely determined by the earlier variables, so this preserves the quantifier structure. Formula (2) is exact, not a relaxation.

When k is in binary it might be numerically enormous, so writing (2) without a bound would not prove a polynomial reduction. We use the known VC dimension bound of Goldberg and Jerrum, *Bounding the Vapnik–Chervonenkis dimension of concept classes parameterized by real numbers*, Machine Learning 18 (1995), 131–148, Theorem 2.2, p.137, https://www.cs.ox.ac.uk/people/paul.goldberg/papers/GJ-ML95.pdf. For m real parameters and membership expressed as a Boolean formula of s polynomial equality/inequality predicates of degree at most D≥1, their bound is
\[
 \tag{3}
 \operatorname{VCdim}(\mathcal F_\phi)\le 2m\log_2(8eDs).
\]
The theorem applies to arbitrary Boolean combinations and equality predicates; no assumption that all sets are open is made. For clarity one can recover the polynomial-size consequence directly from their sign-pattern argument: for k fixed candidate points, evaluating all s predicates at each point gives at most ks polynomials in m parameters, degree at most D. When ks≥m, the number of jointly realizable sign assignments including zeros is ≤\((8eDks/m)^m\) by their Corollary 2.1 (based on Warren's sign bound and an infinitesimal pair perturbation to handle zero signs). Shattering requires at least \(2^k\) assignments. This yields (3) by the cited theorem; we use the explicit statement rather than relying on strict-sign patterns only.

The exceptions m=0 or s=0 describe a family consisting of a single fixed set, respectively a membership predicate independent of parameter, and have VC dimension zero (cannot both include and exclude any fixed point). Constant degree D=0 can be replaced by D=1 for the bound. If variable dimensions are themselves specified in binary, remove coordinates that never appear in the input formula; the number of used variables is bounded by input length. Removing unused parameter coordinates has no impact on the family. Removing unused ground coordinates induces the same VC dimension (a shattered set cannot contain two different points with identical used-coordinate projections, since every family member then includes both or neither; any shattered set of projected points has lifts with distinct coordinates). These remarks also cover a ground space of effective dimension zero.

For input bit length L≥1 in the stated encodings, m and s are at most L after removing unused coordinates (counting occurrences rather than distinct predicates is a permissible overestimate). Also one can compute a polynomial upper bound on \(\log_2 D\) directly from syntax. For example, in sparse encoding exponents are individually ≤2^L and each monomial degree≤L2^L; for circuits with ordinary ± and × gates of length ≤L, degree≤2^L. Even allowing binary positive-integer power gates with exponent length ≤L, degree≤2^{(L+1)^2} is a safe overestimate by induction on gate depth (addition takes max, multiplication adds degrees, a power multiplies degree by ≤2^L). Rational constants do not increase degrees. Therefore use a polynomial cap, for instance
\[
 K(L)=2L\big((L+1)^2+L+5\big)
\]
since \(\log_2(8e)<5\), \(\log_2 s\le L\), and the degree estimate above. For k>K(L) answer no (replace by a fixed false sentence in (1)); for k=0 answer yes; otherwise formula (2) is polynomial size. This proves membership even when the requested shattering cardinality is binary encoded. The VC bound is classical prior work, not a new estimate.

## 3. Hardness: force a common existential witness in a fiber

First give a simple reduction with a general semialgebraic membership relation, then enforce the stronger algebraic restrictions. The source sentence is (1), with k universal Boolean coordinates. We construct a family on ground points \((x,i)\in\mathbb R^{a+1}\), labeled by integers \(i=0,1,\ldots,k\). Parameter consists of \(x'\in\mathbb R^a\), Boolean label vector \(b_0,b_1,\ldots,b_k\), and witness z. Informally a member is a subset of the fiber
\[
 \{(x',0),(x',1),\ldots,(x',k)\}
\]
containing exactly the labels where \(b_i=1\). Selecting a subset with the extra label 0 is permitted only when the original witness condition \(\psi(x',b_1,\ldots,b_k,z)\) holds. Selecting a subset without label 0 has no such requirement. An explicit quantifier-free membership relation is
\[
 \tag{4}
 x=x'\ \land\
 \bigwedge_{j=0}^k (b_j=0\lor b_j=1)\ \land\
 (b_0=0\lor\psi(x',b_1,\ldots,b_k,z))\ \land\
 \bigvee_{j=0}^k (i=j\land b_j=1).
\]
Vector equality denotes a conjunction of coordinate equalities. Every family member is contained in a single fiber of k+1 points; an invalid parameter gives the empty set. The formula has polynomial size. Request VC dimension at least k+1.

If (1) is true, fix its existential x. To shatter the full fiber at that x, for any desired subset choose b its label mask. If b_0=0, choose arbitrary z (it may even be absent if c=0); the gate is automatically satisfied and (4) gives precisely that subset. If b_0=1, by (1) there exists z witnessing \(\psi(x,b_1,\ldots,b_k,z)\); (4) again realizes exactly that chosen subset. Thus the fiber is shattered.

Conversely, suppose k+1 distinct points are shattered. The all-in subset is realized by a single parameter choice. Hence all those points have the same x coordinate x', and distinct labels from \(\{0,\ldots,k\}\); there are exactly k+1, so the shattered set equals the full fiber at some x. For each Boolean b∈\(\{0,1\}^k\), consider the subset consisting of anchor 0 and labels j≥1 with b_j=1. By shattering some family member realizes it. Since anchor is included, the member's fiber x' must equal x, its label mask necessarily has b_0=1 and the precise b_1,…,b_k (there is no way to add an included-but-unmarked point or omit a marked point within that fiber). Thus the gate forces \(\psi(x,b,z)\) for some parameter z. This holds for every Boolean b, proving (1) true.

The anchor is essential to this transparent reduction: even an unrelated empty member can realize the empty subset without any witness, so guarding all subsets by ψ without an anchor would not directly force a witness for the all-zero Boolean assignment. With the extra label 0 included, every original Boolean assignment is checked through a nonempty subset that identifies its fiber. The proof includes k=0: then the one-point fiber can be included iff an appropriate x,z satisfy \(\psi\); its empty subset is free. It also includes a=0 or c=0 by empty vector convention. No promise of nonempty families or nonempty sets is required.

## 4. Algebraization: finite quadratic-equation families

We strengthen the reduction without putting quantifiers inside membership. First recall the standard algebraization lemma, already stated in Schaefer–Štefankovič arXiv:2210.00571v6, Lemma 1.8 p.7, in precisely the free-variable, quadratic conjunction / single nonnegative quartic form needed here. We include an independent elementary construction for self-containment, not a new gate theorem.

**Lemma.** For every quantifier-free rational polynomial Boolean predicate \(\chi(u)\) there is a polynomial-size system of polynomial equations of degree at most two
\[
 \tag{5}
 Q_1(u,w)=\cdots=Q_N(u,w)=0
\]
with additional real variables w such that for each fixed u, \(\chi(u)\) holds iff there exists w solving (5). This includes polynomial atoms given by arithmetic circuits and explicit monomial exponents in binary. Coefficients have polynomial bit length.

Proof. Normalize comparisons to p=0, p>0, p≥0 by negating polynomials and Boolean operations. Use arithmetic circuit gates to evaluate each polynomial, introducing real variable for each gate output, with equation \(v=a+b,\ v=a-b,\ v=ab\), or \(v=c\) for constants. Sparse binary powers are evaluated by repeated squaring with polynomial many gates. Atoms then have a value variable p. Introduce truth indicator t∈\(\{0,1\}\) with \(t(t-1)=0\). For each possible atom, impose:
- p=0: \(tp=0,\ (1-t)(pu-1)=0\) for auxiliary real u. If t=1 then p=0; if t=0 then pu=1, equivalent p≠0. Conversely choose u=1/p when needed and arbitrary otherwise.
- p>0: \(t(pa^2-1)=0,\ (1-t)(p+b^2)=0\), auxiliary reals a,b. If t=1 then pa²=1, equivalent p>0; if t=0 then p=−b², equivalent p≤0. Unused auxiliaries arbitrary.
- p≥0: \(t(p-a^2)=0,\ (1-t)((-p)b^2-1)=0\), with t=1 equivalent p≥0, t=0 equivalent p<0.

All conditions are exact for fixed u. Products of three or more factors can be evaluated using new gate variables and quadratic equations, leaving a final equality to zero. This preserves equivalence, since gate outputs are uniquely determined given inputs and chosen witnesses. For the Boolean formula introduce bits for truth gates, use NOT \(t=1-t_1\), AND \(t=t_1t_2\), OR \(t=t_1+t_2-t_1t_2\), then set the output truth bit to one. These equations force exactly the Boolean semantics since input truth bits are correct and all truth gates preserve {0,1}. Negations/disjunctions therefore pose no complication. The number of gates and auxiliaries is polynomial in syntactic representation length; no exponential expansion of circuit polynomials needed. This proves the lemma. \(\square\)

In the hardness construction, replace scalar label i by a one-hot vector \(\ell=(\ell_0,\ldots,\ell_k)\in\mathbb R^{k+1}\), constrained to
\[
 \ell_j(\ell_j-1)=0\quad(0\le j\le k),\qquad
 \sum_{j=0}^k\ell_j=1.
\]
Thus ground point is \((x,\ell)\in\mathbb R^{a+k+1}\), and fiber points are \((x,e_j)\). Parameter vector is
\[
 y=(x',b_0,\ldots,b_k,z,w).
\]
Use the lemma to encode the gate \((b_0=0)\lor\psi(x',b_1,\ldots,b_k,z)\), treating all the displayed x', b, z as fixed u and introducing w as **additional family parameters**, not quantified variables inside membership. Now define membership by the following conjunction of equations:
\[
 \tag{6}
 \begin{cases}
 x=x',\\
 \ell_j(\ell_j-1)=0 &0\le j\le k,\\
 \sum_j\ell_j=1,\\
 b_j(b_j-1)=0 &0\le j\le k,\\
 \sum_j\ell_j b_j=1,\\
 Q_1(x',b,z,w)=\cdots=Q_N(x',b,z,w)=0.
 \end{cases}
\]
All equations have total degree≤2 in the union of ground and parameter variables. The dot-product equation selects exactly the one-hot labels with b_j=1. The original gate is satisfied for fixed parameter values iff there exist appropriate w; since w is freely chosen when realizing a subset, existential availability of such w is precisely the intended semantics. For b_0=0, any z and some w solve the gate system by the lemma. For b_0=1, the gate system being solved implies ψ for the original parameters. Hence family (6) realizes exactly the same valid subsets of fibers as family (4) under the identification \(i\leftrightarrow e_i\). Invalid parameters produce empty set and do not interfere with the anchor argument. Every set is finite, size ≤k+1, each member algebraic in the ground variables, even if parameter values invalid or a=0. The previous forward and reverse shattering proofs work verbatim.

Taking the sum of squares of all left-hand sides in (6) gives a single polynomial of degree ≤4 that is nonnegative everywhere and zero exactly when all equations hold, over the reals. Number/size of terms stays polynomial: each quadratic equation has polynomially many variables and terms (gate equations typically constant length; the two label sums linear/bilinear have k+1 terms); expansion of its square costs at most the square of its term count, and sums of polynomially many such squares have polynomial coefficient bit lengths. Thus hardness holds even in explicit expanded quartic encoding and finite algebraic fibers. This finishes the theorem.

## 5. Interpretation, limitations and prior

The new reduction, not the hybrid viewpoint or elementary algebraization, illustrates why the universal Boolean labeling block in VC shattering is exactly expressive enough to force all Boolean scenarios while sharing an existential real variable through the chosen shattered fiber. The final existential real parameter can adapt independently to the label mask, including all extra arithmetic witnesses. This matches the source's mixed quantifier pattern exactly. The result is stronger than a \(\Sigma_3^{\mathrm P}\)-hardness observation by embedding arbitrary real existential witness constraints, and stronger than \(\exists\mathbb R\)-hardness by preserving all Boolean scenarios.

There is no proof here that \(\exists\forall_{\mathrm{Bool}}\exists\mathbb R\) differs from \(\exists\forall\exists\mathbb R\) under discrete polynomial reductions, nor that either collapses to another standard class. The natural mixed quantifier class is defined operationally by (1); the theorem is a completeness result, not an unsupported hardness upgrade to a larger class. The restricted hard family is algebraic and finite, not a family of connected smooth manifolds or convex sets, and not necessarily given by one quadratic form. Those are different questions. Arbitrarily high VC dimension of arbitrary semialgebraic presentations does not contradict the presentation-specific polynomial bound (3).

Primary compendium arXiv:2407.18006 entry A-Open5 directly inspected; its remark on discrete finite-domain third-level complexity cites [Sch99], which is distinct from the continuous-ground-parameter problem here. Classical prior GJ1995 Theorem2.2 p137 directly inspected in PDF; it supplies the exact polynomial encoding guard for binary k. Schaefer–Štefankovič arXiv:2210.00571v6 §4 p.45 explicitly identifies this mixed-quantifier VC question and footnote 6 discusses notation; Lemma 1.8 p.7 already provides the exact quadratic-conjunction/nonnegative-quartic free-variable algebraization. Both the mixed membership observation and the Boolean/equality algebraization are prior, not claimed new. The claimed contribution is the fiber-anchor reduction and resulting exact mixed completeness even for finite algebraic fibers.

Provisional prior check Dec25 2026: WRS direct titles/abstracts index 12,447 papers / 12,637 versions, queries “A-Open5” and “Vapnik Chervonenkis dimension semialgebraic sets” zero; full text 12,635 versions / 94,357 pages, query “Vapnik Chervonenkis semialgebraic Boolean quantifier” zero. Internal GitHub search (blakestone-x/math) exact A-Open5, “Vapnik Chervonenkis semialgebraic,” and “VC dimension shattering real Boolean” returned zero. Conventional indexed queries for VC dimension semialgebraic mixed real Boolean quantifiers and A-Open5 surfaced source compendium and general VC-dimension bounds, no matching exact mixed completeness identified. Further independent prior audit required. No peer review or Lean claim.

References:
1. M. Schaefer, J. Cardinal, T. Miltzow, *The Existential Theory of the Reals as a Complexity Class: A Compendium*, arXiv:2407.18006, A-Open5.
2. M. Schaefer, D. Štefankovič, *Beyond the existential theory of the reals*, arXiv:2210.00571v6, §4 p.45 and Lemma 1.8 p.7. https://arxiv.org/abs/2210.00571v6.
3. P. W. Goldberg, M. R. Jerrum, *Bounding the Vapnik–Chervonenkis dimension of concept classes parameterized by real numbers*, Machine Learning 18 (1995), 131–148, Theorem 2.2. https://www.cs.ox.ac.uk/people/paul.goldberg/papers/GJ-ML95.pdf.
