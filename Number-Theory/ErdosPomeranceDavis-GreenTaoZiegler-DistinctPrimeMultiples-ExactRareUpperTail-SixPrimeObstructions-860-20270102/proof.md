# Exact rare upper tails for matching distinct prime multiples: six-prime obstructions

## Abstract and antecedent

For n≥2, let F=F_n(m) be the least integer H such that (m,m+H] contains distinct multiples of each prime p≤n. Take m uniformly from a complete primorial period, equivalently ordinary natural density over m for each n. Cinna Davis and OpenAI Codex have already proved the precise typical threshold
\[
\Pr(F\le 2n-\lfloor t(n\log n)^{2/3}\rfloor)\to e^{-t^3/24}
\]
and the complete second-order mean asked for by Erdős and Pomerance in 1980. We expressly credit that result, including its pair-restriction pseudoforest argument; it is not a novelty claim here. We investigate the opposite, vanishing-probability side above 2n. We prove an exact asymptotic of order 1/(n(log n)^6) for the failure probability at every fixed length hn with 2≤h<3, and a finite positive explicit leading constant for the mean positive overshoot of order (log n)^−6. The mechanism is an exact identification, to leading rare-event order, of six primes with exactly two choices each forming a complete bipartite obstruction on five positions. The Green–Tao–Ziegler theorem counts the resulting finite-complexity linear prime configurations. The original worst-case question #860 remains open.

## 1. Statements and constants

Put P_n=∏_{p≤n}p, N=π(n), and sample m uniformly modulo P_n. For integer H≥0 the available positions for prime p are
\[
L_p(H)=\{s\in\{1,\ldots,H\}:s\equiv -m\pmod p\}.
\tag{1}
\]
These lists have independent uniform residue classes, by CRT.

For h≥2 define a bounded region D_h of five real coordinates (x_1,x_2,y_1,y_2,y_3) by the simultaneous linear inequalities
\[
0<x_i,\quad y_j\le h,\quad
0<d_{ij}:=y_j-x_i\le1,\quad x_i\le d_{ij},\quad
x_i+2d_{ij}>h \qquad(1\le i\le2,\,1\le j\le3).
\tag{2}
\]
All boundary choices in the integral are immaterial. In this region x_i≤1 and y_j≥h−1 (strictly, by the last inequality plus d_{ij}≤1), and d_{ij}>h/3. In particular D_h is contained in a fixed bounded box for 2≤h≤3, its weight below is bounded, and D_h is empty for h≥3. Set
\[
\mathfrak S=\prod_{\ell\ {\rm prime}}
(1-\ell^{-1})^{-6}
\left[\ell^{-1}(1-\ell^{-1})^3
 +(1-\ell^{-1})(1-2\ell^{-1})^3\right],
\tag{3}
\]
\[
C(h)=\frac{\mathfrak S}{6}\int_{D_h}\prod_{i=1}^2\prod_{j=1}^3\frac{1}{d_{ij}}\,
 dx_1dx_2dy_1dy_2dy_3.
\tag{4}
\]
The product (3) is strictly positive and convergent; it is the six-linear-form local density product, as verified in §5.

**Theorem.** For any sequence of integer lengths H_n≥2n with H_n/n→h, 2≤h<∞,
\[
n(\log n)^6\Pr(F_n>H_n)\longrightarrow C(h).
\tag{5}
\]
For every 2≤h<3 one has 0<C(h)<∞, whereas C(h)=0 for h≥3. In addition,
\[
\mathbb E[(F_n-2n)_+]
=\frac{\mathcal C+o(1)}{(\log n)^6},\qquad
\mathcal C=\int_2^3 C(h)\,dh\in(0,\infty).
\tag{6}
\]
Equivalently, conditional on the rare event F_n>2n, F_n/n converges in distribution to the variable on [2,3] with survival C(h)/C(2) for 2≤h≤3.

Our proof also identifies the asymptotically unique obstruction responsible for (5). The probability that the matching fails but no configuration of the six-prime kind in §4 exists is o(1/(n(log n)^6)) uniformly on bounded ranges H/n≥2. This is considerably stronger than the typical threshold statement, and not a re-proof of it.

