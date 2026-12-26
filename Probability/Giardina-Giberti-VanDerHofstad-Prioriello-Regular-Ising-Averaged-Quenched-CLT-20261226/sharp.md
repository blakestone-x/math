# Sharp graph-variance order for bounded-degree configuration-model ferromagnetic Ising systems

**Review status:** Three independent internal mathematical audits passed. Original frozen source SHA256 `f088e305b9f476d5710e90cb0802a4e1a09d838a70a29960c4d11dcf77d235f2`. Source-scope wording corrected: the original model requires positive degrees; zero-degree examples are extensions only. The [full CLT companion](full.md) proves the variance convergence left open below. No external peer review or settled priority.

Independently internally audited theorem, 26 December 2026. Companion to the regular-model proof, exact parent SHA256 0d602d3ceaa258992ea0f716cad059a31fb27c2db1aeaffdecc151b0a66856e2. Source C. Giardinà, C. Giberti, R. van der Hofstad and M. L. Prioriello, *Quenched central limit theorems for the Ising model on random graphs*, J. Stat. Phys. 160 (2015), 1623–1657, arXiv:1412.5081v1 §1.6.3 pp12–13, Eq(1.25)–(1.26). The source predicts strictly positive limiting graph variance when degrees are unequal, and zero for regular graphs. The parent proves the regular conclusion. Here we completely classify when the graph variance is of positive linear order for bounded deterministic varying degrees with a convergent empirical degree distribution. **We do not prove convergence of the normalized variance in the positive-order case, nor an averaged quenched Gaussian limit in that case.** In the broader model admitting zero degrees, a fixed nonzero fraction of isolated vertices together with a regular non-isolated population yields zero normalized graph variance even at positive field and inverse temperature. This is not a counterexample to the source, which assumes positive degrees.

## 1. Exact theorem