## 2. Adjacent-pair reduction and bicyclic witnesses

For all H≥2n each original list L_p(H) has at least two positions. Independently for each p, choose a uniformly random adjacent pair in its ordered progression (1), using new random variables independent of the CRT coordinates. Draw an undirected edge between them with label p on the vertex set {1,...,H}. This differs from choosing an arbitrary pair as in the antecedent [D]: here the edge length itself is p. Thus the graph is simple, with distinct prime edge lengths.

For a specified adjacent edge between s and s+p, its probability of selection is
\[
\le\frac1{p(\lfloor H/p\rfloor-1)}\le\frac3H,
\tag{7}
\]
because H/p≥2 and floor(u)−1≥u/3 when u≥2. The events for distinct labels are independent. At any specified vertex, each label has at most two possible incident edges of length p, hence probability at most 6/H of contributing an incident edge.

A connected component with at most one cycle has an injection of its edge labels into its vertices: orient a tree away from any root, or orient the unique cycle cyclically and all attached trees outward, assigning each edge to its head. Components are disjoint. Any such assignment is also valid for the original lists. Therefore matching failure implies the selected graph has a component of cycle rank at least two, for **every** auxiliary choice.

Every such component contains a connected subgraph of cycle rank exactly two and minimum degree at least two: take a spanning tree and two additional edges and prune leaves. If that subgraph has e edges and v vertices, then e=v+1 and Σ(deg−2)=2. Suppressing degree-two vertices gives either a figure-eight (two cycles with one common vertex), a barbell (two disjoint cycles connected by a path), or a theta (three internally disjoint paths between two vertices). This list follows because the reduced graph has either one degree-four vertex or two degree-three vertices. For each e there are O(e²) abstract descriptions, namely the three types with at most three positive integer path or cycle lengths summing to e. Since the graph is simple, e≥5.

For a fixed description choose once and for all a root and spanning tree. A placement is specified by the position of the root (H choices) and the e−2 tree edge lengths and signs (at most (2N)^(e−2) choices); the remaining two edge lengths are forced. We count only actual placements with distinct prime labels when applying independence, and may bound their number above by the preceding choice count without restrictions. Thus the probability of seeing some such subgraph with at least E edges, for E≥5, is
\[
\ll \frac1H\sum_{e\ge E}e^2(6N/H)^{e-2}
\ll_E \frac{N^{E-2}}{H^{E-1}},
\tag{8}
\]
uniformly for H≥2n and large n. The last geometric bound uses N=O(n/log n), so 6N/H≤1/2. This proof applies also if specified prime labels have been omitted from the graph, because deleting labels only lowers the choice count and preserves independence of the others.

In particular the contribution of e≥9 is
\[
O\left(\frac{n^7}{H^8(\log n)^7}\right).
\tag{9}
\]
For e=5,6,7,8 we improve the crude count by a fixed-size prime-configuration estimate.

## 3. Bounded-size prime configurations

We state explicitly the analytic input. The unconditional finite-complexity linear-forms theorem in the primes of Green–Tao–Ziegler yields, for fixed nonzero integral linear forms ψ_1,...,ψ_e on Z^d with pairwise nonproportional linear parts, and a fixed compact convex set K⊂R^d on which these forms are nonnegative,
\[
\sum_{z\in nK\cap\mathbb Z^d}\prod_{a=1}^e\Lambda(\psi_a(z))
=n^d|K|\prod_\ell\beta_\ell+o(n^d),
\quad
\beta_\ell=(1-\ell^{-1})^{-e}\ell^{-d}
\#\{z\in\mathbb F_\ell^d:\forall a,\ \psi_a(z)\ne0\}.
\tag{10}
\]
Here Λ of nonpositive integers is zero; boundaries of zero volume are harmless, and the product is finite (possibly zero) in the sense of convergence because the forms are pairwise nonproportional. The same holds for fixed bounded Jordan-measurable regions lying in the positive-form region and fixed bounded continuous weights on them, by finite box or polytope approximation and the nonnegative measure; one may intersect a box with the positivity inequalities to use (10) for convex pieces. In §5 all form values in the scaled region are bounded uniformly away from zero, so prime powers other than primes make o(n^d) contribution: for each form, there are O(n^{1/2}\log n) possible proper prime-power values of magnitude O(n), and fixing such a value leaves O(n^{d-1}) integer points in the fixed box. The product weights are O((log n)^e). Hence the corresponding unweighted prime count is asymptotic to the volume density in (10) divided by (log n)^e there.

We will also use a simple uniform upper-count consequence. Fix a connected simple graph G with e edges and v vertices. For H≥2n consider placements of its distinct vertices in {1,...,H} with every edge length a prime ≤n. All positions relative to a chosen root are contained in [−(v−1)n,(v−1)n], by connectivity. Once we choose the root position in H ways, let z consist of v−1 relative positions, with the root represented by 0. For each edge the length is |z_u−z_v|, with z_root=0. Enumerate the finitely many choices of signs and consider the consequent linear forms. Their linear parts are nonzero and pairwise nonproportional: an edge not incident to the root has two different nonzero coordinate coefficients +1,−1, while a root edge has one, and equality up to sign of these coefficient vectors would force the same unordered edge. The graph is simple. Thus (10) gives O_G(n^{v-1}) for the product of Λ weights on the fixed box intersected with positive linear inequalities. If every prime length is ≥n^(1/2), divide by (1/2 log n)^e. If at least one length is smaller, we may omit all primality conditions and fix that signed form to one of O(n^(1/2)) possible nonzero integral values; each choice fixes one coordinate after the others, leaving O_G(n^{v-2}) choices. Summing over the e forms yields O_G(n^{v-3/2}). Therefore in all cases the number of placements is
\[
O_G\left(\frac{H n^{v-1}}{(\log n)^e}\right).
\tag{11}
\]
The constant does not depend on H≥2n; the analytic theorem has only been used in the one fixed relative-coordinate box, not with H as an analytic scaling variable. In the special case where some edge has length 2, the same elementary counting gives
\[
O_G(Hn^{v-2}).
\tag{12}
\]

For our connected bicyclic shapes e≤8, v=e−1. Each actual placement with distinct prime lengths has probability at most (3/H)^e of being selected. Any nonbipartite shape has an odd cycle. If all its lengths were odd, consecutive vertex positions would alternate parity, making an odd cycle impossible; it must therefore contain the length 2. For e=5 all connected simple bicyclic shapes are nonbipartite: v=4, a bipartite graph on 4 vertices has at most four edges. For e=6 a bipartite shape has v=5, and the only bipartite graph on five vertices with six edges is K_{2,3}. For e=7,8 use (11); for e=5,6 nonbipartite use (12). Together with (9), the probability that any bicyclic witness is not K_{2,3} is at most
\[
O\left(
\frac{n^2}{H^4}
+\frac{n^3}{H^5}
+\frac{n^5}{H^6(\log n)^7}
+\frac{n^6}{H^7(\log n)^8}
+\frac{n^7}{H^8(\log n)^7}
\right).
\tag{13}
\]
All these terms are o(1/(n(log n)^6)) for H/n in a fixed bounded interval starting at 2. Also, after multiplication by n(log n)^6, they are uniformly bounded by a constant times (n/H)^4 for large n and H≥2n (and the same holds with a coefficient tending to zero). This particular global integrable bound is useful for the mean.

## 4. From selected K_{2,3} to actual six-list obstructions

Call an **actual obstruction** a placement of five distinct integer positions with a K_{2,3} edge graph, all six edge lengths distinct primes p≤n, such that for every edge its endpoints are exactly the full list L_p(H). Such six primes require six distinct representatives from five positions, so their existence implies F_n>H. Denote their count by X_H, counting each unoriented graph on its five actual positions only once.

We prove the converse up to a much smaller probability. A selected K_{2,3} witness is a placement with all six selected edges; its expected number is, by (11) and (7), bounded by
\[
O\left(\frac{n^4}{H^5(\log n)^6}\right).
\tag{14}
\]
Allowing either part ordering, or counting labeled copies, changes only a fixed constant. If all six corresponding full lists have size two, it is an actual obstruction. Otherwise choose one of the six labels whose list has at least three positions, with selected consecutive positions u,v. There is an adjacent third position t equal to 2u−v or 2v−u, distinct from u and v, belonging to the full list. For the upper bound enumerate both choices, across the six labels, rather than impose a selection rule.