Let \(d_1,\ldots,d_N\in\{0,\ldots,D\}\) be a deterministic degree sequence, where D is fixed, the number L of stubs is even, and empirical fractions converge \(N^{-1}\#\{i:d_i=j\}\to p_j\) for each j. Let \(Q_N\) be the uniform matching configuration multigraph law, allowing loops and parallel edges. Write \(M_G(B)=\partial_B\log Z_G(B)\) for the quenched total magnetization of the ferromagnetic Ising model with fixed finite β≥0 and constant real field B. Set
\[
 \mathcal D_+=\{j\ge1:p_j>0\}.
\]
Then for fixed β>0 and B≠0:
\[
 \begin{cases}
 \operatorname{Var}_{Q_N}(M_G(B))=\Theta(N),&|\mathcal D_+|\ge2,\\
 \operatorname{Var}_{Q_N}(M_G(B))=o(N),&|\mathcal D_+|\le1.
 \end{cases}
 \tag{1}
\]
Constants for the positive case may depend on β,B,D and limiting frequencies; no uniformity as field or temperature tends to an endpoint or as a frequency vanishes. At β=0 or B=0 variance is identically zero for all N. Spin flip reduces nonzero fields to B>0. There is no claim about arbitrary distributions of degree sequences or simple-conditioned positivity, although the zero and upper order bounds continue to simple conditioning when its probability is bounded below.

In particular a deterministic degree distribution supported on {0,r} with both limiting fractions positive gives an exact zero-extra-variance example in the broader nonnegative-degree model (outside the source positive-degree assumptions), with limit zero even at B>0, β>0. If all degrees are strictly positive and at least two have positive limiting frequencies, (1) proves positive lower and upper limits in order (not existence of a single limit). A sequence with exceptional unequal degrees only sublinear is correctly included in the zero case. The result is for bounded degrees and deterministic fractions, not heavy-tailed degree laws.

## 2. Matching switch, bounded analytic differences and a useful test flow

We recall the parent matching Poincaré inequality. Generate the uniform perfect matching from a uniform permutation of L stubs pairing successive positions. For any real graph statistic F and random transposition of an independent uniform distinct position pair,
\[
 \operatorname{Var}(F(G))\le \frac L2 E[(F(G)-F(G'))^2].
 \tag{2}
\]
This follows by revealing positions in independent random order and coupling completions conditional on two possible next values via transposition, then summing the conditional martingale variances; exact proof in the parent §2. When two positions happen to be in the same pair, \(G'=G\). Otherwise the switch deletes old two pairs and replaces them with the alternative two pairs, retaining stub labels; all counts below are on labelled matchings, so even loops and parallel edges do not compromise the uniform sampling or reversibility. In particular \((G,G')\) is exchangeable, where the underlying labelled matching is retained as part of G if needed.

The parent analytic comparison also applies to arbitrary finite ferromagnetic graphs, independent of degree. On the half-plane \(\Re z>0\), a log-partition difference \(\Delta(z)\) between matchings differing by one switch has a holomorphic extension and each closed narrower half-plane is bounded by a constant depending only on β and its distance from the imaginary axis. Indeed use the multivariate Lee–Yang nonvanishing polydisc, a single-spin affine polynomial with a root outside the disk, the uniform bound on single moments and the Cauchy bound on pair moments; integrate each changed edge coupling from 0 to β with real nonnegative couplings as in parent §4. Consequently for every fixed B>0,
\[
 |M_G(B)-M_{G'}(B)|\le C_{\beta,B},
 \tag{3}
\]
by Cauchy's formula. Equations (2),(3) already give \(\operatorname{Var} M_G=O(L)=O(N)\).

We will use a signed antisymmetric local switch test. Let \(J(G,G')\in[-1,1]\) be a function of the actual sampled switch with \(J(G',G)=-J(G,G')\), interpreted after relabelling the reverse switch in the natural way. More precisely, it will depend on the common base matching after deletion of the two switched edges and distinguish old vs new according to their pairings of four specified root types; if the transposition is within a pair or produces no labelled change, let J=0. This kernel is reversible with multiplicities: conditional on the first matching, the random transposition swaps two uniform oriented stubs in distinct matched pairs whenever it is a genuine switch; its inverse uses the same stub pair, with its two position labels exchanged, and is equally likely. Hence the joint directed-switch law is invariant upon reversing and changing the sign of J.

Put \(g(G)=E[J(G,G')\mid G]\). By antisymmetry \(E g=0\), and for any integrable F,
\[
 E[(F(G)-F(G'))J(G,G')]=2E[F(G)g(G)].
 \tag{4}
\]
If J is a bounded test using only graph neighborhoods of fixed radius H from the endpoints in the common base graph \(G_0\) (that is, delete the two chosen old pairs before examining their neighborhoods), plus the old and new pairing of those endpoints, then
\[
 |g(G)-g(\widetilde G)|=O_{D,H}(L^{-1})
 \tag{5}
\]
for any two matchings differing by a switch. Here and below L≥4; small L irrelevant to positive-order case. To verify explicitly, condition on a matching and choose the transposed pair of stubs uniformly from its L labelled stubs; this is equivalent to choosing two uniform positions conditional on the matching, since each permutation contains every stub exactly once. Use the same ordered stub pair to evaluate g in two matchings G,\(\widetilde G\). The changed edges have at most four endpoint vertices, and at most four involved stub labels. If one selected stub is among those changed stub labels, the pairings may disagree; there are O(L) such ordered pairs. Otherwise its matched partner is the same in the two matchings, so both deletion base graphs differ only by the original switch. If neither of the selected edge endpoints is within graph distance H+2 of any changed endpoint in the union multigraph \(G\cup\widetilde G\), the inspected local neighborhoods are identical in both base graphs, all root labels and degrees are unchanged, and the same proposed pairings yield the same J. The union has maximum degree≤2D; hence the total number of vertices within this fixed radius of the at most four changed endpoints is O_{D,H}(1), with O_{D,H}(1) incident stubs and their matched partners. Thus at most O_{D,H}(L) additional ordered pairs can differ. Bound each test difference by2, divide by L(L−1), proving (5).

It follows from (2),(5) that \(\operatorname{Var}g=O_{D,H}(1/L)\). Squaring (4) and applying Cauchy–Schwarz gives
\[
 \operatorname{Var}F\ \operatorname{Var}g\ \ge\
 \frac14\big|E[(F(G)-F(G'))J(G,G')]\big|^2 .
 \tag{6}
\]
Thus if we can find such a finite-neighborhood switch test for which the right-most expectation stays bounded away from zero, then \(\operatorname{Var}M_G=\Omega(L)\), as desired when \(L=\Theta(N)\).

## 3. Positive-field cavity templates and their derivatives

Let \(t=\tanh\beta\in(0,1)\). A deterministic cavity template is a rooted locally finite tree in which every vertex has total original degree in \(\mathcal D_+\) and has one distinguished incident edge toward its parent removed at the root; in particular every vertex, including root as viewed away from the deleted parent edge, has j−1 children for some \(j\in\mathcal D_+\). Leaves are allowed if 1 is a positive type. Original degrees are labels, so children counts and original degrees are not ambiguous. The trees may be finite or infinite. We only use regular trees and trees obtained by adjoining finitely many regular child templates.

At a real B>0 the nonnegative cavity fields obey
\[
 H_x=B+\sum_{y\ {\rm child\ of}\ x} f(H_y),\qquad
 f(H)=\operatorname{atanh}(t\tanh H).
 \tag{7}
\]
Free truncations of the tree start at field B at depth h; plus-boundary truncations start field \(+\infty\) at depth h (an absent descendant beyond an actual leaf contributes nothing, and every genuine leaf not at the truncation boundary just has field B). For h=0 interpretation may be direct; as h→∞ the comparison concerns trees of positive depth or finite leaves exactly. After one iteration all nonboundary fields lie in \([B,C]\), \(C=B+(D-1)\beta\). The function f is nonnegative increasing concave on \([0,\infty)\), f(0)=0, since \(f'(H)=t(1-\tanh^2 H)/(1-t^2\tanh^2 H)\) decreases with H≥0. Thus f((1+δ)u)≤(1+δ)f(u) for u≥0, δ≥0. If upper fields at all children are bounded by (1+δ) times lower, the corresponding parent fields have
\[
 H^+\le (1+\delta)H^- -\delta B
 \le \big(1+\delta(1-B/C)\big)H^-.
\]
Once the fields are finite after one step, their ratio is ≤C/B. Thus their relative difference decays geometrically with depth, uniformly over all degree-bounded templates (and for a fixed real B). Free fields increase with truncation depth, plus fields decrease, by monotonicity of f and fixed leaf boundary as appropriate. They converge to the same H at the root. Equivalently compare any two deeper/free or plus continuations by these bounds. If finite templates, eventually exact finite free value. The limiting root magnetization is \(m(B)=\tanh H\in[\tanh B,\tanh C]\).

The function \(m(B)\) is real analytic for B>0, with derivatives obtained as limits from free finite-tree truncations. The parent Lee–Yang bound on each finite single moment gives a locally uniformly bounded holomorphic family in the common complex field z on Re z>0. Real positive-field convergence just proved, then Montel and identity theorem force a unique holomorphic limit with local uniform convergence. By Cauchy's formula all derivatives converge. Also \(v(B)=m'(B)>0\): for a finite tree, derivative w.r.t. the uniform B is the sum of covariances of root spin with all spins, each nonnegative by FKG (ferromagnetic), including its own variance \(1-m_h(B)^2\ge1-\tanh^2 C>0\). Pass to the limit. Recursion (7) remains valid for the limiting templates, and can be differentiated on B>0 since there are finitely many children, their limiting fields \(H=\operatorname{atanh}m\) are real analytic, and f is smooth there.

For use in finite graphs, suppose four vertices each have disjoint cavity-template neighborhoods through radius H in a graph \(G_0\) with four deleted incident stubs (so interiors have the displayed child degrees apart from the removed parent edge). For every fixed real positive B, their joint distribution is squeezed arbitrarily close to the product of corresponding template-root distributions as H→∞, uniformly over arbitrary completion of \(G_0\). Indeed at positive field the single expectation in \(G_0\) lies between the free and plus values of its neighborhood by GKS coupling monotonicity from deleting exterior edges and FKG conditional boundary monotonicity. All-plus probabilities for a subset of roots are at least product of their single probabilities by FKG and at most product of plus probabilities by conditioning on all spins outside the disjoint interiors. Those interiors have no interactions with one another because their incident edges have been exposed through radius H; if needed require the stronger event that radius-H neighborhoods with all incident edges at interior depths <H are disjoint rooted trees, exactly the ordinary breadth-first exploration event. Thus every subset probability is bracketed and the finite joint law converges uniformly by inclusion–exclusion. The ratio contraction above bounds the bracket.

Consequently for two pairings of the four roots, the log switch difference at real B converges to the log of the corresponding product ratio of single-edge insertion factors \(K(x,y)=\cosh\beta(1+t m_xm_y)\). This follows by the exact identity \(Z_{G_0+\mathrm{edges}}/Z_{G_0}=\mu_{G_0} e^{\beta\sum_{\mathrm{edges}}\sigma_x\sigma_y}\). The factorized expectation formula is valid for the product root law. The same uniform convergence holds for its first field derivative at a fixed B>0: if not, choose a sequence of candidate graphs with H→∞ and a fixed lower difference bound. Their holomorphic switch log differences are locally uniformly bounded by parent §4 independently of completion. Real convergence to the template log difference at every positive field follows by the preceding squeeze, then Montel/identity theorem and Cauchy's formula force convergence of derivatives, contradiction. This is a deterministic uniform-in-completion statement with β,B fixed, not just a probabilistic limit.

## 4. Two templates with unequal transformed derivative at every positive field

For two template magnetizations \(x=m_1(B)\), \(y=m_2(B)\) with \(x\ne y\), compare pairing two 1 roots with each other and two 2 roots with each other ("assortative") against two cross pairs. The limiting switch log ratio is
\[
 \Delta(B)=\log\frac{(1+t x^2)(1+t y^2)}{(1+t xy)^2}
 =\log\left(1+t\frac{(x-y)^2}{(1+t xy)^2}\right).
 \tag{8}
\]
For distinct x,y, its field derivative is nonzero if and only if
\[
 \frac{x'}{1+t x^2}\ne\frac{y'}{1+t y^2}.
 \tag{9}
\]
To check, derivative of \((x-y)/(1+txy)\) has numerator \(x'(1+t y^2)-y'(1+t x^2)\); remaining factors in derivative of log in (8) are nonzero except x=y. Hence (9).

We show such templates exist at every B>0 whenever \(\mathcal D_+\) contains distinct \(l<h\). In particular h≥2. Fix the four templates:
- \(T_l,T_h\) are the uniform l−1 and h−1 child regular cavity trees, respectively (if l=1, \(T_l\) is a single leaf).
- \(U\) has root with h−1 children all of template \(T_l\).
- \(V\) has root with h−1 children, one child of template \(T_h\), and the other h−2 of template \(T_l\).

All finite truncations use only positive limiting types. For the first two, their fixed cavity fields solve \(H=B+(j-1)f(H)\) with unique positive solution; uniqueness follows from concavity, positive value at H=0 and uniform upper bound, or the ratio contraction above. Since \(f(H_l)>0\) and h>l, \(B+(h-1)f(H_l)>H_l\), implying \(H_h>H_l\). Thus \(m_h>m_l\), and their transformed positive child fields \(u_h=f(H_h)>u_l=f(H_l)>0\) are distinct.

Suppose no pair among the four templates simultaneously has distinct m and different transformed derivative ratio \(a(m)=m'/(1+t m^2)\). Since \(m_h\ne m_l\), their ratios must agree. Every other template has a magnetization different from at least one of these two, so all four ratios must be the same \(a>0\). This includes even a coincidence of two template magnetizations at the chosen B; it is impossible to evade the conclusion by a repeated value.

Differentiate the cavity recursion (7) and write each child \(u_i=f(H_i)=\operatorname{atanh}(t m_i)\). If the root and all children share the ratio a at this fixed B, then
\[
 a\,\frac{1+t m^2}{1-m^2}
 =1+\sum_{i=1}^{h-1}\frac{t a(1+t m_i^2)}{1-t^2m_i^2}.
 \tag{10}
\]
The left expression is \(a(\cosh^2H+t\sinh^2H)\); each sum term on the right is \(a(t\cosh^2u_i+\sinh^2u_i)\). Expanding into \(\cosh 2H\) and \(\cosh 2u_i\), (10) implies that
\[
 \cosh(2[B+\textstyle\sum_i u_i])-\sum_i\cosh(2u_i)
 \tag{11}
\]
has the same numerical value for the two h-degree root templates U and V, because all constants \(a,t,h\) in (10) are common. In U one chosen child is u_l, and in V it is u_h>u_l with all other children unchanged. Subtraction of (11) gives
\[
 \cosh 2(C_*+u_h)-\cosh 2(C_*+u_l)
 =\cosh 2u_h-\cosh 2u_l,\qquad C_*=B+(h-2)u_l>0 .
\]
But the function \(u\mapsto\cosh 2(C_*+u)-\cosh 2u\) is strictly increasing on u≥0, since its derivative is \(2[\sinh 2(C_*+u)-\sinh 2u]>0\). This is a contradiction. Thus two templates \(T_1,T_2\) among the four have distinct m values and different transformed derivative ratios and give nonzero \(\Delta'(B)\) by (8),(9). This selection depends on β and B; no uniform separation is asserted over all parameter values.

## 5. Finite patterns, positive occurrence, and linear variance lower bound

Choose the two templates from §4 and a fixed depth H large enough that:
(i) the two rooted labelled-degree truncations are distinct (they must differ somewhere since m values differ);
(ii) for every completion with disjoint copies of these cavity neighborhoods, the magnetization switch difference for assortative vs cross pairing of two roots from each type differs from \(\Delta'(B)\) by less than \(\tfrac12|\Delta'(B)|\), as proved in §3.
Their exact finite patterns require original root degrees and child vertex degrees in \(\mathcal D_+\). For finite templates ending at a degree-1 leaf no further children are prescribed; boundary degrees at depth H may also be prescribed, without exposing beyond that depth. Enlarging H or requiring the stronger disjoint-tree exploration condition preserves the conclusion and positive occurrence below.

For an actual sampled genuine switch, let \(G_0\) be the matching after deleting the two old paired edges. Inspect the four endpoint roots. Define the local test \(J=0\) unless the four distinct endpoint vertices have disjoint cavity neighborhoods matching exactly two copies of \(T_1\) and two of \(T_2\) through depth H, and the old and new pairs are one assortative and one cross. In that latter case set \(J=+1\) when old is assortative and new is cross, and \(J=-1\) for the reverse. This is the antisymmetric test of §2: deleting the two old switched edges in the forward matching or the corresponding two new edges in the reverse matching produces the very same labelled base matching; the four root types are consequently unchanged. The test does not inspect any other statistics or choose sign according to the actual global magnetization. It is defined entirely by fixed local rooted-degree patterns and stub pairing. It meets the fixed-neighborhood requirement of (5).

On \(J\ne0\), hypothesis (ii) gives
\[
 (M_G(B)-M_{G'}(B))J
\]
the fixed sign of \(\Delta'(B)\) and absolute value at least \(|\Delta'(B)|/2\). On J=0 this product vanishes. We now lower bound \(\mathbb P(J\ne0)\) away from zero. The total stub count satisfies \(L/N\to\ell=\sum_d d p_d>0\). Conditional on a genuine switch, the four ordered old endpoint stubs may be viewed as a uniform sample without replacement of four distinct labels, appropriate pairing of first two and last two. This is immediate from uniform permutation representation and the position transposition, or sequentially expose the two selected partners in the uniform matching. The chance of a same initial pair is 1/(L−1)=o(1). Each finite ordered list of desired endpoint degrees in \(\mathcal D_+\) has limiting positive probability because their stub empirical fractions converge to \(d p_d/\ell>0\). The probability two stub labels lie at the same vertex is O_D(1/L), so can insist on distinct vertices. In particular choose old paired stubs to have the two T1-root degrees in one old edge and two T2-root degrees in the other old edge. This old pairing is assortative once the remaining patterns are realized; any alternative switch is cross.

Condition on those four stub labels and their old two pairs. The remaining matching is uniform on all other stubs. Expose the four required rooted truncated trees in \(G_0\), in a fixed breadth-first order with arbitrary deterministic ordering of outgoing stubs. At each step, for every prescribed child degree \(j\in\mathcal D_+\), the number of unused stubs at vertices of degree j is \(j p_j N+o(N)\) minus at most O_{D,H}(1) previously exposed stubs or stubs at already encountered vertices. The total remaining is \(L-O_{D,H}(1)\). The conditional probability to find a fresh vertex of the prescribed degree is therefore bounded below by a positive constant for all sufficiently large N. Only O_{D,H}(1) steps are needed; any undesired closure or collision is excluded by requiring a fresh vertex at every interior extension. If full induced disjointness including boundary interactions is desired, the probability of an unwanted edge among the finitely many exposed boundary stub vertices during the remaining uniform pairing is O_{D,H}(1/L), by a union bound, so imposing it does not change positive limiting occurrence. Existing degree-1 leaves need no extension. Thus the entire disjoint pattern event has probability bounded below by a positive constant independent of N. Consequently \(\liminf \mathbb P(J\ne0)>0\).

The expectation in (6) with F=M_G therefore has absolute liminf bounded below by a positive constant, since its integrand has constant sign and absolute bound on this event. Equations (5),(6) and L=Θ(N) yield \(\operatorname{Var}M_G(B)\ge cN\). The matching upper bound in §2 gives O(N), proving the positive part of (1). This argument uses neither a conjectured positive variance distribution limit nor any independence of the field response of far-apart switches: reversibility and a local drift variance bound suffice.

## 6. Degenerate degree support and source scope

If \(\mathcal D_+=\varnothing\) then \(L=o(N)\), and (2),(3) give \(\operatorname{Var}M_G=o(N)\) (when L≤2 the matching statistic is deterministic). If \(\mathcal D_+=\{r\}\), then \(L=\Theta(N)\) and the fraction of stubs not at degree-r vertices is o(1); vertices of degree0 carry no stubs. In a uniform sampled genuine switch, all four distinct root vertices have degree r with probability 1−o(1). Their fixed-depth disjoint exploration in the deleted-edge base graph sees only degree-r vertices with probability 1−o(1), by bounded degree, O(1) explorations at fixed depth, and the vanishing fraction of other-degree stubs. Thus the four-root cavity comparison is exactly the parent regular comparison in the N→∞ first, depth→∞ second order. Old and new log partition ratios converge to the same value for each B>0, hence their difference→0 in probability. The uniform complex switch bound and normal-family argument of parent §5 imply the first derivative also tends zero in probability and L² (and likewise any fixed derivative). The matching Poincaré inequality yields \(\operatorname{Var}M_G=o(N)\). This handles sublinear exceptional degrees, not just a strict regular graph plus isolated vertices. At β=0 spins independent of graph, and at B=0 spin flip forces M_G=0 identically. Negative B by symmetry. This completes the claimed dichotomy.

If positive type support has ≥2 types, the actual source conjecture asserts a limiting \(\sigma^2\) strictly positive, stronger than the positive liminf just established. Neither convergence of Var/N nor a CLT for the graph-dependent mean is established by our proof. The extension to nonnegative degrees requires a qualification: positive fractions of 0 and r are unequal degrees yet the limit is zero even at strictly nonzero β,B. The source excludes zero degrees; this is not a source counterexample. Zero temperature, field at exactly0, arbitrary random degree count fluctuations, growing degrees, and conditioning positive lower bound on graph simplicity are not claimed. The regular model averaged quenched CLT in the separately audited parent holds as before.

## 7. Prior and exact source

The exact prediction in arXiv1412.5081v1 §1.6.3 printed p13 (PDF index12) concerns configuration models' total-variance graph contribution, predicts strict positivity for nondegenerate unequal positive-degree types, and zero for regular, with r2 and CM(1,2) examples. Source Theorem1.6 already gives a particular full mixed-degree CLT and variance; not claimed new. Our contribution is the general bounded deterministic degree-type **order dichotomy** via a new finite-template derivative criterion and antisymmetric local switch drift. Standard preceding matching Poincaré and multivariate Lee–Yang analytic local insertion comparison are from the parent manuscript with prior credits. Ferromagnetic free/plus tree inequalities, positivity and convexity facts standard. Direct conventional prior searches source ID/title/author and exact bounded heterogeneous Ising graph variance positivity surfaced source and special mixed CM(1,2), not the present dichotomy; specialist priority remains provisional. No claim for general all graph ensembles or accepted external theorem status.