If this t is one of the other three core vertices, this forces a nontrivial linear equation among the five position coordinates, namely t=2u−v or t=2v−u, with three distinct positions. In the relative-coordinate box from §3 it reduces the number of free relative coordinates from four to at most three. The number of such placements is O(Hn³) by ignoring primes. With (7), their total probability is O(n³/H⁵), negligible at H∼n at our scale.

Now suppose t is not a core vertex. Conditional on the precise six selections and all six CRT residues and auxiliary choices if desired, each other label remains independent with its original distribution. The conditional probability that some other selected edge is incident to any core vertex or t is ≤36N/H by the incidence bound after (7). The conditional probability that the graph of all other labels has a non-pseudoforest component is O(N³/H⁴), by (8) with E=5. If neither event occurs, the selected core is exactly the isolated K_{2,3}, and t is isolated in the selected graph. Remove the one edge uv of the selected core and assign its label to t instead. The remaining K_{2,3} minus that edge is connected with five vertices and five edges: all endpoints still connected because no edge of K_{2,3} is a bridge. It is therefore unicyclic and can assign all its five labels to its vertices. All other selected components are pseudoforests and can be assigned internally, avoiding t since t is isolated. This gives a valid matching of the original lists, a contradiction to failure.

We have shown, by a union bound over selected K_{2,3} placements and possible additional neighbors t, that
\[
\begin{split}
0\le \Pr(F_n>H)-\Pr(X_H\ge1)
\ll &\ R(n,H)+\frac{n^3}{H^5}\\
&+\frac{n^4}{H^5(\log n)^6}
\left(\frac NH+\frac{N^3}{H^4}\right),
\end{split}
\tag{15}
\]
where R(n,H) denotes the right side of (13). For justification of conditioning, the third position is determined by the specified placement and one of the two fixed affine expressions, and we enumerate both possibilities. It suffices to bound events in the remaining labels regardless of whether the six full lists indeed contain this third point, so no conditioning on an event depending on the remaining labels is needed. The inequality is valid in the auxiliary-extended probability space, but the left side depends only on m and is unchanged.

There is also no need to assume that a selected witness is the unique one. For any selected K_{2,3} whose additional third vertex is outside its core, the absence of the listed two bad events is sufficient to match. If failure occurs without an actual obstruction, either some non-K_{2,3} witness exists, or one of the selected K_{2,3} witnesses has a longer original list and all its possible repairs are blocked. The union bound above covers this.

At H/n bounded, (15) is o(1/(n(log n)^6)). Uniformly for all H≥2n, the same bound multiplied by n(log n)^6 is at most a constant times (n/H)^4 (indeed with a factor tending to zero). Note that a uniform upper bound for the actual-count probability follows already from (14), since an actual obstruction is necessarily selected regardless of the auxiliary choices.

## 5. Exact asymptotic for the actual count

For H≥2n, a full list of exactly two positions of length p≤n consists of s and s+p where
\[
1\le s\le p,\qquad s+2p>H,\qquad s+p\le H.
\tag{16}
\]
This is an equivalence, as s−p≤0 and the next term beyond the pair is outside the interval. In particular p>H/3 and s≤p≤n, while s+p>H−p≥H−n≥n. Thus each such edge joins a left position at most n to a right position greater than n. In a connected actual K_{2,3}, all vertices in one bipartition class are left and all in the other right. There are two possibilities: two left and three right, or three left and two right; they are interchanged exactly by reflection s↦H+1−s of every position (and replacing CRT residues correspondingly). This preserves (16) and the individual occurrence probability 1/p. If H≥3n there are no such pairs, so X_H=0 identically.

For H/n→h∈[2,3), first count ordered two left and ordered three right coordinates, with six distinct prime differences p_{ij}=Y_j−X_i, each in (H/3,n], satisfying (16). For each such placement its exact probability of being an actual obstruction is
\[
\prod_{i,j}1/p_{ij}
\tag{17}
\]
by CRT, since each of the six prescribed residues is uniform and the six prime labels are distinct. The scaled region tends to D_h, with inequalities exactly as in (2) except for lattice endpoints of size O(1/n). The forms ψ_{ij}=Y_j−X_i on five coordinates are nonzero and pairwise nonproportional, so (10) applies. Equality of two distinct position variables or of two distinct ψ_{ij} is a nontrivial hyperplane, containing O(n^4) integer placements in the fixed box; even weighting all such placements by (3/H)^6 makes their probability sum negligible. We therefore exclude equal positions or equal lengths without changing the limiting main term.

For a prime ℓ, a uniformly random residue pair of X's has equal values with probability 1/ℓ, and distinct values otherwise. Given these values, each of the three independent Y coordinates avoids the X values with probability 1−1/ℓ or 1−2/ℓ respectively. This gives the exact local factor in (3). Every factor is positive: even for ℓ=2 the first term is positive. For large ℓ the bracket is 1−6/ℓ+O(ℓ^−2), so the normalized product converges to a finite positive value.

All p_{ij}/n lie in [2/3,1], hence the weight for (17), after factoring n^-6, is bounded continuous away from zero. The integral approximation from (10) yields
\[
\sum_{\text{ordered two-left three-right actual placements}}
\prod_{i,j}\frac1{p_{ij}}
=\frac{\mathfrak S+o(1)}{n(\log n)^6}
\int_{D_h}\prod_{i,j}d_{ij}^{-1}\,d(x,y)
\tag{18}
\]
where the notation signifies additive o(1/(n(log n)^6)) even if the region degenerates. For clarity, convergence with moving H/n follows by sandwiching the scaled inequalities between fixed expanded and contracted inequalities of arbitrarily small margins, then ignoring the finite union of limiting boundary hyperplanes. The weighted prime measures of these fixed margins tend to their Lebesgue integrals by (10), and their measure tends to zero with the margin. For h=3 the limiting region has zero volume since d_{ij}>h/3 and d_{ij}≤1, so the same reasoning with expansion yields o(1/(n(log n)^6)) if H<3n approaches 3n; if H≥3n it is exactly empty. For h>3 it is eventually empty.

Each actual unordered graph with two left positions has precisely 2!3! orderings of these coordinates; multiply by two for reflection to the other possibility. Thus
\[
n(\log n)^6\,\mathbb E X_H\to C(h)
\tag{19}
\]
with the factor 2/(2!3!)=1/6 in (4).

Positivity for h<3 follows by choosing d strictly between h/3 and 1 and x strictly between h−2d and d, also positive; take y=x+d. Because x<d≤1 and h≥2, y<2d<2≤h. All constraints are strict, so there is an open set of five coordinates near (x,x,y,y,y) satisfying them, from which finitely many equality hyperplanes can also be removed. Its positive volume and positive weight prove C(h)>0. Boundedness of region and weight prove finiteness. The same finite boundary-hyperplane argument and dominated convergence prove continuity of C(h) for h≥2, including C(3)=0. The constant is nonnegative and nonincreasing, the latter also following from (5) below and monotonicity of the failure probability.

### 5.1. No multiple-count obstruction

To replace expectation by probability of at least one actual obstruction, consider two distinct actual K_{2,3} graphs. If some length is shared but the corresponding edges differ, those two events are incompatible: a prime with exactly two available positions can only supply one edge. Otherwise the distinct edges of the union have distinct prime labels and their conditions factor. Every actual edge length exceeds H/3, so probability for each specified edge is at most 3/H.

There are finitely many union patterns. If the copies have disjoint vertex sets, the union has v=10, e=12, two components. If they share a vertex, the union is connected and has cycle rank at least 3: each copy has a cycle space of dimension 2 over F_2. Since the edge sets are distinct, some edge of the second copy is absent from the first (both have six edges); every edge of K_{2,3} lies on a cycle, so a cycle vector of the second using that edge is not in the cycle space of the first. The union thus has dimension at least three, hence e≥v+2. In both cases v−e≤−2. (Cycle rank dimension is e−v+number of connected components, the elementary spanning forest formula.)

For a union pattern with k components, specify the k root positions and all v−k spanning forest edges by lengths and signs, at most H^k(2N)^(v−k) placements; remaining edges determined. Multiplying by (3/H)^e yields
\[
O\bigl(H^{v-e}(N/H)^{v-k}\bigr)=O(H^{-2})
\tag{20}
\]
for large n. Thus E[X_H(X_H−1)]=O(H^-2) uniformly, where incompatibility cases contribute zero. The elementary first two Bonferroni bounds imply
\[
0\le\mathbb E X_H-\Pr(X_H\ge1)\le\tfrac12\mathbb E[X_H(X_H-1)]
=O(H^{-2}).
\tag{21}
\]
At H∼n this is o(1/(n(log n)^6)). Equations (15), (19), (21) prove (5).

## 6. Integrating the upper tail and conditioning

The proof above gives the uniform domination
\[
n(\log n)^6\Pr(F_n>H)\ll (n/H)^4
\quad(H\ge2n).
\tag{22}
\]
Indeed use (14) for actual count probability, plus (15) and (13). For example the e=5 nonbipartite term n²/H⁴ multiplied by n(log n)^6 equals ((log n)^6/n)(n/H)^4, and the e=6 small-prime or third-coordinate terms give the same coefficient times (n/H)^5. The e=7,8 and large-shape terms are bounded by O(1/log n) times an even higher inverse power of H/n. Remaining repair terms use N/H≤O(1/log n). All constants can be chosen uniform for H≥2n, since the only analytic counting domains in (11) are the finitely many fixed relative-coordinate boxes.

For integer H, the tail-sum identity and the step-function integral coincide exactly:
\[
(\log n)^6\mathbb E[(F_n-2n)_+]
=\frac1n\sum_{H=2n}^{\infty}n(\log n)^6\Pr(F_n>H)
=\int_2^\infty n(\log n)^6\Pr(F_n>\lfloor hn\rfloor)\,dh.
\]
The pointwise limit integrand is C(h) by (5), with domination O(h^-4) from (22), so dominated convergence proves (6). Positivity of the limiting C(h) for every 2≤h<3 and its continuity prove that its integral is strictly positive and finite. The conditional-law assertion follows by dividing survival probabilities in (5) by the same at h=2. Continuity and monotonicity give the limiting distribution, supported on [2,3], with no atom at either endpoint. No contribution from lengths exceeding 3n survives the leading overshoot mean.


### 6.1. Exact fifth-power endpoint of the limiting rare law

The coefficient C(h) also has a useful fixed-domain expression and a closed upper endpoint expansion. Put \(\delta=3-h\in(0,1]\) and use the affine substitution
\[
 x_i=1-\delta X_i,\qquad y_j=2-\delta Y_j.
\]
For every pair \(i,j\), the three constraints \(d_{ij}\le1\), \(x_i\le d_{ij}\), and \(x_i+2d_{ij}>h\) become, respectively,
\[
 X_i\le Y_j,\qquad Y_j\le2X_i,\qquad 2Y_j-X_i<1.
\]
These imply \(0\le X_i<1\), \(Y_j\ge0\), and \(0\le Y_j-X_i\le1/3\): indeed the difference is at most both \(X_i\) and \((1-X_i)/2\), whose minimum is at most \(1/3\). Consequently the other constraints in (2), namely \(x_i>0,\ y_j\le h,\ d_{ij}>0\), are automatic for \(0<\delta\le1\). Therefore the image region is the fixed bounded polytope up to boundary conventions
\[
 Q=\{(X_1,X_2,Y_1,Y_2,Y_3):
 X_i\le Y_j\le2X_i,\ 2Y_j-X_i<1\text{ for all }i,j\}.
\]
The exact Jacobian is \(\delta^5\), and (4) becomes
\[
 C(h)=\frac{\mathfrak S\,\delta^5}{6}
 \int_Q\prod_{i,j}(1-\delta(Y_j-X_i))^{-1}\,d(X,Y).
 \tag{23}
\]
The displayed weight is uniformly bounded and tends uniformly to one as \(\delta\downarrow0\). Let \(m=\min(X_1,X_2)\), \(M=\max(X_1,X_2)\), and \(U(m)=\min(2m,(1+m)/2)\). For \(0\le m\le1\) and \(m\le M\le U(m)\), the three \(Y\)-coordinates can independently range in \([M,U(m)]\); otherwise the fiber has zero volume. Interchanging the order of the two \(X\)-coordinates gives a factor two, the diagonal having measure zero. Thus
\[
 |Q|=2\int_0^1\int_m^{U(m)}(U(m)-M)^3\,dM\,dm
 =\frac12\int_0^1\min\bigl(m,(1-m)/2\bigr)^4\,dm
 =\frac1{810}.
\]
In the last step split the integral at \(m=1/3\), giving \((1/2)(1/1215+2/1215)\). We obtain the explicit endpoint law
\[
 C(h)\sim\frac{\mathfrak S}{4860}(3-h)^5\qquad(h\uparrow3).
 \tag{24}
\]
This is an endpoint expansion of the limiting coefficient at fixed ratios \(h<3\), not a uniform relative asymptotic for arbitrary moving distances \(3-H/n\to0\) at finite n. It also shows that the conditional survival in the main theorem vanishes at the right endpoint with precisely fifth power.

## 7. Scope and sources

The complete bipartite grid pattern itself is old: Erdős and Selfridge's 1978 construction in [ES], §6, Theorem 1 and its proof, arranges k² primes into a k-by-k difference array and uses CRT to compress their multiples into 2k positions in a worst-case interval shorter than 3 times the largest prime. Van Doorn–Li–Tang [VDLT], Theorem 3.1, use the rectangular version for arbitrary integer moduli in their exact worst-case partial matching theorem. We do not claim to originate the complete bipartite motif. Our different claim is that the unique smallest genuinely obstructive pattern K_{2,3} contributes the exact leading *natural-density* failure probability, with an explicit prime-pattern singular product and full overshoot law.

The main distinction from the prior paper [D] is the scale and nature of the rare upper tail. Their theorem on the typical Weibull deficit and exact second-order full mean is antecedent. They show \(\mathbb E(F-2n)_+=O(\sqrt n)\) in their §4, sufficient for the deficit asymptotic. Here (6) gives its actual leading value, which tends to zero and has a nonzero limit after multiplication by (log n)^6. The forest argument of [D] uses a uniformly random arbitrary pair, an incidence matrix bound and possible parallel edges. Our adjacent-pair restriction makes the candidate graph simple, identifies its exact rare bicyclic shape, and enables a finite linear-prime pattern count and the third-position repair. We make no claim of first typical threshold, first answer to the average problem, or first pseudoforest sufficiency. 

[E–P] P. Erdős and C. Pomerance, *Matching the natural numbers up to n with distinct multiples in another interval*, Indagationes Math. (Proceedings) 83 (1980), 147–161, §6 p.159 for prime mean, https://math.dartmouth.edu/~carlp/PDF/matching.pdf . 

[D] Cinna Davis and OpenAI Codex, *The prime matching length and its limiting distribution*, current primary mathematical proof, https://itsdavis.com/solved-conjectures/results/erdos-pomerance-mean-matching/primes/ . The theorem and §§3–4 explicitly contain the prior typical Weibull law, full second-order mean, independent pair choices and pseudoforest orientation with O(√n) mean positive overshoot. These are fully credited and excluded from priority. The general all-integer case is also distinct and not treated here.

[ES] P. Erdős, *Problems and results in combinatorial analysis and combinatorial number theory*, Congressus Numerantium XXI (1978), 29–40, §6 Theorem 1 pp.36–38, joint work with J. L. Selfridge, https://www.renyi.hu/~p_erdos/1978-36.pdf (actual PDF pp.8–10). Distinct scope: worst-case total number of multiples of a prescribed-size exceptional set.

[VDLT] W. van Doorn, Y. Li and Q. Tang, *Optimal bounds for an Erdős problem on matching integers to distinct multiples*, arXiv:2603.28636v1, Theorems 2.1 and 3.1, https://arxiv.org/abs/2603.28636v1 . Distinct scope: exact guaranteed size of a partial matching for arbitrary integer moduli in every interval of length twice the largest modulus; the rectangular sharpness construction extends to ratios below three.

[CK] Kaizhe Chen and Samuel Korsky, *Improved Bounds for Distinct Multiples in Intervals*, arXiv:2607.26450v2, Thms 1.2–1.3, https://arxiv.org/abs/2607.26450v2 . Worst-case prime lengths satisfy a superlinear lower bound and a subquadratic upper bound; these differ sharply from the natural-density laws.

[GT] Ben Green and Terence Tao, *Linear equations in primes*, Annals of Mathematics 171 (2010), 1753–1850, Main Theorem, https://annals.math.princeton.edu/2010/171-3/p08 , preprint https://arxiv.org/abs/math/0606088 .

[GT-MN] Ben Green and Terence Tao, *The Möbius function is strongly orthogonal to nilsequences*, Annals of Mathematics 175 (2012), 541–566, Theorem 1.1.

[GTZ] Ben Green, Terence Tao and Tamar Ziegler, *An inverse theorem for the Gowers U^{s+1}[N]-norm*, Annals of Mathematics 176 (2012), 1231–1372, Theorem 1.3, https://arxiv.org/abs/1009.3998 , with the 2024 erratum https://terrytao.wordpress.com/wp-content/uploads/2024/04/erratum-4.pdf . These two ingredients make the finite-complexity case of the Main Theorem in [GT] unconditional. For an explicit later statement of the resulting theorem see K. Ford, B. Green, S. Konyagin and T. Tao, *Large gaps between consecutive prime numbers*, §5, Theorem A, equations (5.1)–(5.2), directly inspected at https://ora.ox.ac.uk/objects/uuid%3A820abcef-02c4-4f57-85f7-25a5575bcabe/files/m83704d00c0029458fae28aff3f5b7485#page=18 . It states finite complexity in terms of nonproportional linear parts, a convex body in [-N,N]^d, and the weighted asymptotic with the local factors exactly as in (10). Our fixed boxes may be enclosed in [-Cn,Cn]^d, and replacing the theorem's scale by Cn preserves its error o(n^d). In this work all forms are fixed vertex-coordinate differences associated to finitely many simple graphs, hence have pairwise nonproportional linear parts as explicitly established in §3.

The theorem uses only established linear forms in primes, CRT and independent auxiliary choices, and does not solve the old worst-case near-linear question #860. 

### Scoped prior receipt (2027-01-02)

Direct primary [D] overview and all linked prime-proof sections, actual formula and mean lines 26–38, pseudoforest and O(sqrt n) tail lines 100–110, read. Exact prior typical theorem STOP in private archive; only rare-tail theorem retained here. Direct [ES] §6 rectangular CRT compression credited. [CK] actual v2 Thms1.2–1.3 worst-case; [VDLT] exact worst-case partial matching; Hexagon 2611.00754v1 diagonal f(n) all integer divisors, not this distribution. Live targeted queries distinct prime multiples, average, rare positive overshoot, six primes, K2,3, Green–Tao matching found these antecedents and no matching rare-tail theorem. Fresh WRS14,045 and AIRR5,340 raw search distinct multiples/prime matching/Erdős860 had zero exact matching results (raw itself did not capture Davis, which was identified independently via the original average-question query). This is scoped search evidence rather than proof of absolute priority.

### Final independent verification receipt (2027-01-02)

Root Director and comb independently cold-audited exact mathematical core 26,024 bytes, reconstructing adjacent-pair edge probability, simple bicyclic witness count, fixed GTZ nonproportional linear-form and small-prime regimes, e=6 K2,3 uniqueness, third-position repair, all-list size-two split, reflection factor 1/6, local prime density factors, distinct-obstruction union cycle rank and second moment, and uniform integration. Both independently cold-audited exact integrated mathematical endpoint at 31,333 bytes: change of variables, redundant domain bounds, volume 1/810 and constant S/4860. Both HARD, no mathematical gap identified. Root independently checked the current canonical repository tree, broad rare prime-matching/overshoot aliases and #860, no matching research path. Earlier exact typical law is expressly PRIOR-ART STOP, and not part of the claim. This is a written proof using established analytic inputs and independently reconstructed, not a Lean formalization or an external peer review.
